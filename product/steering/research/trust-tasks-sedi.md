# Trust Tasks & SEDI (Utah) — Relevance to Naadi

> **Note**: This document was copied from `docs/research/chai/raw/external-research/2026-05-27-trust-tasks-and-sedi.md` for self-contained portability of the Naadi documentation.

| Field | Value |
|-------|-------|
| Date | 2026-05-27 |
| Researcher | Chai (AI-assisted) |
| Depth | Standard |
| Status | Raw |
| Sources | trusttasks.org, sedi.utah.gov, trustoverip.org |

---

## Executive Summary

Two emerging frameworks in the verifiable trust space are directly relevant to Affinidi's positioning:

1. **Trust Tasks** — A specification framework from the Trust Over IP Foundation (DTGWG) that defines self-contained, transport-agnostic, JSON-based descriptions of verifiable work between parties. Editor: Glenn Gore.
2. **SEDI (State-Endorsed Digital Identity)** — Utah's constitutional, rights-first framework for digital identity that establishes a secure, privacy-preserving trust layer while protecting individual liberty and limiting centralized control.

Both sit squarely within Affinidi's Verifiable Trust Infrastructure (VTI) domain and represent the ecosystem Affinidi is already building into.

---

## 1. Trust Tasks

### What it is

Trust Tasks is a specification framework for **the verifiable work that happens between two or more parties**. Part of the verifiable-trust stack alongside DTG Credentials, Verifiable Trust Infrastructure (VTI), and OpenVTC.

- **Registry**: https://trusttasks.org/
- **GitHub**: https://github.com/trustoverip/dtgwg-trust-tasks-tf
- **Editor**: Glenn Gore
- **Foundation**: Trust Over IP (DTGWG Task Force)
- **License**: Apache 2.0
- **Document version**: 0.1 (2026-05-18)

### Three Core Properties

1. **Self-contained** — the document carries everything needed to act on it: parties, criteria, schema, identifiers. No hidden context.
2. **Transport-agnostic** — no assumption about protocol. DIDComm, HTTPS, message queue, paper — the task is the task.
3. **JSON-based** — single JSON object validated against a published JSON Schema.

### Design Goals

1. A common task vocabulary across any transport
2. Security, privacy, and identity that scale to the transport
3. Payload freedom, declared at the boundaries
4. A standard family of response types

### Document Structure

A Trust Task document carries:
- `id` — globally unique identifier (UUIDv4 recommended)
- `type` — Type URI identifying the Trust Task spec version
- `issuer` — Verifiable Identifier (VID) of the producing party
- `recipient` — VID of the consuming party
- `issuedAt` / `expiresAt` — temporal bounds
- `payload` — task-specific body (defined per Trust Task specification)
- `proof` — optional W3C Data Integrity Proof
- `threadId` — correlates request/response exchanges

### Registry Categories (as of 2026-05-27)

| Category | Spec Count |
|----------|-----------|
| Access Control | 6 |
| Authentication | 15 |
| Credentials | 9 |
| DID Management | 24 |
| Data Exchange | 1 |
| Framework | 2 |
| Governance | 4 |
| Identity | 5 |
| AI Agents | 0 |
| Payments | 0 |
| Reputation | 0 |

**Total**: 66 specifications (all draft status)

### Key Technical Details

- **Versioning**: MAJOR.MINOR (no patch). Breaking changes = MAJOR bump.
- **Maturity**: draft → candidate → standard → retired
- **Namespace**: `https://trusttasks.org/spec/<slug>/<MAJOR.MINOR>`
- **Content negotiation**: text/html, application/schema+json, application/ld+json
- **Transport bindings**: DIDComm, TSP (IETF), HTTPS with mTLS, AMQP, paper
- **Error handling**: Standardized `trust-task-error` type with 12 standard codes
- **Discovery**: `trust-task-discovery` spec for capability negotiation
- **Extension**: `ext` member with reverse-DNS namespacing (e.g., `vnd.affinidi.webvh`)

### Affinidi Connection

- The specification explicitly references `vnd.affinidi.webvh` as an example extension namespace
- VTI (Verifiable Trust Infrastructure) is cited as a sibling project in the same stack
- Glenn Gore (editor) conducted an AMA on 18th May (see `docs/learning/vti/`)
- The ecosystem page positions Trust Tasks alongside DTG Credentials and OpenVTC — all Affinidi-adjacent

### Relevance to Naadi

