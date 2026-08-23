---
title: The Credential Constraint — Vouching, the Fresh Challenger, and the Charisma Problem
type: research
status: draft
created: 2026-08-21
tags: [credential, vouching, sybil-resistance, charisma, reputation, verifiable-credentials, challenger, ward-altitude, platform-capture, strategy]
summary: Tests whether a person with no political brand can build a portable, community-verified record of civic work that substitutes for the money and celebrity that currently gate the ballot — the load-bearing, previously-unevidenced assertion behind Finding E. Finds the credential idea is real and has a genuine Indian precedent (India Against Corruption → AAP). Revised 2026-08-21: because Naadi rides Aadhaar (Anon Aadhaar nullifier), sybil is solved by construction and locality is provable from the registered address — so the binding residual is collusion by real, ward-registered people (bounded, "just politics"), plus the general "many registered at one address" electoral-roll gap, not the open sybil surface the cold-start systems (PGP/BrightID/Gitcoin) face. Residence-proven ward vs self-declared ward is a real privacy/inclusion fork. A work-record still cannot neutralize charisma — only offer a parallel, harder-to-fake axis. Person-attribution remains a candidate direction; the capture door it opens is narrower than first drafted.
---

# The Credential Constraint

**Can a fresh, unaffiliated person build a reputation from community work — and can a platform make that reputation real without letting it be farmed?**

