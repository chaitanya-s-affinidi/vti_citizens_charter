# Open Questions

Critical unresolved questions that need answers before Naadi can move forward.

---

## 1. Leadership

**Who is the Nilekani figure?**

Requirements:
- Credible (tech background, public reputation)
- Non-partisan (no political baggage)
- Thick-skinned (can handle attacks)
- Strong moral compass (won't be corrupted)
- Famous enough (suppression would be costly)

**Sub-questions:**
- Is this a single founder or a founding team?
- Can fame be built in parallel with platform development?
- What's the succession plan if founder is neutralized?

---

## 2. Political Air Cover

**Which CM/PM-level patron would give air cover?**

Without political air cover, the platform will be crushed before it reaches scale. Aadhaar had Manmohan Singh personally inviting Nilekani.

**Sub-questions:**
- Which CMs have reform reputation AND tech interest?
- Is national (PM) or state (CM) level better?
- How to maintain non-partisanship after one party supports?

---

## 3. Funding Model

**How is this funded sustainably?**

Options:
- Domestic philanthropy (Tata Trusts, Infosys Foundation, Azim Premji)
- CSR funds (tech companies' mandatory CSR)
- Government grant (if government partners)
- Self-sustaining (how?)

**Sub-questions:**
- Can you take foreign funding (FCRA risks)?
- What's the burn rate for MVP?
- How do you fund without becoming captured by funders?

---

## 4. Legal Structure

**Indian trust or Section 8 company or Foundation?**

Each has different governance, liability, and flexibility implications.

**Sub-questions:**
- What's the liability exposure for founders/trustees?
- How do you ensure governance survives founder departure?
- What's the tax treatment for donations?

---

## 5. Privacy vs. Location

**Can ZKP genuinely protect reporter identity when location is inferrable from report content?**

If someone reports "pothole in front of 123 Main Street," location is revealed. Even without name, neighbors might identify reporter.

**Sub-questions:**
- Should reports have location abstraction (ward-level only)?
- How to balance specificity (needed for resolution) vs. privacy?
- What's the threat model for a determined adversary?

---

## 6. Platform Capture

**How to prevent the platform from being captured by one political faction?**

If BJP uses it to attack Congress in one state, Congress will reject it in their states (and vice versa). Non-partisanship is existential.

**Sub-questions:**
- Should the platform have explicit non-partisan governance rules?
- How to respond when one party weaponizes it?
- Can you be seen as equally threatening to everyone?
- Does FPTP disproportionality raise capture risk in specific states? An opposition holding far fewer seats than votes (AP 2019: TDP 39% of the vote, 13% of the chamber) is both the *hungriest* amplifier and the one most motivated to weaponise the platform. Adoption and capture risk rise together — treat a lopsided chamber as a pilot-city flag. See [research/electoral-system-constraint.md](research/electoral-system-constraint.md) §3.1b.

---

## 7. First Takedown

**What happens when the first powerful politician demands data takedown?**

This will happen. The response sets the precedent.

**Sub-questions:**
- What's the legal basis for refusing?
- How do you publicize the demand without escalating?
- Is decentralization robust enough to survive legal pressure?

---

## 8. Scale vs. Validation

**Is one ward experiment enough to prove the thesis, or does network effect require critical mass?**

The MVP tests one ward. But political pressure may only materialize at scale.

**Sub-questions:**
- What's the minimum viable scale for political relevance?
- How many wards before politicians pay attention?
- Can you prove causation (not just correlation) between data and electoral outcome?

---

## Research Needed

- [ ] India's Digital Personal Data Protection Act 2023 — legislative openings
- [ ] SEDI (Utah) consortium model — adaptable to India?
- [ ] Identify potential champion figures (non-partisan tech leaders)
- [ ] Design: one-ward MVP feature set
- [ ] Design: WhatsApp bot interaction flow (local language)
- [ ] Legal: Section 8 company vs. trust structure analysis
- [ ] Connect: progressive Municipal Commissioners in candidate cities
- [ ] Data: municipal councillor re-run and re-election rates for 2–3 candidate cities (State Election Commission records) — the cheap test for Q12
- [ ] Product candidate: **cross-ward aggregation** — surfacing a grievance that is thin in every ward but systemic across many, as one legible pattern ([research/electoral-system-constraint.md](research/electoral-system-constraint.md) §3.2)
- [ ] Product candidate: **intra-ward coverage metric** — resolution rate sliced by locality/segment, i.e. *whose* problems got fixed, not just how many. Blocked on finding a denominator independent of Naadi's own reporting stream (§3.3)

---

## Questions Added During Documentation

*(Add new questions here as they arise)*

---

## 9. Horizon 1 Fork — Grand-Corruption Detection

**Do we ever add big-ticket corruption detection (procurement red-flags, beneficial-ownership graphs, asset-vs-income mismatch), and does it break the "government-as-partner" survival framing?**

Naadi is architected to run *away* from corruption framing ("that framing gets you killed" — [vision.md:52](vision.md)). Grand corruption is invisible to citizens by design, so the core visibility engine can't reach it — addressing it is net-new and sits in tension with the partner strategy. See [horizons.md](horizons.md) §3 (H1) and §5.

**Sub-questions:**
- At what point does detection flip Naadi from "serving" to "threatening" the state (the survival hinge)?
- Can consequence be routed to *elections + journalism* (never courts) without crossing that line?
- Is aggregate/bulk anomaly detection low-risk enough to avoid the lone-whistleblower danger?

---

## 10. Un-Park Triggers Per Horizon

**What are the concrete, dated gates that make each bold horizon wise to attempt?**

The staged "creep" only works if "not now" is a decision with explicit trigger conditions, not a dropped thread. Candidate H1 gates (from [horizons.md](horizons.md) §4): N wards live + self-sustaining · autonomous governance trust that survives the founder · DPDPA-safe data posture · "famous enough" threshold met. H2 (AI-as-decider): effectively never as a *decider* — only ever as an *auditor* of others' algorithms.

**Sub-questions:**
- What is N (minimum wards for political relevance)? Ties to Q8 (Scale vs. Validation).
- Who ratifies that a gate is met — the trust board?

---

## 11. The Ratchet — Irreversibility as the Best/Worst-Case Hinge

**Can the decentralized record be made genuinely un-startable, so "positive government absorption" ([protection-model.md:42-48](protection-model.md)) doesn't silently become "gutted propaganda dashboard"?**

Naadi's *ideal exit* (government takeover) is the **same mechanical event** as its most-likely worst case (co-optation). The only thing separating them is whether the un-deletable ratchet survives the handover ([horizons.md](horizons.md) §6). And RTI shows a ratchet built on *government-controlled* institutions gets administratively starved (2019 amendment, CIC vacancies).

**Sub-questions:**
- Where does the ratchet live so no single administration can starve it (unlike the Information Commissions)?
- Decentralization protects the *ledger* not the *people* (Tornado Cash devs jailed; ~99 RTI activists killed) — what protects the humans, given IT-Rules traceability mandates target exactly our ZKP model? Ties to Q5 (Privacy vs. Location).

---

## 12. The Demand-Side Ceiling — Does Ward Altitude Already Answer the "Viable Alternative" Problem?

**[horizons.md](horizons.md) §1 concedes: "Visibility+convenience improves the *information* side of the voter's decision; it does not, by itself, remove the *demand* side that keeps strongmen in office." Is that ceiling as low at *ward* level as it is at MLA/MP level?**

Constraint (b) — "can't manufacture a challenger" — was graded without stating an altitude. It holds where entry costs are prohibitive. At councillor level the evidence points the other way: ~6.7 candidates per ward and ~32% independents in Karnataka's 2026 ULB elections, a ₹5,000 filing deposit, and documented incumbency *disadvantage* nationally (only ~55% of re-running MPs win; 38% average incumbent share, 1967–2019).

If that holds municipally, the scarcity Naadi is solving for is not challengers or anti-incumbency — both are abundant — but **discrimination**: anti-incumbency is undirected, so performers are ejected at roughly the rate non-performers are. That reframes Naadi from *creating* a consequence to *aiming* one, which is an easier claim to defend and sits more comfortably inside the partner framing (it protects good incumbents as often as it removes bad ones). See [research/electoral-system-constraint.md](research/electoral-system-constraint.md) §3.1.

**Sub-questions:**
- Do municipal councillor re-run/re-election rates match the Lok Sabha pattern? (Desk exercise against State Election Commission records — no partner needed. This is the cheap test that would let §2's constraint (b) be re-graded.)
- Is there evidence that information changes *which* incumbent is ejected even where Metaketa says it doesn't change *whether*? If yes, the sorting claim survives the null that kills the punishing claim.
- Does cross-ward aggregation create a constituency FPTP cannot otherwise represent — and at what scope does a systemic finding stop reading as service and start reading as indictment? Ties to Q9.
- Can an intra-ward coverage metric survive the civic-tech reporting skew (FixMyStreet: 80% graduates, higher-income areas report *and* get served more) without libelling representatives of low-reporting localities? Ties to Q5.

*Note: electoral-system reform (FPTP → PR) is **retired**, not open — see [horizons.md](horizons.md) §7. This question is about Naadi's altitude, not about changing the ballot.*

⚠️ *Qualified 2026-08-02 — the "entry costs are prohibitive only at MLA/MP level" premise above is now in doubt. See Q13.*

---

## 13. The Supply-Side Gate — Is a *Viable* Ward Challenger Affordable?

**Q12 asks whether anti-incumbency is abundant at ward level. This asks the prior question: can an honest person afford to be a credible candidate there at all?**

The ₹5,000 filing deposit that makes Q12's challenger abundance possible is the **nomination** gate. Field observation by GIPE for the Maharashtra State Election Commission finds a second gate two orders of magnitude higher: **₹39–69 lakh per candidate in large corporation wards (BMC, PMC, PCMC) in the final campaign week alone**, against legal caps of ₹5–10 lakh — a 4.08× average overshoot across 9 corporations, of which **48% is "invisible"** (cash, liquor, freebies), with cash distribution half of that. Against a corporator honorarium of ₹20–25,000/month. See [research/candidate-selection-economics.md](research/candidate-selection-economics.md) §6.

If that gate binds, India has an abundance of *challengers* and a scarcity of *viable* ones — and [horizons.md](horizons.md) §2 constraint (b) is asking about the viable ones. Naadi's theory of change would then be operating on a field pre-filtered by ₹40 lakh, which is a materially different claim from the one in Q12.

**Sub-questions:**
- **What did the *winners* spend?** Not "do high spenders win" — that test false-negatives: where spending is an arms race it does not discriminate *within* the serious contenders while still being the price of admission *to* them. Ask instead what fraction of winning corporators plausibly spent at or below the legal cap. If essentially none did, the gate binds regardless of correlation. If a meaningful minority won cheap, **find out what they had instead of money** — party ticket, incumbency, caste bloc, or prior civic reputation. That list is the substitute good Naadi would compete with, and Q13's last sub-question only survives if civic reputation appears on it. Same SEC-records desk exercise as Q12's turnover check — run them together.
- Is the 2017 Maharashtra data still representative? It predates both the electoral-bonds era and its judicial unwinding; Maharashtra's 2025–26 local elections offer a replication window.
- Is the barrier city-size dependent? Akola (₹7 lakh/candidate) and PCMC (₹69 lakh) are the same institution at 10× cost — if so, pilot-city selection has a lever. Interacts with the capture-risk warning in [research/electoral-system-constraint.md](research/electoral-system-constraint.md) §3.1b.
- **Can a record substitute for name-recognition spend *for someone who does not already hold office*?** Half the observed spend is legal campaigning plus 8–10 months of pre-MCC "brand-building" (Ganesh Mandal sponsorship, road-building, painting society walls). A resolution record substitutes for that — **but only the incumbent has one.** Built naively, Naadi lowers the sitting corporator's costs and leaves the outsider facing the full ₹40 lakh, entrenching incumbents while appearing to hold them accountable. The escape is a record *earnable by residents* who report, escalate and visibly get things fixed — a credential requiring neither office nor a war chest, and recognisably the MKSS *jan sunwai* lineage ([horizons.md](horizons.md) §5). **Design consequence: the record must be person-attributed and portable, not merely ward-attributed** — cheap to decide now, expensive to retrofit. Mechanism asserted, not evidenced ([research/candidate-selection-economics.md](research/candidate-selection-economics.md) §6.2).
- **Does person-attribution open a capture door?** A credential system is farmable — a party can manufacture civic reputations at scale (Q6, arriving through a new entrance). And "helping people become viable challengers" sits far closer to the *threatening* side of [horizons.md](horizons.md) §5's survival line than "helping citizens report potholes." Decide deliberately, not by default.

*Note: campaign-finance, ministerial-pay, and CBDC reform are **retired** as Naadi positions — see [horizons.md](horizons.md) §7. This question is about whether the constraint binds Naadi, not about Naadi campaigning to change it.*
