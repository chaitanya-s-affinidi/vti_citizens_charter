# Red-Team: Will Naadi Actually Work?

**An independent, evidence-graded stress-test of Naadi's decided direction. Brutal by request — where the venture is dreaming, this says so; where the evidence backs it, this says that too.**

| Field | Value |
|-------|-------|
| Date | 2026-07-21 |
| Researcher | Chai (AI-assisted) |
| Depth | Standard (~15 sources) |
| Status | Raw |
| Scope | Feasibility only. Does **not** re-litigate mission/vision/architecture (those are decided). Tests whether the theory of change *holds*. |
| Sources | Metaketa I (Science Advances 2019); Banerjee-Pande (2011); Ferraz-Finan (QJE 2008); Björkman-Svensson (QJE 2009 + AEJ 2017); Kosack-Fung (2014); Lindstedt-Naurin (2010); Joshi (2013); Vaishnav (2017) + ADR; Muralidharan-Niehaus-Sukhtankar (AER 2016); Drèze-Khera et al (EPW 2017); Pak et al (2017); IPaidABribe evaluations; Ushahidi Haiti eval; Chaturvedi (2016) |

> **Provenance / honesty note:** All studies, authors, venues, years, and *directions of effect* below are accurate. A handful of *precise magnitudes* (flagged with `~` and a ⚠️) come from specific paper tables and should be checked against source PDFs before being locked into any external-facing document. This is a `Raw` research doc — treat exact numbers as indicative, directional findings as solid.

---

## 0. The one-line verdict

**Naadi is not dreaming about the venture. It is at risk of dreaming about the *mechanism*.**

The best aggregate evidence says *"show voters the performance data and they'll punish/reward politicians"* is, on average, **false** — a precisely-estimated null. But Naadi's *actual* written strategy already sidesteps the naive version of that mechanism (it centres political amplifiers and media, not citizen virtue). So the venture's canon is smarter than the hope Chai voiced out loud. The danger is drift *back* toward the naive mechanism. **Buildable — but only as the narrow, media-amplified, election-timed, competitive-race version. Not as a gamified citizens-rise-up-to-save-democracy platform.**

---

## 1. The base rate is a null (read this first)

The single most important, most inconvenient fact for any transparency-accountability venture:

**Metaketa I** — seven *preregistered* RCTs across six developing countries (incl. Indian sites), ~24,000 subjects, each privately giving voters credible nonpartisan performance/corruption information about incumbents before an election — found a **precise pooled NULL on incumbent vote choice.** In the authors' words: *"We find no evidence overall that typical, nonpartisan voter information campaigns shape voter behavior."* No individual study was significant on vote share; turnout was also ~null (Dunning, Grossman, Humphreys, Hyde, McIntosh, Nellis et al., *Science Advances* 5:eaaw2612, 2019).

> ⚠️ Exact pooled coefficient (~a fraction of a percentage point / ~0.02 standardized) should be verified against the *Science Advances* Fig. 2 / book Ch. 1 before external citation. The *direction* (null) is not in doubt.

**Implication for Naadi:** the naive theory of change — *make it visible → voters act → politicians improve* — is exactly the theory that just failed seven coordinated field tests. Any pitch, PRD, or investor conversation that leans on "information → accountability" as if it's obvious is starting from a losing prior. **The burden is on Naadi to be one of the exceptions, and the literature is precise about what the exceptions require (Sections 2 & 4).**

---

## 2. The core bet, tested — the *conditional* good news

The mechanism is not dead. It works — under specific conditions Naadi must engineer, not assume.

- **Banerjee, Kumar, Pande & Su (2011), Delhi State Assembly.** Newspaper report cards on incumbent MLAs (attendance, spending, comparative candidate criminal records) in randomized slum jurisdictions: **turnout ~+3–4 pp**, **cash/liquor vote-buying fell materially**, and **vote share rose for high-performers and fell for low-performers** — information *sharpened selection* rather than blanket-punishing incumbents. ⚠️(working paper; magnitudes verify-before-print.) *This is Naadi's exact hypothesis, run as an RCT, in India — and it worked.* But note the conditions: info was **credible (newspaper), comparative, locally salient, in a competitive race.**
- **Ferraz & Finan (2008), "Exposing Corrupt Politicians," QJE 123(2):703–745.** Brazil's random pre-election corruption audits cut reelection of corrupt mayors (≈**−7 pp at 2 violations**, larger at 3+). Decisive detail: **the effect roughly *doubled* where a local radio station existed.** Publicity, not disclosure, did the work.

