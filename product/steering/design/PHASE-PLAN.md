---
title: Phase Plan — Identity-First Rollout
type: design
status: draft
created: 2026-08-14
tags: [phases, rollout, identity, did-webvh, vtc, attestation, voting, admin-portal, zkp, anonymity]
summary: Chai's end-to-end phasing of the Naadi build (2026-08-14 dictation). Phase 1 issues identity to everyone (did:webvh interim, admin portal first); Phase 2 stands up per-department government VTCs that attest every topic/poll; Phase 3 delivers signed voting and public comments; Phase 4 closes the loop with attested feedback and updates. Every citizen post offers public (signed) or anonymous (ZK-proved) modes. Draft idea capture — tensions with earlier decisions flagged inline, not silently resolved.
---

# Phase Plan — Identity-First Rollout

> Idea capture from Chai's dictation, 2026-08-14. "Not everything will be perfect, but it's an
> idea." Maps onto [USER-STORIES.md](USER-STORIES.md) (US-1..12 + admin stories US-A1..A4),
> [FLOWS.md](FLOWS.md), [DOMAIN-MODEL.md](DOMAIN-MODEL.md) and
> [IDENTITY-ARCHITECTURE.md](IDENTITY-ARCHITECTURE.md). The companion diagram is
> [assets/naadi-architecture.html](assets/naadi-architecture.html).

## 0. Interim vs end-state identity

**Interim decision (Chai, 2026-08-14): `did:webvh` for BOTH citizens and representatives.**
The full Anon Aadhaar citizen stack arrives later — "at some point we'll go to the right DID
method." This is a deliberate, temporary override of
[IDENTITY-ARCHITECTURE.md §4](IDENTITY-ARCHITECTURE.md)'s no-citizen-DID stance, chosen to get
the loop running end-to-end on one identity primitive.

| | Interim (Phases 1–4 as below) | End state (unchanged) |
|---|---|---|
| Citizen | `did:webvh`, registers via the app | Anon Aadhaar ZK, device-only, no DID, no server entity |
| Representative | `did:webvh`, VC from a VTC | Same — this side is already the end state |
| Admin / official | `did:webvh`, added by administrators | Same, roster/SEC-anchored per IDENTITY-ARCHITECTURE §5 |

The end-state constraints in IDENTITY-ARCHITECTURE §8 (no hosted citizen wallets, no
government-hosted citizen signing, no citizen DIDs in public logs) **remain the destination**;
the interim knowingly violates the third one and must be treated as scaffolding, not precedent.

**Anonymous posting is present from day one regardless.** Every citizen report/topic offers two
modes:

- **Post publicly** — signed with the citizen's `did:webvh`; name attached to the record.
- **Post anonymously** — a zero-knowledge proof establishes only "verified citizen of this
  area", with a nullifier so anonymity cannot be farmed for spam. This protects reporters under
  local political pressure. The ZKP machinery is the Anon Aadhaar-style proof/nullifier plane
  already designed in [TECH-BLOCKS.md §1](TECH-BLOCKS.md); the interim implementation may prove
  over the Naadi registration credential rather than the Aadhaar QR until the end-state lands.

## 1. Phase 1 — Identity & registration

**Goal: everyone who will ever touch the system can be issued an identity.**

Order of onboarding is deliberate — administrators first, then representatives, then citizens:

1. **Administrator portal (new surface).** Government administrators are added first; the portal
   is where users and representatives get added. Screens: admin management, representative
   verification, department/VTC management, registration oversight. Stories US-A1..A4;
   mockup [../../mockups/admin-portal.html](../../mockups/admin-portal.html).
