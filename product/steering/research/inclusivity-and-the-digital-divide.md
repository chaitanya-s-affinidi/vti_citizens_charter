---
title: The Inclusivity Constraint — Smartphones, the Digital Divide, and Whether Paper Can Carry Credibility
type: research
status: draft
created: 2026-08-21
tags: [inclusivity, digital-divide, smartphone-penetration, digital-literacy, offline, assisted-access, csc, pilot-city, ward-altitude, strategy]
summary: Checks Chai's "~43% of India has a smartphone" worry (fair but slightly conservative; ~45-47% own one as of 2024) and finds the deeper barrier is not ownership but digital literacy and the urban/rural/gender divide. Confirms India's own DPI answers this with assisted access at civilisational scale (534,000 Common Service Centres) and that paper/assisted civic channels (MGNREGA social audits, jan sunwai, RTI) carry full legitimacy. Recommends a phased rollout in high-readiness cities with a CSC-style assisted intake — and flags that the digital divide is the same selection-bias confound as the rating denominator problem, so an assisted channel is a fairness requirement, not a nice-to-have.
---

# The Inclusivity Constraint

**If only some Indians can file a report on a phone, does Naadi measure the ward, or only the ward's connected minority?**

> Companion to [rating-legibility-problem.md](rating-legibility-problem.md) — the digital divide is not a separate topic from the denominator problem, it *is* the denominator problem seen from the access side. It also sets the ground truth for pilot-city selection, which [electoral-system-constraint.md](electoral-system-constraint.md) §3.1b and [candidate-selection-economics.md](candidate-selection-economics.md) §8 both flagged as a live lever, and feeds [wedge.md](../wedge.md)'s staging.
>
> Prompted by two questions Chai's team raised: "India does not have a lot of smartphones — around 43% — is that true? How do we make sure this is inclusive? Can there be an offline / paper-based version that still gives credibility?" The answers, in order: roughly true and rising; the harder barrier is literacy not ownership; and yes — India has more precedent for credible paper/assisted civic channels than almost any country on earth.

---

## 1. The claim, stated fairly

The worry is that a smartphone-first civic app is exclusionary in a country where a large share of people have no smartphone, cannot use one well, or are on the wrong side of the urban/rural and gender divides — and that a platform serving only the connected minority would be both unjust and self-defeating, because it would measure the wrong population. The worry is correct, and it is sharper than "not everyone has a phone": the real gap is between *owning* a device and being *able to act* through it, and it falls hardest on exactly the people Naadi most needs to hear from (rural, women, poor). The good news is that the fix is not novel — India has already built the assisted-access rails and the civic-legitimacy precedents this requires.

---

## 2. The "43%" claim — fair, slightly conservative, and the wrong thing to worry about most

**Smartphone ownership.** Best current estimates put smartphone ownership at roughly **45–47% of the population as of 2024** (~650–750 million people; Deloitte projected a crossing of 1 billion users by 2026, with rural growing faster than urban). So **"~43%" is a fair, slightly conservative 2021–22 number, not wrong** — and the trend is up.

⚠️ **Do not conflate ownership with internet use — they are different, larger, and mismeasured numbers.** TRAI reported **970 million internet *subscriptions*** (Dec 2024), but that counts SIMs, not people. Unique *active* internet users were ~759 million (IAMAI-Kantar ICUBE 2022), heading toward ~900 million by 2025. Many reach the internet on shared or feature phones. The honest single sentence: **smartphone ownership ~45–47% of population; internet users ~54%+; the two are not interchangeable.**

**The barrier that actually matters is literacy, not ownership.** This is the sharpest finding in the cluster:
- Among youth aged 15–29, only ~**24% rural / ~56% urban** could operate a computer (NSO).
- Roughly **73% of youth lack routine email skills**; fewer than a third can independently search the internet or transact online.
- Functional digital literacy across the general population is estimated at only **~20–32%**.