**Reconciling Delhi/Brazil (works) with Metaketa (null):** effects appear only when information is **credible + comparative + salient + broadcast through media, in a competitive race with a real sanctioning channel.** Strip any leg and you regress to the null. Naadi's whole feasibility rides on *reliably manufacturing all of those conditions at once* — which most real settings don't have.

**Grade: CONDITIONAL.** The bet can win, but only in the narrow regime. The average outcome is nothing.

---

## 3. The citizen-as-touchpoint assumption — half-dreaming

Chai's spoken theory of change: *citizens see corruption → gamification makes them lean in → they act to "save themselves or save democracy."* Graded honestly:

**What the evidence KILLS:**

- **"If voters could see, they'd act" — largely false, and Indians are the proof.** Voters *already* see: ADR/MyNeta publishes every candidate's criminal record. Yet MPs with pending criminal cases rose **~30% (2009) → 34% (2014) → 43% (2019) → ~46% (2024)** (ADR affidavit analyses). Milan Vaishnav (*When Crime Pays*, Yale, 2017) shows criminality is often an **electoral *asset*** (criminal candidates historically ~**3× more likely to win**), because in a weak-state/patronage context voters **rationally** pick the strongman who can deliver protection, jobs, and group benefits the absent state can't. **Visibility is not the missing input.** This is the deepest cut in this document — see §7.
- **"Save democracy" as a motivator ≈ zero mobilization.** Classic **free-rider problem**: benefits are a public good, costs (time, and in India, *risk*) are private. Civic accountability is low-frequency (elections every 5 yrs), diffuse-benefit, and personally risky — the exact profile where gamification is weakest.
- **Gamification/portals drive reporting, not accountability.** FixMyStreet Brussels (Pak, Chua & Vande Moere, *J. Urban Technology* 24(2), 2017; 30,041 reports) found participation **skews to higher-capacity, not highest-need** users — the collective-action problem made visible. Ushahidi Haiti (Morrow et al., 2011) delivered visibility but a **broken feedback loop** — reports never traced to response. IPaidABribe's one real win (Bangalore transport re-engineering its licence process) came from **a capable NGO intermediary converting data to policy**, not from the crowd. Engagement without a sanction channel yields **dashboards, not levers.**

**What SURVIVES:**

- **"Save *myself*" (concrete, local self-interest)** — *my* road, *my* ration, *my* ward's missing drain — is a real motivator where "save democracy" is not. Naadi's ward/project-level altitude is correct for this.
- **The Delhi RCT** proves the mechanism fires *at the margin* when info is concrete, local, comparative, and election-timed.

**Internal-contradiction flag (the most useful line in this doc):** Chai's spoken version contradicts **Naadi's own `strategy.md`**, which already says *"Citizens are the **data source**... Parties/journalists are the **amplifier**. The app doesn't need mass citizen adoption to create pressure."* **The written strategy is correct and the spoken hope is the naive trap.** Keep the strategy; discard the "gamified citizens save democracy" framing. The venture is smarter than the pitch.

**Grade: FANTASY** (mass-citizen mobilization / "save democracy") / **CONDITIONAL** (self-interested reporting as a data-collection layer).

---

## 4. Where the aggregate evidence turns brutal

The whole *category* has a disappointing track record, and it's worth Naadi internalizing the *reasons*, because they are a design spec in disguise.

