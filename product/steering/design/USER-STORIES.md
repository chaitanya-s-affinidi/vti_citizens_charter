---
title: User Stories — The Public Commons Loop
type: design
status: draft
created: 2026-08-14
tags: [user-stories, citizen, voting, priorities, commons, rating, area, plan, icp, admin, anonymity]
summary: The citizen-side use case as user stories. Naadi is a grievance-and-priority system for PUBLIC property only — the commons layer beside personal-service portals like Mana Mitra. Self-declared area (quarterly lock, nullifier-bound), advisory priority ballot, representative-committed plan, project-outcome ratings that derive the representative's score.
---

# User Stories — The Public Commons Loop

> The product spine, decided 2026-08-14: **report the commons → confirm → vote the priorities →
> the representative commits a plan → progress is public → outcomes are rated → the rating
> becomes the representative's record.** Extends [FLOWS.md](FLOWS.md) (which owns
> report→resolve→verify); entities in [DOMAIN-MODEL.md](DOMAIN-MODEL.md); identity in
> [IDENTITY-ARCHITECTURE.md](IDENTITY-ARCHITECTURE.md); ICP definitions in
> [../../../UBIQUITOUS_LANGUAGE.md](../../../UBIQUITOUS_LANGUAGE.md).

## 0. Framing — the commons, not the counter

**Naadi handles public property only.** Potholes, garbage collection, streetlights, the electric
grid, water supply, drains, parks, bus shelters — assets shared by everyone in an area and owned
by no one in particular. It never handles personal grievances: certificates, pensions, ration
cards, individual service requests.

That boundary is the market positioning. Personal-service portals already exist and are good —
AP's **Mana Mitra** WhatsApp governance puts *individual* government services at citizens'
fingertips. But when the service is to the *commons*, there is nowhere effective to complain:
the personal-service portal has no concept of an asset shared by 4,000 people, no way to show
that 300 of them care, and no one whose re-election depends on it. Naadi is the missing layer
**beside** those portals, not a competitor to them — see
[../landscape-analysis.md](../landscape-analysis.md).

The design decisions locked with Chai (2026-08-14):

| Decision | Choice | Why |
|---|---|---|
| Vote power | **Advisory ranking** | Naadi shows the agenda; it never allocates. Binding votes cross the [horizons.md](../horizons.md) H2 "never the decider" line. Ignoring the list is legal — and visible. |
| Plan commitment | **The representative commits** items + dates | The rating needs a responsible party who agreed to a date. Not publishing a plan is itself part of the record. |
| Rating target | **Project outcomes**, never the person directly | The representative's score is *derived* from outcomes — aggregate signal per [horizons.md](../horizons.md) swap #2, and far harder to brigade than a popularity poll. |
| Vote scope | **Own declared area only** | One person, one area, one ballot. Cross-ward assets attach to every ward they touch. |
| Area lock | **Quarterly** — aligned to the nullifier epoch | Kills area-hopping; humane to genuine movers. |
| Ignored items | **Aging is the record** | No expiry, no auto-escalation, no shaming pipeline. "#1 priority, ignored 14 weeks" needs no amplification to be an indictment. |

## 1. The declared area

The unit a citizen belongs to. **Self-declared, not proven**: any verified resident of the city
picks the locality they consider theirs — no address proof, no utility bill. This is deliberate:

- It **fixes the pincode↔ward misalignment** [TECH-BLOCKS.md](TECH-BLOCKS.md) §1 admits to —
  declaration is exact where inference is probabilistic.
- It asks for **less** data, not more — consistent with no-PII-by-construction.
- It is honest about what it measures: *people who care about this area*, which for the commons
  is the right electorate. Renters, shop-owners and long-commuters are legitimately invested.

The integrity comes from cardinality, not verification: **one person ↔ one area at a time**,
enforced by binding the declaration to the Anon Aadhaar **nullifier** (one per person per epoch,
[TECH-BLOCKS.md](TECH-BLOCKS.md) §1). Changing area is allowed **once per quarter** — the same
epoch that rotates the nullifier scope. You cannot vote in two areas, ever, because you cannot
*be* in two areas.

## 2. Citizen stories (ICP-2)

### US-1 · Declare my area
*As a verified resident, I want to declare the one locality I belong to, so that my reports,
confirmations and votes count there.*

**Acceptance criteria**
- Declaring requires a valid credential (per [FLOWS.md](FLOWS.md) §1 first-run); the declaration
  is an `AREA_DECLARE` ledger entry binding `nullifier → area` for the current epoch.