So even a smartphone owner often cannot reliably complete a multi-step digital form. **An assisted/offline channel is therefore not a charitable add-on for the phone-less — it is a requirement for the majority of nominal device-owners too.**

---

## 3. The divide has a shape, and it is the same shape as the rating bias

The divide is not uniform; it concentrates:
- **Urban vs rural:** internet density **110.8 urban vs 45.0 rural** per 100 (TRAI, Dec 2024); wireless teledensity 124% urban vs 58% rural.
- **Gender:** "ever used the internet" — **women 42.6% vs men 62.2%** nationally (NFHS-5); **rural women just ~34%**, the least-connected group in the country. GSMA puts the smartphone-ownership gender gap at ~13% and the mobile-internet-use gap at ~15%, with South Asia a principal driver.

**Why this is not a new problem but the old one:** the people least able to report — rural, women, poor — are precisely the groups the reporting-bias literature ([rating-legibility-problem.md](rating-legibility-problem.md) §5; [electoral-system-constraint.md](electoral-system-constraint.md) §3.3) says are already under-represented in civic-tech data. **The digital divide and the denominator problem are the same selection bias with two causes** (can't access, and don't choose to report). A Naadi that ships smartphone-only would bake the FixMyStreet skew into its foundation — over-counting the affluent connected locality and under-counting the poor disconnected one — and would then, via §5 of the rating doc, *mis-rate the representative who serves the disconnected ward.* Inclusivity is not a values question bolted onto Naadi; it is load-bearing for the accuracy of the core signal.

---

## 4. What survives — India has built the assisted-access answer at scale, and paper carries legitimacy

This is where the Indian context is unusually favourable, and it is the most useful finding for the product.

**Assisted access already exists at civilisational scale.**
- **Common Service Centres (CSCs)** — the flagship assisted-access network (MeitY/Digital India): **534,000 (5.34 lakh) operational as of April 2025** — 417,000 rural, 116,000 urban — across 256,000 Gram Panchayats, run by Village Level Entrepreneurs (VLEs) who provide *operator-assisted* access to government certificates, finance, health, and bill payments (33.5 million transactions in April 2025 alone; up from ~84,000 CSCs in 2014).
- **Aadhaar** is enrolled and updated largely through **assisted enrolment centres/operators** — a proven biometric-verified, operator-assisted onboarding model at national scale.

**Paper and assisted civic-accountability channels carry full legitimacy in India — arguably more than the app would.**
- **MGNREGA social audits** — statutorily mandated every six months; muster-roll records read aloud and verified in public.
- **Jan sunwai (public hearings)** — originated with the MKSS movement in Rajasthan; the oral, paper-record-based accountability method that *seeded both the RTI Act and NREGA social audits*. This is the same MKSS/jan-sunwai lineage [horizons.md](../horizons.md) §5 already treats as Naadi's precedent for a copyable, scalable ritual.
- **RTI** began and remains valid as a paper-application regime.

**Takeaway for the product (candidate direction, not committed):** an assisted channel — a CSC-style VLE or a paper intake, where a trusted operator digitizes and verifies the citizen's report — is a **well-precedented, legitimacy-carrying** way to include non-smartphone and low-literacy citizens. Crucially, this dovetails with [credential-and-vouching-constraint.md](credential-and-vouching-constraint.md) §3: **pre-verified local anchors (CSC operators, ward committees) are both the inclusivity channel and the least-bad vouching-issuer** — one mechanism solving two problems. ⚠️ *The catch: an assisted channel introduces the operator as a trust dependency and a new capture surface (a captured VLE is a captured intake). It narrows the digital divide and widens [open-questions.md](../open-questions.md) #6 slightly — design the operator role with the same fact/vouch separation as everything else.* [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED.

---

## 5. Phase-1 city selection — start where access is least of a barrier

