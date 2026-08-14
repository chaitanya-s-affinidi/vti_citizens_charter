---
title: Verifiable Trust Infrastructure (VTI), OpenVTC & Trust Tasks — Source Assessment
type: research
status: draft
created: 2026-08-14
tags: [vti, openvtc, trust-tasks, toip, affinidi, did, verifiable-credentials, signing-service, key-custody, identity, due-diligence]
summary: Source-level read of OpenVTC/verifiable-trust-infrastructure, OpenVTC/openvtc and trustoverip/dtgwg-trust-tasks-tf. VTI is real, large, shipping Rust — a policy-governed signing oracle (VTA) plus a community/credential service (VTC), with self-hosted, managed-fleet and Nitro-TEE hosting shapes. Bus factor 1. No national/government hosting model exists in the repos. Trust Tasks is a one-editor Working Draft, everything at draft status.
---

# VTI, OpenVTC & Trust Tasks — Source Assessment

> All three repos were cloned and read at source (Aug 2026). Companion doc:
> [affinidi-zkp-stack-assessment.md](affinidi-zkp-stack-assessment.md), which covers the ZKP
> repos and reaches a much less favourable verdict. Where this doc says FACT, it was read in
> code or docs; INFERENCE is marked.

## 1. One-paragraph summary

Three repos, one stack, all Rust, all effectively **one author** (Glenn Gore), all very active
as of Aug 2026. This is **real, large, shipping code — not a sketch**: ~342k lines in VTI alone.
But it is a single-vendor (Affinidi-adjacent) codebase wearing standards-body clothes. It is
strong where Naadi needs *officials'* identity and weak-to-absent where Naadi needs *citizen*
anonymity.

## 2. VTI — the two daemons

`OpenVTC/verifiable-trust-infrastructure`, Apache-2.0, Rust edition 2024. Implements the two
service backends of the **First Person Network** white paper.

| | **VTA** (Verifiable Trust Agent) | **VTC** (Verifiable Trust Community) |
|---|---|---|
| Role | Key custody + policy for one org/person identity | Community of members, credentials, policies, admin UI |
| Mints keys | Yes — canonical issuer | No — receives a sealed bundle from a VTA |
| Port | 8100 | 8200 |
| TEE | Yes (`vta-enclave`, AWS Nitro) | Never — explicit non-goal |

Key crates: `vta-vault` (holder credential vault — `mint.rs`, `present.rs`, `bbs.rs`,
`status.rs`), `vta-policy` (consent/step-up), `vta-keys`, `vta-webvh`, `vta-tee`, `vta-mcp` (an
MCP server, so an AI agent can drive a VTA), `vti-webauthn`. CLIs: `pnm-cli` (Personal Network
Manager) and `cnm-cli` (Community Network Manager).

**Storage:** `fjall` embedded LSM keyspaces on local disk — not a DB server. In hardened/TEE
mode every value is AES-256-GCM encrypted with AAD bound to `(keyspace, key)`.

**Three API surfaces onto the same operations:** REST (axum, OpenAPI), DIDComm v2 authcrypt via
a mediator, and increasingly **Trust Task documents** over either transport — plus an offline
CLI against the on-disk store.

## 3. "Always-on signing service" — confirmed, with two caveats

Confirmed in the docs' own words (`docs/01-concepts/overview.md`):

> "A VTA is not a vault, a wallet, or a CA in the classical sense. It is a **signing oracle with
> policy** — clients send unsigned payloads, the VTA derives the relevant key, signs in memory,
> and returns the signature. Private key material never leaves the VTA's process."

**Caveat 1 — "keys never leave" is true of the sign path, not of the product (FACT).**
`get_key_secret` (`vta-service/src/operations/keys.rs:593`) returns `private_key_multibase`, and
the documented integration path has applications *fetch* a `DidSecretsBundle` containing DID +
private keys and cache them on disk so they can boot when the VTA is unreachable. The VTC itself
"keeps a cached working copy of those keys for local signing." So there are two modes: true
remote-signing oracle, and key-export-with-local-cache.