- Exactly one active area per nullifier; a re-declaration within the same quarter is rejected
  with a plain explanation of when it unlocks.
- No proof of residence requested, ever. The UI says what the rule really is: "Pick the area you
  live in or care most about. One area per person. You can change it every three months."

**Blocks:** Anon Aadhaar nullifier (TECH-BLOCKS §1) · new `Area` entity (DOMAIN-MODEL).

### US-2 · Report a public-asset issue
*As a resident, I want to report a problem with a public asset in my area — photo, voice note,
location, category — so that it exists on the record and cannot be ignored quietly.*

**Acceptance criteria**
- Flow is exactly [FLOWS.md](FLOWS.md) §1–2 (compose-first, proving in background, receipt with
  permalink + inclusion proof).
- The issue is tagged to a **public asset category** (road, waste, power, water, drainage, park,
  streetlight, …). Personal-service requests are declined at composition with a pointer to the
  appropriate service portal — the boundary is enforced in the UI, not just the positioning.
- GPS comes from the *issue*, never the reporter ([TECH-BLOCKS.md](TECH-BLOCKS.md) §1).
- Reports land in the reporter's declared area; an issue physically on a boundary or spanning
  areas (a highway, a drain) attaches to **every area it touches**.

- **Post publicly or post anonymously** (Chai, 2026-08-14 — see
  [PHASE-PLAN.md §0](PHASE-PLAN.md)): every report/topic offers both modes. Public = signed
  with the reporter's identity; anonymous = a zero-knowledge proof of "verified citizen of
  this area" plus a nullifier (no spam through anonymity). Protects reporters under local
  political pressure.

**Blocks:** existing REPORT flow, Category on Issue (DOMAIN-MODEL) — mostly built, needs the
asset taxonomy + the decline path; ZK anonymous mode rides the TECH-BLOCKS §1 nullifier plane.

### US-3 · Confirm someone else's report
*As a resident, I want to confirm an issue I also experience, so that its weight reflects real
people, not one loud voice.*

Unchanged from [FLOWS.md](FLOWS.md) §2: confirmations are nullifier-deduped — "53 distinct
verified residents" is a number SIM cards cannot inflate. Confirmation requires the issue to be
in my declared area.

### US-4 · Vote my area's priorities
*As a resident, I want to periodically rank which open issues in my area matter most, so that
the area's agenda is set by the people in it, not by whoever shouts loudest.*

**Acceptance criteria**
- A **rolling ballot**: every open issue in my area is voteable at any time; the ranked list is
  always live. (No hold period — dedupe/confirmation is continuous, per Chai 2026-08-14.)
- One ballot per nullifier: my current vote allocation is mutable, but never duplicable. Voting
  writes a `PRIORITY_VOTE` ledger entry keyed `(nullifier, issue, epoch-week)`.
- The vote is **advisory**. The UI never says "decides" — it says "this is what your area asked
  for first."
- Weekly snapshot: every Monday the ranked list is frozen into the record as that week's
  priority list — this is what plans and ratings later refer back to.

**Blocks:** NEW — `PriorityVote` entity + weekly snapshot job. The one genuinely new machine in
the citizen product.

### US-5 · See my area's agenda — and its rot
*As a resident, I want to see the ranked list, what's being worked, and how long the top items
have been ignored, so that neglect is as visible as action.*

**Acceptance criteria**
- The area page shows: ranked open issues (votes, age), items in the committed plan (with target
  dates), items completed awaiting rating, and the **aging strip** — top-voted items with no plan
  commitment, with an age counter: *"#1 priority · 14 weeks · no response."*