- **The flagship "scorecards work" study partly self-refuted.** Björkman & Svensson's *Power to the People* (QJE 124(2), 2009) reported a stunning **~33% drop in under-5 mortality** from community scorecards. Their own **2017 follow-up** (*AEJ: Applied*) found the **information-only arm produced no significant effects** — the *facilitated collective action*, not the information, drove results — and the headline effect **did not replicate at scale.** Information alone was inert.
- **Transparency is necessary-but-insufficient, and the conditions are specific:**
  - **Lindstedt & Naurin (2010), IPSR 31(3):301–322** — transparency cuts corruption only with a **publicity condition** (free press + literacy so info spreads and is understood) **and** an **accountability condition** (elections to sanction). Also: **"agent-controlled" transparency** (institutions disclosing on themselves) is weaker than a **free press.** → Naadi's government-dashboard partnership is *agent-controlled*; the media/amplifier layer is what gives it teeth.
  - **Kosack & Fung (2014), Annual Review of Pol. Sci. 17:65–87** — 11/16 targeted-transparency programs "relatively successful," but overall "frustratingly mixed"; success requires **collective-action possibility + official willingness to respond + intact implementation chain.**
  - **Joshi (2013), Development Policy Review 31(S1)** — service-delivery impact "mixed"; the transparency→accountability link is *"often largely assumed."*