**Caveat 2 — the VTA signs bytes blind.** From `docs/05-design-notes/multi-tenant-signing.md`:
"The VTA signs the bytes it is handed without inspecting them, so *which keys a caller may name*
is the whole of the authorization story." That design note candidly concludes per-key scoping
**cannot** solve a compromised multi-tenant signer, and its remediations R1–R4 are "proposals,
not implemented."

## 4. Key custody — how it actually works

- One **BIP-39 24-word mnemonic** → BIP-32/SLIP-10 master seed → every key derived at
  `m/26'/2'/<context>'/<key>'`.
- Curves: Ed25519 (signing), X25519 (key agreement), P-256/ES256 (PAT JWTs).
- Seed at rest via pluggable backends: OS keyring (dev default), AWS Secrets Manager, GCP SM,
  Azure Key Vault, HashiCorp Vault, KMS-TEE.
- **TEE mode:** seed generated inside an AWS Nitro Enclave from `/dev/nsm`; KMS key policy bound
  to PCR0 (image hash) + PCR8 (signing cert); decryption is attestation-gated, so **the parent
  EC2 never sees plaintext**. All I/O over seven purpose-separated vsock channels.
- **VTA seal:** after admin bootstrap the VTA is sealed — offline CLI key/ACL commands are
  disabled; unsealing requires challenge-response proof of admin key ownership.

### Who authorizes signing — four stacked gates

1. `auth.require_context(ctx)` — the actor's ACL contexts must include the key's context.
2. `require_key_in_caller_scope` — the caller's ACL row may narrow which key ids it can name.
3. **Context policy** + daily sign quota — *resource-bound*, applies "even to the super-admin",
   resolved up the ancestor context chain so a child can only ever narrow. This is the
   fleet-governance hook.
4. Unscoped keys are super-admin only.

On top sit **approval rules** keyed by Trust Task URI: either `reauth` (caller re-proves, ~15 min
AAL2 elevation) or `consent` = **DTTE (Delegated Trust-Task Execution)**. DTTE binds an approval
to a digest of the exact task URI + payload, pushes a signed question to an approver set,
requires **N-of-M** with optional requester exclusion, **dry-runs the handler to show the human
the actual effects**, and mints a single-use grant (TTL 600s). This is a genuinely good
primitive and is directly relevant to Naadi — see §8.

## 5. How a user becomes administrator of their own signing service

This is the mechanism Chai described, and it is real. Two documented paths:

- **Path B — self-hosted.** `vta setup` offline generates the mnemonic and config; `pnm setup`
  on your laptop mints a temporary `did:key` and prints `vta import-did --did … --role admin`;
  you run that on the VTA host, which writes the ACL entry offline; on first authenticated
  health check the temp key auto-rotates to a fresh long-lived `did:key` and the temp is dropped.
  You then seal the VTA. **You hold the admin DID.**
- **Path A — "VTA Farm" (managed).** `https://vtafarm.firstperson.dev` — accept an invite, sign
  up **with a passkey**, click Create VTA, and one is spun up in a managed Kubernetes cluster.
  You paste *your own* temp `did:key` into the Farm UI's Admin DID box. **Same end state: your
  DID administers your VTA; the operator merely runs the infra.**

Path A is a live hosted product today (VTA 0.6.0, Mediator 0.15.3). The Nitro-TEE option is the
technical answer to "why would you trust someone else to hold your keys" — with attestation-bound
KMS policies, a host operator with root on the parent EC2 still cannot read the seed.

## 6. Trust model

- **DIDs:** `did:key` (apps, ephemeral bootstrap, VTC member identities), `did:webvh`
  (production identifiers — self-certifying SCID, portable, pre-rotation, signed `did.jsonl`
  log), `did:peer` also present.
- **Transports:** DIDComm v2 authcrypt via mediator (primary), REST/HTTPS fallback, and **TSP**
  (ToIP Trust Spanning Protocol) behind a feature flag.
