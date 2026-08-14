---
title: Naadi Flows
type: design
status: draft
created: 2026-08-02
tags: [product, flows, onboarding, zkp, escalation]
summary: The flows that decide whether the product survives its own identity decision — first-run ZK onboarding, the core report→resolve→verify loop with escalation, and servant profile claiming.
---

# Flows

> Full-ZKP-from-day-one makes **first-run the central design risk**. The mitigations are structural, not cosmetic: read requires nothing; verification is one-time; proving runs in the background while the user does something useful; and the report is never lost to a proof failure.

## 1. First-run: citizen ZK verification

**Entry:** the user has followed a share-card link or QR to a ward page (open read — they are already seeing value before being asked for anything). They tap **Report an issue** for the first time.

```
[Ward page] ──Report──> [Compose screen, fully usable immediately]
                              │ photo · voice note · location · category
                              │
                              ├── banner: "To submit, verify once that you
                              │   live in this city. Takes ~2 min. Naadi
                              │   never learns your name."
                              ▼
                        [Verify sheet]
     ┌────────────────────────┼─────────────────────────┐
     ▼                        ▼                         ▼
 Scan the QR on your      Upload e-Aadhaar PDF      Open mAadhaar,
 Aadhaar letter/card      (password-protected;      show secure QR,
 (camera)                 parsed locally)           scan from 2nd device
     └────────────────────────┼─────────────────────────┘
                              ▼
              [Proving — runs in a Web Worker, IN BACKGROUND]
              user returns to compose screen; progress chip:
              "Verifying… 40%. Keep writing — we'll submit when ready."
                              ▼
              proof done → cached as device credential
                              ▼
              [Submit] → report + proof → ledger → [Receipt]
```

**Design rules:**
- **The report is composed before, during, and regardless of proving.** Proof failure never discards a draft; it re-offers the verify sheet with the draft intact.
- **One-time cost.** The proof yields a device-held credential (scoped nullifier + validity window). Subsequent reports submit in seconds. Re-proof only on nullifier-scope rotation ([TECH-BLOCKS.md](TECH-BLOCKS.md) §2).
- **What the user is told, verbatim:** "Your Aadhaar details never leave this phone. Naadi receives only a mathematical proof that a real, unique resident submitted this — not who." The claim must be literally true and is the trust posture of the whole platform.
- **Failure paths:** QR unreadable (worn card) → e-Aadhaar PDF path, with a plain-language guide to downloading it from uidai.gov.in; no Aadhaar access at all → report saved as draft locally + honest message that submissions require verification (see §5 caveat on exclusion).
- **Target:** ≤2 min first run on a mid-range Android; ≤15 s every report after; proving time itself masked by composition.

## 2. Core loop: report → acknowledge → assign → resolve → verify

```
CITIZEN            LEDGER                    OFFICIAL                 PUBLIC
  │ submit ────────> append REPORT             │                        │
  │ <─ receipt       (proof verified,          │                        │
  │    permalink      nullifier deduped)       │                        │
  │                     │── notify ──────────> │ queue (age × confirms) │
  │                     │                      │ acknowledge ─────────> append ACK, clock stops on "response time"
  │ <─ push: "seen by officer"                 │                        │
  │                     │                      │ assign (dept/self) ──> append ASSIGN
  │                     │                      │ resolve + PHOTO ─────> append RESOLUTION (signed)
  │ <─ push: "marked resolved — is it?"        │                        │
  │ confirm ✓ ───────> append VERIFY ── score recomputes ─────────────> ward page updates
  │ or dispute ✗ ────> append DISPUTE → issue REOPENS (visible as such) │
```

- Every arrow into LEDGER is an append with an inclusion proof; nothing is ever edited or deleted. A dispute does not erase the resolution claim — both remain visible. **The record of the claim being wrong is itself part of the record.**
- Confirmations (C6) are nullifier-deduped: "53 distinct verified residents" is a number an opponent cannot inflate with SIM cards.
- The resolution photo is mandatory. An unphotographed resolution does not close an issue.

### Escalation (official ignores it)

| Trigger | What happens |
|---|---|
| 72h unacknowledged | Issue badge → "awaiting response 3 days"; response clock is public and counting on the servant profile |
| 7d unacknowledged | Auto-escalates one level up the role graph (supervisor's queue); both queues now show it |
| 30d unresolved | Flagged on the ward page's "aging" strip; weighs into the score's timeliness input |
| Persistent | Nothing else. **No auto-tweets, no shaming pipeline.** The mirror shows; amplifiers ([strategy.md](../strategy.md)) decide what to do with it. Automating outrage is the threatening side of the survival line. |

## 3. Servant profile claim

```
[Public-record profile: name, role, ward — badge: PUBLIC RECORD]
        │  "Are you this person? Claim this profile."
        ▼
[Aadhaar offline eKYC: name-match against roster + liveness-lite]
        │  (offline XML/QR verification — the legally clean private-entity path)
        ▼
[Claimed — badge: SELF-CLAIMED · servant now holds a signing key]
        │  actions (ack/assign/resolve) are henceforth signed by this key
        ▼
[v2: municipality issues role VC — badge: GOVERNMENT-ATTESTED]
```

- An unclaimed profile still accrues the ward's issue statistics against the *role*. Claiming converts role-statistics into person-signed actions. The worst performer's refusal to claim is itself visible ("profile unclaimed").
- Mis-attribution guard: public-record profiles show provenance ("compiled from municipal roster, March 2026") and a one-tap correction/report-error path. This is the libel-risk surface — corrections must be fast and logged.

## 3b. Priority ballot & plan loop (added 2026-08-14 — detail in [USER-STORIES.md](USER-STORIES.md))

The commons loop extends §2 with an agenda-setting layer:

```
report → confirm (continuous dedupe) → rolling PRIORITY VOTE (own declared area only)
      → Monday snapshot = the week's ranked list
      → representative COMMITS plan items + target dates (signed; public timeline)
      → work → resolution (photo, §2) → residents RATE the outcome
      → derived representative score → geographic roll-up (locality→ward→city→state→country)
```

Rules that keep it on the right side of the survival line: the vote is **advisory** (a ranked
mirror, never an allocation); ignored top items **age visibly** instead of auto-escalating; and
ratings attach to **projects**, with the representative's score derived by public arithmetic —
never voted directly. Citizens belong to **one self-declared area**, bound to their nullifier and
changeable quarterly; no residence proof is asked.

## 4. Amplifier flow (no build, by design)

Journalist/opposition researcher: ward page → issue permalink → ledger verification (P4) → embeds/cites. The permalink and the inclusion proof *are* the amplifier product. Anything more (press dashboards, alerts) waits for v2's open-data export.

## 5. Honest caveats

- **Exclusion:** full-ZKP means no smartphone-with-camera + no Aadhaar access = no write. That excludes real people, disproportionately poor ones — the FixMyStreet skew ([electoral-system-constraint.md](../research/electoral-system-constraint.md) §3.3) made sharper. MLP accepts this for the pilot ward *and states it*; assisted-verification kiosks (an NGO partner desk running the same client-side flow on a shared device) are the v2 answer. The score methodology (P5) must disclose reporting skew.
- **The proving claim needs hardware truth.** "~2 min on mid-range Android" is an assumption until benchmarked on the pilot ward's actual device mix — first engineering spike in [MLP.md](MLP.md).
- **Location inference:** ZKP hides identity, not the pothole's GPS. A lone reporter on a cul-de-sac is inferrable from content. Standing caveat per [UBIQUITOUS_LANGUAGE.md](../../../UBIQUITOUS_LANGUAGE.md) — partial protection, never oversold.