For a Phase-1 pilot, the connectivity barrier should be near-zero so it does not confound the actual experiment (does visibility change behaviour). The most authoritative government city ranking is the **Ease of Living Index 2020** (MoHUA, 111 cities):
- **Million-plus:** Bengaluru, Pune, Ahmedabad, Chennai, Surat, Navi Mumbai, Coimbatore, Vadodara, Indore, Greater Mumbai.
- **Sub-million:** Shimla, Bhubaneswar, Silvassa, Kakinada, Salem.

These combine near-saturation urban internet density (~111/100) with mature municipal digital services, so smartphone access is least of a barrier — the natural low-risk Phase-1 sites. ⚠️ *EoLI measures livability broadly, not digital readiness alone; treat it as the best available proxy. Indore also tops Swachh Survekshan (cleanliness/citizen-engagement), a second proxy for civic-tech uptake.*

**But city choice is a three-way constraint, not a one-way one.** [electoral-system-constraint.md](electoral-system-constraint.md) §3.1b warns that a lopsided chamber raises adoption *and* capture risk together; [candidate-selection-economics.md](candidate-selection-economics.md) §8 (fork 3) notes ward election costs scale with city size (Akola ₹7 lakh vs PCMC ₹69 lakh — same institution, 10×), so a big high-readiness metro is also where the money gate is most brutal; and [representative-power-map.md](representative-power-map.md) §6 fork 1 adds that a genuinely *devolved* state (Kerala) makes outcome-attribution more defensible. **The ideal Phase-1 city is high-readiness (this doc), not lopsided (§3.1b), not maximally expensive (candidate-selection §8), and reasonably devolved (power-map §6.1) — and those pull in different directions.** Pilot-city selection is its own decision, informed by four docs; this one supplies only the connectivity axis.

---

## 6. Finding: inclusivity is an accuracy requirement, and India makes it cheap

- The 43% worry is real but mis-aimed: ownership is ~45–47% and rising; **literacy is the harder gap** and it hits the groups Naadi most needs (§2).
- The divide has the **same shape as the rating denominator bias**, so a smartphone-only Naadi would corrupt its own core signal (§3). Inclusivity is load-bearing for accuracy, not a values garnish.
- India uniquely provides the fix: **assisted access at 534,000-CSC scale** and **paper/assisted civic channels with deep legitimacy** (§4), which double as the vouching-issuer layer.
- Phase-1 belongs in **high-readiness cities**, but that axis must be weighed against three other pilot-selection constraints (§5).

The honest bottom line: Naadi should be **assisted-first, not smartphone-first, framed as smartphone-optional.** That is more work, and it is the difference between measuring a ward and measuring a ward's connected minority.

---

## 7. Why this does not become a Naadi position

Closing the digital divide, expanding CSCs, mandating assisted access — all real, all government policy, none Naadi's to advocate (consistent with the series). Naadi *uses* the existing assisted rails; it does not campaign to build more of them. Advocating digital-inclusion policy would drag Naadi into a budget-and-ministry fight ([horizons.md](../horizons.md) §5) with identifiable winners and losers ([open-questions.md](../open-questions.md) #6). Recorded as analysis. The only *product* consequence — an assisted intake channel — is logged as a candidate direction with the roadmap PARKED.

---

## 8. Open forks

1. **Can a CSC/VLE assisted intake be trusted as both reporter-of-record and vouching-issuer without becoming a capture surface?** (§4) The operator sees and signs the citizen's report; a captured operator is a captured ward. Design and red-team the operator role jointly with [credential-and-vouching-constraint.md](credential-and-vouching-constraint.md) §8 fork 1. → [open-questions.md](../open-questions.md) #6.
2. **What non-Naadi denominator exists at ward granularity to correct the access skew?** (Shared with [rating-legibility-problem.md](rating-legibility-problem.md) §7 fork 1 — resolve once for both.) Census ward data is coarse and dated; is anything better available per ULB?
3. **Which single Phase-1 city best satisfies all four constraints** (readiness §5, non-lopsided §3.1b, affordable-ward per candidate-selection §8, devolved power-map §6.1)? A short desk exercise scoring the EoLI top-10 against the other three axes would turn four scattered flags into one ranked shortlist.
4. **Does an assisted/paper report carry the same evidentiary weight as a phone report in the data model,** or a marked-lower one? If lower, the divide is reproduced inside Naadi's own trust weighting; if equal, operator-capture risk rises. This is a real design tension, unresolved.

