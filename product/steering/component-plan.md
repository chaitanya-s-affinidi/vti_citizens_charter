# Naadi — Component Build Plan

**Assumption for this plan: nothing exists yet.** No client apps, no backend, and no government
trust services (VTA/VTC, registries, attesters) are deployed. This sequences what to stand up,
in what order, and what can be built vs. simply deployed/configured from existing open source
(per [vti.md](vti.md) and [architecture.html](architecture.html)).

## Component inventory

| Component | Owner | Build or deploy? | Depends on | Repository |
|---|---|---|---|---|
| VTA signing service | Trust layer (govt-run) | **Deploy** — self-hosted or Nitro-TEE VTI stack | Nothing — this is the foundation | [OpenVTC/verifiable-trust-infrastructure](https://github.com/OpenVTC/verifiable-trust-infrastructure) (`vta-service`, `vta-enclave`) |
| `did:webvh` registry | Trust layer (govt-run) | **Deploy** — DID hosting service | VTA signing service | [affinidi/affinidi-webvh-service](https://github.com/affinidi) |
| SEC VTC (election-commission attester) | Trust layer (govt-run) | **Deploy + configure** | `did:webvh` registry, a real feed of the published election result | [OpenVTC/verifiable-trust-infrastructure](https://github.com/OpenVTC/verifiable-trust-infrastructure) (`vtc-service`), configured as one community |
| Department VTCs (roads, water, parks, …) | Trust layer (govt-run) | **Deploy + configure**, one per department | `did:webvh` registry | Same `vtc-service` binary, one deployed instance per department |
| ZK verifier + nullifier | Trust layer (govt-run) | **Build** — no ready-made service exists; only low-level primitives do | `did:webvh` registry | [affinidi/affinidi-zkp-crypto-rs](https://github.com/affinidi/affinidi-zkp-crypto-rs) and [affinidi/affinidi-vc-zkp-dart](https://github.com/affinidi/affinidi-vc-zkp-dart) (partial), or `vta-vault`'s `bbs.rs` scaffolding |
| Naadi API | Naadi | **Build** | `did:webvh` registry, Department VTCs | None — Naadi-owned |
| Snapshot & score jobs | Naadi | **Build** | Naadi API data | None — Naadi-owned |
| Administrator portal (web) | Naadi | **Build** | Naadi API, `did:webvh` registry | None — Naadi-owned |
| Representative portal (web) | Naadi | **Build** | Naadi API, SEC VTC | None — Naadi-owned |
| Citizen app (mobile) | Naadi | **Build** | Naadi API, ZK verifier + nullifier | None — Naadi-owned |

## Repositories for the "deploy" components

Everything in the trust layer that's marked **Deploy** comes from one Rust workspace plus its
setup guides — none of it needs to be written from scratch:

- **[OpenVTC/verifiable-trust-infrastructure](https://github.com/OpenVTC/verifiable-trust-infrastructure)**
  — the actual VTA and VTC binaries (`vta-service`, `vta-enclave` for Nitro-TEE, `vtc-service`).
  One VTA can host many VTCs, so the SEC VTC and every Department VTC are just separately
  configured `vtc-service` instances sitting on the same VTA. Apache-2.0.
- **[OpenVTC/vti-setup](https://github.com/OpenVTC/vti-setup)** — role-based setup guides
  (`sysop/` to stand up VTA + DID host + mediator, `community-manager/` to bootstrap a VTC,
  `developer/` to join one). This is the fastest path to a working dev stack.
- **affinidi-webvh-service** and **affinidi-messaging-mediator** (Affinidi packages, referenced
  from `vti-setup`) — the `did:webvh` DID host and the DIDComm v2 mediator the VTA talks over.
- **[OpenVTC/openvtc](https://github.com/OpenVTC/openvtc)** — CLI/TUI for joining and
  participating in a VTC; useful for testing the citizen/representative side manually before
  the real apps exist.

**No repository exists yet for the ZK verifier + nullifier as a whole service.** Two candidate
primitives exist, but all three are partial:

- **[affinidi/affinidi-zkp-crypto-rs](https://github.com/affinidi/affinidi-zkp-crypto-rs)** — a
  real, working Rust library providing BabyJubJub EdDSA sign/verify and Poseidon hashing, exported
  via FFI to iOS/Android/desktop. These are exactly the primitives a circom-style ZK circuit needs
  for commitments and nullifiers — but the repo stops there: no circuit, no proof
  generation/verification, no Merkle tree of registered residents or server-side verify endpoint.
  It's a crypto engine, not the service.
- **[affinidi/affinidi-vc-zkp-dart](https://github.com/affinidi/affinidi-vc-zkp-dart)** — the
  closest match found so far. A Dart SDK implementing an "Untraceable-ZK-VC" issuer/holder/verifier
  workflow on top of `affinidi-zkp-crypto-rs`, with real Circom circuit files included. It covers
  selective-disclosure commitments (e.g. prove a claim without revealing the underlying value) but
  has **no nullifier concept** at all, and its own README states the bundled `VcVerifier` is
  "intended strictly for local debugging... not production" — a real production verifier and the
  actual snark-proving step both live outside this library.
- **BBS+ scaffolding in `vta-vault`** (inside the VTI repo) — feature-gated and unaudited, but
  aligned with the unlinkable-credential path [vti.md](vti.md) recommends over Groth16/circom.

Treat the ZK verifier + nullifier as a genuine build task either way, budget for a security audit
before relying on either primitive, and pick one path deliberately rather than mixing both —
[vti.md](vti.md)'s own assessment favors the BBS+ route over the Affinidi Groth16/circom ZKP
stack that `affinidi-zkp-crypto-rs` belongs to.


## Component details

### VTA signing service
- **Purpose**: the one place private keys ever live and the one place signatures ever get made.
- **What it does**: derives keys, signs whatever payload it's handed (an attestation, a
  credential, a commitment), and writes the result to the append-only record. It never inspects
  or judges the content it signs.
- **Why it matters**: it's the root of trust for the entire system — if this weren't separate
  from Naadi's own backend, Naadi could forge any record. Everything else in the plan exists to
  route work *to* this service, never to replace it.

### `did:webvh` registry
- **Purpose**: gives every citizen, representative, and admin exactly one durable, portable
  identity to sign and attest against.
- **What it does**: issues and resolves self-certifying DIDs, backed by a signed, append-only
  `did.jsonl` log so an identity survives even a domain move.
- **Why it matters**: without a shared identity registry, the SEC VTC, Department VTCs, and ZK
  verifier would each need their own notion of "who is this," fragmenting trust. It's the
  identity substrate everything else builds on.

### SEC VTC (election-commission attester)
- **Purpose**: proves a representative actually won the seat they claim to hold.
- **What it does**: issues representative credentials by checking a candidate against the State
  Election Commission's published result — a public, non-discretionary source, not a
  municipality's own say-so.
- **Why it matters**: this is what stops any single administration from installing or removing a
  rival's credential. A representative's authority to sign commitments in Naadi is only as
  trustworthy as this attester's independence from local political control.

### Department VTCs (roads, water, parks, …)
- **Purpose**: gives each civic issue an accountable owner within government.
- **What it does**: one VTC per department, attesting that a reported issue falls in its remit
  and later attesting that it was resolved.
- **Why it matters**: this is the step that turns "someone complained" into "a named department
  is on record as responsible." An issue with no department attestation just ages publicly —
  which is itself the point: neglect becomes visible instead of disappearing.

### ZK verifier + nullifier
- **Purpose**: lets a citizen prove "I am a real, verified resident of this area" without
  revealing who they are.
- **What it does**: checks a citizen's anonymous-post proof and issues one nullifier per person
  per epoch, so the same person can't rack up duplicate confirmations or votes under different
  anonymous identities.
- **Why it matters**: this is what makes anonymous participation safe rather than a security
  hole. Without it, either citizens can't post safely (chilling honest reporting) or the system
  can be Sybil-attacked with fake duplicate accounts.

### Naadi API
- **Purpose**: the shared application logic behind every client surface.
- **What it does**: manages topics, polls, votes, and feedback, and routes each item to the
  correct department for attestation. Holds no signing keys itself.
- **Why it matters**: it's what lets three very different apps (citizen, representative, admin)
  share one consistent, correct view of the same data — and by holding no keys, it keeps Naadi
  from ever being able to unilaterally alter the trust record, even if it wanted to.

### Snapshot & score jobs
- **Purpose**: turns raw attested activity into the numbers people actually act on.
- **What it does**: scheduled jobs that compute weekly priority snapshots (what the ward wants
  most, right now) and the representative's public score, as a pure function anyone can
  recompute.
- **Why it matters**: this is the difference between a pile of signed records and a usable
  signal. A score no one can quietly edit is what makes the record credible enough to campaign
  on or vote by.

### Administrator portal (web)
- **Purpose**: the operational on-ramp for the whole system.
- **What it does**: onboards admins, verifies and registers representatives, registers
  department VTCs.
- **Why it matters**: it's necessarily the first thing built (P1), but is deliberately scoped as
  pure operations — never a discretionary gate over who gets to speak or be represented.

### Representative portal (web)
- **Purpose**: turns the ward's ranked agenda into a public, dated, signed commitment.
- **What it does**: shows the live priority list, lets a representative commit to items with
  dates, and displays their accumulating public record and score.
- **Why it matters**: this is the representative's actual incentive to participate — it replaces
  an unprovable, expensive campaign narrative with a free, checkable one.

### Citizen app (mobile)
- **Purpose**: the entry point for every piece of ground-truth signal in the system.
- **What it does**: lets a resident report an issue, confirm a neighbour's report, vote on
  priorities, and rate completed work — anonymously or publicly.
- **Why it matters**: without real, verifiable citizen input, the representative's score is just
  self-reported marketing. This app is what keeps the loop honest.

## Build phases

**P0 — Trust foundation (nothing citizen/rep-facing yet)**
- Stand up the VTA signing service (self-hosted for dev; Nitro-TEE for the pilot) and the
  `did:webvh` registry.
- Exit criteria: a test identity can be minted and a payload signed end-to-end.

**P1 — Identity & registration**
- Administrator portal first; admins register.
- SEC VTC deployed and wired to a real election-result feed; representatives verified and
  credentialed against it.
- Citizens register and get a `did:webvh` identity (interim — see gap below).
- Exit criteria: every person type in the system has a verifiable identity.

**P2 — Attestation**
- Department VTCs deployed and configured, one per department.
- Naadi API built enough to route topics/issues to the right department for attestation.
- Exit criteria: an unattested item visibly ages; an attested one carries a department signature.

**P3 — Expression**
- Citizen app and Representative portal built out: report, confirm, vote, plan commitments.
- Every vote authenticated, every public comment signed.
- Exit criteria: a citizen can report → confirm → vote, end to end, against real trust services.

**P4 — Feedback loop**
- Snapshot & score jobs built and running on a schedule.
- ZK verifier + nullifier integrated so anonymous posting is safe and non-duplicable.
- Exit criteria: an official's public record and score update automatically from attested data,
  tamper-evident end to end.

## Sequencing notes

- **VTA + `did:webvh` registry must exist before anything else** — every other component attests
  or signs through them, so they're the first things stood up, even in a throwaway dev
  configuration.
- **SEC VTC has an external dependency**: it needs a real, structured feed of the published
  election result. This is a government-partner integration, not a pure engineering task — flag
  it early in any pilot conversation.
- **ZK verifier + nullifier is the highest-risk build.** BBS+ (the right long-term primitive) is
  unaudited in the upstream VTI stack. Plan for two options: ship P3 with a simpler interim
  anonymity scheme, or budget time for a security audit before relying on BBS+.
- **Naadi API and the client apps can be scaffolded early against mocked trust services** — static
  mockups already exist (see [mockups.html](mockups.html)) — and swapped to real VTA/VTC
  integrations once P0–P2 land, so client-side work doesn't have to wait on the trust layer.

## Environments

- **Dev/sandbox**: single-node, self-hosted VTA + VTC, no TEE — for internal development only.
- **Pilot**: Nitro-TEE-hosted trust services, run by the government partner, once one is secured
  (see the go-to-market path in [highlevel-overview.md](highlevel-overview.md)).

## Open decisions

- Mobile framework, backend language/framework, and database are still undecided (see the
  Tech stack gap in [highlevel-overview.md](highlevel-overview.md)).
- Whether the ZK verifier ships with BBS+ or an interim scheme for the first pilot.
- Who operates the trust services for the pilot — a self-hosted deployment run by the government
  partner, or a managed "VTA Farm" instance with the partner holding the admin DID.
