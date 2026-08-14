# Product Design Roadmap (PARKED)

> ⏸️ **PARKED 2026-07-21 — pick up when in the mood.** Approved-in-principle, deliberately not started. **Resume point: Phase 0** (reality-check grilling of citizen/official flows with India constraints). To resume, open this doc and say "let's work on the Naadi design, start at Phase 0."
>
> This is the roadmap for taking Naadi from *strategy* ([horizons.md](horizons.md), [UBIQUITOUS_LANGUAGE.md](../../UBIQUITOUS_LANGUAGE.md)) into *product specification* — user stories, flows, domain model, reference architecture, low-fidelity wireframes. It is a design roadmap, **not** an implementation plan: no code, no schemas, no pilot commitment.

---

## Why this exists

The next natural step after the strategy/vocabulary layer is product spec. But a readiness grilling (2026-07-21) established Naadi is **not ready to draw wireframes** — the MVP flows are still abstract — but **is ready to research those flows**, which is the prerequisite. This roadmap sequences that work so wireframes end up grounded, not guessed.

## Readiness answers (locked 2026-07-21)

| Question | Answer | Implication |
|---|---|---|
| MVP flows: detailed or abstract? | **Abstract** ("platform makes governance visible") | Must walk through citizen/official day-1 micro-interactions before any UI. |
| Scope: H0 only or H0+H1-secret? | **H0 ships + H1-secret architecture** | Layered data model: citizen-facing H0 + hidden H1 fields (procurement flags, asset anomalies). More design work now, optionality later. |
| Pilot context: real or thought experiment? | **Thought experiment** (no MC/city yet) | Design for an idealized responsive Municipal Commissioner; explicitly list assumptions so a real pilot can later contradict them. |
| Primary user: citizen / official / politician / all? | **All three equally** | Hardest constraint — every decision trades off citizen ease vs. official usability vs. political non-weaponizability. |
| Knowledge graph: concept / technical / both? | **Both, layered** | Concept model first (Ward, Issue, Resolution, Score), then map each to a technical building block (DID, Verifiable Credential, immutable log, notification mesh). |

**Verdict:** Not ready to *ship* wireframes; ready to *research* flows. Phased approach with a reality-check layer up front.

---

## The phases

### Phase 0 — Reality-check grilling *(do first, synchronous, ~2-3h)* → `FLOWS.md`
Walk the actual citizen/official flows with India's constraints baked in; find where the idealized design breaks. Drill:
1. **Citizen:** A Ward-12 resident sees a pothole. How does she reach *the right official*? Does she know their name/number? Call, WhatsApp, or walk in? How long? Is she afraid of retaliation?
2. **Official:** The Sanitation Supervisor gets the report. What does he actually *do*? Has he a phone? Photo? Real-time status update? How does he know which contractor to send? How does he prove it's fixed?
3. **Feedback gap:** Does the citizen ever *see* it was acted on, or does it vanish into bureaucracy?
4. **H0 vs H1-secret:** What does the public H0 UI show? What *additional* data does H1 silently collect (e.g., "single-bidder tender in this supervisor's district, 50% above peer wards")?

Output is a *realistic, constraint-aware* flow, not an idealized one.

### Phase 1 — India-specific context *(after grilling, ~1-2 wk mostly thinking)* → `INDIA_CONTEXT.md`
- **Notification infra:** WhatsApp / SMS / email / none? Smartphone vs feature-phone penetration among municipal staff.
- **Official capacity:** Laptops? Smartphones? Connectivity? IT training at ward level.
- **Political incentives:** What does a Municipal Commissioner actually *want* from such a platform (look responsive / hide corruption / weapon vs rivals / mix)?
- **Clientelism:** How much ward allocation is who-you-know vs who-performed? Where can a merit signal bite?
- **Data quality:** Is ward/representative data reliable — is there a source of truth?
- **H1 risk:** If procurement-red-flag detection is baked in as hidden fields, when does a politician discover it and demand removal (post-scandal / IT audit / never-if-careful)?

### Phase 2 — Domain model + entity graph *(~3-4h)* → `DOMAIN_MODEL.md`
Concept model with cardinality. Core entities: **Ward** (has 1 Representative, many Issues, 1 Performance Score); **Issue** (belongs to 1 Ward, reported by 1 Citizen via ZKP, assigned to 1 Contractor, 1+ Status updates, 1 H1-hidden audit record); **Representative** (1 Ward, 1 citizen-facing dashboard, 1 H1-hidden background record); **Performance Score** (monthly per Ward; inputs: %resolved, time-to-resolve, satisfaction, contractor quality).