---

## 9. Sources

*Smartphone / internet penetration:*
- Deloitte — India to 1 billion smartphone users by 2026; rural outpacing urban — https://www.business-standard.com/article/current-affairs/india-to-have-1-billion-smartphone-users-by-2026-deloitte-report-122022200996_1.html
- IAMAI-Kantar ICUBE — 759M active internet users (2022), ~900M by 2025 — https://www.bestmediainfo.com/2023/05/759-million-indians-active-internet-users-to-reach-900-million-by-2025-iamaikantar-report · Internet in India 2024 (PDF) — https://www.iamai.in/sites/default/files/research/Kantar_%20IAMAI%20report_2024_.pdf
- TRAI Telecom Performance Indicators, Oct–Dec 2024 (970M subscriptions; urban 110.8 vs rural 45.0 internet density) — https://www.pib.gov.in/PressReleasePage.aspx?PRID=2124056 · https://www.adgully.com/post/1049/urban-internet-penetration-exceeds-111-rural-lagging-at-4499-trai-report

*Gender divide:*
- NFHS-5 — women 42.6% vs men 62.2% ever-used-internet; rural women ~34% — https://www.nationalheraldindia.com/india/so-much-for-digital-india-only-426-of-women-6216-men-have-ever-used-internet-finds-govt-survey
- GSMA Mobile Gender Gap 2024/2025 — https://www.gsma.com/gender-gap-2024/ · https://www.gsma.com/newsroom/press-release/progress-closing-the-mobile-internet-gender-gap-stalls-in-lmics-gsma-mobile-gender-gap-report-2025/

*Digital literacy:*
- NSO — 73% of youth lack email skills; ~24% rural / ~56% urban youth can operate a computer — https://theprint.in/india/india-has-1-trillion-digital-dream-but-73-youth-lack-basic-email-skills-shows-nsso-survey/1467605/ · https://www.business-standard.com/economy/news/less-than-third-of-youths-can-search-internet-transact-digitally-nso-124101100976_1.html · https://www.drishtiias.com/daily-news-analysis/national-statistical-organisation-survey-on-digital-education-divide

*Assisted access + paper civic legitimacy:*
- Common Service Centres — 534,000 operational (Apr 2025) — https://www.digitalindia.gov.in/initiative/common-services-centres/ · https://www.drishtiias.com/daily-updates/daily-news-analysis/common-service-centres-catalysts-of-rural-digital-inclusion
- Social audits (MGNREGA) — https://accountabilityindia.in/blog/social-audits-the-indian-experience/
- Jan sunwai / social-audit origins (MKSS) — https://accountabilityresearch.org/social-audits-in-india-institutionalizing-citizen-oversight/

*Pilot-city readiness:*
- Ease of Living Index 2020 (MoHUA) — https://www.pib.gov.in/PressReleasePage.aspx?PRID=1702417 · Institute for Competitiveness EoLI 2020 — https://competitiveness.in/ease-of-living-index-2020/

---

*Status: draft · Created 2026-08-21 · Companion to [rating-legibility-problem.md](rating-legibility-problem.md) (same selection bias, access side) and input to pilot-city selection. Analysis of a constraint, not advocacy — §7 declines digital-inclusion policy as a Naadi position. Nothing here changes Naadi's architecture; §4 and §5 are candidate directions only and [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED. The load-bearing reframe (§3): inclusivity is an accuracy requirement for the core signal, not a values add-on. Ownership/literacy figures are national aggregates from 2021–25 sources and should be refreshed before external quotation.*