- **Backfire / weaponization is not hypothetical.** Accountability scores are capturable: **selective enforcement** (agencies pursue opponents while incumbents' cases stall — a documented pattern), and **astroturf/troll-farm amplification** (Swati Chaturvedi, *I Am a Troll*, 2016; plus the India WhatsApp-misinformation literature). A public "score" is a manipulation surface: score my opponent, inflate my own, drown signal in noise. **Adversarial robustness and data provenance are day-1 requirements, not v2 features.**

**Grade for the category prior: FANTASY unless conditioned.** The conditions above *are* the buildable path (§9).

---

## 5. Transparency vs disintermediation — Naadi watches; the thing that works *deletes*

The one intervention class that reliably cut Indian corruption did it by **removing the discretionary human touchpoint**, not by watching it:

- **Muralidharan, Niehaus & Sukhtankar (2016), "Building State Capacity," AER 106(10):2895–2929.** Biometric Smartcards for MGNREGS/pensions in Andhra Pradesh (RCT, ~19M people): payments **17–29% faster** (~22 min less per collection, 5.8–10 days sooner), **NREGS leakage down 12.7 pp — a 41% cut vs control** (pensions −47%), quasi-ghost beneficiaries down, **no loss of access**, ~90%+ preference — a rare Pareto improvement. It worked because money moved bank-to-bank via biometric auth; **there was no clerk left to bribe.**
- **The same mechanism's dark side — and the *same authors* proved it.** When Muralidharan, Niehaus & Sukhtankar studied *mandatory* biometric authentication (ABBA) in Jharkhand's PDS (NBER WP 26744, 2021), they found *"corruption fell but with substantial costs to legitimate beneficiaries, **1.5–2 million of whom lost access**,"* with harm driven **by how the transition was managed** (mandatory/abrupt, no fallback) — not the tech itself. Corroborated by Drèze, Khera et al. (2017), *"Aadhaar and Food Security in Jharkhand: Pain without Gain?"* (EPW 52:50): **~20% of cardholders shut out in an average month**, transaction failures ~5× higher, and **no gain against the real (quantity) fraud** (entitlements received ~93% vs 94%) — plus reported, contested hunger deaths (the widely-cited Santoshi Kumari case, Simdega, Sept 2017; activist tallies of ~25–42 exclusion-linked deaths). **Deleting the touchpoint reduces corruption *and* creates exclusion — two faces of one mechanism, and severity is set by implementation choices (incremental + fallback vs mandatory + abrupt).**

**Where this leaves Naadi:** Naadi is a **watching** tool, and watching is exactly what scored a null in Metaketa. Its Phase-3 verifiable audit trail edges toward the structural/disintermediating end, but that's years out. **Honest framing: Naadi does not remove discretion; it hopes to make discretion *electorally costly*** — which throws it right back onto the §2 conditions (media + competitive race + sanction). It should not claim DBT-style corruption reduction; that's a different, structural lever.

**Grade: CONDITIONAL.**

---

## 6. The amplifier & anti-capture pillars — best element, weakest element

- **Amplifier strategy (opposition, aspiring councillors, journalists, RTI activists — `strategy.md`): BUILDABLE.** This is Naadi's single best idea and it is **directly validated** by the evidence: publicity is the load-bearing variable (Ferraz-Finan doubles with radio; Lindstedt-Naurin's publicity condition; Kosack-Fung's implementation chain). Amplifiers with skin in the game supply exactly the "publicity + sanction" legs the null-producing campaigns lacked. **Lean harder here.**
- **"Improvement, not anti-corruption" framing + government-as-beneficiary (Aadhaar playbook): BUILDABLE (framing) / CONDITIONAL (execution).** Framing reduces backfire and is smart. But the playbook is **gated on two unresolved existential inputs** — `open-questions.md` #1 (a credible non-partisan champion) and #2 (CM/PM-level air cover). Both are rare, high-variance, and outside Naadi's control. Aadhaar had a Nilekani *and* a PM personally inviting him; that's a lottery win, not a plan.
- **Non-partisan / anti-capture / "weaponizable by all parties equally" (`open-questions.md` #6, #7): CONDITIONAL → this is the weakest link.** "Equally threatening to everyone" is an *unstable equilibrium* — the §4 weaponization evidence says the best-resourced incumbent games it first, and the moment one party is seen to benefit, the other side rejects it (Naadi's own #6 says as much). This is more fragile than the vault currently treats it. **Provenance, adversarial-robustness, and a pre-decided first-takedown response (#7) are existential, not deferrable.**

---

## 7. State capacity & the Vaishnav ceiling — the blind spot

Two structural constraints the vault under-weights:

1. **The state must be *able* to respond.** Kosack-Fung: transparency needs a **responsive official + intact implementation chain.** A visibility tool pointed at a ward whose administration *cannot* fix the drain (no funds, no staff, no authority) produces a well-documented list of unfixed drains — visibility theatre. **Naadi's value is capped by the partnered Commissioner's actual state capacity.** Pick partners who can deliver, or the loop never closes.
2. **The Vaishnav ceiling (the deepest cut).** Where clientelism and weak state capacity make a "criminal" strongman the *rational* vote, more visibility **does not move the outcome** — voters are optimizing for something Naadi's score doesn't measure (protection, patronage, group security). Naadi currently has **no answer** for the wards where its target politicians are popular *because* of, not despite, the behavior Naadi exposes. **Mitigation: target competitive, lower-clientelism *urban* wards first** — which Naadi's candidate cities (Indore, Surat, Vizag, Bhopal) partly are — and be explicit that Naadi will underperform in patronage strongholds.

---

## 8. Verdict table

| Naadi pillar | Verdict | The condition / the kill-reason |
|---|---|---|
| Core bet: visibility → incentive → behavior, via elections | **CONDITIONAL** | Base rate is *null* (Metaketa). Fires only with credible + comparative + salient info + **media publicity** + competitive race + a sanction channel. |
| Amplifier-first adoption (parties/journalists/RTI, *not* mass citizens) | **BUILDABLE** | Naadi's best element; publicity is the load-bearing variable in every study that worked. Lean harder. |
| Framing as "improvement," govt-as-beneficiary | **BUILDABLE** | Reduces backfire; aligns incentives. Sound. |
| Mass citizen mobilization / "save democracy" | **FANTASY** | Free-rider + engagement decay + Metaketa null. Naadi's own strategy already rejects it — keep rejecting it. |
| "Dopamine hit" gamification (as a *data-collection* layer) | **CONDITIONAL** | OK to bootstrap reporting; participation skews to high-capacity users (FixMyStreet); won't manufacture a movement. Don't rely on it for accountability. |
| Aadhaar playbook: champion + CM/PM air cover + eventual govt absorption | **CONDITIONAL** | Strategically right but high-variance; gated on unresolved `open-Q#1` & `#2`, both rare and exogenous. |
| Non-partisan / anti-capture / "weaponizable by all equally" | **CONDITIONAL (weakest link)** | Unstable equilibrium; weaponization evidence is brutal. `open-Q#6/#7` are existential. Needs provenance + adversarial robustness day 1. |
| Watching vs disintermediation (Naadi watches) | **CONDITIONAL** | Watching = the null. Only becomes structural at Phase-3 verifiable trails (years out). Don't claim DBT-style corruption cuts. |
| One-ward MVP: correlate accountability score ↔ vote share | **BUILDABLE as an experiment, with a caveat** | n=1 election can't prove causation (`open-Q#8`). To mean anything it must be a **randomized** design (randomize which wards get report cards), à la Banerjee-Pande. |
| Voters who *knowingly* choose "criminals" (Vaishnav) | **UNADDRESSED THREAT** | Visibility doesn't touch it. Biggest blind spot. Target competitive urban wards; concede the patronage ceiling. |

---

## 9. What the evidence says to actually build

The version that survives the red-team is *narrower and more disciplined* than the vault's current spread — and it's close to Naadi's own MVP, which is validating:

1. **Build the Banerjee-Pande model, not a civic-virtue platform.** Credible + comparative + *locally salient* incumbent performance info, **delivered through media/amplifiers**, **at election time**, in **competitive** local races. That is the only configuration with RCT support.
2. **Make media/publicity the core distribution channel, not an afterthought.** It is the load-bearing variable in every study that worked (Ferraz-Finan's radio; Lindstedt-Naurin's publicity condition). Naadi's amplifier layer *is* this — resource it first.
3. **Design the MVP as a real randomized experiment.** Randomize report-card wards vs control so the score↔vote-share link is *causal*, not correlational (`open-Q#8`). A one-ward before/after is uninterpretable and will convince no patron.
4. **Assume adversarial capture on day 1.** Data provenance, anti-astroturf, non-partisan governance rules, and a pre-drafted first-takedown response (`open-Q#6/#7`). These are existential, not v2.
5. **Only point the tool where the state can respond.** Partner Commissioners with real capacity + authority to fix things; else the loop never closes (Kosack-Fung).
6. **Concede the Vaishnav ceiling explicitly.** Sequence into competitive, lower-clientelism urban wards (Indore/Surat/Vizag/Bhopal fit); don't pretend Naadi works in patronage strongholds.
7. **Stop selling "information → accountability" as obvious.** It's a *losing* prior after Metaketa. Sell the *conditioned* version — and let this document be the reason you can defend it to a skeptic.

---

## 10. Source Assessment

| Source | Tier | Confidence | Note |
|---|---|---|---|
| Dunning et al., Metaketa I — *Science Advances* 2019 | 1 (academic, preregistered meta-analysis) | High (direction) / ⚠️ (exact coefficient) | The decisive base-rate null. |
| Banerjee, Kumar, Pande & Su 2011 (Delhi RCT) | 1 (academic, working paper) | High (direction) / ⚠️ (magnitudes) | Naadi's hypothesis, tested in India, positive. |
| Ferraz & Finan 2008, *QJE* | 1 (academic, peer-reviewed) | High | Media-amplification finding is key. |
| Björkman & Svensson 2009 *QJE* + 2017 *AEJ:Applied* | 1 (academic) | High | Flagship result partly self-refuted; info-alone inert. |
| Kosack & Fung 2014; Lindstedt & Naurin 2010; Joshi 2013 | 1 (academic reviews) | High | The "necessary-but-insufficient" conditions. |
| Vaishnav 2017 + ADR affidavit data | 1–2 (academic book + reputable NGO data) | High (thesis) / Med (2024 exact %) | The deepest structural cut. |
| Muralidharan, Niehaus & Sukhtankar 2016, *AER* (AP Smartcards) | 1 (academic) | High | Disintermediation works (−41% leakage). |
| Muralidharan, Niehaus & Sukhtankar 2021, *NBER WP 26744* (Jharkhand ABBA) | 1–2 (working paper, same authors) | High | Same authors found the harm: 1.5–2M lost access. Powerful because it's the pro-digitization team. |
| Drèze, Khera et al. 2017, *EPW*; RTF-documented deaths | 1–2 (academic + reported/contested) | High (exclusion) / Med (death causation, state-disputed) | "Pain without Gain"; death tallies activist-compiled — cite as reported. |
| Pak, Chua & Vande Moere 2017, *J. Urban Technology* | 1 (academic) | High | Participation-inequality; strongest civic-tech datapoint. |
| IPaidABribe / Ushahidi evaluations | 2–3 (eval reports, self-reported usage) | Med | Descriptive; few RCTs; usage figures self-reported. |
| Chaturvedi 2016 + WhatsApp-misinfo literature | 2 (journalistic + academic) | Med-High | Weaponization is real and cheap. |

**Full citations:** Metaketa I: *Science Advances* 5:eaaw2612 (2019) / CUP book, ISBN 9781108422284. Banerjee, Kumar, Pande & Su (2011), *Do Informed Voters Make Better Choices?* (MIT/Harvard/J-PAL WP). Ferraz & Finan, *QJE* 123(2):703–745 (2008). Björkman & Svensson, *QJE* 124(2):735–769 (2009); Björkman Nyqvist, de Walque & Svensson, *AEJ: Applied* (2017). Kosack & Fung, *Annu. Rev. Polit. Sci.* 17:65–87 (2014). Lindstedt & Naurin, *Int. Political Science Review* 31(3):301–322 (2010). Joshi, *Development Policy Review* 31(S1):S29–S48 (2013). Vaishnav, *When Crime Pays* (Yale UP, 2017); candidate data via Association for Democratic Reforms (adrindia.org / myneta.info). Muralidharan, Niehaus & Sukhtankar, *AER* 106(10):2895–2929 (2016) and "Identity Verification Standards in Welfare Programs," NBER WP 26744 (2021). Drèze, Khalid, Khera & Somanchi, *EPW* 52(50) (2017). Pak, Chua & Vande Moere, *J. Urban Technology* 24(2):65–87 (2017). Morrow et al., *Independent Evaluation of the Ushahidi Haiti Project* (2011). Chaturvedi, *I Am a Troll* (Juggernaut, 2016); corroborated by Oxford Internet Institute, *Global Cyber Troops: India Profile* (Bradshaw & Howard, 2019) and Garimella & Eckles, "Images and Misinformation in Political Groups: WhatsApp in India," *HKS Misinformation Review* (2020) (~13% of shared images identifiable misinformation).

---

## 11. Open Questions this analysis raises (feeding `open-questions.md`)

- **New Q — Causal design:** Is the MVP a *randomized* ward experiment or a single-ward before/after? Only the former can prove the thesis (sharpens `#8`).
- **New Q — Media dependency:** Who is the guaranteed amplification channel in the pilot city, and is it competitive/free enough to broadcast? (Publicity is load-bearing; §2/§4.)
- **New Q — Responsiveness precondition:** Does the partnered Commissioner have the *capacity and authority* to actually resolve what Naadi surfaces? (Else: dashboard, not lever; §7.)
- **New Q — Vaishnav ceiling:** What is Naadi's explicit answer for wards where the exposed politician is popular *because* of clientelist strength? (§7.)
- **Sharpens `#6/#7` (capture/takedown):** Adversarial-robustness and provenance are day-1, not deferred — weaponization evidence is strong (§4).
- **Sharpens `#1/#2` (champion/air cover):** These are high-variance exogenous lottery inputs; treat as *risks to de-risk*, not assumptions.
- **Reframes the pitch:** After Metaketa, "information → accountability" is a losing prior; the venture must sell the *conditioned* mechanism (§9).

> **Bottom line:** Naadi is buildable, but only as the disciplined, media-amplified, election-timed, competitive-race, causally-tested version — which is close to its own MVP and its own written strategy. The dream to abandon is "gamified citizens rising up to save democracy." The reality to build is "credible local performance data, weaponized by amplifiers with skin in the game, where the state can actually respond." Everything else regresses to the null.
