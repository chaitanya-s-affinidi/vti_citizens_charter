---
title: Naadi Identity Architecture — The Asymmetric Split
type: design
status: draft
created: 2026-08-14
tags: [architecture, identity, zkp, vti, anon-aadhaar, did, trust-tasks, anonymity, key-custody, threat-model]
summary: The citizen side and the official side of Naadi have opposite identity requirements — citizens need unlinkable non-identity, officials need durable attributable identity. Therefore two different stacks: Anon Aadhaar client-side for citizens, VTI/VTA hosted signing for officials. The trust anchor and the signer must never be the same party.
---

# Identity Architecture — The Asymmetric Split

> Supersedes the identity portions of [affinidi-integration.md](../affinidi-integration.md)
> (2026-05, written before the repos were read). Grounded in
> [verifiable-trust-infrastructure.md](../research/verifiable-trust-infrastructure.md) and
> [affinidi-zkp-stack-assessment.md](../research/affinidi-zkp-stack-assessment.md).
> Extends [TECH-BLOCKS.md](TECH-BLOCKS.md) §1 and §3 rather than replacing them.

## 1. The core insight

Naadi has **three populations** — two of them customers ([wedge.md](../wedge.md) §1), one of them
merely users — and their identity requirements are opposites:

| | **Citizen** (ICP-2) | **Elected representative** (ICP-1) | **Appointed official** (user, not customer) |
|---|---|---|---|
| Wants | To be *counted* but not *known* | To be *known* and *credited* | Mostly to be left alone |
| Needs | Unlinkable, non-enumerable | Durable, public, attributable, portable across terms | Attributable, but low-friction |
| Failure mode | Deanonymized → retaliation, possibly death | Impersonated; record farmed or captured | Able to repudiate their own inaction |
| Key custody | **Must be on-device.** No exceptions | Hosted — they are public figures with staff and turnover | Hosted — transfers, leave, lost phones |
| Trust anchor | Aadhaar secure QR (in hand) | **SEC / ECI published election result** | Municipal HR roster |
| Right stack | Anon Aadhaar (ZK over UIDAI QR) | VTI / VTA signing oracle + `did:webvh` | Same as representative, lower assurance |
| Revocation | Nullifier scope rotation | **Term expiry — a fixed known date** | BitstringStatusList on transfer |

**Why the representative's anchor matters.** A councillor is *not* a government employee, so their
credential does not and must not come from municipal HR. It comes from the State Election
Commission's published result — public, already-published, non-discretionary data that no
municipality can withhold. This is strictly better than the roster path and it is what dissolves
most of [open-questions.md](../open-questions.md) Q14 (see §5.1).

A single unified identity layer cannot serve both. **Trying to do so is the architectural
mistake that would kill the project** — either citizens get hosted keys (anonymity theatre) or
officials get device-bound keys (unworkable in a government HR reality of transfers and
retirements).

So: **two stacks, one ledger.** The ledger is the only place they meet.

## 2. The non-negotiable rule

> **The trust anchor and the signer must never be the same party.**

If the government hosts the citizen's signing service, then the entity a citizen may need
protection *from* holds the key that signs their report, sees the request, and can correlate
every submission to an account. The zero-knowledge proof protects the *contents* of a credential;
it does nothing about a custodian who observes the act of presentation.

This is not a theoretical worry — it is the ZKP assessment's own finding: a cloud service holding
holder keys "becomes a perfect correlation oracle... The verifier still can't link presentations;
**the custodian can link all of them, to a named account.**"

And it is already the vault's settled position, arrived at independently:
[TECH-BLOCKS.md §1](TECH-BLOCKS.md) rejected official Aadhaar authentication because it routes
through "a Ministry-approved application: a revocable, executive-discretion gate," and
[horizons.md](../horizons.md) generalises it: *any anti-corruption mechanism whose trigger routes
through executive discretion strengthens the incumbent.*

**A government-hosted VTA for citizens re-introduces exactly that gate.** This document does not
propose it, and the architecture is built so it cannot be quietly added later.

## 3. The architecture