> Direct successor to [candidate-selection-economics.md](candidate-selection-economics.md) §6.2 (Finding E), which asserted — but explicitly did **not** evidence — that a person-attributed civic record could be "a credential factory that does not require an office or a war chest." That assertion is the single load-bearing, unproven claim in the supply-side doc ([open-questions.md](../open-questions.md) #13, §8.2). This doc is the attempt to evidence or falsify it.
>
> Prompted by Chai's question: imagine someone starting fresh, no party, no score, no reputation. Can they earn one through community work — upload proof, have ward residents vouch for it — and can a "pure" politician who is actually better at the job build credibility from *work* the way film stars (Vijay, Pawan Kalyan, MGR, NTR) build it from *charisma*? Three sub-questions fall out: (1) can civic work become a portable credential at all; (2) can community **vouching** carry weight without being gamed; (3) can a work axis compete with charisma. The honest verdict is **yes; largely yes because Naadi rides Aadhaar (§3, revised); and no-but** respectively.

---

## 1. The claim, stated fairly

The argument is the mirror image of the money problem in [candidate-selection-economics.md](candidate-selection-economics.md). If a viable challenger is gated by ₹40 lakh of pre-campaign "brand-building" (Ganesh Mandal sponsorships, painting compound walls) that buys **name recognition** and **a claim of having delivered**, then a platform that lets *anyone* accumulate a public, verifiable, resident-attested record of getting things done in their ward supplies both goods without the war chest. The credential becomes an alternative currency to money and to celebrity.

Stated at full strength, the claim has four moving parts:
1. Civic work can be **captured** as evidence (photos, resolved issues, follow-through).
2. Ward residents can **vouch** for it — "yes, this person is the reason our drain got fixed."
3. The result is **portable and person-attributed** — a credential the person carries, not a dashboard about a place.
4. It is **hard enough to fake** that it means something to a voter.

Part 1 is easy. Parts 2 and 4 are where it lives or dies, and they are the same problem: vouching is only worth anything if it cannot be manufactured.

---

## 2. What survives — civic records *have* launched outsiders, once

The strongest evidence for the claim is a single large Indian case and a scatter of foreign ones.

**India Against Corruption → AAP is the load-bearing precedent.** The Aam Aadmi Party grew directly out of the 2011 India Against Corruption movement; the electoral-politics faction founded AAP on 26 November 2012 under Arvind Kejriwal — a man with no prior party affiliation and no political dynasty, carrying a **civic-movement credential** into office, and winning Delhi. This is the cleanest documented case of civic reputation converting to elected power in India without money-machine or celebrity as the entry ticket.

**Foreign cases confirm the mechanism exists.** Karen Bass built Community Coalition in South Los Angeles as an organizer before winning the California Assembly (later Speaker, US Representative, Mayor). Connecticut's CCAG organizers won legislative seats in 1982–84 through grassroots canvassing rather than a party machine. The organizer-to-legislator path is real and repeatable.

**W3C Verifiable Credentials give the claim a concrete technical shape.** The VC Data Model 2.0 (a W3C Recommendation as of 2025) is a three-party system — **issuer** signs a claim, **holder** stores and selectively discloses it, **verifier** checks the signature. It maps directly: a ward committee or civic NGO (issuer) signs "citizen X performed civic activity Y in Ward Z"; the N-resident vouching is either N resident-issued attestation credentials bundled into one presentation, or one credential whose evidence field references N verified vouchers; the citizen (holder) later presents it to a voter, an employer, or an election body (verifier). This is squarely inside Affinidi's existing stack ([research/verifiable-trust-infrastructure.md](verifiable-trust-infrastructure.md), [research/affinidi-zkp-stack-assessment.md](affinidi-zkp-stack-assessment.md)).

**And the raw material is already public.** Every candidate files ECI **Form 26** — a sworn affidavit of assets, liabilities, education, and criminal antecedents — and ADR/**MyNeta** already digitizes and aggregates it into searchable profiles. So a person-attributed public record tied to "the Election Commission's entity of that person" (Chai's phrasing) is not a new idea Naadi has to invent from nothing; it is an existing, legitimate data spine a civic record could attach to.

**So part 1 (capture) and part 3 (portability) survive cleanly, and part 4 has one strong domestic proof point.** The claim is not fantasy.

---

## 3. What does not survive cleanly — the residual is *collusion*, not sybil, because Naadi rides Aadhaar

⚠️ **Revised 2026-08-21 after challenge from Chai. An earlier draft of this section treated vouching as an unsolved sybil problem "with no ward-scale solution," reasoning by analogy from PGP/BrightID/Gitcoin. That analogy is wrong for Naadi and the correction is left visible because it is the finding: those systems are *cold-start, self-sovereign* — they had to bootstrap their own uniqueness layer from nothing, which is exactly why they are weak. Naadi does not. It rides Aadhaar, which imports government-grade sybil resistance and, optionally, locality proof. The sybil half of the problem largely dissolves; a narrower residual — collusion by real, correctly-located people — is what actually remains.**

### 3.1 Why the cited systems are weak — and why that weakness does not transfer

First, the point that puzzled Chai — **"mitigation, not a solution."** A *solution* makes an attack impossible (or as good as); a *mitigation* only makes it costlier or catches most of it after the fact. Gitcoin can't stop one person from farming many accounts, so it bolts on machine-learning cluster-detection that *catches most* farmed clusters *after* they form — attackers who evade the detector still get through. That is mitigation. The reason Gitcoin is stuck with mitigation is that it has no authoritative "one real human" oracle to check against; it is trying to manufacture uniqueness out of behavioural breadcrumbs.

And Chai's observation is exactly right: **none of these systems was built by, or anchored to, a government identity.** PGP Web of Trust, BrightID, and Gitcoin Passport are all independent, bootstrapped attempts — one person or a small team trying to conjure a quantifiable trust graph from scratch. That is *why* they are weak and hard to scale:
- **PGP Web of Trust** never left the enthusiast niche; trust is an unquantifiable honor system with no authoritative root, so one compromised key forges identities for any name.
- **BrightID** manufactures uniqueness from in-person "connection parties" scored against a founder-chosen seed set — vulnerable to small-scale collusion, never proven beyond a few thousand users.
- **Gitcoin / Human Passport** treats sybil resistance as a *spectrum* and mitigates with ML because it has no hard uniqueness oracle.

**The common failure is the absence of an authoritative uniqueness-and-identity root. Naadi has one.**

### 3.2 The Aadhaar anchor changes the problem (Chai's point, made precise)

Naadi's citizen identity is **Anon Aadhaar** — a zero-knowledge proof over the signed UIDAI Aadhaar secure-QR, with a nullifier scheme (already the documented design: [design/IDENTITY-ARCHITECTURE.md](../design/IDENTITY-ARCHITECTURE.md), [design/FLOWS.md](../design/FLOWS.md) §1, [design/DOMAIN-MODEL.md](../design/DOMAIN-MODEL.md)). Two things follow that the cold-start systems can never have:

1. **Sybil is largely *solved*, not mitigated.** Aadhaar is biometrically de-duplicated at enrolment, so one human cannot hold many Aadhaars; the nullifier turns that into "one person, one account, one vote-like action per epoch" **by construction.** This is a hard uniqueness oracle — the exact thing Gitcoin lacks. Naadi does **not** need the Gitcoin-style ML mitigation for the sybil half, because it is not manufacturing uniqueness; it is inheriting it from UIDAI.
2. **Locality can be proved, not self-declared** — and this is Chai's specific proposal. The Aadhaar secure QR is a signed record that *contains the registered address*. Anon Aadhaar can therefore prove **"my Aadhaar-registered address is in Ward Z"** in zero-knowledge — revealing the ward, not the address — so a person cannot claim a ward they are not registered in, and cannot claim many wards. That kills locality-faking, which is the attack a self-declared area is wide open to.

⚠️ **But be honest that this is a *design fork*, not the current design.** Today's documented flow deliberately takes area as **self-declared, one-per-person via the nullifier, quarterly-changeable, with *no residence proof asked*** ([design/FLOWS.md](../design/FLOWS.md) §3b; [design/DOMAIN-MODEL.md](../design/DOMAIN-MODEL.md): "AreaDeclaration … no residence proof"). Binding the ward to the Aadhaar-registered address is *stronger against locality-faking* but carries two real costs the current design chose to avoid: **(a) privacy** — proving ward-from-address narrows the anonymity set and touches sensitive data (mitigable with ZK ward-membership, but not free); and **(b) exclusion** — anyone whose Aadhaar address is stale or elsewhere (renters, migrants, the mobile poor) is locked out of their *actual* ward, which sharpens the same exclusion [design/FLOWS.md](../design/FLOWS.md) §5 and [open-questions.md](../open-questions.md) #17 already concede. So it is a genuine dial between anti-gaming and inclusion, not a free win. **Recommendation: log it as an explicit fork** (residence-proven ward vs self-declared ward), because it is cheap to decide now and expensive to retrofit.

### 3.3 The true residual — collusion, and the "many people, one address" gap

What Aadhaar does **not** solve, and what genuinely remains:

- **Collusion by real, distinct, correctly-located people.** Aadhaar guarantees the vouchers are real unique humans registered in the ward; it does **not** stop thirty real ward residents from honestly-falsely vouching for a candidate because they are that candidate's party cadre. This is the residual — and it is a *much smaller and harder* attack than the mass-fake-identity attack the cold-start systems faced, because every colluder must be a real, biometrically-unique, ward-registered person. Collusion doesn't scale the way sybil farming does; it is bounded by how many real locals you can organise, which is just… politics ([open-questions.md](../open-questions.md) #17: organised local opinion is arguably not even a bug). Social-graph and anomaly analysis are still worth layering on top as *mitigation* for this residual — here the Gitcoin logic does apply — but the residual is now collusion only, not sybil.
- **The "many Aadhaars registered at one address" gap** — Chai's example of 32 people in one small house. Aadhaar's biometric dedup stops duplicate *people* but does **not** stop many distinct real people registering at one dwelling, nor bogus address registrations at enrolment. This is the classic electoral-roll integrity problem — the same reason voter-ID and duplicate-registration fraud are perennial. **It is a general problem of Indian democracy, not one Naadi creates or can fix**, and Naadi inherits exactly as much of it as the electoral roll already has. ⚠️ **Logged as a captured gap, not a solved problem** (§8 fork 5). Naadi's honest posture: it is no *worse* than the roll it sits beside, and it should say so rather than claim to have closed it.
- **Address-hopping** is the one gaming vector the design already blunts: the **quarterly area lock** ([design/FLOWS.md](../design/FLOWS.md) §3b) stops a person cycling their declared area to farm multiple wards. Chai's suggestion to lengthen the lock (six months, or a year) raises the cost of hopping further — but it is the *same dial as (b) above*: a longer lock excludes the genuinely mobile more ([open-questions.md](../open-questions.md) #17 already flags the quarterly lock excludes the mobile poor). Tighter integrity, less inclusion. Pick the point deliberately and disclose it.

⚠️ **Verdict on part 2, revised:** with Aadhaar, **sybil is solved and locality is solvable; the binding residual is collusion, and it is a bounded, real-people-only attack, not the open sybil surface the cold-start analogy implied.** This is a materially more optimistic verdict than the first draft's. It is still not "ship and forget" — collusion and the address-stuffing gap are permanent, and the residence-proof fork is a real privacy/inclusion decision — but the load-bearing objection has moved from "vouching is unsolvable" to "vouching is solvable for sybil, manageable for collusion, and gated on a privacy/inclusion dial."

**This remains [open-questions.md](../open-questions.md) #6 (platform capture) through a new door**, but a narrower door than first drafted: the party machine can still *collude* (organise real cadres to vouch), but it can no longer *fabricate* reputations from fake or mislocated identities. That is a real reduction in the attack surface, and it is the direct payoff of anchoring to a government identity rather than bootstrapping one.

---

## 4. The charisma problem — a work axis cannot beat charisma, only run beside it

Chai named the real ceiling precisely: film stars convert celebrity into power with no governance record, and "that is not something we want to capture."

**The facts, corrected and confirmed** (one common error fixed):
- **MGR founded the AIADMK, not the DMK.** M. G. Ramachandran was expelled from the DMK (after leveling corruption allegations at Karunanidhi) and founded the Anna Dravida Munnetra Kazhagam on 17 October 1972, renamed AIADMK in 1976. He was the first film actor to become an Indian CM (Tamil Nadu, 1977–87).
- **NTR founded the Telugu Desam Party** on 29 March 1982; it won the 1983 Andhra Pradesh election, making him the state's first non-Congress CM.
- **Vijay** founded Tamilaga Vettri Kazhagam on 2 February 2024, contesting its debut in the 2026 Tamil Nadu election. ⚠️ *A secondary source claims TVK won 108 seats in 2026 — treat that specific number as unverified pending ECI results.*
- **Pawan Kalyan** founded the Jana Sena Party on 14 March 2014 and became Deputy CM of Andhra Pradesh in June 2024 in the NDA coalition.

**The mechanism, and why it defeats a work axis head-on.** Tamil Nadu is the textbook case of cinema-as-pathway-to-legitimacy: the Dravidian movement first weaponized film scripts as ideology, then stars turned on-screen saviour personas into cult loyalty. The mechanism is emotional and familiarity-based — it mobilizes voters who would otherwise abstain, and, in the standard critique, "adulation gets mistaken for organisation, spectacle for strategy, charisma for ideology." The point for Naadi: **charisma and demonstrated work are not measured on the same axis, and charisma is the higher-bandwidth channel.** A voter feeling a decades-long parasocial bond with a star is not running a cost-benefit analysis on drain-resolution rates. A better scorecard does not out-compete that feeling.

**So the honest design goal is not to neutralize charisma — it is to make *work* legible as a separate, harder-to-fake axis, for the segment of voters and the class of races where work is what is actually on offer.** Charisma dominates the marquee (CM, marquee assembly seats). Work has room to matter most at the **ward** — smaller electorate, lower celebrity salience, more direct experience of whether the drain actually got fixed. This is another independent reason Naadi's ward altitude is the right one: it is the altitude where the charisma channel is weakest relative to the lived-experience channel. The durability test the literature offers is telling — a star who *also* builds a machine (MGR did) endures; most do not. Naadi's bet is that a work record is the machine an outsider can build without celebrity or money.

⚠️ **Held honestly:** this is a claim about *relative* salience at *one* altitude, not a claim that work beats charisma. Where a charismatic figure contests a ward, Naadi's record will likely lose to the feeling. The doc does not pretend otherwise.

---

## 5. The asymmetry hole, restated and stress-tested

[candidate-selection-economics.md](candidate-selection-economics.md) §6.2 flagged the fatal default: **the incumbent has a record; the challenger, by definition, does not.** A resolution record attached to *office-holders* is a substitute for the *incumbent's* brand-building spend and leaves the outsider facing the full ₹40 lakh — entrenching incumbents while appearing to hold them accountable.

Vouching-for-community-work is the proposed patch, and this doc is where it gets tested against that hole. The patch's logic: a **non-office-holder** can accumulate a resident-attested record (reported, escalated, followed up, was visibly the reason something got fixed) *without* holding office — so the challenger gets a record too. The India-Against-Corruption precedent (§2) is exactly this: reputation earned outside office, converted to a run.

**But §3 shows the patch has a leak precisely where it is needed most — though a smaller one than the first draft claimed.** The challenger's record depends on vouching (they have no official acts to point to, unlike an incumbent whose council resolutions are public record — see [representative-power-map.md](representative-power-map.md) §5.2), and vouching is the component with the residual collusion exposure. So the outsider's credential still leans on the softer input while the incumbent leans on hard official-record inputs. **The asymmetry is narrowed but not closed, and the residual runs the wrong way — the honest newcomer's credential is easier to attack than the incumbent's.**

⚠️ *Tempered 2026-08-21 by §3's revision.* The leak is real but bounded: because vouches are Aadhaar-anchored, the newcomer's vouchers are guaranteed to be **real, unique, ward-registered people**, not fabricated identities. So the newcomer's credential is exposed to *collusion* (a cadre honestly-falsely vouching), not to *sybil fabrication*. That is a materially harder attack to mount and a more defensible credential than "soft, collusion-exposed vouching" first implied. The finding stands — incumbents still start ahead — but it should temper §2's optimism less sharply than the first draft did.

---

## 6. Finding (load-bearing): the credential is real, the vouching is the ceiling

Pulling §2–§5 together:

- **The credential idea survives** (§2): civic records have launched outsiders (AAP the domestic proof), the tech is off-the-shelf (W3C VCs, Affinidi stack), and a legitimate public data spine exists (Form 26 / MyNeta).
- **The Aadhaar anchor collapses most of the sybil problem** (§3, revised): unlike the cold-start systems (PGP/BrightID/Gitcoin) that must manufacture uniqueness, Naadi inherits it — Anon Aadhaar's nullifier solves sybil by construction and locality is provable from the registered address. **The binding residual is collusion by real, ward-registered people** (bounded — "just politics," #17), plus the general "many registered at one address" electoral-roll gap Naadi inherits but does not create.
- **Residence-proven ward vs self-declared ward is a real fork** (§3.2): stronger against locality-faking, but with genuine privacy and inclusion costs — a dial to set deliberately, not a free win.
- **Charisma is not beatable, only side-steppable** (§4): a work axis competes only where celebrity salience is low — the ward — and even there loses to a charismatic local.
- **The asymmetry patch leaks toward the newcomer, but less than first drafted** (§5): the outsider leans on vouching, but Aadhaar guarantees those vouchers are real ward-registered people, so the exposure is collusion, not fabrication.

**Net:** Finding E's assertion is **upgraded from "unevidenced" to "evidenced-and-largely-workable, gated on two deliberate choices."** The choices are: (a) the residence-proof fork (§3.2), trading privacy/inclusion for locality integrity; and (b) accepting collusion + the address-stuffing gap as bounded, disclosed residuals rather than solved problems. This is a more optimistic verdict than the first draft's "conditional on unsolved vouching" — the Aadhaar anchor is the reason. If those choices are made well, the credential factory is real and is Naadi's most distinctive contribution to the supply side. **The thing to test before building is the collusion residual (§8 fork 1), not sybil.**

### 6.1 Product implications (candidate directions, not committed)

Maps to existing design artifacts, all logged — [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED:
- Person-attributed, portable civic record = `design/FEATURE-SET.md` P8 (already tagged v2) and US-11 "Carry my record" (`product/mockups/rep-record.html` shows a portable score across terms). The existing mockups already anticipate this; this doc supplies the evidentiary case and the vouching caveat they lack.
- **Separate fact from vouching in the data model.** Hard official-record inputs (resolved issues with government acknowledgement, escalation trails) carry weight on their own; resident vouches are a *distinct, visibly-weaker* signal shown as what they are, never blended into a single number that launders collusion into credibility (the anti-blend rule is the through-line to [rating-legibility-problem.md](rating-legibility-problem.md) §5).
- **Anchor identity and locality to Aadhaar (Anon Aadhaar), not to a bootstrapped trust graph** (§3.2) — this is the single design decision that turns sybil from an unsolved problem into a solved one and is already the documented citizen stack ([design/IDENTITY-ARCHITECTURE.md](../design/IDENTITY-ARCHITECTURE.md)). Decide the **residence-proven-ward vs self-declared-ward** fork explicitly (§3.2), and set the **area-lock length** (quarterly → up to annual) as a deliberate integrity/inclusion dial ([open-questions.md](../open-questions.md) #17).
- **Anchor vouching to pre-verified local issuers** (existing ward committees, RWAs, CSC operators — see [inclusivity-and-the-digital-divide.md](inclusivity-and-the-digital-divide.md) §5) rather than open peer-vouching, to raise the cost of the residual *collusion* attack.
- **Person-attribution is a one-way door.** It should be a deliberate, early decision, not discovered later — because it also moves Naadi toward the *threatening* side of [horizons.md](../horizons.md) §5's survival line: "helping people become viable challengers" reads very differently to an incumbent than "helping citizens report potholes."

---

## 7. Why this does not become a Naadi position

Consistent with [candidate-selection-economics.md](candidate-selection-economics.md) §7 and [electoral-system-constraint.md](electoral-system-constraint.md) §4. Naadi builds a **neutral credential rail** — earnable by anyone, of any party or none, incumbent or challenger — and does **not** endorse, rank, or promote the people who earn credentials on it. The moment Naadi is seen to be *manufacturing challengers for a side*, it fails the non-partisanship test ([open-questions.md](../open-questions.md) #6, existential) and crosses [horizons.md](../horizons.md) §5's serving-vs-threatening line at the worst possible angle. The mirror ([vision.md](../vision.md)) reflects work; it does not campaign for the worker.

---

## 8. Open forks

1. **Can vouching survive ward-scale *collusion*?** (§3.3) The load-bearing test — and, post-revision, the *only* sybil-family test that still matters, since Aadhaar solves fabrication. Design a vouching scheme (Aadhaar anchor + pre-verified issuers + cost-to-collude + fact/vouch separation) and red-team it against a party machine that organises a bloc of *real, ward-registered* cadres to vouch. If honest collusion cannot be held below a tolerable level, person-attribution should be dropped and the record kept as an incumbent-transparency tool only. → sharpens [open-questions.md](../open-questions.md) #6 and #17.
2. **Is "prior civic reputation" ever actually on the list of what cheap winners had?** (Ties to [candidate-selection-economics.md](candidate-selection-economics.md) §8 fork 2 / [open-questions.md](../open-questions.md) #13.) In the SEC-records desk exercise on winners who spent at/below the cap, does civic reputation ever appear as the substitute good, or is it always party ticket and caste bloc? If never, §2's AAP precedent is an outlier and Finding E weakens sharply.
3. **Does a work-credential move any votes where a charismatic candidate is also running?** (§4) The Metaketa null ([red-team-feasibility.md](red-team-feasibility.md) §1) already says information rarely moves vote choice; charisma is a stronger competitor than a leaflet. Is there *any* evidence a verifiable-work signal beats a parasocial bond, even at ward scale? Not found; worth a dedicated search before over-investing in the credential thesis.
4. **Can the record attach to the ECI/Form-26 entity without Naadi becoming a de-facto candidate-vetting authority?** Attaching to MyNeta-style official identity is powerful and also concentrates exactly the "who is a legitimate candidate" power Naadi should not hold. Ties to [open-questions.md](../open-questions.md) #15 (operator separation).
5. **The residence-proof fork, and the "many registered at one address" gap** (§3.2, §3.3). Decide residence-proven ward vs self-declared ward, measuring the privacy cost (ZK ward-membership disclosure) against the locality-integrity gain and the exclusion cost for the address-mismatched (renters, migrants). Separately, quantify how much of the electoral-roll's address-stuffing problem Naadi inherits — the honest target is "no worse than the roll," not "solved." This is a general-democracy gap Naadi should disclose, not claim to close; a legal/policy question more than a web-search one. Ties to [open-questions.md](../open-questions.md) #17 and #5 (privacy vs location).

---

## 9. Sources

*Vouching / attestation systems and failure modes:*
- Web of Trust failings — https://medium.com/@bblfish/what-are-the-failings-of-pgp-web-of-trust-958e1f62e5b7 · https://inversegravity.net/2019/web-of-trust-dead/ · "Challenging the Trustworthiness of PGP" — https://www.researchgate.net/publication/283083265_Challenging_the_Trustworthiness_of_PGP_Is_the_Web-of-Trust_Tear-Proof
- BrightID / GroupSybilRank — https://github.com/BrightID/BrightID-AntiSybil · Siddarth et al., "Who Watches the Watchmen?" Frontiers in Blockchain — https://www.frontiersin.org/journals/blockchain/articles/10.3389/fbloc.2020.590171/full
- Gitcoin / Human Passport, sybil resistance as spectrum — https://human.tech/blog/human-passport-proof-of-personhood-and-sybil-resistance-for-web3 · https://human.tech/blog/human-passport-x-gitcoin-grants-defending-gg23-with-model-based-sybil-detection
- Proof-of-personhood failure taxonomy (sybil/collusion/farming) — https://arxiv.org/pdf/2008.05300
- Sarafu / Grassroots Economics community currency (open dataset; no documented vouching-abuse case) — https://en.wikipedia.org/wiki/Sarafu-Credit · https://www.nature.com/articles/s41597-022-01539-4

*Civic reputation converting to office:*
- Aam Aadmi Party origins in India Against Corruption; founded 26 Nov 2012 — https://www.britannica.com/topic/Aam-Aadmi-Party · https://en.wikipedia.org/wiki/Aam_Aadmi_Party · https://www.britannica.com/biography/Arvind-Kejriwal
- MKSS / Aruna Roy / jan sunwai → RTI (movement-to-law, not movement-to-office) — https://en.wikipedia.org/wiki/Mazdoor_Kisan_Shakti_Sangathan · https://www.britannica.com/biography/Aruna-Roy
- Organizer-to-legislator (US): Karen Bass, CCAG — https://www.thenation.com/article/archive/organizer-elected-official/ · https://forgeorganizing.org/article/community-organizing-and-electoral-politics/
- RWA-to-corporator pathway (structurally provided, individual cases under-documented) — https://thebastion.co.in/politics-and/are-residential-welfare-associations-the-missing-key-in-urban-governance-models/

*Charisma / film-star pipeline (facts verified):*
- MGR / AIADMK (founded ADMK 17 Oct 1972, renamed AIADMK 1976; NOT DMK) — https://www.britannica.com/topic/All-India-Dravidian-Progressive-Federation · https://theprint.in/feature/aiadmk-founder-mgr-was-also-the-first-film-actor-to-become-a-chief-minister-in-india/586742/
- NTR / Telugu Desam Party (founded 29 Mar 1982) — https://www.britannica.com/topic/Telugu-Desam-Party · https://www.britannica.com/biography/Nandamuri-Taraka-Rama-Rao
- Vijay / TVK (founded 2 Feb 2024; 2026 seat count unverified) — https://en.wikipedia.org/wiki/Tamilaga_Vettri_Kazhagam · https://www.himalmag.com/tamil-nadu-election-superstar-vijay-tvk-dravidian-parties/
- Pawan Kalyan / Jana Sena (founded 14 Mar 2014; Dy CM 2024) — https://en.wikipedia.org/wiki/Jana_Sena_Party · https://www.outlookindia.com/national/pawan-kalyan-andhra-pradesh-deputy-cm-jana-sena-party-chandrababu-naidu-oath
- Cinema-as-legitimacy mechanism — https://en.wikipedia.org/wiki/Tamil_cinema_and_Dravidian_politics · https://www.businesstoday.in/elections/tamil-nadu/story/from-mgr-to-vijay-why-tamil-nadu-keeps-turning-film-superstars-into-political-giant-529615-2026-05-04

*Aadhaar anchor (the sybil/locality root — §3.2):*
- Naadi citizen identity stack (authoritative, internal) — [design/IDENTITY-ARCHITECTURE.md](../design/IDENTITY-ARCHITECTURE.md), [design/FLOWS.md](../design/FLOWS.md) §1/§3b, [design/DOMAIN-MODEL.md](../design/DOMAIN-MODEL.md), [design/TECH-BLOCKS.md](../design/TECH-BLOCKS.md)
- Anon Aadhaar (ZK proof over the UIDAI secure QR, with nullifier) — https://anon-aadhaar.pse.dev/ · https://github.com/anon-aadhaar/anon-aadhaar ⚠️ *verify exact URL before external citation*
- Aadhaar biometric de-duplication at enrolment (UIDAI) — https://uidai.gov.in/

*Verifiable Credentials + ECI affidavits:*
- W3C Verifiable Credentials Data Model 2.0 (Recommendation, 2025) — https://www.w3.org/TR/vc-data-model-2.0/ · https://www.w3.org/press-releases/2025/verifiable-credentials-2-0/
- ECI Form 26 candidate affidavit — https://www.insightsonindia.com/2019/03/06/all-about-form-26/ · https://www.shankariasparliament.com/current-affairs/changes-to-form-26-making-election-candidates-accountable · ECI PDF — https://ceodelhi.gov.in/WriteReadData/AFFIDAVIT(FROM26)(REVISED%20BY%20ECI).pdf
- ECI affidavit portal / ADR / MyNeta aggregation — https://affidavit.eci.gov.in · https://myneta.info · https://adrindia.org

---

*Status: draft · Created 2026-08-21 · **Revised 2026-08-21 after challenge from Chai** — §3 rewritten. The first draft reasoned by analogy from cold-start self-sovereign systems (PGP/BrightID/Gitcoin) and wrongly concluded vouching was an unsolved sybil problem; the correction is left visible because it is the finding. Naadi rides Aadhaar (Anon Aadhaar nullifier — already the documented citizen stack), so sybil is solved by construction and locality is provable from the registered address. The binding residual is *collusion* by real ward-registered people (bounded — "just politics") plus the general "many registered at one address" electoral-roll gap Naadi inherits but does not create. §6's verdict is correspondingly upgraded from "conditional on unsolved vouching integrity" to "largely workable, gated on the residence-proof fork (§3.2) and on holding collusion tolerable (§8 fork 1)." · Successor to [candidate-selection-economics.md](candidate-selection-economics.md) §6.2 (Finding E). Analysis of a constraint, not advocacy — §7 keeps Naadi a neutral credential rail, not a challenger-maker. Nothing here changes Naadi's architecture; §6.1 is candidate directions only and [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED. The MGR/AIADMK correction (§4) is deliberate — the common claim that MGR founded the DMK is wrong.*
