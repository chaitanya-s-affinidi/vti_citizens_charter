---
title: The Wedge — Market Entry for Naadi
type: strategy
status: draft
created: 2026-08-14
updated: 2026-08-14
tags: [wedge, gtm, strategy, adoption, icp, elected-representative, councillor, citizen, identity, sequencing, non-partisanship]
summary: Two ICPs, not three — the elected representative and the citizen. The wedge is the representative, because their job is NOT secure and a verifiable performance record substitutes for the ₹40 lakh of name-recognition spend that currently filters honest people off the ballot. Bureaucrats are users, not customers. Four staged gates with abort conditions.
---

# The Wedge

> Answers the question left open across [strategy.md](strategy.md) and
> [mvp-experiment.md](mvp-experiment.md): *practically, where do you get in?* Depends on
> [design/IDENTITY-ARCHITECTURE.md](design/IDENTITY-ARCHITECTURE.md) for why the populations are
> separable, which is what makes this sequencing possible.
>
> **Revised 2026-08-14.** An earlier draft aimed the wedge at appointed officials (ward officers,
> engineers). That was wrong on incentives — see §2 — and the correction moved it to **elected
> representatives**, which is both a better incentive story and a better identity story.

## 1. The two ICPs

Everything Naadi builds serves exactly two independent customer profiles. Design every surface
against these and nothing else:

| | **ICP-1 — The Elected Representative** | **ICP-2 — The Citizen** |
|---|---|---|
| Who | Ward councillor / corporator; later MLA | Resident of the ward |
| Job security | **None.** Re-elected or gone, every 5 years | n/a |
| Wants | To be *known* for what they did | To be *counted*, not *known* |
| Pays in | Reputation, adoption, political cover | Attention |
| Identity need | Durable, public, attributable, portable across terms | Unlinkable, non-enumerable |
| Anchor | **SEC / ECI public election record** | Anon Aadhaar nullifier |
| Alternative today | ₹39–69 lakh of name-recognition spend | Shouting into a WhatsApp group |
| Failure mode | Impersonation; record captured or farmed | Deanonymized → retaliation |

**Appointed officials (bureaucrats) are a third population but NOT an ICP.** They are *users* of
the system — they resolve issues, their actions are logged — but they are not the customer,
because Chai's correction is correct: a government servant on a secure salary and a fixed pay
scale has little to gain from proving their performance and some risk in being measured. They
will adopt because the Commissioner or the councillor asks them to, not because they want to.
**Do not build the pitch around them, and do not assume voluntary adoption from them.**

## 2. Why the representative is the wedge

An elected representative has the one property no bureaucrat has: **their job ends in five years
unless they can prove they deserve it.** That is the entire incentive engine.

And the vault already documents what they currently spend to establish that proof.
[research/candidate-selection-economics.md](research/candidate-selection-economics.md) §6 finds
**₹39–69 lakh per candidate** in large corporation wards against legal caps of ₹5–10 lakh — 48%
of it "invisible" — much of which is not election-week campaigning at all but **8–10 months of
pre-MCC brand-building**: Ganesh Mandal sponsorship, road-building, painting society walls.
Against a corporator honorarium of ₹20–25,000/month.

That spend is buying exactly one thing: **name recognition and a claim to have delivered.**

Naadi sells the same thing, verifiably, for approximately nothing.

> A signed, timestamped, publicly recomputable record of what you were asked to fix and what you
> did about it is a substitute good for ₹40 lakh of brand-building — and unlike the brand-building,
> it is *checkable*, which is precisely the property an honest representative wants and a
> non-performing one cannot fake.

This is the strongest willingness-to-pay story in the vault, and it was sitting in
[open-questions.md](open-questions.md) Q13 as a design note rather than a go-to-market thesis.

### Why it clears the alarms

| Alarm | Why it doesn't fire |
|---|---|
| "This is an anti-corruption tool" | It is a *campaign asset*. The first users are elected politicians who asked for it. |
| "This exposes us" | It exposes performance, which performers want exposed. Naadi never accuses. |
| "Who is this NGO" | The adopter is a sitting councillor building their own re-election case. |
| "Foreign-funded destabilization" | Domestic adoption by domestic politicians. |
| "Citizens will weaponize it" | At Stage 1 there are no citizen writes. |

### The deeper strategic fit