```
   CITIZEN SIDE (permissionless)          OFFICIAL SIDE (institutional)
   ─────────────────────────────          ────────────────────────────
   Aadhaar secure QR (in hand)            Municipal HR roster
            │                                      │
            ▼ client-side, Web Worker              ▼ issuance
   ┌──────────────────────┐              ┌──────────────────────────┐
   │  Anon Aadhaar        │              │  VTC  (issuer+verifier)  │
   │  ZK-SNARK proof      │              │  role VCs, eddsa-jcs-2022│
   │  → {proof,nullifier, │              │  BitstringStatusList     │
   │     pincode, adult}  │              │  Rego policy             │
   └──────────┬───────────┘              └────────────┬─────────────┘
              │  no PII ever leaves device            │  keys held by
              │                                       ▼  VTA (Nitro TEE)
              │                              ┌──────────────────────┐
              │                              │ VTA signing oracle   │
              │                              │ DTTE N-of-M consent  │
              │                              │ did:webvh identity   │
              │                              └────────────┬─────────┘
              │                                           │
              ▼                                           ▼
   ╔═══════════════════════════════════════════════════════════════╗
   ║   APPEND-ONLY MERKLE LOG  (CT-style, ≥2 independent mirrors)   ║
   ║   Signed Tree Heads · inclusion proofs · public recomputation   ║
   ╚═══════════════════════════════════════════════════════════════╝
              │
              ▼  pure function, publicly recomputable
        Ward performance score
```

**Who runs what — deliberately three different parties:**

| Component | Operator | Why |
|---|---|---|
| Citizen proving | Nobody — runs on the citizen's device | Permissionless by construction |
| Merkle log + mirrors | Naadi trust + university lab + press org + international NGO | No single party can rewrite history |
| **Representative VTC/VTA** | **Naadi's trust** | Anchored to public SEC data; must be neutral across parties and independent of any municipality |
| Appointed-official VTC/VTA | The municipality | It is *their* staff roster |
| Score computation | Anyone | Pure function over the open log |

Note the split within the institutional side: **representatives are issued by Naadi's neutral
trust against public election data; employees are issued by their employer.** Putting
representative credentials in a municipality-run VTC would hand a sitting administration a lever
over rival councillors' identities — the exact capture risk [wedge.md §3](../wedge.md) treats as
fatal.

## 4. Citizen side — what stays exactly as decided

No change to [TECH-BLOCKS.md §1](TECH-BLOCKS.md). The research *strengthens* it:

- Anon Aadhaar is a deployed stack with a **real prover** and a **working nullifier scheme**.
  The Affinidi ZKP repos have neither.
- Proving stays client-side in a Web Worker; the server receives
  `{proof, nullifier, revealed:{pincodePrefix, adult}}`.
- Nullifier scope = `city + epoch`. Sybil resistance without cross-epoch linkage.
- **Do not** give citizens a `did:webvh`. It is a *public, append-only log of an identifier* —
  precisely the wrong primitive for someone who must not be enumerable.
- **Do not** put citizen keys in a VTA, hosted or otherwise, in any tier of the product.

Standing caveat carried forward and *lowered*, not raised: ZKP identity is **partial** protection.
Report content and location deanonymize regardless of cryptography. Never oversell this.

## 5. Institutional side — where VTI earns its place

### 5.1 Elected representatives — anchored to the election record

The primary ICP ([wedge.md](../wedge.md)). Their badge chain is **stronger than the appointed
official's**, because its root is public data:

| Badge | Backed by | Mechanism |
|---|---|---|
| ELECTED RECORD | **SEC/ECI published result** — ward, term, margin | Ledger entry, provenance-stamped to the SEC source |
| SELF-CLAIMED | Offline eKYC name-match + device-bound key | `did:key` bound to the election-record row |
| VERIFIED | VC issued by Naadi's trust against the SEC record | **VTC-issued VMC**, `eddsa-jcs-2022`, expiring at term end |

Three properties this buys that the roster path cannot:

1. **No gatekeeper.** A municipality can decline to attest an employee; it cannot un-elect a
   councillor or unpublish a result. **This substantially dissolves Q14's attestation gap for the
   population that matters most.**
2. **Revocation is a calendar date.** The credential expires when the term does. No transfer
   lifecycle, no forgotten revocation.
3. **Portability across terms is the product.** A representative who serves two terms accumulates
   one continuous `did:webvh` record. That continuity *is* the campaign asset described in
   [wedge.md §2](../wedge.md) — and `did:webvh`'s pre-rotation and SCID portability are exactly
   the right primitive for an identifier that must survive a decade.

**Issuer note:** the VERIFIED credential is issued by **Naadi's trust**, not by the municipality
and not by a party. Naadi attests only "this DID corresponds to the person the SEC recorded as
winning ward X in term Y" — a factual, checkable claim, and deliberately *not* a quality
judgement. Keeping issuance neutral is the operational form of the non-partisanship constraint in
[wedge.md §3](../wedge.md).

### 5.2 Appointed officials — the roster path

Lower stakes, lower assurance, and not the customer. Retains the three-state badge from
[TECH-BLOCKS.md §3](TECH-BLOCKS.md):

| Badge | Backed by | VTI mechanism |
|---|---|---|
| PUBLIC RECORD | Roster ingest, provenance-stamped | None — plain ledger entry |
| SELF-CLAIMED | Offline eKYC name-match + device key | `did:key` registered against the roster row |
| GOVT-ATTESTED | Municipality-issued role VC | **VTC-issued VMC**, revocable via BitstringStatusList |

