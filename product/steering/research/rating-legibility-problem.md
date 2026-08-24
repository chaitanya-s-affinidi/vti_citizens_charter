---
title: The Rating-Legibility Problem — Scoring Representatives Without a Ranking, and Surviving the Backlash
type: research
status: draft
created: 2026-08-21
tags: [rating, score, composite-index, goodhart, campbells-law, contestability, denominator, selection-bias, ballot-capture, strategy]
summary: Tests how to present a performance signal for elected representatives that is nuanced and non-comparative rather than a naked "this person is better" rank, and that survives the failure Chai named — people attacking the system instead of improving their score. Finds strong evidence for a multi-dimensional absolute scorecard over a single rank, for hard official-record inputs over citizen-report volume (which measures who reports, not who is served), and for a first-class right-of-reply. The load-bearing constraints are Goodhart/Campbell (the score gets gamed the moment it matters) and the denominator problem (the FixMyStreet skew), both of which push the same way: fact over sentiment, profile over rank.
---

# The Rating-Legibility Problem

**How do you show who is doing the work without a scoreboard that everyone with a bad score wants to burn down?**

> Third in the constraint series after [candidate-selection-economics.md](candidate-selection-economics.md) and [electoral-system-constraint.md](electoral-system-constraint.md), and the natural partner to [representative-power-map.md](representative-power-map.md) (what work is theirs to be rated on) and [credential-and-vouching-constraint.md](credential-and-vouching-constraint.md) (whose vouching feeds the record). It is the doc behind [open-questions.md](../open-questions.md) #17 "Ballot & Rating Capture" and it hardens the existing, already-correct design decision: **rate projects/outcomes, never persons** (`product/mockups/citizen-rate.html`, and `rep-record.html`'s public formula).
>
> Prompted by Chai's own worry, stated almost exactly as the literature would: "the rating has to be a little bit complicated. It should not be directly saying this person is better than that… if somebody is not happy with their rating, they would definitely oppose to this system — instead of improving their rating, they will target this particular system." That is not a vague fear. It is Campbell's law and review-bombing, named from first principles.

---

## 1. The claim, stated fairly

The instinct is that Naadi's value is a **score** — a number or grade per representative that lets a voter see at a glance who is good. The instinct is right that legibility is the product and wrong about the form. Two hard problems sit under it:

1. **The comparison problem.** A single ordinal rank ("#1 of 12 corporators") is the most legible form and the most dangerous: it manufactures the "you called my person worse than theirs" fight, and it is the form most prone to being gamed.
2. **The backlash problem.** Any score that affects reputation or re-election creates an incentive to attack the *measurement* rather than improve the *performance* — exactly Chai's fear. This is not a Naadi-specific risk; it is the default behaviour of every consequential rating system ever built.

Both problems have a well-evidenced literature and both push toward the same design.

---

## 2. What survives — a multi-dimensional absolute profile beats a rank

**Absolute beats relative, empirically.** Research on scoring finds absolute performance has a stronger, more reliable effect on satisfaction and future expectations than relative rank — knowing you scored "8" matters more than knowing you beat 70% of others. And rankings specifically provoke gaming: UK school league tables pushed schools toward teaching exam tactics over learning; investment-bank M&A "league-table management" documents banks manipulating deal reporting purely to move up the table; forced-ranking critiques show tournament ranking produces near-random, unjust outcomes. A rank is the single most gameable and most backlash-inducing shape a signal can take.

**The composite-index literature gives the build rules.** The canonical reference is the OECD/EC-JRC *Handbook on Constructing Composite Indicators* (2008): a 7-step sequence — theoretical framework, variable selection, imputation, multivariate analysis, normalisation, weighting/aggregation, presentation — that doubles as a legitimacy checklist. Its core warning is precisely Chai's: **weights are value judgments, not facts, so they must be disclosed and stress-tested (sensitivity analysis).** A composite that hides its weighting is both less legitimate and more gameable.

**Two cautionary tales bracket the range:**
- **The World Bank killed Doing Business (Sept 2021)** after an investigation found data had been manipulated to change the rankings of China, Saudi Arabia, the UAE and Azerbaijan — and the manipulators were partly *internal* officials under pressure. The lesson: a single headline rank concentrates enormous manipulation pressure at the exact point where data enters. This is the strongest "what not to do" case in existence, and it is a rank.
- **Transparency International's CPI survives** — decades of use — mainly by being explicit that it measures *perceptions* aggregated from multiple independent sources, publishing its method, and caveating honestly that year-to-year moves can come from method changes. It is contested (elite-skewed sources, unweighted aggregation) but it endures because of documented method plus honest caveats, not despite them.

