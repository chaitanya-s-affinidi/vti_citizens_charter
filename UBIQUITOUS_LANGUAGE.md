# Ubiquitous Language — Naadi

Canonical terminology for the Naadi project, extracted from `steering/*.md`, `steering/research/*.md`, and `steering/horizons.md`. Use these terms consistently; where the docs have drifted, this file states the canonical choice.

## Naadi core concepts

| Term | Definition | Aliases to avoid |
|------|-----------|-------------------|
| **Naadi** | The project itself — a decentralized civic accountability platform making local governance performance visible, measurable, and consequential. | — |
| **Ward** | Naadi's core unit of accountability — one local political/administrative jurisdiction, one representative, one dashboard, one accountability score. | Constituency, district (too coarse) |
| **The feedback loop** | The citizen → report → responsible official → resolution → electoral consequence cycle that India currently lacks; closing it is Naadi's stated purpose. | The loop, accountability cycle |
| **The four gaps** | The named root causes of the broken feedback loop: **no visibility**, **no traceability**, **no consequence**, **no protection** (`problem.md`). | Root causes (fine as a synonym, but always enumerate the four) |
| **The wedge** | The adoption mechanism: good-performing politicians will *want* Naadi because it lets them prove and advertise their performance — so adoption spreads through willing beneficiaries, not confrontation. | — |
| **The mirror framing** | Naadi's posture as strictly reflective, not coercive: "it shows governance its own reflection... what governance does with that reflection is its choice" (`vision.md`). Distinct from *consequence* — the mirror only shows; the ballot box (or a court, see **Electoral vs. judicial consequence**) delivers the consequence. | — |
| **The partner / improvement framing** | The single non-adversarial positioning strategy — government is the *beneficiary*, not the target — referred to across docs as "governance improvement" (`strategy.md`), "government as partner" (`landscape-analysis.md`), and "government as beneficiary" (`README.md`). Canonicalized here as one term; treat the three phrasings as synonyms of this, not as distinct ideas. | Anti-corruption framing (explicitly what this is *not*) |

## The Horizons framework

