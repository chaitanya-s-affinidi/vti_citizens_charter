---
title: Naadi MLP — Minimum Lovable Product
type: design
status: draft
created: 2026-08-02
tags: [product, mlp, scope, pilot]
summary: The cut line in both directions, the build sequence, and the single metric that decides the pilot. The lovable moment is the receipt.
---

# The MLP

> ⚠️ **Build order deliberately reversed for the first pass (2026-08-02).** This doc sequences the two identity/legal spikes first, which is correct for a funded team that must not build on a broken assumption. For the current solo first pass it is the wrong shape — stalling on Anon Aadhaar circuits in week one kills momentum before anything visible exists.
>
> **Phase 1 is the screens, in Flutter, with all data faked** — see [`engg/README.md`](../../../engg/README.md). **Phase 2** is everything below: identity, the ledger, the backend. The spikes are not cancelled, just deferred until there is something to attach them to.

> **Lovable moment:** *"Your report was seen by 847 people. The ward officer responded in 3 days."*
> Everything in the MLP exists to make that sentence true, verifiable, and repeatable. Everything else is cut.

## Ships

**Citizen (PWA):** browse ward (open read) · one-time ZK verification (Anon Aadhaar) · report with photo + voice note + location · live receipt with permalink · confirm others' reports · verify/dispute resolutions · push notifications · share card.

**Servant:** queue · acknowledge/assign/resolve with photo proof · profile self-claim (Aadhaar offline eKYC) · own performance panel (same numbers as public).

**Public:** ward page + score · servant profiles with three-state badge · issue permalinks · **ledger verification page** · public score methodology.

**Substrate:** Merkle log + ≥2 independent mirrors + published STHs, from day one. The ratchet is not deferrable — retrofitting tamper-evidence onto a mutable pilot dataset would prove nothing.

## Deliberately excluded

WhatsApp/Telegram (Meta policy risk; share card rides users' own WhatsApp instead) · native apps · contractor/procurement data · every H1 field · multi-city · DIDComm/Affinidi transport (shapes adopted, transport later) · citizen accounts · comments · citizen gamification · offline queue (v2) · voice-NLP structuring (v2; voice *notes* ship) · government VC issuance (wired, unlit) · open-data bulk export (v2 — permalinks + inclusion proofs serve amplifiers in the pilot).

## Build sequence (~8 weeks to pilot-ready)

| Wk | Deliverable | Gate |
|---|---|---|
| 1–2 | **Spike #1: Anon Aadhaar reality check** — proving time on 3 cheap Androids, circuit/setup review, key-rotation handling. **Spike #2 (parallel): counsel** on offline-verification legality + roster-ingest lawful basis | Both green or the identity design re-opens (fallback: tiered identity, the option deliberately not taken — [FLOWS.md](FLOWS.md) §5) |
| 3–4 | Log + mirrors + STH publication + verification page; H0-only schema and API | Inclusion proof checkable by an outsider |
| 5–6 | Citizen PWA end-to-end (onboard → report → receipt → confirm) | ≤2 min first run, ≤15 s repeat report, on spike hardware |
| 7 | Servant surface + self-claim; score computation + methodology page | Score reproducible from public log by an external script |
| 8 | Public surfaces, share card, push; pilot-ward data load (roster, boundaries) | Walkthrough with pilot Commissioner's office |

## The metric

Per [mvp-experiment.md](../mvp-experiment.md): one ward, one city, ~6 months into a municipal election. Primary: **does the incumbent's vote share correlate with the accountability score?** Secondary: reports/week · % acknowledged <72h · % resolutions citizen-verified · distinct verified residents (nullifier count) · amplifier citations (press/party use of permalinks).

Kill/pivot honesty, unchanged from the vault: if the score moves nothing, caste/freebies/clientelism are the binding constraint and the *consequence* thesis fails ([horizons.md](../horizons.md) §2 constraint (c)) — that outcome must be publishable too.

## Standing risks (owned, not hidden)

1. **Proving-time assumption** until spike #1 reports.
2. **Legal posture of ZK-over-UIDAI-signature** until counsel reports.
3. **Exclusion skew** of full-ZKP ([FLOWS.md](FLOWS.md) §5) — disclosed in methodology; kiosk path is v2.
4. **Roster quality** — public-record profiles are only as good as the municipal roster; correction flow is load-bearing.
5. **Person-attribution (P8/Finding E) is *not* in the MLP** — the capture assessment at [open-questions.md](../open-questions.md) #13 comes first. The MLP record is ward- and servant-attributed only.
