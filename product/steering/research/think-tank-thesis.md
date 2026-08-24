---
title: The Think-Tank Thesis — What a Think Tank Is, Who Actually Builds DPI, and How Naadi Gets Funded
type: research
status: draft
created: 2026-08-21
tags: [think-tank, dpi, funding, commercials, monetization, imda, ekstep, ispirt, npci, red-date, philsys, cdpi, co-develop, strategy]
summary: Answers Chai's "what is a think tank, and how do we make money" by fixing a category error at the centre of the pitch. Most famous DPI wins (UPI, Aadhaar, Singpass) were built by government agencies or bank-owned non-profits, NOT think tanks; the only genuine think-tank-like builder is iSPIRT. The realistic patrons for a civic-tech/DPI builder are the DPI-funder ecosystem (Co-Develop, Rockefeller, Gates, Nilekani Philanthropies, Omidyar) and technical-advisory bodies (CDPI), plus government-adoption partnerships — not classic policy think tanks. Consolidates the scattered funding material and feeds, without rebuilding, the existing pitch decks.
---

# The Think-Tank Thesis

**"Go to think tanks" is the right instinct pointed at the wrong noun. Here is the correct map.**

> Consolidates the funding material currently scattered across [open-questions.md](../open-questions.md) #3 (Funding Model), [wedge.md](../wedge.md) (who pays), and [protection-model.md](../protection-model.md) (FCRA / no-foreign-funding-initially), and extends the lighter [cdpi-india.md](cdpi-india.md) with a rigorous, sourced landscape. It does **not** rebuild the two existing pitch decks (`pitch/naadi-pitch-full.html`, `pitch/naadi-pitch-elevator.html`) — it supplies the accurate examples they can later draw from.
>
> Prompted by three questions from Chai's team: "how do we make money — I said we'll go to think tanks first, but we should say that clearer in the pitch"; "people asked what a think tank even is — we need clear examples of what one is and what it achieved (IMDA, EkStep, Red Date, Philippines)"; and implicitly, "which of these are the actual funders?" The single most useful output of this doc is a **category correction**: the orgs behind the famous DPI wins are mostly not think tanks, and the money for a builder like Naadi comes from a different place than the credibility does.

---

## 1. The claim, stated fairly, and the category error inside it

The strategy is sound: Naadi is DPI-adjacent civic infrastructure, so it should seek patronage from the DPI/think-tank world rather than sell like a SaaS vendor into slow government procurement ([cdpi-india.md](cdpi-india.md): 2–5 year POC-to-production cycles; governments prefer to build; position as enabler not vendor). That instinct is right.