**H0 vs H1 split** — H0 shipped: Ward, Representative, Issue, Status, Performance Score, citizen dashboard. H1 hidden (architecture only): `Issue.audit_record`, `Representative.background`, `Contractor.beneficial_owners`.

### Phase 3 — Technical architecture mapping *(~2-3h)* → `TECHNICAL_BLOCKS.md`
Map each concept to a building block:

| Concept | Technical block | Why | Constraint |
|---|---|---|---|
| **Issue** | DID-signed record in append-only ledger (ProZorro-style) | Immutable, verifiable; the **ratchet** survives a government takeover | Queryable by time, location, status |
| **Citizen identity** | ZKP Verifiable Credential (ward residency, DID) | Proves residency without revealing name/address | Location often inferrable — partial protection |
| **Notification** | WhatsApp Bot (primary) + SMS (fallback) | Officials have phones not laptops; WhatsApp ubiquitous | Officials can ignore — need SMS escalation |
| **Official action** | Signed update appended to Issue record | Proof of acknowledge + resolve | Offline-first (patchy connectivity) |
| **Performance Score** | Computed read-only view of the ledger | 30-day aggregate; platform-computed, not official-entered | Tamper-evident; identical across all UIs |
| **H1-hidden fields** | Separate, access-restricted store (trusted-auditor federation, not public) | Grand-corruption signals are sensitive | Must never leak into the H0 schema |

### Phase 4 — User stories + refined flows *(~4-6h)* → `USER_STORIES.md` + `FLOWS.md` (refined)
~20-30 stories across citizen / official / H1-architect views, each traceable to a domain concept + a technical block. Samples:
- **US-1 (citizen):** report a pothole via WhatsApp voice note — no office visit, no unfamiliar app.
- **US-3 (citizen):** see real-time status (assigned → in-progress → resolved).
- **US-4 (official):** get a WhatsApp notification on a new ward issue; respond within 24h.
- **US-6 (commissioner):** see ward performance score to spot bottlenecks or boast to voters.
- **US-H1-1 (hidden):** system silently records that Issue X's contractor is beneficial-owner-linked to the Representative's relative → future procurement-anomaly flag.

Flows must show **escalation paths** (e.g., official ignores the SMS reminder → what happens?).

### Phase 5 — Low-fidelity wireframes *(~6-8h)* → `WIREFRAMES.md`
ASCII/text mockups: citizen report form, official dashboard, commissioner score card. **Not** high-fidelity — no brand, typography, or responsive design (that's a later Phase 6, once a real pilot exists).

---

## Deliverables (in sequence)

| Phase | File | Purpose |
|---|---|---|
| 0 | `steering/FLOWS.md` | Constraint-aware citizen + official flows |
| 1 | `steering/INDIA_CONTEXT.md` | Notification infra, official capacity, incentives, risk map |
| 2 | `steering/DOMAIN_MODEL.md` | Entity graph, cardinality, H0 vs H1 split |
| 3 | `steering/TECHNICAL_BLOCKS.md` | Concept→building-block mapping |
| 4a | `steering/USER_STORIES.md` | ~20-30 user stories |
| 4b | `steering/FLOWS.md` (refined) | Formal swim-lane flows + escalation |
| 5 | `steering/WIREFRAMES.md` | ASCII mockups |
| — | `tenants/naadi/.okf.yaml` | Index new docs as `type: design`, `status: draft` |

## Out of scope (for now)
- **Real pilot context** — assumes an idealized responsive MC; revisit every phase when a real pilot is identified.
- **High-fidelity UI** — wireframes stay low-fi.
- **Implementation** — no code, schemas, or API specs until these design docs are reviewed and locked.
- **Acceptance criteria / tests** — added per-story in Phase 4; implementation verification comes later.

---

*Status: parked · Created 2026-07-21 · Resume at Phase 0. Related: [horizons.md](horizons.md) (which horizon each feature serves), [UBIQUITOUS_LANGUAGE.md](../../UBIQUITOUS_LANGUAGE.md) (canonical terms), [open-questions.md](open-questions.md) (unresolved forks feeding Phase 1).*