- **Credential formats — plural:**
  - W3C VC + Data Integrity **`eddsa-jcs-2022`** — what the VTC issues today.
  - **SD-JWT-VC + kb-jwt** — first-class, riding `affinidi-tdk-rs`.
  - **BBS+ / `bbs-2023`** for unlinkable selective disclosure — `vta-vault/src/bbs.rs`, **feature
    `bbs`, off by default, gated behind an audit**. Note this: BBS+ is the scheme the ZKP
    assessment recommends, and it is *already scaffolded here*.
  - OpenID4VCI / OpenID4VP + DCQL planned. **No AnonCreds anywhere.**
- **Credential types:** VMC (Membership), VEC (Endorsement), VRC (Relationship), PHC
  (Personhood), plus operator-defined endorsements.
- **Revocation:** W3C **BitstringStatusList** — every VTC credential carries a status entry;
  flipping a bit republishes the status-list credential.
- **Trust registry:** **TRQP v2.0**, addressed *by DID*, resolved, and reached over the best
  mutually-supported transport (TSP → DIDComm → REST). Every op is a Trust Task.
- **Policy:** embedded **Rego** (`regorus`, in-process) decides join admission, removal,
  personhood assertion, endorsement issuance — runtime CRUD, no restart.
- **Personhood:** 10-minute single-use challenge → member presents a VP with witness credentials
  → `personhood.rego` evaluated → VMC re-minted → **VP verified then discarded to keep PII out of
  logs.**
- **Cross-community recognition:** a peer VTC can mint a session for a member of another
  community via registry lookup.

Role mapping: **VTC = issuer + verifier. VTA = the holder's agent.**

## 7. OpenVTC (the repo) — not what the name suggests

`OpenVTC/openvtc` is **not** a governance or spec repo. It is a Rust CLI + ratatui TUI (~58k
lines) for an individual developer, framed as *"Know Your Developer"*: Personhood Credentials
plus peer-to-peer Verifiable Relationship Credentials forming a trust graph. It includes
`did-git-sign`, a git SSH-signing proxy that signs commits with your DID's key held in a VTA.

**Only `setup` is actually implemented** — `status`, `logs`, `contacts`, `relationships`,
`tasks`, `vrcs` are listed as planned.

Governance actually lives in sibling repos: `OpenVTC/governance` (CLOWarden config-as-code),
`OpenVTC/wiki`, `OpenVTC/vti-setup` (role-based runbooks). INFERENCE: there is no formal
published membership tier or foundation charter for OpenVTC itself; formal governance sits on the
ToIP side.

## 8. Trust Tasks

`trustoverip/dtgwg-trust-tasks-tf`. Spec under **Open Web Foundation** FSA; DCO + CLA required.
Editor **Glenn Gore** — and the only committer in the last 50 commits.

> A Trust Task is a self-contained, transport-agnostic, JSON-based description of an outcome two
> parties agree to achieve.

No envelope — type/id/integrity are members of the document itself. Members: `id`, `type` (a
resolvable Type URI `https://trusttasks.org/spec/<slug>/<version>`), `issuer`/`recipient` as
**VIDs** (deliberately broader than DIDs — X.509 subjects, OIDC subs, key thumbprints qualify),
`threadId`, `parentThreadId`, `ceremony`, `payload`, optional W3C Data Integrity `proof`.
Bilateral by design; >2 parties = multiple bilateral tasks linked by `threadId`.

**Composition:** threads correlate request→response; reply dispositions are `trust-task-error`
and `trust-task-next-step` (`trust-task-ok` is reserved, unspecified). **Trust Ceremonies**
compose several tasks into a flow with a published definition, a per-run enactment id, and a
**`trust-ceremony-receipt/0.1`** evidence artifact. Discovery via `trust-task-discovery/0.1`.

**Registry scale (FACT):** 148 slug folders, **290 spec leaf versions — 246 `draft`, 44
`retired`, ZERO at `candidate` or `standard`.**