| Opportunity | Description |
|-------------|-------------|
| **Civic workflow specs** | Define Trust Task specs for civic interactions: report-issue, acknowledge-issue, resolve-issue |
| **Verifiable audit trail** | Every civic interaction becomes a signed Trust Task document |
| **Standard vocabulary** | Common language for citizen ↔ government interactions across India |
| **Interoperability** | Different cities/states can implement compatible civic platforms |

---

## 2. SEDI (State-Endorsed Digital Identity)

### What it is

Utah's constitutional, rights-first framework for digital identity. A **state-government-endorsed** approach to digital identity that puts individual rights first — secure, privacy-preserving, interoperable, and designed to build the trust layer for the next generation.

- **Website**: https://sedi.utah.gov/
- **Contact**: sedi@utah.gov
- **Office**: Government Operations Office of Data Privacy, Taylorsville, Utah
- **Event**: SEDI Summit (open for registration)

### Core Principles

1. **Empower Individuals** to control their own identity
2. **Enable Secure Verification** without centralized surveillance
3. **Establishes a Duty of Loyalty** (to the citizen, not the system)
4. **Supports Parents and Guardians** in protecting minors
5. **Designed for Security and Resilience**
6. **Built on Open Standards and Open Protocols**

### Tagline

> "Individual control. State-endorsed. Zero tracking."

### Who it serves

- **Individuals** — deserve control over their digital identity
- **Governments** — need secure and privacy-respecting verification tools
- **Financial institutions & private sector** — need trusted, interoperable identity standards
- **States** — can collaborate through shared governance and open standards

### Materials Published

1. Utah State-Endorsed Digital Identity Example Statutory Language
2. Utah Digital Identity Duty of Loyalty
3. Utah Digital Identity Bill of Rights

### Relevance to Naadi

| Opportunity | Description |
|-------------|-------------|
| **Government reference** | SEDI proves governments ARE willing to adopt decentralized identity — India could follow |
| **Statutory model** | Utah's legislative language can inform India's approach |
| **Duty of Loyalty** | Novel legal concept — identity provider owes loyalty to user, not state. Applicable to civic platforms. |
| **Consortium model** | "Join the SEDI consortium" — could propose an India civic-tech equivalent |
| **Privacy-first** | "Without centralized surveillance" aligns with Naadi's ZKP-based anonymous reporting |

---

## 3. How They Connect

```
┌─────────────────────────────────────────────────────────────┐
│                   TRUST OVER IP STACK                        │
├─────────────────────────────────────────────────────────────┤
│  Trust Tasks        — The verifiable work specification      │
│  DTG Credentials    — The credential format                  │
│  VTI                — The trust infrastructure layer          │
│  OpenVTC            — The open verifiable trust community     │
├─────────────────────────────────────────────────────────────┤
│                   SEDI (Utah)                                │
│  Legislative framework that USES the above stack             │
│  Proves government adoption is viable                        │
├─────────────────────────────────────────────────────────────┤
│                   NAADI (India)                              │
│  Civic accountability platform using same stack              │
│  Trust Tasks for citizen ↔ government workflows              │
│  ZKP for anonymous reporting (SEDI-aligned privacy)          │
│  Affinidi VTI as infrastructure layer                        │
└─────────────────────────────────────────────────────────────┘
```

---

## 4. Source Assessment

| Source | Tier | Confidence |
|--------|------|------------|
| trusttasks.org (official spec site) | Tier 1 — standards body | High |
| sedi.utah.gov (official state site) | Tier 1 — government | High |
| Trust Over IP Foundation | Tier 1 — standards body | High |

---

## 5. Open Questions

1. What is Affinidi's formal relationship with the Trust Tasks Task Force? (Glenn Gore is editor — internal?)
2. Has Affinidi committed to implementing Trust Tasks as a protocol layer?
3. Is there a timeline for Trust Tasks to move from draft to candidate?
4. Has anyone approached Indian government (MeitY, UIDAI) with a SEDI-like proposal?
5. Could Affinidi's existing credential exchange be retrofitted to emit Trust Task documents?

---

## 6. Suggested Next Steps for Naadi

- **Define** Naadi-specific Trust Task specs (report-issue, acknowledge-issue, resolve-issue, verify-resolution)
- **Research** India's Digital Personal Data Protection Act 2023 for SEDI-style legislative openings
- **Explore** SEDI consortium model for potential India civic-tech consortium
- **Prototype** Trust Task integration in MVP (even if simplified)
