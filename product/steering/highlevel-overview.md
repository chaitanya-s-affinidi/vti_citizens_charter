# Naadi — High-Level Overview

**नाडी · The civic pulse of India**

## What this is

Naadi applies **Verifiable Trust Infrastructure (VTI)** at the level of local government, in a
way that directly benefits ordinary citizens. It is a decentralized civic accountability platform
that makes local governance performance **visible, measurable, and hard to erase**.

## The problem

Most places have no working feedback loop between people and their local government:

- Complaints disappear into a black hole with no owner.
- There is no record of who was responsible for what.
- Nothing follows when things go wrong — no consequence, no accountability.
- Elections fall back to caste, religion, and freebies because performance can't be verified.
- Anti-incumbency is abundant but **undirected** — voters eject performers and non-performers at
  roughly the same rate, because there's no reliable signal to aim at.

Prior attempts at fixing this (RTI, prosecutions, digitising money, changing the ballot system)
consistently died at the same step: **turning information into consequence.**

## The solution

Naadi ships as **two apps** backed by one **tamper-evident public record**:

| App | For | Does |
|---|---|---|
| **Citizen app** (mobile) | Residents | Report a commons issue (roads, streetlights, water, garbage, drains, parks) · neighbours confirm it · vote on priorities · rate outcomes |
| **Representative app** (desktop) | Elected officials | See the ranked agenda · commit to a signed plan with dates · build a portable public record |

Everything is **scoped to public property only** — never personal grievances (certificates,
pensions, ration cards remain the job of existing government portals).

The loop: *citizen reports → neighbours confirm → citizens vote on priority → representative
commits a signed plan → work is rated on completion → the result becomes the representative's
permanent, portable public record.*

## How it works, step by step

**Citizen side (mobile app)**

1. **Verify & declare an area.** A resident verifies their identity once and declares which
   neighbourhood/ward they belong to, using a zero-knowledge proof generated on their own device
   — the app proves "verified resident of this area" without revealing who they are, and no PII
   ever leaves the phone.
2. **Report an issue.** They report a problem with public property only (pothole, broken
   streetlight, overflowing drain, etc.), with a photo and location, posted publicly or
   anonymously.
3. **Neighbours confirm it.** Other verified residents of the same area co-sign the report. Since
   one identity maps to exactly one area, confirmations can't be faked — each is a distinct real
   neighbour.
4. **Vote on priorities.** A rolling, advisory ballot lets residents rank what matters most,
   snapshotted weekly so it's comparable over time.
5. **Rate the outcome.** Once a project is marked done, residents rate the *work*, never the
   *person*.

**Representative side (desktop app)**

6. **See the live agenda.** The representative sees the same ranked list of issues in real time,
   for free — instead of paying for expensive polling or campaign research.
7. **Commit a signed plan.** They commit to specific items with dates, publicly and signed.
   Slippage isn't hidden — a missed date shows up next to the original promise.
8. **Build a public record.** Citizen ratings roll into a **derived score** — a formula anyone
   can recompute from public entries — becoming the representative's portable record across
   election terms (it belongs to the person, not the seat).

**What holds it together (the trust layer)**

- **Two identity stacks, one ledger.** Citizens stay unlinkable (zero-knowledge, on-device keys);
  representatives are attributable (credentials tied to the published election result), so every
  commitment is signed and traceable.
- **The backend holds no keys.** Signing/verification happens in government-run trust services
  (the Affinidi/OpenVTC VTI stack): an election-commission attester confirms who won the seat,
  department attesters vouch for topics in their domain, an anonymity checker confirms "a real
  resident" without learning who, and a signing service writes everything to an append-only,
  publicly recomputable ledger.
- **The trust anchor and the signer are never the same party**, so no single administration can
  quietly edit, delete, or suppress the record. Revocation just means a term ended, not a
  discretionary decision.
- Deliberately excluded: binding votes, person-ratings, comment threads — so the platform can
  never become a parallel government, a mob, or a captured forum. It only ever feeds the existing
  ballot box with better information.

## Why representatives adopt it voluntarily

This is not sold as an anti-corruption tool aimed at officials — it's a **campaign asset**.
Local campaigns routinely cost far more than the legal spending cap (much of it in
unverifiable cash, liquor, and gifts) to buy an unprovable claim of good governance. Naadi gives
a performing representative the same claim, but **signed, timestamped, and checkable** — for
free. First adopters are expected to be performers who want their work to speak for them;
non-partisanship is a constitutional requirement so the mirror stays credible to every party.

## Why it's hard to erase (the trust architecture)

Trust comes from architecture, not a promise:

- **Two identity stacks, one ledger.** Citizens use unlinkable, on-device zero-knowledge proofs
  of residency — no PII ever leaves the phone, and no one (including Naadi) can link two actions
  to one person. Representatives use attributable, portable credentials tied to the published
  election result.
- **The backend holds no keys, ever.** All signing happens in government-run trust services
  built on the Affinidi/OpenVTC **VTI stack** — an election-commission attester, department
  attesters, an anonymity checker, and an always-on signing service writing to an append-only,
  publicly recomputable ledger.
- **The trust anchor and the signer are never the same party** — no single administration can
  quietly edit or delete the record. Revocation is just a term's expiry date, not a discretionary
  decision.
- Deliberately **no binding votes, no person-rating, no comment threads** — the platform informs
  the ballot box, it never replaces it, and there is no moderation surface to capture.

## Tech stack

**Trust & identity layer (VTI / OpenVTC stack) — well documented**, see [vti.md](vti.md):

- **Language/runtime**: Rust (~342k lines across the VTI repos), Apache-2.0 licensed.
- **Two service types**: **VTA** (Verifiable Trust Agent) — key custody + signing oracle, one per
  org/person; **VTC** (Verifiable Trust Community) — membership, credentials, admin UI, no key
  minting.
- **Identity**: DIDs — `did:key` (ephemeral/bootstrap), `did:webvh` (production, self-certifying,
  portable — used as the interim identity for everyone per [architecture.html](architecture.html)),
  `did:peer`.
- **Credentials**: W3C VC + Data Integrity (`eddsa-jcs-2022`), SD-JWT-VC, and **BBS+** for
  unlinkable selective disclosure (feature-gated, not yet audited) — the path toward true citizen
  anonymity.
- **Revocation**: W3C BitstringStatusList.
- **Transport**: DIDComm v2 (authcrypt via mediator), REST/HTTPS, TSP (ToIP Trust Spanning
  Protocol).
- **Trust registry**: TRQP v2.0.
- **Policy engine**: embedded Rego (`regorus`), runtime CRUD, no restarts.
- **Key storage**: `fjall` embedded LSM, AES-256-GCM at rest; **AWS Nitro TEE** for
  hardware-isolated custody so even the host operator can't read the seed.
- **Standardization vehicle**: Trust Tasks (JSON-based bilateral interaction spec, all still
  `draft` status), used as the wire format for Naadi's own operations under a `naadi/` vendor
  sub-namespace.

**Application layer — only loosely specified**, see [architecture.html](architecture.html) and
[mockups.html](mockups.html):

- **Citizen app**: mobile (phone-frame mockups), light theme, "Material-3 token spirit," Inter
  typeface, red primary color.
- **Representative / admin portals**: desktop web, same design language.
- **Backend ("Naadi API" + snapshot/score jobs)**: described only as "pure logic, no signing" —
  no framework or language is committed to in the docs.
- **Current mockups** are static HTML/CSS pages, used for design review — not the production
  frontend stack.
- **Identity roadmap**: `did:webvh` for everyone as an interim step, with **Anon Aadhaar** planned
  for citizens later, plus a ZK verifier + nullifier service to prevent duplicate anonymous
  posting.

**Gap**: no mobile framework (React Native/Flutter/native), backend language/framework, or
database is committed to yet — those decisions aren't documented in this repo.

## Commercial angle

This isn't purely altruistic. The go-to-market path is: partner with think tanks for credibility
→ pitch and partner with governments (the representative's-record product is the wedge) → build
with forward-deployed engineers on the ground → scale to more cities only if the thesis proves
out, with dated, measurable abort conditions at every gate. Even if scaling stops, a complete,
useful public record of local governance — one that didn't exist before — remains.

## Key risks, stated openly

- **Self-padding**: a representative could inflate their own score before citizen ratings exist
  at scale. Mitigated by citizen ratings eventually outweighing self-reported activity, by the
  score being publicly recomputable, and by challengers being able to build a record too.
- **Co-option**: a government could fork it into an official app and strip the parts that can't
  be deleted. Mitigated by open source, a mirrored append-only ledger, and recomputable scores.
- **Hollowing / immune response / faction capture**: mitigated by anchoring to the election
  record rather than a ministry, by aggregate (never individual) signal, and by non-partisanship
  written into the operating trust's constitution.

## Sources

- [pitch.html](pitch.html) — full narrative pitch deck
- [architecture.html](architecture.html) — end-to-end system architecture
- [mockups.html](mockups.html) — product screen mockups
- [writeup.md](writeup.md) — project vision and naming
- [vti.md](vti.md) — assessment of the Verifiable Trust Infrastructure (VTI/OpenVTC) stack
- [research.md](research.md) — CDPI government-engagement context