**Design takeaway (well-supported):** show a **multi-dimensional absolute scorecard** — a profile across dimensions (e.g. issues raised and followed through, attendance, questions, fund-utilisation, resolution against an absolute standard), each shown on its own, against a fixed bar rather than against other people. Publish the weights, run sensitivity analysis, and never collapse to one ordinal rank. This directly satisfies Chai's "it should not be directly saying this person is better than that."

---

## 3. The Indian precedents already show the survivable shape

Two Indian civic-data institutions have run for years without being destroyed, and they share a signature:

- **PRS Legislative Research — MP Track** publishes per-MP **attendance, questions asked, private member's bills, debate participation** — a non-ranking, absolute *activity profile*. It endures.
- **ADR / MyNeta** publishes candidate **criminal, financial, and education** profiles straight from ECI Form 26 affidavits. Its strength is that it reports **disclosed facts from an official source, not opinions** — which is very hard to attack as biased.

Both survive because they report **verifiable, official-source facts** and largely avoid a single good/bad verdict. The counter-example proves the same rule: **US interest-group congressional scorecards** (ADA, ACU, etc.) were shown by peer-reviewed work ("More Than a Score") to have been partly *designed* to manufacture the polarisation they claim to measure, clustering legislators into A/F extremes via selective vote choice and weighting. That is what a partisan-captured scorecard looks like, and it is [open-questions.md](../open-questions.md) #17 in the wild.

**The pattern is unambiguous:** fact-from-official-source, shown as a profile → survivable. Opinion-weighted verdict, shown as a grade → captured and attacked.

---

## 4. Why the backlash is guaranteed, and what actually blunts it

Chai's "they'll target the system instead of improving" is two named laws and a documented attack pattern:

- **Goodhart's law** (1975; Strathern's paraphrase): "When a measure becomes a target, it ceases to be a good measure."
- **Campbell's law** (1979): "The more any quantitative social indicator is used for social decision-making, the more subject it will be to corruption pressures and the more apt it will be to distort and corrupt the social processes it is intended to monitor."

Both predict that the moment Naadi's score matters for re-election, representatives optimise the metric, not the underlying good. This is not avoidable; it is plannable. It is the theoretical backbone for **(a)** a multi-dimensional absolute profile over a single target number, **(b)** hard-to-fake official-record inputs over gameable self-reported or citizen-report inputs, and **(c)** periodic re-specification of indicators so a gamed metric can be retired.

**The attack on the platform itself** — the thing Chai most fears — has a name too: **review-bombing / brigading**, well-documented against products, media, and (most relevant) *places* and public figures, driven by backlash, political controversy, or retaliation. The defense is structural: **do not let unauthenticated crowd sentiment move the core signal.** Segregate fact from opinion — the score is built from verifiable records; sentiment is displayed separately and never blended in.

**Contestability is the strongest single mitigation, and it is well-evidenced.** The algorithmic-fairness / procedural-justice literature finds that giving the rated subject **voice** — a right to be heard and to reply — increases perceived fairness, increases acceptance of the outcome, and enhances the legitimacy of the system itself; its absence undermines legitimacy. Transferred to Naadi: a **first-class right-of-reply** published alongside the representative's profile, plus a transparent appeals/correction path. ⚠️ *Transfer caveat: the direct experiments are on algorithmic and consumer decisions, not elected-official ratings, so the mapping is strong-but-analogical.* The intuition it formalises is exactly right — a representative who can publicly answer their record is far less motivated to burn down the platform that hosts it, because the platform has become a place they can defend themselves, not only be attacked.

---

## 5. The denominator problem — the trap that turns a fair score into a weapon