The error is in the noun. "Think tank" is being used to mean four different kinds of organization that do four different things and pay (or don't pay) in four different ways:

| Category | What it does | Funds a builder? | Example |
|---|---|---|---|
| **Think tank** (policy research institute) | Produces research, ideas, policy recommendations. Does *not* build/operate production software. | Rarely — lends credibility, not capital | Brookings, ODI, NITI Aayog (govt) |
| **DPI-builder non-profit** | Designs and builds open-source DPI that governments adopt | It *is* a builder like Naadi — a peer/model, not a patron | EkStep, eGov Foundation |
| **Government statutory agency** | Operates national systems by legal mandate | Adopts (partnership/procurement), rarely grants | IMDA, UIDAI, DICT |
| **Private / Section-8 company** | Builds and operates, corporate form | No | NPCI, ONDC, Red Date |
| **DPI-funder ecosystem** *(the actual answer)* | Grants + technical advisory to DPI builders | **Yes — this is the patron class** | Co-Develop, Rockefeller, Gates, Nilekani Philanthropies, Omidyar; CDPI (advisory) |

**The load-bearing correction:** if Naadi "goes to think tanks" expecting funding, it goes to the wrong door. Think tanks (Brookings, NITI Aayog) shape policy and lend credibility; they rarely fund or build software. **The money is the DPI-funder ecosystem; the credibility and pilots are the advisory bodies (CDPI) and government partnerships.** The pitch should name those correctly.

---

## 2. What a think tank is (the clean definition Chai's team asked for)

A **think tank** is a policy research institute: an organization that does interdisciplinary research to advise on public policy, using specialized knowledge and networks, and produces **ideas, research, and recommendations** — not production software at national scale. Most are non-profit, funded by endowments, contracts, donations, and report sales. They are distinguished from government advisory bodies by offering more independent intellectual input and new policy alternatives.

Reference examples, correctly labelled:
- **Brookings Institution (US)** — one of the oldest, most influential independent public-policy think tanks; research across economics, governance, foreign policy.
- **ODI (Overseas Development Institute, UK)** — global-development think tank; signature achievement the **ODI Fellowship Scheme**, which has embedded 1,300+ young economists inside developing-country governments.
- **NITI Aayog (India)** — the Government of India's **premier policy think tank** (a *government* body, not independent), formed 1 Jan 2015 replacing the Planning Commission; behind the SDG India Index, Aspirational Districts Programme, Atal Innovation Mission.

The one-line version for the deck: *a think tank produces the thinking; it rarely builds or funds the thing.*

---

## 3. The DPI examples, with correct attribution and hard achievements

Chai asked specifically for IMDA, EkStep, Red Date, and Philippines examples "with what they achieved." Here they are, with the "who built what" corrected — accuracy matters here because the pitch will be judged on it.

**Singapore — IMDA (a statutory board, NOT a think tank).** The Infocomm Media Development Authority develops and regulates Singapore's infocomm/media sectors. Concrete achievement: **SGQR (2018), the world's first unified national QR-code payment standard**, letting one QR accept ~19 e-payment schemes.
- ⚠️ **Do not attribute Singpass to IMDA.** The National Digital Identity / **Singpass** is owned and operated by **GovTech** (Government Technology Agency), a different statutory board. Singpass numbers (attribute to GovTech): ~5 million users (~97% of citizens/PRs aged 15+), 40M+ transactions/month, 2,700+ services across 800+ agencies. Getting this wrong in a pitch to DPI insiders is an own goal.

**India — the builders, correctly attributed:**
- **iSPIRT** — the **only genuine "think tank" among the builders**: a non-profit software-industry think tank *powered by volunteers*, the pro-bono architect/evangelist of **India Stack** (presenceless/paperless/cashless/consent layers), working alongside UIDAI and NPCI. It writes reference specs and advocates; it does not operate the systems. This is the closest existing model to what Naadi could be positioned as.
- **EkStep Foundation** (non-profit builder; founded 2015 by Nandan and Rohini Nilekani, Shankar Maruwada) — built **Sunbird**, the open-source platform under **DIKSHA**, the national school-education DPI.
- **eGov Foundation** (non-profit builder) — built **DIGIT**, the open-source urban-governance platform (property tax, water, grievances, building-plan approval); by ~2021 deployed to 331 urban local bodies serving 40M+ citizens; the 2021 National Urban Digital Mission partnered with eGov to scale it, with ~USD 700M committed across 4,700+ cities. **This is the closest domestic analogue to Naadi's altitude (urban local bodies).**
- **NPCI** (a bank-owned **Section-8 not-for-profit company**, est. 2008 by RBI + Indian Banks' Association — NOT a think tank) — **built and operates UPI**, which hit a record **21.63 billion transactions in December 2025** (~228 billion across 2025).
- **Correct attributions in one line:** Aadhaar → **UIDAI** (statutory, ~1.4 billion covered); DigiLocker → **MeitY/NeGD**; ONDC → **DPIIT** (Section-8 non-profit, incorporated Dec 2021); CoWIN → an empowered group across MeitY/NHA/NeGD/MoHFW (⚠️ an RTI response famously showed no single record of who "developed" it — caveat if cited).
- **CDPI** (Centre for Digital Public Infrastructure; founded 2023, housed at IIIT-Bangalore, co-chaired by Dr Pramod Varma) — gives **pro-bono technical architecture advisory** to help countries build their own DPI; engaged 40+ countries, ~12 co-creating pilots. ⚠️ *[cdpi-india.md](cdpi-india.md) labels CDPI "think tank (government-backed)"; more precisely it is a software-neutral technical-advisory body, not a policy think tank or a funder.* It sits alongside **Co-Develop** — the DPI fund founded by **Rockefeller Foundation, Gates Foundation, Nilekani Philanthropies, and Omidyar Network.** This pairing (advisory + fund) is the single most relevant patronage pathway for Naadi.

**China — Red Date Technology / BSN (honest correction: a private company).** Red Date (founded 2014, Hong Kong/Beijing) is a **private for-profit company** with heavy state ties (backed by investors including a Saudi Aramco fund; ~USD 30M raised) — **not a think tank.** It develops and operates the **Blockchain-based Service Network (BSN)** (launched April 2020), a cloud infrastructure to deploy blockchain/dApps cheaply across multiple chains. Nuance worth keeping: BSN was *initiated by the State Information Center* — which **is** a think tank under the NDRC — together with Red Date, China Mobile, and China UnionPay. So the pattern is: **state think tank convenes, private company builds and operates.** That convener/builder split is itself a useful template.

**Philippines — DICT / eGovPH / PhilSys (an earlier-stage opportunity).** The **Department of Information and Communications Technology (DICT)** runs the **eGovPH super-app** (a mobile one-stop shop for government services). **PhilSys** (the national ID, operated by the Philippine Statistics Authority) is scaling fast: **~87.6 million digital national IDs accessible via eGovPH (June 2025); ~90.7 million registered/verified (Dec 2025)**, with identity verification (facial + fingerprint) via everify.gov.ph. The DPI foundations (ID + super-app rails) exist but the ecosystem is earlier-stage than India or Singapore — which is exactly why it is a plausible entry point for civic-accountability tooling, and it matches the Philippines interest Chai noted ("they have similar problems that we have").

---

## 4. The monetization thesis — what actually pays, in what order

Consolidating [open-questions.md](../open-questions.md) #3, [wedge.md](../wedge.md), and [protection-model.md](../protection-model.md) with §1–§3 above:

**The binding constraint is FCRA, and it sets the sequence.** [protection-model.md](../protection-model.md) commits to a domestic funding model with no foreign-funding dependency initially, because foreign-funding (FCRA) cancellation is a documented shutdown vector for Indian civil-society orgs. This **rules out leading with the international DPI-funder ecosystem** (Co-Develop et al.) despite it being the most natural patron class — that money is foreign, and taking it early hands the state a pre-built kill switch. The category map in §1 is necessary but not sufficient; the FCRA constraint reorders it.

**A defensible funding sequence (candidate thesis, not committed):**
1. **Domestic philanthropy / CSR first** — the funders [open-questions.md](../open-questions.md) #3 already names (Tata Trusts, Infosys Foundation, Azim Premji Foundation), plus Indian CSR mandates. Domestic, FCRA-safe, and credible with government.
2. **Technical-advisory credibility, not cash, from CDPI and the iSPIRT-style model** — position Naadi as a DPI reference project (the [cdpi-india.md](cdpi-india.md) pathway), which buys pilots and government trust without foreign money.
3. **Government adoption as the sustainability engine** — the [wedge.md](../wedge.md) recommendation (free at Stage 1; municipalities pay later). eGov Foundation's DIGIT is the proof this works at ULB scale (₹-scale government commitments follow proven adoption).
4. **International DPI funders (Co-Develop / Rockefeller / Gates / Nilekani Philanthropies / Omidyar) only once an FCRA-compliant structure and enough domestic legitimacy exist to survive the exposure** — the biggest potential pool, deliberately sequenced last for protection reasons, not preference.

⚠️ **This is a thesis, not a plan.** The revenue question [wedge.md](../wedge.md) leaves open ("do representatives pay? — recommends no at Stage 1") is unresolved here too; §4 sequences *funding sources*, not a *pricing model*. A real business model still has to answer who pays recurring costs at scale, and the honest answer remains "self-sustaining — how?" from [open-questions.md](../open-questions.md) #3.

---

## 5. What this does and does not change

**Changes (for the pitch, as candidate direction):** the deck should (a) define think tank correctly (§2), (b) use the corrected examples and attributions (§3) — especially not crediting Singpass to IMDA or calling NPCI/Red Date think tanks, (c) name the DPI-funder ecosystem as the funding class and think tanks/advisory bodies as the credibility class (§1), and (d) present the FCRA-ordered sequence (§4). ⚠️ *These are notes for a future deck revision; the decks are not rebuilt here, and this is not a product change — [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED.*

**Does not change:** Naadi's architecture, its non-partisan framing, or its protection model. Note the reflexive check — unlike PR advocacy or campaign-finance reform ([electoral-system-constraint.md](electoral-system-constraint.md) §4; [candidate-selection-economics.md](candidate-selection-economics.md) §7), pursuing DPI patronage is **inside** the serving-the-state framing ([horizons.md](../horizons.md) §5): being adopted as reference DPI is the "co-opt into legibility" step working *for* Naadi, not against it. The one caution: §4.4's foreign funding is the exact FCRA exposure [protection-model.md](../protection-model.md) exists to avoid, which is why it is sequenced last.

---

## 6. Open forks

1. **Is there an FCRA-compliant structure that lets Naadi eventually take Co-Develop-class funding without the kill-switch exposure?** ([open-questions.md](../open-questions.md) #4 legal structure, #3 funding.) This is the crux of whether §4.4 is ever reachable. Needs a legal opinion, not a web search.
2. **Would CDPI actually adopt Naadi as a reference project, given [cdpi-india.md](cdpi-india.md)'s existing Affinidi relationship?** The cheapest, highest-value patronage test — a warm intro, not a cold pitch. → concrete next step, not research.
3. **Is eGov Foundation a partner or a competitor at the ULB altitude?** DIGIT already sits in urban local bodies with government backing. Naadi could ride DIGIT's rails (grievance module) or be seen as duplicating them. Worth a direct comparison before pitching municipalities.
4. **Does the Philippines interest justify a parallel track,** or is it a distraction from India focus? PhilSys/eGovPH rails are real and earlier-stage; but every geography is a separate multi-year engagement ([cdpi-india.md](cdpi-india.md)). Flag, don't chase, until India Phase-1 is proven.

---

## 7. Sources

*Definitions and reference think tanks:*
- Think tank definition — https://www.britannica.com/topic/think-tank · https://en.wikipedia.org/wiki/Think_tank
- ODI Fellowship Scheme — https://odi.org/en/fellowship-scheme/
- NITI Aayog — https://byjus.com/free-ias-prep/niti-aayog/ · https://www.weforum.org/organizations/niti-aayog/

*Singapore:*
- IMDA — https://en.wikipedia.org/wiki/Infocomm_Media_Development_Authority · https://www.imda.gov.sg/ · SGQR / digital utilities — https://www.imda.gov.sg/how-we-can-help/digital-utilities
- Singpass (GovTech, not IMDA) — https://www.tech.gov.sg/products-and-services/for-citizens/digital-services/singpass/ · Singpass factsheet — https://www.mddi.gov.sg/newsroom/singpass-factsheet-02032022/

*India — builders and attribution:*
- iSPIRT / India Stack — https://en.wikipedia.org/wiki/ISPIRT · https://ispirt.in/our-industry/indiastack/ · https://theprint.in/india/all-about-helping-rajni-tech-gurus-at-ispirt-quietly-power-indias-digital-revolution/1007652/
- EkStep Foundation / Sunbird / DIKSHA — https://rohininilekaniphilanthropies.org/grantees/ekstep-foundation/ · https://yourstory.com/2023/10/ekstep-foundation-harnesses-power-networks
- eGov Foundation / DIGIT — https://www.bridgespan.org/insights/bold-philanthropy-in-india/bold-philanthropy-india-egov-profile · https://digit.org/vision-mission/
- NPCI / UPI — https://en.wikipedia.org/wiki/National_Payments_Corporation_of_India · UPI Dec 2025 record — https://bfsi.eletsonline.com/upi-smashes-records-with-21-6-billion-transactions-in-december-2025/
- Aadhaar / UIDAI — https://uidai.gov.in/en/media-resources/media/aadhaar-telecast/13708-approximately-99-pc-adult-population-has-been-enrolled-in-aadhaar-uidai-ceo.html
- DigiLocker (MeitY) — https://www.digilocker.gov.in/ · India Stack — https://en.wikipedia.org/wiki/India_Stack
- ONDC (DPIIT, Section-8) — https://www.pib.gov.in/PressReleaseIframePage.aspx?PRID=2090097 · https://en.wikipedia.org/wiki/Open_Network_for_Digital_Commerce
- CoWIN attribution caveat (RTI) — https://www.deccanherald.com/amp/story/india/ministry-of-electronics-and-it-has-no-info-about-who-developed-cowin-according-to-an-rti-941608.html
- CDPI — https://cdpi.dev/about/ · Co-Develop (Rockefeller/Gates/Nilekani/Omidyar) — https://www.codevelop.fund/insights-1/investing-in-the-center-for-digital-public-infrastructure-applying-infrastructure-thinking-to-governments-top-priorities · https://www.rockefellerfoundation.org/grantee-impact-stories/co-develop-spearheads-a-global-opportunity-for-dpi-adoption/

*China:*
- Red Date / BSN — https://www.cnbc.com/2022/05/16/china-blockchain-explainer-what-is-bsn-.html · Saudi Aramco fund backing — https://www.ledgerinsights.com/saudi-aramco-backs-red-date-china-blockchain-based-service-network/ · SCMP — https://www.scmp.com/tech/policy/article/3138760/

*Philippines:*
- DICT / eGovPH — https://dict.gov.ph/egov-digital-platforms · https://e.gov.ph/
- PhilSys digital national ID (87.6M Jun 2025; 90.7M Dec 2025) — https://philsys.gov.ph/digital-national-id-enables-more-filipinos-with-access-to-services-in-government-financial-institutions/ · https://rsso08.psa.gov.ph/content/digital-national-id-now-downloadable-all-filipinos-registered-philsys · https://everify.gov.ph/

---

*Status: draft · Created 2026-08-21 · Consolidates the funding material from [open-questions.md](../open-questions.md) #3, [wedge.md](../wedge.md), [protection-model.md](../protection-model.md); extends [cdpi-india.md](cdpi-india.md). Analysis + a funding thesis, not a committed business model — §4's sequence orders funding sources, it does not answer pricing, and [wedge.md](../wedge.md)'s "who pays recurring" stays open. Feeds the existing pitch decks; does not rebuild them; [product-design-roadmap.md](../product-design-roadmap.md) stays PARKED. The load-bearing correction (§1, §3): the famous DPI wins were built by government agencies and non-profits, not think tanks — iSPIRT is the only genuine think-tank-like builder, the money is the DPI-funder ecosystem, and FCRA (§4) sequences that money last. Every org's legal category and attribution here should be preserved exactly in the deck — the pitch will be judged on getting them right.*