[horizons.md §5](horizons.md) swap #1 says the goal is not to remove players but to **change what
wins** — "the corrupt don't get outsmarted *out*; they adapt into performers or lose to those who
do. Evolutionary pressure, not a coup."

A representative-facing reputation product *is that mechanism, directly*. It lowers the cost of
winning on performance relative to winning on spend. That is fitness-landscape change, not
confrontation — and it is why this wedge is not a compromise of the mission but the most literal
possible expression of it.

## 3. The "service to country" framing — useful, with one hard boundary

The canonical term is **service to country**. Not "patriotic", not "nationalist" — both are
claimed by specific parties in Indian political language, and adopting either would breach the
non-partisanship constraint in the first sentence Naadi says out loud. Service to country is
what the honest representative actually means, and no party owns it.

Framed that way it is a good **self-selection** filter. The people who adopt first will be those
who believe their record is worth showing, and that belief tends to come wrapped in
service-to-country language. Naadi should speak it; it is sincere, it is how these people
describe themselves, and it costs nothing.

**The hard boundary:** service to country as *tone* is fine. Service to country as *alignment
with any party that claims to embody it* is fatal.
[open-questions.md](open-questions.md) Q6 makes non-partisanship existential,
and [landscape-analysis.md](landscape-analysis.md) records that adversarial or aligned framing is
what killed the predecessors.

Operationally this means: **the product must be equally available, equally functional, and
equally promoted across every party — including parties Naadi's team dislikes.** The first time an
opposition councillor is refused onboarding or gets a worse surface, Naadi becomes a political
instrument and dies as infrastructure. Write this into the trust's constitution, not just the
style guide.

## 4. What changes in the identity design

Two consequences, both improvements — detail in
[design/IDENTITY-ARCHITECTURE.md](design/IDENTITY-ARCHITECTURE.md) §5:

1. **The trust anchor moves from municipal HR to the election record.** A councillor's identity is
   anchored to the **State Election Commission's published result** — who won which ward, which
   term. That is public, already-published, non-discretionary data.
2. **This substantially dissolves [open-questions.md](open-questions.md) Q14 (the attestation
   gap).** I had flagged that a municipality issuing role credentials could hide bad performers by
   withholding attestation. A municipality cannot withhold the fact that someone won an election.
   The elected-representative roster is not theirs to gate. Q14 survives only for the appointed-
   official population, where it matters much less.

Revocation also gets simpler: a term has a fixed end date. No transfer-and-revoke lifecycle
problem.

## 5. The sequence

Each stage must be independently defensible — if the project stops there, it must still have been
worth doing.

### Stage 1 — The Representative's Record (0–9 months) · *no citizen writes*
One city, a handful of willing councillors across **at least two parties** (non-negotiable — see
§3). Each gets a `did:webvh` identity anchored to the SEC result, and a signed public record of
what came to them and what they did. Data comes from existing official channels and their own
office. Citizen-facing: read-only permalink per representative.
**Delivers:** the ledger, the mirrors, the STH publication, the representative identity layer.
**Standalone value:** a councillor gets a verifiable record to campaign on.
**Gate to Stage 2:** ≥2 independent mirrors live and publicly verifying; representatives from ≥2
parties using it voluntarily.

### Stage 2 — The Ward Mirror (9–18 months) · *read-only citizens*
The ward's resolution record becomes publicly readable and comparable across wards. Still no
citizen writes, no accounts, no citizen identity.
**Delivers:** the public score, the recomputation page, the "847 people saw this" surface.
**Standalone value:** comparison is what makes the record *worth* having — a good representative
wants to be compared.
**Gate to Stage 3:** the score survives one public dispute without a representative or the
municipality successfully demanding an edit. *If an edit is demanded and granted, the ratchet has
failed — stop and fix that before anything else.*

### Stage 3 — Citizen Voice (18–30 months) · *Anon Aadhaar writes*
Citizens report and confirm with client-side ZK proofs and epoch-scoped nullifiers. Service
delivery only — never allegations against a named person.
**Gate:** Anon Aadhaar spike #1 passed; legal opinion on ZK-over-UIDAI obtained
([design/TECH-BLOCKS.md](design/TECH-BLOCKS.md) §1 — currently **unresolved**); "famous enough"
threshold from [protection-model.md](protection-model.md) genuinely met.

