---
title: Naadi Technical Building Blocks
type: design
status: draft
created: 2026-08-02
tags: [product, architecture, zkp, anon-aadhaar, merkle, verifiable-credentials, dpdpa]
summary: Concept → building block mapping with honest constraints. Anon Aadhaar for citizen identity, CT-style Merkle log as the ratchet, DID/VC for servant profiles, DPDPA posture by construction.
---

# Technical Building Blocks

> Every concept in [DOMAIN-MODEL.md](DOMAIN-MODEL.md) maps to a block here. Constraints and open risks are stated inline — this doc's job is to be *checkable*, not persuasive.

## 1. Citizen identity — Anon Aadhaar (ZK proof over the Aadhaar secure QR)

**What it is.** [Anon Aadhaar](https://github.com/anon-aadhaar/anon-aadhaar) (Privacy & Scaling Explorations / Ethereum Foundation) is a zero-knowledge protocol over the **UIDAI-signed secure QR** present on every Aadhaar card, e-Aadhaar PDF and mAadhaar. The RSA signature is verified *inside a ZK-SNARK circuit*, producing a proof that says "a genuine, UIDAI-signed Aadhaar was presented" while revealing only selected fields (we take: pincode prefix, an over-18 flag) and a **nullifier** — a scoped hash acting as an anonymous, unlinkable one-per-person identifier.

**Why this and not official authentication.** The Aadhaar (Amendment) 2019 + the Good Governance (Amendment) Rules 2025 do open authentication to private entities — but only via a Ministry-approved application: a revocable, executive-discretion gate. That is exactly the dependency [horizons.md](../horizons.md) §2 exists to route around (and the CBDC lesson of [candidate-selection-economics.md](../research/candidate-selection-economics.md) §4.5 generalised). Anon Aadhaar verifies a signature already in the citizen's hands, client-side, asking no one's permission. Offline verification of Aadhaar is the statutory category created for exactly this artifact.

**Mechanics for Naadi:**
- Proving runs **client-side in a Web Worker** (WASM). Nothing from the QR ever leaves the device; the server receives `{proof, nullifier, revealed: {pincodePrefix, adult}}`.
- **Nullifier scope** = `city + epoch` (e.g. quarterly). One person → one stable pseudonym per scope → confirmations dedupe, satisfaction inputs are Sybil-resistant, and cross-epoch linkage is impossible by construction. Scope rotation is the privacy/abuse-tradeoff dial.
- **Ward residency is probabilistic.** Pincode ↔ ward boundaries do not align. The proof pins the citizen to city + pincode zone; ward attachment comes from the *issue's* GPS, not the reporter's residence. State this in the score methodology: "verified resident of the city, reporting in this ward."

**Risks, stated plainly:**
| Risk | Posture |
|---|---|
| UIDAI rotates its signing key / changes QR format | Circuit must track UIDAI's published keys; a rotation is an outage-and-update event, not a data loss. Monitor; keep the proving stack updatable OTA. |
| Anon Aadhaar production readiness (audits, circuit bugs) | **Engineering spike #1 in [MLP.md](MLP.md):** independent review of circuit + trusted setup before any pilot. Do not assume; verify. |
| Legal: does ZK-verifying the UIDAI signature fall within permitted "offline verification" (§2(pa), Aadhaar Act as amended)? | **Unresolved. Needs counsel before pilot.** Arguments run both ways; nobody has litigated it. Flagged, not asserted. |
| Proving time on cheap Androids | Benchmark on the pilot ward's device mix (spike #1). The flow already masks proving behind composition ([FLOWS.md](FLOWS.md) §1), but "masked" needs a real number to mask. |

## 2. Record integrity — append-only Merkle log (the ratchet)

Certificate-transparency architecture, **not a blockchain** (per [architecture.md](../architecture.md): decentralised ≠ blockchain-first):

- Every LedgerEntry is appended to a Merkle tree; the operator periodically publishes a **Signed Tree Head (STH)**.
- **Witnesses/mirrors** — independent parties (university lab, press org, international transparency NGO) — co-sign and archive STHs and replicate the log. Tampering or history-rewriting is detectable by any single honest mirror; *this is what makes co-optation visible*, the hinge named in [horizons.md](../horizons.md) §6.
- Any receipt resolves to an **inclusion proof** checkable in-browser against a published STH (mockup P4). Consistency proofs between STHs prove no retro-editing.
- Media (photos, voice notes) are stored as content-addressed blobs, replicated across mirrors; the log holds hashes.
- **MLP shape:** single operator + ≥2 external mirrors, verification page live from day one. Full federation is v2; *witnessed tamper-evidence* is the non-negotiable MLP floor.

## 3. Public-servant identity — DID + Verifiable Credentials, three-state badge

| Badge | Backed by | Meaning shown to the public |
|---|---|---|
| PUBLIC RECORD | Municipal roster ingest, provenance-stamped | "Compiled from public record; not confirmed by this person" |
| SELF-CLAIMED | Aadhaar **offline eKYC** name-match + device-bound signing key (DID) | "This person controls this profile; actions are signed" |
| GOVT-ATTESTED | VC issued by the municipality (v2; schema + verification wired now) | "The government attests this person holds this role" |

Affinidi VTI ([affinidi-integration.md](../affinidi-integration.md)) remains the candidate implementation for the VC layer (issuance, revocation, Trust Task vocabulary: `naadi:report-issue` → `naadi:verify-resolution`). MLP uses plain did:key + JWS signatures; the Trust Task document shapes are adopted so a later Affinidi (or any SSI) swap is a transport change, not a redesign.

> **Updated 2026-08-14 after reading the repos at source.** VTI is adopted on the **officials' side only** — VTC-issued role credentials, `did:webvh`, BitstringStatusList revocation, DTTE N-of-M consent. Affinidi's *Vault* (hosted holder keys) and its *ZKP repos* are **rejected**: hosted holder keys make the custodian a correlation oracle, and the ZKP repos ship no prover or verifier at all. Citizen identity stays Anon Aadhaar per §1. Full reasoning: [IDENTITY-ARCHITECTURE.md](IDENTITY-ARCHITECTURE.md); evidence: [research/verifiable-trust-infrastructure.md](../research/verifiable-trust-infrastructure.md), [research/affinidi-zkp-stack-assessment.md](../research/affinidi-zkp-stack-assessment.md).

## 4. Score computation

Pure function over the ledger (inputs in [DOMAIN-MODEL.md](DOMAIN-MODEL.md)); recomputed, never stored-authoritative; formula public (P5). Anyone can recompute a ward's score from the open log and get the same number — that property, not any audit, is the anti-tamper argument.

## 5. Notifications without WhatsApp

Web Push (PWA) as primary; the share card (C11) deliberately rides *citizens'* WhatsApp — distribution through users' own channels rather than platform dependency on Meta. SMS fallback for officials is a pilot-time decision (cost per ward is small; add if the pilot Commissioner's staff need it).

## 6. DPDPA / privacy posture — by construction

- **No citizen PII server-side, ever.** No accounts, no phone numbers, no names. The server's citizen-related state is: spent nullifiers + proofs. DPDPA exposure approaches nil because the data never exists.
- Aadhaar number, QR contents, photo-of-card: **never leave the device.** The literal truth of the onboarding promise in [FLOWS.md](FLOWS.md) §1.
- Servant data is public-record + voluntary claims — lawful-basis analysis still needed for the roster ingest (counsel item #2, with the §1 legal question).
- Standing caveat, carried from [UBIQUITOUS_LANGUAGE.md](../../../UBIQUITOUS_LANGUAGE.md): **ZKP identity is partial protection.** Location and content can identify a reporter regardless of cryptography; IT Rules 2021 traceability pressure targets exactly this property. Never oversell.

## 7. H1 isolation

Public API generated from an **H0-only schema**; H1 fields (`audit_record`, `background`, `Contractor.*`) exist in a separate schema module compiled only into a restricted store that does not exist yet. Leakage requires a build-system change, not a forgotten filter. Un-park gates: [horizons.md](../horizons.md) §4.

## 8. Stack (indicative, MLP)

| Layer | Choice | Note |
|---|---|---|
| Client | PWA — TypeScript, installable, Web Push, camera/mic APIs | One codebase for citizen + servant + public surfaces |
| Proving | Anon Aadhaar WASM in Web Worker | Spike #1 validates |
| API | Thin append/read gateway over the log | Verifies proofs/signatures, enforces H0 schema |
| Log | Merkle log (Trillian-class or equivalent) + ≥2 mirrors | STHs published + witnessed |
| Media | Content-addressed blob store, mirror-replicated | Hashes in log |
| Maps | Self-hosted tiles (no third-party map API leaking view patterns) | Privacy posture extends to reads |