2. **Representative registration.** Admins add/verify elected representatives; each gets a
   `did:webvh` and a VERIFIED credential (end state: anchored to the SEC election record,
   issued by Naadi's neutral trust — IDENTITY-ARCHITECTURE §5.1). In the architecture
   diagram this component is named the **SEC VTC** (election-commission VTC), per Chai
   2026-08-14 — the credential's authority is the published SEC result, whoever operates it.
3. **Citizen registration.** Citizens self-register through the app and receive a `did:webvh`
   (interim). Area declaration per US-1 applies from the start.

Builds on: US-1 (declare area), FLOWS §1 (first-run), engg Phase-1 note (screens first).

## 2. Phase 2 — Government-run VTCs & attestation

**Goal: everything published is attested by an accountable party.**

- **One desktop app, two roles (Chai, 2026-08-14):** the responsive Flutter desktop/web portal
  built for elected representatives in Phase 1 is the same app government officials use here —
  role-based navigation, not a separate build. Representative surfaces ship first; the
  officials' variant (department queues, attestation actions) is a Phase 2 pending item.

- The government runs the service; **each department runs its own VTC** and attests the
  items in its own area of responsibility (roads dept attests road polls, water dept water
  polls, …).
- **Every new poll/topic is attested** through OpenVTC/VTI by the responsible government
  representative before it goes live.
- **Citizens AND representatives can propose topics.** Every proposal is attested by its
  reporter (signed `did:webvh` for public posts, ZK proof + nullifier for anonymous ones), and
  then countersigned/attested by the responsible department on acceptance.

> **Tension (flagged, not resolved):** IDENTITY-ARCHITECTURE §3 requires *representative*
> credentials to come from Naadi's neutral trust, never a municipality, so no administration
> holds a lever over rival councillors. Per-department VTCs are fine for *content attestation*
> and *employee role VCs*; they must not become the issuer of representative identity. Also
> Q14 applies: a department that controls attestation can starve topics it dislikes — the
> aging-strip posture (visible non-response) should extend to unattested proposals.

## 3. Phase 3 — Authenticated voting & public comments

**Goal: the expression layer — votes that are provably real, discussion in the open.**

- **Every vote is signed by the voter** (interim: `did:webvh` signature; end state: anonymous
  nullifier-deduped ballot per US-4). Authenticated voting mechanism throughout.
- **Every comment is publicly visible** — no private channels, no hidden moderation queue.

> **Tension (flagged, not resolved):** [USER-STORIES.md §5](USER-STORIES.md) deliberately
> excludes comments/threads ("a mirror, not a forum; moderation is a capture surface"), and
> DOMAIN-MODEL has no Comment entity. Chai's dictation adds public comments. If comments stay,
> they need: an entity, an attestation rule (signed like any other post, anonymous mode
> included?), and an answer to the moderation-capture question. Keep draft until decided.

Builds on: US-3 (confirm), US-4 (vote), US-5 (agenda), PriorityVote/Monday snapshot.

## 4. Phase 4 — The attested feedback loop

**Goal: close the loop — every update and every piece of feedback carries an attestation.**

- Every status update, plan commitment, and resolution is attested by the respective
  government representative (already the design: signed PLAN_COMMIT / RESOLUTION entries,
  US-9/US-10).
- **Citizen feedback is also attested via the VTI** — outcome ratings, verifications and
  disputes are signed (public) or ZK-proved (anonymous), so the feedback the government
  receives is as tamper-evident as the commitments it made.
- End-to-end property: every arrow in the US-4 §4 loop diagram is now an *attested* append-only
  entry — proposal, attestation, vote, comment, plan, work, resolution, rating.

Builds on: US-6 (rate), US-9/10 (commit/show work), US-12 (derived score), ledger + mirrors.

## 5. Known drift & housekeeping

- `engg/frontend/*/README.md` still reference the deleted v1 mockup set
  (citizen-receipt/official-queue/public-ward etc.); the live set is mockups v2 (citizen-*,
  rep-*, now admin-portal). Reconcile when engg scaffolding starts.
- When a phase is committed for build, that decision triggers `/adr` + a PRD per
  [../horizons.md](../horizons.md)'s own rule — this document is upstream of both.