### Stage 4 — H1, or not (30 months+)
Governed entirely by the existing un-park gates in [horizons.md §4](horizons.md). Nothing here
un-parks anything.

## 6. The capture risk this wedge creates — stated up front

This is the honest cost of choosing this wedge, and it is exactly
[open-questions.md](open-questions.md) Q13's final sub-question arriving as a live design problem
rather than a hypothetical:

**A reputation system for politicians is farmable.** A well-resourced party can manufacture civic
reputations at scale — flood a ward with reported-and-resolved items, staff the record, and buy
the credential the same way they currently buy the name recognition. If that happens, Naadi has
not lowered the cost of honest candidacy; it has invented a cheaper laundering channel for the
same money.

Three partial defences, none yet designed:

1. **Citizen verification is the check** — a resolution only counts once residents confirm it, and
   confirmations are nullifier-deduplicated. This is a strong defence but **it does not exist
   until Stage 3**, which means Stages 1–2 are structurally farmable. Accept this consciously, or
   pull a minimal confirmation mechanism earlier.
2. **Records are public and recomputable**, so anomalous patterns are visible to journalists and
   to rival candidates — who are highly motivated auditors.
3. **The record must be earnable by non-incumbents** (Q13) — residents who report, escalate and
   visibly get things fixed. Otherwise Naadi lowers the sitting councillor's costs, leaves the
   challenger facing the full ₹40 lakh, and **entrenches incumbents while appearing to hold them
   accountable.** That is the single worst outcome available here and it happens by default if
   nobody designs against it.

**Design consequence, cheap now and expensive later:** the record must be **person-attributed and
portable**, not merely ward-attributed. Decide this before Stage 1 ships.

## 7. What this wedge does *not* solve

- **It does not protect whistleblowers.** Nothing here does, at any stage. Grand corruption stays
  parked at H1.
- **It does not fix the demand side.** [horizons.md §2](horizons.md) constraint (c) — clientelism
  and ethnic-protection voting — is untouched. Still the ceiling.
- **It does not reach the bureaucracy's incentives.** Appointed officials adopt by instruction.
  If the Commissioner or councillor loses interest, their participation stops.
- **It is slower.** ~30 months to citizen writes. That is the price of building the ratchet before
  the confrontation.
- **It concentrates early dependency on individuals.** Porto Alegre died when its patron left
  ([horizons.md §5](horizons.md)). Mitigation: Stage 1 must reach representatives in **two
  different parties and two different cities** before Stage 2 completes. Hard requirement.

## 8. Abort conditions

1. A representative or municipality demands the right to edit or delete ledger entries and will
   not accept mirrors → **the ratchet is gone.** Walk.
2. Naadi is asked to onboard one party and not another, or does so by omission → it is a political
   instrument, not infrastructure. Fix immediately or stop.
3. Anon Aadhaar fails spike #1, or counsel says ZK-over-UIDAI is not permitted offline
   verification → Stage 3 does not happen as designed. Redesign citizen identity; do **not** fall
   back to phone numbers or hosted keys.
4. Naadi is asked to identify a specific reporter and has any technical means to comply → the
   architecture has drifted. Compliance must be *impossible*, not *refused*.
5. Evidence emerges that records are being farmed at scale and no defence works → the tool is
   laundering reputation. Stop rather than ship it.

## 9. Open questions for Chai

1. **Which city, and which two councillors — from different parties?** Stage 1 needs names.
   [mvp-experiment.md](mvp-experiment.md) shortlists Indore, Surat, Vizag, Bhopal. Warm intros
   anywhere?
2. **Do representatives pay?** A sitting councillor spending ₹40 lakh on brand-building can afford
   a subscription, and domestic revenue solves the FCRA exposure in
   [protection-model.md](protection-model.md). But charging politicians for reputation is a
   headline risk — "app sells politicians their image" — and it may compromise the
   equally-available-to-all-parties rule if price becomes a barrier. **Recommend free at Stage 1**,
   revenue from municipalities later.
3. **Person-attributed record for non-incumbents — in or out of Stage 1?** §6 says this decision
   is cheap now and expensive later. It is the difference between a challenger-enabling tool and an
   incumbent-entrenching one.
4. **Is ~30 months to citizen writes compatible with your runway and patience?** If not, say so now
   — compressing means shipping citizen writes before the ratchet is witnessed, which is the
   failure this sequencing exists to prevent.