**Relation to VTI:** VTI is the reference implementation and the source of most of the
vocabulary; it has migrated its wire ops onto Trust Tasks ("Every wire op binds to a versioned
task"). Tellingly, the registry contains whole `vta/*` and `vtc/*` subtrees.

INFERENCE: a large fraction of the "standard" registry is a serialization of one product's API
surface. That is how many standards start and is not illegitimate — but it must not be mistaken
for multi-vendor consensus.

**Naadi-relevant precedent:** OpenVTC's join ceremony runs under a **vendor sub-namespace**,
`https://trusttasks.org/openvtc/vtc/spec/join-requests/…`. That is the pattern Naadi would follow
for `naadi:report-issue` etc. — a vendor sub-namespace, not a core-registry submission.

## 9. Maturity

| | VTI | OpenVTC | Trust Tasks |
|---|---|---|---|
| LOC (.rs) | ~342k | ~58k | ~235k |
| License | Apache-2.0 | Apache-2.0 | OWF FSA (spec) |
| Stars | 8 | 18 | 3 |
| Last push | 2026-08-13 | 2026-08-13 | 2026-08-10 |

Engineering signals are **strong**: `release-plz` + `git-cliff`, `cargo-deny`, per-PR changelog
fragments, `fuzz/`, workspace tests, benches, OpenAPI generation, trusted publishing. Design
notes are unusually honest — `multi-tenant-signing.md` documents an unfixed structural weakness
in a real consumer rather than papering over it. Heavily AI-assisted, stated openly (`CLAUDE.md`
per crate).

**Bus factor: 1.** VTI contributors: `stormer78` 1408 commits, next is 15. Affinidi packages
(`affinidi-tdk-rs`, `affinidi-webvh-service`, `affinidi-trust-registry-rs`,
`affinidi-messaging-mediator`) are hard dependencies for crypto, mediator, DID hosting and
registry — the stack is **not self-contained**.

## 10. Hosting models — and the government question

Three shapes, all present in the repos:

1. **Self-hosted** — your own host, your own `did:webvh` log, your own mediator.
2. **Managed multi-tenant fleet ("VTA Farm")** — one VTA per user in managed Kubernetes; you
   inject your own admin DID so **the operator never holds your admin credential**.
3. **Hardware-isolated** — `vta-enclave` on AWS Nitro; a hosting provider cannot read the seed
   even with root on the parent EC2. Full scaffolding in `deploy/nitro/`.

**Federation** is via `did:webvh` portability (SCID survives a domain move), DID-addressed
transport-negotiated trust registries, cross-community recognition, and the VRC peer-to-peer
trust graph (federation with no registry at all).

**On a government-hosted national instance — IMPORTANT (FACT):** there is **no national or
government deployment model in these repos.** Zero hits for "sovereign" or "national" as a
hosting concept across the concept and VTC docs. The nearest thing is the PHC definition naming
"government" as one possible *issuer*. A state operator could obviously use the self-hosting or
Nitro paths, but if anyone describes a national-instance story, it is **not in the code** — it
would be in the First Person Network white paper (not fetched).

This matters for Naadi: a "Government of India hosts VTI" architecture is **a proposal to be
built, not an existing capability to adopt.**

## 11. What Naadi should take from this

| Take | Leave |
|---|---|
| **DTTE / N-of-M consent with effect dry-run** — near-perfect fit for official sign-off on resolutions | Citizen-side hosted holder keys (see ZKP assessment §5) |
| **Trust Task document shapes** — already the plan in [TECH-BLOCKS.md §3](../design/TECH-BLOCKS.md); use a `naadi/` vendor sub-namespace | Treating Trust Tasks as a ratified standard — nothing is past `draft` |
| **BitstringStatusList revocation** — solves official role-revocation cleanly | Assuming multi-vendor support; bus factor is 1 |
| **`did:webvh`** for official/institutional identifiers — portable, pre-rotation | `did:webvh` for citizens — it is a *public log*, exactly wrong for anonymity |
| **Nitro-TEE custody model** as the credible answer to "who holds the keys" | The claim that keys never leave — two documented export paths exist |
| **Rego policy engine** for escalation/SLA rules | |
| **BBS+ scaffolding** in `vta-vault` — the right long-term unlinkability path | The Affinidi Groth16 ZKP repos entirely |

The through-line: **VTI is excellent infrastructure for the officials' side of Naadi and
structurally wrong for the citizens' side.** That split is developed in
[IDENTITY-ARCHITECTURE.md](../design/IDENTITY-ARCHITECTURE.md).