| Term | Definition | Aliases to avoid |
|------|-----------|-------------------|
| **Horizon (H0 / H1 / H2)** | One of three staged strategic postures graded by feasibility × survival-risk × fit with the partner framing (`horizons.md` §3). **H0 🟢 do-now** = government-as-partner visible service delivery (the shipping design). **H1 🟡 creep-carefully** = quiet grand-corruption detection (procurement red-flags, beneficial ownership graphs), parked behind un-park triggers. **H2 🔴 park** = AI-as-decision-maker / algorithmic governance, essentially never attempted as a decider. Always state the grade (🟢/🟡/🔴) when citing a Horizon outside `horizons.md` — `open-questions.md` #9–11 reference H1/H2 by name without it, which is not self-contained. | "Phase" (too generic — a Horizon carries a grade and a risk posture, a phase doesn't) |
| **The ratchet** | The property that a decentralized, un-deletable record can't be administratively starved the way RTI's Information Commissions were (see **RTI**, and the RTI-2019 amendment precedent). Named "the single hinge between best and worst case" (`horizons.md` §6) — it's what determines whether a government takeover of Naadi ends in **Government takeover (positive)** or **Co-optation** (worst case #1), because both are the *same handover event* differing only in whether the ratchet survives it. | Decentralization (too broad — the ratchet is decentralization's *specific job*, not the whole technology) |
| **Un-park trigger** | A dated, conditional gate that must be met before a parked Horizon (chiefly H1) becomes wise to attempt — e.g., N wards live and self-sustaining, an autonomous governance trust that survives the founder, a DPDPA-safe data posture, the **"Famous enough" threshold** met (`horizons.md` §4). Distinguishes a genuinely deferred decision from a dropped one. | "Condition," "prerequisite" (too generic) |
| **The Trojan-horse mechanic** | The 50-year strategic-creep metaphor (start innocuous, use tech officials don't understand, gradually gain influence). `horizons.md` §5 splits it into a **proven half** (plant-innocuous-seed → copyable ritual → coalition → generational ratchet, vindicated by **MKSS → RTI**) and a **fatal half** ("gain control" / "outsmart them out," historically fatal — no successful precedent). The fatal half is retired, not un-parked; see **Parked register** in `horizons.md` §7. | "The seed" alone (ambiguous — always specify proven-half or fatal-half) |

## Precedent & proper nouns

| Term | Definition | Aliases to avoid |
|------|-----------|-------------------|
| **MKSS** (Mazdoor Kisan Shakti Sangathan) | The 1990s Rajasthan daily-wage-worker movement that started with the innocuous ask "show us our wage records" and, ~15 years later, became the national RTI Act. Cited as the vindication of Naadi's seed-planting instinct. | — |
| **Jan sunwai** | MKSS's public-hearing ritual — villagers reading official muster-roll records aloud in public. Cited as the precedent "copyable ritual" model Naadi's ward resolution-score record is meant to emulate. | Social audit (related but not identical — jan sunwai is the ritual, social audit is the broader practice it fed into MGNREGA) |
| **NCPRI** (National Campaign for People's Right to Information) | The national coalition MKSS federated into — the precedent for how a local seed scales into national policy through coalition + elite allies, not through the original tool spreading on its own. | — |
| **RTI** (Right to Information Act, 2005) | India's national transparency law, MKSS/NCPRI's endpoint. Referenced as both a positive precedent (transparency law *can* pass) and a cautionary one (its Information Commissioners' independence was later stripped by the **RTI Amendment Act 2019**, and the enforcement mechanism — commissions — can be administratively starved without repeal). | — |
| **ProZorro / DoZorro** | Ukraine's public e-procurement system (ProZorro) and its citizen-monitoring layer (DoZorro). Cited as proof that H1-style procurement red-flag detection is *feasible* (30,000+ tender violations detected, ~$4bn) — but that detection, not consequence, is where it succeeds: only ~14% of flagged violations were fixed. The load-bearing evidence for "the prosecution chain is the bottleneck, not detection." | — |
| **Metaketa I** | A set of seven preregistered RCTs across six countries (~24,000 subjects) testing whether nonpartisan voter-information campaigns change vote choice — found a precise **pooled null**. The key countervailing evidence to the Brazil/Delhi positive results; the mechanism is conditional, not universal (see **RCT**, **Pooled null**). | — |
| **CDPI** | Ambiguous even within its own source doc: "Centre for Digital Public Infrastructure" *or* "Collaborative Data Platforms Initiative," depending on context — a government-backed Indian think tank floated as a possible government-engagement pathway. Flag the ambiguity when citing it; don't assume one expansion without checking `research/cdpi-india.md`. | — |

## Legal / org structure

| Term | Definition | Aliases to avoid |
|------|-----------|-------------------|
| **Trust (legal structure)** | The candidate Indian legal-entity type for Naadi's non-profit — recommended starting structure over Section 8 company or Foundation (`protection-model.md`), due to founder-liability and governance tradeoffs. | — |
| **The trust (governance body)** | The specific non-partisan governance body that must exist and *survive the founder's departure* — an H1 un-park trigger and open question #1 (Leadership). Distinct from the legal-structure sense above even though it's the same word. | — |
| **Trust Task(s)** | A specific named spec (from Trust-Over-IP) — e.g. `naadi:report-issue`, `naadi:acknowledge-issue` — defining the citizen↔official civic workflow as signed documents (`affinidi-integration.md`, `research/trust-tasks-sedi.md`). | — |
| **Trust infrastructure** | The generic sense — verifiable, cryptographically-backed infrastructure for establishing trust between parties (Affinidi VTI and similar). Not a specific legal entity or spec — the broadest of the four "trust" senses. | — |
| **FCRA** (Foreign Contribution Regulation Act) | Indian law restricting NGOs' ability to receive foreign funding — cited as a risk factor pushing Naadi toward a domestic funding model. | — |
| **DPDPA** (Digital Personal Data Protection Act, 2023) | India's data-protection law. Framed both as a compliance obligation (an H1 un-park trigger: "DPDPA-safe data posture") and a positioning opportunity ("DPDPA-native civic platform"). | — |
| **Section 8 company** | An alternative Indian legal-entity type to a Trust — more compliance burden, limited liability, considered as a later conversion target if institutional partnerships require it. | — |

## Tech / identity

| Term | Definition | Aliases to avoid |
|------|-----------|-------------------|
| **ZKP identity** (zero-knowledge-proof identity) | The mechanism meant to let a citizen prove ward-residency/citizenship without revealing their identity. **Important caveat, baked into this definition rather than left as a contradiction:** the earlier architecture docs (`architecture.md`, `protection-model.md`) describe this as fully protective ("no PII stored"); the later, more honest docs (`open-questions.md` #5, `horizons.md` §5) correct this — location is often inferrable from report content, and decentralization "protects the ledger, not the people" (Tornado Cash developers were jailed despite the immutable contract running fine; ~99 RTI activists were killed despite the transparency right staying durable). **Treat ZKP identity as partial, aspirational protection, not an airtight guarantee** — and note it's exactly the anti-attribution property that IT Rules 2021 originator-traceability mandates are designed to defeat. | "Anonymous reporting" (overstates the guarantee) |
| **DID** (Decentralized Identifier) | A self-sovereign identifier not issued or controlled by a central authority — the identity primitive under ZKP identity and the Trust Tasks spec. | — |
| **Verifiable Credential** | A cryptographically signed claim (e.g. "this person lives in Ward 12") that can be independently verified without contacting the issuer. | — |
| **Selective disclosure** | The ability to reveal only part of a Verifiable Credential's claims (e.g. prove ward residency without revealing name or exact address). | — |
| **DIDComm** | The messaging protocol used for exchanging DIDs/Verifiable Credentials between parties (citizen, official, Naadi platform). | — |

## Research-methodology jargon

| Term | Definition | Aliases to avoid |
|------|-----------|-------------------|
| **RCT** (Randomized Controlled Trial) | The gold-standard causal-inference method: a population is split *randomly* into a treatment group and a control group, so any outcome difference is attributable to the intervention itself, not a hidden confound. "RCT-grade evidence" in these docs means *demonstrated by experiment*, not asserted — e.g. the Brazil audit study and the Delhi report-card study. Defined inline in `horizons.md` §2; this entry is the canonical reference. | "Study," "research" (too generic — RCT specifically means randomized assignment) |
| **Pooled null / null result** | A statistical finding that, averaged across many studies (e.g. Metaketa I's seven RCTs), an intervention showed *no* measurable effect. The key counterweight to the positive Brazil/Delhi results — it's why the docs describe the electoral-consequence mechanism as *conditional*, not universal. | "It doesn't work" (overstates — a null across pooled studies doesn't mean every context fails, just that the average effect isn't distinguishable from zero) |
| **Preregistered** | A study whose hypotheses and analysis plan were locked in before data collection, guarding against p-hacking. Used to bolster the credibility of Metaketa I's null finding specifically because it wasn't fished for after the fact. | — |
| **Confidence / source-quality grading** | The research docs' convention (`research/red-team-feasibility.md`, `research/trust-tasks-sedi.md`) for grading how much weight a citation deserves — Tier 1 (academic/peer-reviewed) vs. Tier 2–3 (eval reports, NGO/press), with High/Medium/⚠️ confidence flags. Apply this convention when adding new sourced claims to any Naadi doc. | — |
| **Pareto improvement** | An outcome where at least one party is better off and none worse off — used to describe the Andhra Pradesh biometric-smartcard RCT as a rare case with no downside. | — |
| **Free-rider problem** | The economic reason individuals underinvest in collective-action efforts like civic reporting: the benefit (a functioning feedback loop) is a public good, but the cost (time, risk of retaliation) is borne privately. | — |

## Governance / policy jargon

| Term | Definition | Aliases to avoid |
|------|-----------|-------------------|
| **Capture** *(always qualify — see Flagged ambiguities)* | Used in three distinct, non-equivalent senses in these docs. Never use bare "capture" — always specify: | — |
| **— Political capture** | One political faction weaponizing or dominating the platform against rivals (`open-questions.md` #6, "Platform Capture"). | Platform capture |
| **— State capture** | The government co-opting, administratively starving, or forking the initiative itself — the RTI-2019-amendment pattern (`horizons.md` §4 "surviving one election cycle uncaptured," §7 "co-opted into legibility"). | Institutional capture, regulatory capture |
| **— Model capture** | Whoever controls an AI model's weights/training data/objective being corrupted or centralizing power (`horizons.md` §3: "gets captured in about a week"). | — |
| **Electoral vs. judicial consequence** | The distinction between accountability delivered by voters at the ballot box vs. by courts/prosecution. `problem.md` uses bare **"consequence"** to mean electoral consequence by default (its original, narrower context); `horizons.md` widens and explicitly contrasts the two, arguing Naadi should route consequence through the electoral channel because the judicial one is captured. **Outside `problem.md`'s original context, always qualify — "electoral consequence" or "judicial consequence," never bare "consequence."** | — |
| **Clientelism** | Politics based on patronage exchange (votes for favors, protection, jobs) rather than performance. Named as the ceiling Naadi's visibility mechanism cannot overcome on its own. | — |
| **Quid-pro-quo / vote-buying** | Transactional electoral exchange (cash, liquor, favors for votes) — descriptive, not formally defined in the docs, but used consistently in this sense. | — |
| **Principal-agent problem** | The governance-economics problem of an agent (a bureaucrat, or an algorithm) not perfectly serving the principal's (citizen's) interest. Used to argue that AI-as-decider doesn't solve corruption — it just relocates who controls the agent. | — |
| **Information asymmetry** | The implicit conceptual backbone of Naadi's entire thesis ("the system rewards bad behavior because information is hidden," `vision.md`/`problem.md`) — never named verbatim in the docs, but it's the textbook term for what they describe. | — |
| **Function creep** | A capability or system expanding beyond its original stated purpose (e.g. Aadhaar: voluntary inclusion tool → near-mandatory linkage). Not named verbatim but is exactly what the "strategic-creep" discussion (`horizons.md` §4) is describing — cite this term when discussing Horizon staging risk. | — |
| **Proportionality** (legal test) | The Indian constitutional-law test for whether a state restriction is a justified, minimal means to a legitimate end — the basis on which the Supreme Court struck the 2018 crypto banking ban and Aadhaar §57 (*Puttaswamy*). | — |
| **Traceability mandate** | The IT Rules 2021 requirement that platforms be able to identify a message's original sender — explicitly named as the legal mechanism designed to defeat Naadi's anti-attribution / ZKP identity model. | — |
| **Burden-of-proof inversion** | A citizen presumed to owe a debt or be at fault unless they can disprove it, rather than the state proving the claim — the core harm in Australia's Robodebt scheme, cited as a reason H2 (algorithmic governance) is parked. | — |
| **Beneficial ownership (BO)** | The real natural person(s) who ultimately own or control a legal entity — relevant to detecting shell-company corruption in procurement; an H1 detection technique. | — |
| **Benford's law / red-flag analytics** | A statistical test on the distribution of leading digits, used to flag anomalous or fabricated numeric data (bids, invoices) as a corruption-detection heuristic — another H1 technique. | — |
| **Exclusion error** | A legitimate beneficiary wrongly denied access or service by an automated/biometric system (e.g. ~20% exclusion in Aadhaar-linked PDS in some areas) — the central documented harm cited against H2 (algorithmic gatekeeping). | — |
| **Algorithmic governance** | Automated systems making binding allocation or eligibility decisions instead of humans — precisely what H2 refuses to become; if AI re-enters, it's only ever as an *auditor* of others' algorithms, never a decider. | AI-as-decider (fine as an informal synonym, but "algorithmic governance" is the term used when citing the SyRI/Robodebt/Aadhaar-PDS precedents) | 

## Relationships

- An **Un-park trigger** gates exactly one **Horizon** (H0 needs none; H1 and H2 each have their own).
- **The ratchet** determines the outcome of the *same* handover event — whether it lands as **Government takeover (positive)** or **Co-optation** (the most likely worst case) depends solely on whether the ratchet survives.
- **The Trojan-horse mechanic**'s proven half is evidenced by **MKSS → NCPRI → RTI**; its fatal half is evidenced by the **RTI Amendment Act 2019** hollowing out the very right that path produced.
- **ZKP identity** is meant to prevent **Political capture**'s sharpest form (a citizen reporter being individually targeted) — but per the caveat above, it protects the record, not the reporter, so this only holds for aggregate/bulk signals, not individual whistleblowing.
- **RCT**-grade evidence (Brazil, Delhi) supports **Electoral consequence**; **Metaketa I**'s pooled null is the caution that this only fires under specific conditions (credible channel, viable alternative, non-clientelist race) — see `horizons.md` §2's three constraints.
- **The trust (governance body)** must exist independent of any single patron before **H1** un-parks — this is the same lesson Porto Alegre's participatory budgeting teaches in reverse (it died when its patron party lost power).

## Example dialogue

> **New volunteer:** "So if Naadi starts doing corruption detection with beneficial-ownership graphs, isn't that just... corruption fighting? Why not go all in now?"
> **Team member:** "That's **H1** — quiet grand-corruption detection — and it's graded 🟡, not 🟢. It's parked behind **un-park triggers**: we need N wards live, **the trust** established independent of any founder, and a DPDPA-safe posture first. Jump straight there and we risk **state capture** before we're 'famous enough' to make suppression costly."
> **New volunteer:** "But doesn't the encryption protect us either way?"
> **Team member:** "Careful — **ZKP identity** protects the *ledger*, not the *reporter*. If a lever ever points at removing a specific official, we're relying on aggregate signal, not individual whistleblowing, precisely because the tech can't protect a person the way it protects a record."
> **New volunteer:** "How do we even know visibility changes votes? Isn't that just hopeful thinking?"
> **Team member:** "It's **RCT**-grade — Brazil and Delhi both ran actual randomized studies and found it works. But don't oversell it: **Metaketa I** pooled seven similar studies and found a **null result**. The mechanism only fires under specific conditions — credible channel, a viable alternative candidate, and it has to cut through **clientelism**. That last one is Naadi's ceiling, not something visibility alone fixes."
> **New volunteer:** "And if a rival party tries to weaponize the dashboard against the other side?"
> **Team member:** "That's **political capture** — different animal from **state capture**. We watch for both, but they need different defenses: political capture is about platform governance rules; state capture is about **the ratchet** surviving administrative starvation, RTI-2019-style."

## Flagged ambiguities

1. **"Capture" is used in three non-equivalent senses** — political capture (a faction weaponizing the platform), state capture (the government co-opting/starving the initiative), and model capture (whoever controls an AI model's weights). **Recommendation: never use bare "capture" — always qualify with one of the three.**
2. **"Consequence" shifts referent.** `problem.md` uses it to mean *electoral* consequence by default (its original narrow context). `horizons.md` widens this and explicitly contrasts "electoral vs. judicial" consequence, and later uses it as a *routing* concept ("consequence routed to elections + journalism, never courts"). **Recommendation: outside `problem.md`'s original context, always say "electoral consequence" or "judicial consequence," never bare "consequence."**
3. **ZKP identity's protective claim is inconsistent across time** — early docs (`architecture.md`, `protection-model.md`) present it as airtight; later docs (`open-questions.md` #5, `horizons.md` §5) correct this to "protects the ledger, not the people." **Recommendation: treat the later docs as canonical and current; the glossary entry above bakes the caveat directly into the definition rather than presenting both as equally valid.**
4. **"Trust" is overloaded four ways** — the legal entity type, the governance body, the Trust Tasks spec, and generic trust infrastructure. **Recommendation: always use the qualified form ("the trust" for governance body, "Trust (legal structure)," "Trust Task(s)," "trust infrastructure") — never bare "trust" when the sense isn't obvious from context.**
5. **"Partner/improvement framing"** appears as three near-synonymous phrasings ("governance improvement," "government as partner," "government as beneficiary") across `strategy.md`, `landscape-analysis.md`, `README.md`. **Recommendation: use "the partner/improvement framing" as the canonical term going forward; treat the three phrasings as historical synonyms, not distinct concepts.**
6. **H0/H1/H2 grading (🟢/🟡/🔴) isn't portable.** It's defined only in `horizons.md`, but `open-questions.md` #9–11 reference H1/H2 by name without repeating the grade — a reader landing only on `open-questions.md` won't know H1 is "creep-carefully" rather than fully live. **Recommendation: when citing a Horizon anywhere outside `horizons.md`, restate its grade inline (e.g. "H1 (🟡 creep-carefully)") rather than assuming the reader has `horizons.md` open.**