- Nothing expires, nothing auto-escalates, nothing auto-posts. Aging **is** the record
  ([FLOWS.md](FLOWS.md) §2's escalation posture, extended to the ballot).

### US-6 · Rate the outcome
*As a resident, I want to rate a completed project — was it actually fixed, was it done well,
was it on time — so that "resolved" means what residents say it means, not what the file says.*

**Acceptance criteria**
- When a plan item is marked complete (photo-evidenced, per [FLOWS.md](FLOWS.md) §2), residents
  of the area get a rating window: quality + timeliness, plus the existing verify/dispute.
- One rating per nullifier per project (`OUTCOME_RATING` ledger entry). Ratings are **of the
  project**, never of a person — the representative's score is *derived* downstream (US-12).
- A disputed resolution reopens per the existing flow; the dispute and the claim both remain
  visible.

**Blocks:** NEW — `OutcomeRating` entity; extends the VERIFY flow.

### US-7 · Drill the roll-up
*As a citizen, I want to see how my locality compares — ward, city, state, country — so that a
local pattern becomes a visible systemic pattern.*

**Acceptance criteria**
- Geographic roll-up (drill-down hierarchy): locality → ward → city → state → country, each level
  an aggregation of the level below, each recomputable from the open ledger.
- Time axis at every level: this quarter vs last, trends per category ("drainage complaints in
  this ward doubled before every monsoon").
- Comparison never names a person at levels above ward — aggregate signal only.

**Blocks:** score computation (TECH-BLOCKS §4) generalised to a hierarchy. Read-side only.

## 3. Representative stories (ICP-1)

### US-8 · See my ward's real agenda
*As an elected representative, I want my ward's voted priority list as a live work agenda, so
that I know exactly what my voters want first — signal I currently pay lakhs to approximate.*

The ranked list **is** the representative product. Today a councillor buys this information
through party workers and brand-building spend ([wedge.md](../wedge.md) §2); Naadi hands it to
them free, continuously, and verifiably un-gamed (nullifier-deduped votes).

### US-9 · Commit my plan
*As a representative, I want to publicly commit which priorities I will take up and by when, so
that my word becomes a checkable record instead of a speech.*

**Acceptance criteria**
- A `PLAN_COMMIT` ledger entry: issue(s), target date, signed with the representative's key
  ([IDENTITY-ARCHITECTURE.md](IDENTITY-ARCHITECTURE.md) §5.1).
- Rendered as the public timeline — the Gantt view: this week's work, this month's targets, the
  quarter's plan. Every resident sees the same chart the representative does.
- Commitments are append-only: a slipped date is a visible re-commitment beside the old one,
  never an edit.
- **Not committing is legal.** The aging strip (US-5) carries the consequence; Naadi editorialises
  nothing.

**Blocks:** NEW — `PlanCommitment` entity + timeline view.

### US-10 · Show my work
*As a representative, I want progress and completion on my committed items to be evidenced and
signed, so that my delivery is provable — by me, to anyone.*

Progress/completion rides the existing resolve flow ([FLOWS.md](FLOWS.md) §2): mandatory photo,
signed entry, citizen verification window. Appointed officials doing the physical work log
against the same items (they are *users*, per [wedge.md](../wedge.md) §1); the commitment and
the accountability stay with the representative who signed the plan.

### US-11 · Carry my record
*As a representative, I want my performance record — commitments made, kept, rated — attached to
me across terms and portable beyond one ward, so that it works as my campaign asset.*

Per [IDENTITY-ARCHITECTURE.md](IDENTITY-ARCHITECTURE.md) §5.1: `did:webvh` continuity across
terms, credential anchored to the SEC election record, expiry at term end, re-anchor on
re-election. The record substitutes for name-recognition spend — the willingness-to-adopt story
of [wedge.md](../wedge.md) §2.

### US-12 · Be judged on the work
*As a representative, I want my score derived from rated project outcomes — not from a
popularity poll — so that governing well is sufficient, and propaganda is unnecessary.*

**Acceptance criteria**
- The representative score is a **pure public function** (TECH-BLOCKS §4) over: commitment rate
  on top-voted items, date-keeping, outcome ratings, verified-vs-auto-closed ratio, dispute rate.
  Formula public, identical for every viewer, no manual adjustment field.
- No direct person-rating input exists anywhere. Citizens rate projects; arithmetic rates
  representatives.
- **The anti-incumbency inversion** (Chai's framing, matching
  [../open-questions.md](../open-questions.md) Q12): India's anti-incumbency is abundant but
  *undirected* — performers are ejected at roughly the rate of non-performers. A derived,
  recomputable performance record lets the ejection **aim**. Naadi does not create the
  consequence; it points it. Good incumbents are protected by the same mechanism that exposes
  bad ones — which is what keeps this on the *serving* side of the survival line.

## 3b. Administrator stories (operator surface — added 2026-08-14, draft)

> Phase 1 of [PHASE-PLAN.md](PHASE-PLAN.md): administrators are onboarded first and add
> everyone else. Mockup: [../../mockups/admin-portal.html](../../mockups/admin-portal.html).
> Constraint carried from [../horizons.md](../horizons.md) / IDENTITY-ARCHITECTURE §2: the
> portal is an *operations* surface, never a discretionary gate — no admin action may hide,
> reweight or edit ledger content, and every admin action is itself a signed ledger entry.

### US-A1 · Bootstrap administrators
*As a government administrator, I want to be added to the system (and add fellow admins) with
a signed, auditable trail, so that the operator set is itself on the record.*
- First admin bootstrapped at deployment; every subsequent add/remove is a signed ledger entry
  naming the acting admin. Admins get `did:webvh` identities like everyone else.

### US-A2 · Add & verify representatives
*As an administrator, I want to register elected representatives against the published
election record, so that credential issuance is factual, not discretionary.*
- Verification checks the SEC/ECI published result via the **SEC VTC** (election-commission
  VTC — the component name in the architecture diagram); the credential expires at term end
  (IDENTITY-ARCHITECTURE §5.1). Declining to verify a validly elected representative is not
  possible — the SEC record is the authority, the admin only executes the match.

### US-A3 · Manage department VTCs
*As an administrator, I want to register each government department's VTC and its scope, so
that every topic/poll/feedback item routes to the right attesting department.*
- Department, VTC endpoint, category scope (roads, water, power, …), responsible
  representative(s). Scope changes are versioned ledger entries.

### US-A4 · Oversee registrations
*As an administrator, I want visibility into registration health — citizens onboarded,
representatives verified, pending attestations aging — so that starvation is visible.*
- Read-only dashboards; the aging posture applies to the admin side too: an unattested
  proposal ages publicly (Q14 mitigation), it is never silently dropped.

## 4. The loop, end to end

```
CITIZEN (ICP-2)                    LEDGER                REPRESENTATIVE (ICP-1)
   │ declare area (US-1) ────────> AREA_DECLARE             │
   │ report commons issue (US-2) > REPORT ─┐                │
   │ confirm (US-3) ─────────────> CONFIRM │ dedupe,        │
   │ vote (US-4) ────────────────> PRIORITY_VOTE            │
   │                               └─ Monday snapshot ────> │ ranked agenda (US-8)
   │                                                        │ commit plan + dates (US-9)
   │ <── public timeline (US-5) ── PLAN_COMMIT <────────────┘
   │                               … work happens (officials execute, US-10) …
   │ <── "marked complete" ─────── RESOLUTION (photo, signed)
   │ rate outcome (US-6) ────────> OUTCOME_RATING
   │                               └─> derived rep score (US-12) ──> roll-up (US-7)
   │                                                                  └─> next election
```

Every arrow is an append-only ledger entry with an inclusion proof. The loop *is* the feedback
loop of [../problem.md](../problem.md), made mechanical.

## 5. Deliberate exclusions

| Excluded | Why |
|---|---|
| Private/personal grievances | Different product, already served (Mana Mitra et al.); mixing them makes Naadi a complaint counter and dilutes the commons signal |
| Binding votes | Crosses the H2 "never the decider" line; converts a mirror into an allocation mechanism the state must then control |
| Direct rating of the representative | A popularity poll — brigadeable, partisan, person-attack surface. Outcomes only |
| Auto-escalation / auto-shaming of ignored items | "Automating outrage is the threatening side of the survival line" ([FLOWS.md](FLOWS.md) §2). Aging is the record |
| Multi-area membership | Breaks one-person-one-voice; the entire Sybil story rests on nullifier↔area 1:1 |
| Comments / discussion threads | A mirror, not a forum ([DOMAIN-MODEL.md](DOMAIN-MODEL.md)); moderation is a capture surface |

## 6. Open design risks

1. **Ballot brigading by organised groups.** Nullifier dedupe stops fake people, not coordinated
   real ones — a party cadre voting as one is legal and undetectable. Partial comfort: they are
   verified residents of the area, so it is *organised local opinion*, which is… politics.
   The advisory (not binding) design bounds the damage. → [../open-questions.md](../open-questions.md) Q17.
2. **Outcome-rating capture** — same vector at the rating end, sharper because it feeds the
   representative score. Q17.
3. **The quarterly lock excludes the mobile poor** — construction workers, seasonal migrants —
   compounding the FixMyStreet skew already flagged in [FLOWS.md](FLOWS.md) §5. Disclose in the
   score methodology; kiosks remain the v2 answer. Q17.
4. **Stage sequencing** ([wedge.md](../wedge.md) §5): the full loop needs citizen writes
   (Stage 3). Stages 1–2 run the representative half (US-8–12) against officially-sourced issues
   only — the ballot and ratings arrive with Anon Aadhaar.
