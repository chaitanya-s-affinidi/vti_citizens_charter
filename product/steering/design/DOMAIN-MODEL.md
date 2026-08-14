---
title: Naadi Domain Model
type: design
status: draft
created: 2026-08-02
tags: [product, domain-model, entities, h0-h1-split]
summary: Entities, cardinality, and the H0-shipped vs H1-hidden schema split. Terms match UBIQUITOUS_LANGUAGE.md; Ward is the unit of accountability.
---

# Domain Model

> Terms per [UBIQUITOUS_LANGUAGE.md](../../../UBIQUITOUS_LANGUAGE.md). **Ward** is the unit of accountability — never constituency/district. Every entity below maps to a technical block in [TECH-BLOCKS.md](TECH-BLOCKS.md).

## Entity graph

```
City 1──* Ward 1──* Issue *──1 Category
                │        │
                │        ├──1 Report            (the originating submission)
                │        ├──* Confirmation      (distinct-resident endorsements)
                │        ├──* StatusChange      (ack / assign / reopen …)
                │        ├──0..1 Resolution ──* VerificationOrDispute
                │        └──0..1 audit_record   [H1 — hidden]
                │
                ├──* RoleAssignment *──1 PublicServant
                │                          ├──1 badge_state ∈ {public-record, self-claimed, govt-attested}
                │                          ├──0..1 SigningKey        (exists iff claimed)
                │                          └──0..1 background        [H1 — hidden]
                │
                └──1 PerformanceScore (monthly, computed, never stored-authoritative)

Credential (device-held, citizen side — never a server entity)
  ├── nullifier          (scope: city+epoch — the one-person-one-voice primitive)
  ├── revealed claims    (pincode prefix, age>18 flag; nothing else)
  └── validity window

Area (self-declared locality — the commons-loop unit, added 2026-08-14)
  ├── belongs to 1 Ward (issues may attach to every area they touch)
  ├── AreaDeclaration: nullifier ↔ area, 1:1 per epoch (quarterly lock; no residence proof)
  ├── * PriorityVote     (per nullifier per issue; mutable, never duplicable; advisory)
  ├── weekly snapshot    (Monday freeze of the ranked list — what plans/ratings refer to)
  └── * PlanCommitment   (rep-signed: issues + target date; append-only, slips visible)
        └── 0..1 OutcomeRating window on completion (per nullifier per project)

LedgerEntry (the substrate — every write above IS one)
  ├── type ∈ {REPORT, CONFIRM, ACK, ASSIGN, RESOLUTION, VERIFY, DISPUTE, CLAIM, CORRECTION,
  │           AREA_DECLARE, PRIORITY_VOTE, PLAN_COMMIT, OUTCOME_RATING}
  ├── payload hash + media hashes
  ├── author proof (ZK, or servant signature)
  └── inclusion proof against current SignedTreeHead
```

## Cardinality + rules

| Entity | Rules that matter |
|---|---|
| **Ward** | 1 city, * issues, 1 current score, 1..* role assignments. Boundary data is versioned reference data (delimitation happens; history must survive it). |
| **Issue** | Born from exactly 1 Report. Never deleted; states: `open → acknowledged → assigned → resolved-claimed → verified | disputed(→ reopened)`. All transitions are LedgerEntries. |
| **Report / Confirmation** | Carry a ZK proof, never an identity. Confirmations unique per (nullifier, issue). A citizen confirming twice is a no-op by construction. |
| **Resolution** | Requires ≥1 photo hash + a signature from a *claimed* servant (or system-attribution to the unclaimed role, marked as such). Claim ≠ closure: only citizen VERIFY (or 14-day unchallenged window, marked "auto-closed, unverified") closes. |
| **PublicServant** | Profile exists from public record (roster provenance stamped). `RoleAssignment` is time-bounded — people transfer; the *person* carries history across roles, the *role* carries the queue. |
| **PerformanceScore** | A pure function of the ledger, recomputed monthly + on demand: inputs %resolved, median time-to-ack, median time-to-resolve, verified-vs-auto-closed ratio, dispute rate. **Formula is public (P5) and identical for every viewer.** No manual adjustment field exists — there is nothing to bribe. |
| **Credential** | Device-held only. The server stores *spent nullifiers*, never credentials. Losing the device = re-verify; no recovery flow (no identity to recover). |
| **Area / PriorityVote / PlanCommitment / OutcomeRating** | Commons-loop entities ([USER-STORIES.md](USER-STORIES.md)). One area per nullifier per epoch; votes and ratings unique per (nullifier, target); commitments signed by the representative and append-only. Votes are **advisory** by construction — no entity grants them allocation power. |

## The H0 / H1 split (enforced, not conventional)

| H0 — shipped & public | H1 — schema slots, never populated, never served |
|---|---|
| Ward, Issue, Report, Confirmation, StatusChange, Resolution, PublicServant (role, tenure, stats, badge), PerformanceScore, LedgerEntry | `Issue.audit_record` · `PublicServant.background` · `Contractor.*` (entity reserved, v2/H1) |

Enforcement is structural: the public API is generated from an **H0-only schema file**; H1 fields live in a separate schema composed only in the (not-yet-existing) restricted store. A leak requires changing a build artifact, not forgetting an `if`. Gates for ever populating them: [horizons.md](../horizons.md) §4.

## What is deliberately absent

- **Citizen** as a server-side entity. There is none, anywhere. This is the DPDPA posture and the retaliation posture in one design decision.
- **Comment/Thread.** A mirror, not a forum; moderation is a capture surface.
- **Contractor** in H0 — arrives with v2 procurement linkage, behind its own review.
- **Party affiliation** on PublicServant. It is public record elsewhere; Naadi displaying it converts a performance mirror into a partisan scoreboard. The score must be readable *without* knowing the party. (Revisit only with the trust governance body in place — [open-questions.md](../open-questions.md) #6.)
