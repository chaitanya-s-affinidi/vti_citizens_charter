---
title: Naadi Feature Set
type: design
status: draft
created: 2026-08-02
tags: [product, feature-set, mlp, h0]
summary: Master capability list. Every feature tagged MLP / v2 / H1-parked, traced to a domain entity and a horizon. The other design docs elaborate; this is the index.
---

# Feature Set

> Master list. Tags: **MLP** ships in the minimum lovable product · **v2** designed, deferred · **H1-parked** architecture only, never surfaced until [horizons.md](../horizons.md) §4 un-park gates are met.
>
> Decisions this reflects (locked 2026-08-02): **PWA-only, no WhatsApp in the MLP** (Meta's Business Platform policy bans political-adjacent use; a platform scoring politicians cannot depend on Meta's classifier) · **full ZKP identity for all writes** (overrides [mvp-experiment.md](../mvp-experiment.md)'s phone-number call) · **three-state servant badge** · read is open, write requires proof.

## Design invariants

1. **Read is open.** Browsing wards, issues, scores and servant profiles requires zero identity, zero install prompt, zero cookie wall. The mirror is public or it is nothing.
2. **Write requires proof.** Every write — report, confirm, rate — carries a ZK resident proof. No phone numbers, no accounts, no PII. One-person-one-voice comes from the nullifier, not from identity.
3. **Every write lands in the ledger.** Tamper-evident, inclusion-provable, mirrored. The ratchet is not a feature tier; it is the substrate.
4. **The receipt is the product.** "Seen by 847 people. Officer responded in 3 days." Every feature either feeds that moment or is cut from the MLP.

## Citizen surface (mobile-first PWA)

| # | Feature | Tag | Entity | Notes |
|---|---------|-----|--------|-------|
| C1 | Browse ward: issues, map, score | MLP | Ward, Issue, PerformanceScore | Open read. The landing surface. |
| C2 | First-run ZK verification (Aadhaar secure QR → in-browser proof) | MLP | Credential | [FLOWS.md](FLOWS.md) §1. One-time; cached as device credential. |
| C3 | Report an issue: photo + voice note + auto-location + category | MLP | Report → Issue | ≤60s after onboarding. Proof attaches silently. |
| C4 | Receipt: permalink + view count + response clock | MLP | Issue | The lovable moment. Live-updating. |
| C5 | My reports tracker (device-local, no account) | MLP | Report | Keyed by device credential; nothing server-side links reports to a person. |
| C6 | Confirm someone else's report ("this affects me too") | MLP | Report | Nullifier-deduped: 53 *distinct residents*, uncounterfeitable. |
| C7 | Verify / dispute a claimed resolution, with photo | MLP | Resolution | Closes the loop; feeds the score. Disputes reopen. |
| C8 | Voice-first reporting in local language (speech → structured issue) | v2 | Report | MLP ships voice *notes* (stored, human-audible); NLP structuring is v2. |
| C9 | Push notifications on status change | MLP | Issue | Web Push. This replaces WhatsApp's notification role. |
| C10 | Offline compose-and-queue | v2 | Report | PWA queues; syncs when connected. Design for it, ship after pilot. |
| C11 | Share card (issue/score as image for WhatsApp/social) | MLP | Issue, PerformanceScore | WhatsApp as *distribution*, not infrastructure. Cheap, high-leverage. |

## Public servant surface (desktop-first, responsive)

| # | Feature | Tag | Entity | Notes |
|---|---------|-----|--------|-------|
| O1 | Issue queue for my ward/role, sorted by age × confirmations | MLP | Issue | No login wall to *view*; acting requires claimed profile. |
| O2 | Acknowledge / assign / mark-resolved with mandatory photo proof | MLP | Resolution | Every action signed by the servant's key, appended to ledger. |
| O3 | Claim my profile (Aadhaar offline eKYC self-claim) | MLP | PublicServant, Credential | Badge: public-record → self-claimed. [FLOWS.md](FLOWS.md) §3. |
| O4 | My performance panel (same numbers the public sees) | MLP | PerformanceScore | Identical computation — no private flattering view. |
| O5 | Government-attested role credential (VC issued by municipality) | v2 | Credential | Wired now, lit when a partner signs. Third badge state. |
| O6 | Department analytics (issue heatmaps, contractor turnaround) | v2 | — | The Commissioner dashboard; part of the partner pitch, not the MLP. |

## Public record surface (anyone, no identity)

| # | Feature | Tag | Entity | Notes |
|---|---------|-----|--------|-------|
| P1 | Ward page: score, open/resolved issues, trend | MLP | Ward, PerformanceScore | The unit of accountability, per [UBIQUITOUS_LANGUAGE.md](../../../UBIQUITOUS_LANGUAGE.md). |
| P2 | Public-servant profile: role, tenure, resolution stats, three-state badge | MLP | PublicServant | Compiled from public record on day one; badge states provenance honestly. |
| P3 | Issue permalink: full history, every status transition timestamped | MLP | Issue | What journalists and opposition researchers link to. |
| P4 | Ledger verification: paste receipt → inclusion proof against signed tree head | MLP | LedgerEntry | The only screen that *demonstrates* the ratchet. Undersell nothing here. |
| P5 | Score methodology page (formula, inputs, edge cases, public) | MLP | PerformanceScore | A score nobody can audit is an accusation; one anybody can audit is a mirror. |
| P6 | Open data export (bulk JSON/CSV of the public ledger) | v2 | LedgerEntry | Amplifier fuel (parties, journalists, RTI activists per [strategy.md](../strategy.md)). |
| P7 | Cross-ward aggregation ("this pothole pattern spans 14 wards") | v2 | Issue | Finding B of [electoral-system-constraint.md](../research/electoral-system-constraint.md) §3.2. |
| P8 | Citizen civic record (opt-in, person-attributed, portable) | v2 | Credential | Finding E: the credential earnable without office. **Opt-in only; capture risk assessed at [open-questions.md](../open-questions.md) #13 before build.** |

## H1 — architecture only, never surfaced

| # | Field/capability | Entity | Gate |
|---|------------------|--------|------|
| H1-1 | `Issue.audit_record` (procurement linkage) | Issue | horizons §4 gates |
| H1-2 | `PublicServant.background` | PublicServant | horizons §4 gates |
| H1-3 | `Contractor.beneficial_owners` | Contractor (v2 entity) | horizons §4 gates |

Schema slots exist so a later migration is additive, not structural. Nothing populates them in H0. They must never appear in any H0 API response — enforced by schema, not discipline ([TECH-BLOCKS.md](TECH-BLOCKS.md) §6).

## Explicitly out (MLP)

WhatsApp/Telegram bots · native iOS/Android apps · contractor & procurement data · H1 fields · multi-city · DIDComm messaging · citizen accounts/logins of any kind · comments or discussion threads (a mirror, not a forum — and moderation is a capture surface) · gamification points/leaderboards for citizens (invites farming; see P8 risk).

---

*Elaborated by: [FLOWS.md](FLOWS.md) · [DOMAIN-MODEL.md](DOMAIN-MODEL.md) · [TECH-BLOCKS.md](TECH-BLOCKS.md) · [MLP.md](MLP.md). Mockups: [../../mockups/index.html](../../mockups/index.html).*