This is the most important technical finding and it connects straight to [electoral-system-constraint.md](electoral-system-constraint.md) §3.3 (Finding C's confound): **a score built from citizen reports measures who reports, not who is served.**

- **mySociety, "Who Benefits From Civic Technology?"** — civic-tech users skew older, more affluent, more educated. If reports come mainly from that group, their issues monopolise attention.
- **311 / SeeClickFix equity studies** confirm advantaged, higher-income, whiter neighbourhoods report at higher propensity (arXiv 311-equity; *Annals of Applied Statistics* 2025 reporting-bias estimator; NYC bed-bug reporting concentrated in high-income white areas).
- **Nuance worth stating honestly:** newer work finds government *response times* don't always differ much between rich and poor areas — governments often neither correct nor worsen the bias. So the bias lives primarily in the **inputs** (who complains), which is exactly what corrupts a citizen-report-based score.

**Consequence for Naadi:** a naive coverage or resolution score would **libel a representative who serves a poor, low-reporting locality** and flatter one who serves an affluent, high-reporting one — measuring the demographics of the app's users, not the representative's work. This is the same weapon-pointed-at-the-wrong-target that [electoral-system-constraint.md](electoral-system-constraint.md) §3.3 warned about, now generalised to the whole rating.

**The fix is the through-line of this entire doc:** never let raw citizen-report volume drive the score. Either **normalise against a non-Naadi denominator** (census/ward demographics, so the base is the whole ward not the self-selected reporters), or **lean on universally-recorded official inputs** (attendance, votes, fund-utilisation, sanction/resolution registers — the PRS/ADR move). The denominator problem and the Goodhart problem and the review-bombing problem all point to the same design: **hard facts with a full-population denominator, shown as a profile, with a right-of-reply.**

---

## 6. Finding: the shape is over-determined

Four independent constraints — absolute-beats-rank (§2), fact-survives-opinion-is-captured (§3), Goodhart/Campbell gaming (§4), and the reporting-bias denominator (§5) — all converge on the **same** design. When four unrelated literatures agree, the answer is not a judgment call:

1. **Multi-dimensional absolute profile, not an ordinal rank.** (Directly answers "don't say this person is better than that.")
2. **Hard, verifiable, official-record inputs as the spine**, with a **full-population denominator**, not citizen-report volume.
3. **Fact and sentiment strictly segregated** — unauthenticated crowd feeling never moves the core signal (review-bomb defense).
4. **Published weights + sensitivity analysis** (OECD Handbook; the anti-Doing-Business rule).
5. **First-class right-of-reply and an appeals/correction path** (the strongest backlash mitigation).
6. **Indicators are re-specifiable over time** as Goodhart erodes each one.

This is a stronger, more specific claim than "rate projects not persons," and it *contains* that decision: rating outcomes/projects with official acknowledgement is the fact-spine; the person's profile is an aggregation of their attributable acts (per [representative-power-map.md](representative-power-map.md) §5.2, weighted to recommendation-and-follow-through, not raw outcomes they didn't control).

### 6.1 The non-partisanship test (applied, not assumed)

[open-questions.md](../open-questions.md) #17 and #6 make rating capture existential, so the design above is *also* the non-partisan design, and that is not a coincidence. A fact-spine profile with a right-of-reply is the hardest possible thing to weaponise for a side: the inputs are official records anyone can check, the rated party can answer, and there is no single grade to cherry-pick into a hit-piece. The captured US interest-group scorecard (§3) is the exact opposite on every axis — opinion inputs, selective weighting, single grade, no reply — which is why it became a partisan instrument. **Passing the non-partisanship test and surviving the backlash test are the same design; failing either fails both.** This satisfies [horizons.md](../horizons.md) §5's serving-vs-threatening line: a mirror that reports checkable facts and lets the reflected party speak is "serving"; a grade that ranks and cannot be answered is "threatening."

