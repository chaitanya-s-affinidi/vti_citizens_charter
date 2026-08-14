---
title: Affinidi / VTI Integration — Corrected Assessment
type: design
status: draft
created: 2026-05-01
updated: 2026-08-14
tags: [affinidi, vti, trust-tasks, zkp, integration, dependency-policy, identity]
summary: Corrects the 2026-05 aspirational mapping after reading the repos at source. Affinidi's value to Naadi is standards, vocabulary and relationship — NOT working ZKP cryptography. VTI belongs on the officials' side only; citizen identity stays Anon Aadhaar.
---

# Affinidi / VTI Integration — Corrected Assessment

> **⚠️ This document was substantially rewritten on 2026-08-14.** The original (2026-05) mapped
> Naadi onto Affinidi's marketing surface before anyone had read the code. Reading the repos at
> source overturned two of its central assumptions. The corrections are in §1. Detail lives in
> [research/verifiable-trust-infrastructure.md](research/verifiable-trust-infrastructure.md) and
> [research/affinidi-zkp-stack-assessment.md](research/affinidi-zkp-stack-assessment.md); the
> resulting design is [design/IDENTITY-ARCHITECTURE.md](design/IDENTITY-ARCHITECTURE.md).

## 1. What the original document got wrong

| Original claim (2026-05) | Corrected (2026-08-14) |
|---|---|
| "Selective Disclosure → ZKP-based anonymous civic reporting" — Affinidi supplies the ZKP | **False.** `affinidi-zkp-crypto-rs` and `affinidi-vc-zkp-dart` ship **no prover and no verifier**. The unlinkability story is a design doc plus two example Circom files. No revocation, no nullifiers. |
| "Affinidi Vault → Citizen identity wallet" | **Architecturally wrong for Naadi.** A hosted holder-key wallet is a correlation oracle that can link every presentation to a named account. Citizen keys must stay on-device. |
| "ZKP capabilities without building from scratch" | Inverted. Naadi would have to build the prover, trusted setup, revocation and issuer-anonymity-set story itself. **Anon Aadhaar already has a working prover and nullifier scheme.** |
| "Affinidi Messaging → transport, WhatsApp bot frontend" | Superseded by [TECH-BLOCKS.md §5](design/TECH-BLOCKS.md): PWA + Web Push, **no WhatsApp** as infrastructure. |
| Trust Tasks as a standard to build on | Directionally right, but: 246 of 290 spec versions are `draft`, **zero** at `candidate` or `standard`, one active editor. Adopt the *shapes*; do not depend on ratification. |
| Backend in Rust | Superseded — see `engg/README.md` (Go backend, Flutter clients). |

**What survives intact:** DIDs for officials, Trust Task document shapes as a civic vocabulary,
verifiable credentials for role attestation, and the public-good reference-implementation framing.
Those were good calls and are now load-bearing.

## 2. What Affinidi/VTI is actually worth to Naadi

Ranked honestly:

1. **Officials' identity infrastructure (high value, adopt at Stage 1–2).** VTI's VTA/VTC pair is
   genuinely strong for exactly the problem Naadi has on the government side: role credentials,
   revocation on transfer, portable identifiers, hosted key custody with a credible answer to
   "who holds the keys" (Nitro TEE). See [wedge.md](wedge.md) §3.
2. **DTTE — delegated N-of-M consent (high value, novel).** Approval bound to a digest of the
   exact task and payload, with a dry-run showing the approver the real effects before they
   consent. No equivalent in Indian e-governance stacks. Ideal for countersigning high-value
   resolutions.
3. **Trust Task vocabulary (medium value, near-zero cost).** Adopt the document shapes now so a
   later transport swap is not a redesign — which is already
   [TECH-BLOCKS.md §3](design/TECH-BLOCKS.md)'s position. Publish under a vendor sub-namespace
   (`https://trusttasks.org/naadi/spec/…`), following OpenVTC's own precedent.
4. **Standards standing and relationship (real, strategic).** Naadi's civic task family would be
   among the first **non-vendor, public-interest** entries in the registry. That is a fair trade:
   Affinidi gets a high-visibility governance reference implementation; Naadi gets credibility
   and standards alignment without a runtime dependency.
5. **ZKP cryptography (zero value today).** Do not adopt. Revisit only if the BBS+ path in
   `vta-vault/src/bbs.rs` clears its audit gate.

## 3. Capability mapping — corrected

| Capability | Naadi use | Verdict |
|---|---|---|
| VTC (issuer + verifier) | Municipality issues officer role VCs | **Adopt, officials only** |
| VTA (signing oracle) | Municipality holds officer keys | **Adopt, officials only, sign-oracle mode** |
| `did:webvh` | Portable identifiers for officials, departments, the municipality | **Adopt** |
| BitstringStatusList | Revoke a role on transfer/retirement | **Adopt** |
| Rego policy engine | Escalation ladders, SLA rules as editable policy | **Adopt** |
| DTTE consent | Countersigning high-value resolutions | **Adopt (differentiator)** |
| Trust Task shapes | `naadi:report-issue` → `naadi:verify-resolution` | **Adopt shapes, own namespace** |
| Affinidi Vault (hosted wallet) | Citizen identity | **Reject** — breaks anonymity |
| Affinidi ZKP repos | Anonymous reporting | **Reject** — no prover exists |
| Affinidi Messaging / DIDComm | Citizen↔government transport | **Defer** — PWA + Web Push per TECH-BLOCKS |

## 4. Dependency posture

Per the workspace dependency policy (own code first), and given **bus factor 1** on VTI (~1,408
of ~1,440 commits from a single author, with hard dependencies on Affinidi's own packages):

- The MLP **must not be blocked on VTI.** It already isn't — TECH-BLOCKS specifies plain
  `did:key` + JWS for the MLP.
- Keep the officials' identity layer behind an interface whose fallback is `did:key` + JWS + a
  status list. VTI must be swappable.
- Adopt the *document shapes* eagerly (free, no runtime coupling) and the *services* only when
  Stage 1 has a real municipal customer to justify the operational burden.

## 5. The conversation to have with Affinidi

Framed accurately rather than as a technology dependency:

- Naadi is a **public-good reference implementation** of verifiable trust applied to governance —
  the India market showcase and government relationship that VTI's ecosystem currently lacks.
- Naadi contributes the first public-interest Trust Task family to the registry.
- Naadi does **not** need, and should not claim to use, Affinidi's ZKP stack. Say this plainly;
  a partner discovering later that Naadi mischaracterised their crypto maturity is worse than an
  honest scoping conversation now.
- Open question worth asking directly: **is there a national/sovereign hosting model?** There is
  none in the repos — zero hits for "sovereign" or "national" as a hosting concept. If one exists
  it is in the First Person Network white paper, not the code.