Q14's attestation gap survives here in full. It matters less: the score's public-facing subject is
the ward and its representative, and an unattested officer's work still lands in the ledger under
the department.

Four VTI capabilities that Naadi would otherwise have to build:

1. **DTTE (Delegated Trust-Task Execution)** — N-of-M approval bound to a digest of the exact
   task and payload, with a **dry-run showing the human the actual effects** before they consent.
   For "Assistant Commissioner countersigns a ₹40 lakh road resolution", this is close to ideal
   and is a genuinely novel primitive.
2. **BitstringStatusList revocation** — an officer transfers out; flip one bit. Solves the
   hardest lifecycle problem in the roster model.
3. **`did:webvh`** — portable self-certifying identifiers with pre-rotation, so a municipality
   changing domains does not orphan every credential it ever issued.
4. **Rego policy** — escalation ladders and SLA rules as runtime-editable policy rather than
   redeployed code.

**Custody:** Nitro-TEE mode. A municipality can host its own VTA where even root on the parent
EC2 cannot read the seed. That is a strong, checkable answer to "who holds the keys" in a
procurement conversation.

**Custody caveat to state honestly in any proposal:** VTI's "keys never leave the process" is
true of the *sign path* but not of the product — `get_key_secret` and the `DidSecretsBundle`
integration path both export private keys. Naadi should specify **sign-oracle mode only** and
treat key export as a configuration that must be disabled and audited.

## 6. Trust Tasks — adopt the shapes, own the namespace

[TECH-BLOCKS.md §3](TECH-BLOCKS.md) already says MLP uses plain `did:key` + JWS with Trust Task
*document shapes* adopted so a later swap is a transport change. That remains correct. Two
refinements from the research:

- Publish under a **vendor sub-namespace** — `https://trusttasks.org/naadi/spec/report-issue/1.0`
  — following the precedent already set by OpenVTC's join ceremony. Do **not** plan on
  core-registry submission; nothing in the registry has reached `candidate` status, and 246 of
  290 spec versions are `draft`.
- Naadi's civic vocabulary (`report-issue`, `acknowledge-issue`, `assign-issue`, `resolve-issue`,
  `verify-resolution`) would be one of the first **non-vendor, public-interest** task families in
  the registry. That is real standing to trade on — see the wedge.

## 7. Dependency posture

| Dependency | Verdict |
|---|---|
| Anon Aadhaar | **Load-bearing.** Spike #1 still required (audit + proving time on cheap Androids) |
| VTI / VTA / VTC | **Adopt on the official side, deferred to Phase 2.** Bus factor 1 — vendor risk must be stated |
| Trust Tasks | **Adopt shapes now, cheap.** Zero runtime dependency |
| Affinidi ZKP repos | **Do not adopt.** No prover, no verifier, no revocation |
| BBS+ | **Watch.** Already scaffolded in `vta-vault/src/bbs.rs` behind an audit gate; the right long-term path if unlinkable credentials are ever needed |

**Vendor risk, stated plainly:** VTI is ~1,408 commits from one author, with hard dependencies on
Affinidi packages. Naadi should keep the official side behind an interface such that VTI is
replaceable by plain `did:key` + JWS + a status list — which is exactly what the MLP already
uses. **The MLP must not be blocked on VTI.**

## 8. What this forecloses

Written down so a future contributor cannot quietly reintroduce it:

1. **No hosted citizen wallets.** Ever. Not for convenience, not for onboarding, not for
   feature-phone users. The correct answer for the unbanked-by-smartphone is kiosks with
   on-device proving, not custodial keys.
2. **No government-hosted citizen signing service.** It re-creates the executive-discretion gate
   the whole design routes around.
3. **No citizen DIDs in any public log.**
4. **No individual-attribution consequence path.** Carried from
   [horizons.md](../horizons.md) swap #2: route consequence through aggregate, low-individual-risk
   signal — never the lone whistleblower.

## 9. Open questions this raises

- **Q14.** If a municipality runs its own VTC, can it refuse to issue role VCs to officers who
  perform badly, thereby gaming the score by making bad performers invisible? *Mitigation
  candidate: PUBLIC RECORD badge from roster ingest is not municipality-controlled, so absence of
  attestation is itself visible.* Needs design.
- **Q15.** Does the municipality operating the official VTA give it a takedown lever over the
  ledger? *Intended answer: no — the log and mirrors are independent. Needs an explicit
  separation-of-operators statement in any MoU.*
- **Q16.** VTI vendor risk — what is the exit path if the single maintainer stops? Interface
  boundary needs specifying before Phase 2.