⚠️ **Logged as candidate directions. Not committed** — [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED. The existing `citizen-rate.html` (project rating, never person rating) and `rep-record.html` (public formula, portable) already embody points 1–2 and 4; this doc adds the denominator rule (§5), the fact/sentiment segregation (§4), and the right-of-reply (§4) as the missing pieces.

---

## 7. Open forks

1. **Can a non-Naadi denominator be built cheaply enough per ward?** (§5) Census/ward demographic baselines exist but are coarse and dated. If a defensible denominator can't be assembled, the score must lean entirely on official-record inputs and drop coverage metrics — the same conclusion [electoral-system-constraint.md](electoral-system-constraint.md) §5 fork 3 reached for Finding C. Worth resolving once, for both docs.
2. **Are ward-level official records machine-readable enough to be the fact-spine?** ([representative-power-map.md](representative-power-map.md) §6 fork 2.) PRS/ADR work because Parliament and ECI publish structured data. If municipal councils don't, the fact-spine is thin at exactly Naadi's altitude, and the score leans harder on citizen input — reopening §5.
3. **Does right-of-reply actually reduce backlash for *elected* ratings?** (§4) The evidence is analogical (algorithmic/consumer contexts). A cheap test: does any existing legislator-scorecard platform with a published rebuttal channel see less litigation/attack than one without? Not found; worth a search before treating right-of-reply as a settled mitigation.
4. **What is the re-specification cadence before Goodhart erodes a metric?** (§4) Too frequent and the score is unstable and un-trustable; too slow and it is gamed. No precedent located for civic scorecards specifically.

---

## 8. Sources

*Composite indices — build rules and cautionary tales:*
- OECD/EC-JRC, *Handbook on Constructing Composite Indicators* (2008) — https://www.oecd.org/en/publications/handbook-on-constructing-composite-indicators-methodology-and-user-guide_9789264043466-en.html · PDF — https://www.oecd.org/content/dam/oecd/en/publications/reports/2008/08/handbook-on-constructing-composite-indicators-methodology-and-user-guide_g1gh9301/9789264043466-en.pdf
- World Bank discontinues Doing Business (16 Sep 2021) — https://www.worldbank.org/en/news/statement/2021/09/16/world-bank-group-to-discontinue-doing-business-report · CRS summary — https://www.congress.gov/crs_external_products/IF/PDF/IF11959/IF11959.2.pdf · LSE, "how countries gamed the rankings" — https://blogs.lse.ac.uk/politicsandpolicy/world-bank-business-rankings/
- Transparency International CPI method + critique — https://www.transparency.org/en/news/how-cpi-scores-are-calculated · https://ij-reportika.com/whats-wrong-with-the-corruption-perceptions-index/

*Absolute vs rank, and ranking-induced gaming:*
- "Your Score Matters More Than Your Rank," Psychology Today — https://www.psychologytoday.com/us/blog/psyched/202606/your-score-matters-more-than-your-rank
- UK school league tables perverse incentives — https://www.adamsmith.org/blog/education/the-perverse-incentives-of-league-tables
- M&A league-table management, Harvard Law/corpgov — https://corpgov.law.harvard.edu/2018/01/29/the-effects-of-investment-bank-rankings-evidence-from-ma-league-tables/
- Forced-ranking critique — https://arxiv.org/html/2512.06583

*Civic / legislator scorecard precedents:*
- PRS Legislative Research, MP Track — https://prsindia.org/mptrack/rajya-sabha · Vital Stats — https://prsindia.org/parliamenttrack/vital-stats
- ADR / MyNeta — https://www.myneta.info/ · https://adrindia.org/content/faqs
- "More Than a Score: Interest Group Ratings and Polarized Politics," Cambridge/SAPD — https://www.cambridge.org/core/journals/studies-in-american-political-development/article/abs/more-than-a-score-interest-group-ratings-and-polarized-politics/0E1ACA09AE94B5D509861EE170B205EC · Ballotpedia state scorecards — https://ballotpedia.org/State_legislative_scorecards

*Backlash — review-bombing and contestability:*
- Review-bombing overview + incident list — https://www.netreputation.com/review-bombing/ · https://en.wikipedia.org/wiki/List_of_review-bombing_incidents
- Politically-motivated review-bombing of places, Payne 2024, Big Data & Society — https://journals.sagepub.com/doi/10.1177/20539517241275879
- Contestability as procedural justice — "Voiceless: the procedural gap in algorithmic justice," Oxford IJLIT — https://academic.oup.com/ijlit/article/doi/10.1093/ijlit/eaae024/7877312 · "Contestable AI by Design," Minds & Machines — https://link.springer.com/article/10.1007/s11023-022-09611-z · "Fair and Responsible AI: Ability to Contest," arXiv — https://arxiv.org/pdf/2102.10787

*Denominator / reporting-bias problem:*
- mySociety, "Who Benefits From Civic Technology?" — https://www.mysociety.org/research/who-benefits-from-civic-technology/ · https://research.mysociety.org/html/who-benefits/
- "Equity in 311 Reporting," arXiv — https://arxiv.org/pdf/1710.02452 · "Estimating reporting bias in 311 complaint data," *Annals of Applied Statistics* 2025 — https://projecteuclid.org/journals/annals-of-applied-statistics/volume-19/issue-2/Estimating-reporting-bias-in-311-complaint-data/10.1214/24-AOAS2003.short · NYC bed-bug reporting bias — https://www.sciencedirect.com/science/article/abs/pii/S1353829219309050 · "The haves and the have nots" (response-time nuance), Gov Info Quarterly — https://www.sciencedirect.com/science/article/pii/S0740624X25000012

*Goodhart & Campbell:*
- Goodhart's law — https://en.wikipedia.org/wiki/Goodhart%27s_law
- Campbell's law — https://en.wikipedia.org/wiki/Campbell%27s_law · NN/g explainer — https://www.nngroup.com/articles/campbells-law/ · Rodamar, "Campbell versus Goodhart," Significance/RSS — https://rss.onlinelibrary.wiley.com/doi/full/10.1111/j.1740-9713.2018.01205.x

---

*Status: draft · Created 2026-08-21 · Behind [open-questions.md](../open-questions.md) #17; partner to [representative-power-map.md](representative-power-map.md) and [credential-and-vouching-constraint.md](credential-and-vouching-constraint.md). Analysis of a design constraint, not advocacy. Nothing here changes Naadi's architecture; §6.1 is candidate directions only and [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED. The finding (§6) is unusually firm because four independent literatures converge on one design; the softest link is the right-of-reply evidence (§4), which is analogical rather than direct for elected-official ratings. The denominator finding (§5) is the same confound as [electoral-system-constraint.md](electoral-system-constraint.md) §3.3, generalised from one metric to the whole score.*
