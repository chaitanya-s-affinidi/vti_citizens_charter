---
title: Affinidi ZKP Stack — Capability Assessment
type: research
status: draft
created: 2026-08-14
tags: [zkp, affinidi, cryptography, anonymity, unlinkability, groth16, bbs, identity, due-diligence]
summary: Source-level assessment of affinidi-zkp-crypto-rs and affinidi-vc-zkp-dart. The repos ship EdDSA/Poseidon primitives and a credential format but NO prover, NO verifier, NO revocation — the unlinkable-anonymous-credential story is a design document, not shipped code. Cloud-hosted holder keys would break the anonymity guarantee outright.
---

# Affinidi ZKP Stack — Capability Assessment

> Read before treating Affinidi as Naadi's ZKP dependency. Both repos were cloned and read at
> source (last commit 2026-05-11). Claims below are marked FACT (read in the code) or
> INFERENCE. This document exists because the name `affinidi-vc-zkp-dart` promises considerably
> more than the code delivers, and Naadi's identity design must not be built on that promise.

## 1. Bottom line

| Question | Answer |
|---|---|
| Can it issue a credential? | **Yes** — working today |
| Can it generate a ZK proof? | **No** — no prover in either repo |
| Can it verify a ZK proof? | **No** — no verifier, no verification key handling |
| Can it do unlinkable presentations? | **Designed, not implemented** |
| Can it revoke? | **No** — zero revocation code |
| Is it audited? | **No** |
| Production ready? | **No.** Rust crate is v0.1.0, not on crates.io |

`affinidi-zkp-crypto-rs` is a competent but small (~1,950 LOC) **primitive shim** — Poseidon
hashing plus Baby JubJub EdDSA — with a hand-rolled JSON-over-C FFI. It contains no circuits and
no ZK. **The "zkp" in the name is aspirational.**

`affinidi-vc-zkp-dart` (`vc_zkp` v1.2.5) is a thin Dart binding over that crate via Dart native
assets, plus a commitment-based credential format and a *documented but unimplemented* Groth16
presentation protocol.

## 2. What the cryptography actually is (FACT)

Not BBS+, not CL signatures, not accumulators. It is the **iden3/Circom stack**:

- **Curve**: BN254 scalar field; **Baby JubJub** (twisted Edwards, EIP-2494) for signatures.
- **Signature**: EdDSA-Poseidon over Baby JubJub, bit-compatible with `circomlibjs.signPoseidon()`.
- **Hash**: Poseidon over BN254 field elements.
- **Proof system**: Groth16 over BN254 via Circom — *circuits are reference examples only*
  (`example/circuits/UZKPVCProof.circom`, `UZKPVCPayloadThreshold.circom`).
- **Predicates**: only `GreaterThan(252)`. No range proofs, no set membership, no accumulator.

Note `src/blake.rs` — a from-scratch 323-line **BLAKE-512** (the original SHA-3 candidate, not
BLAKE2) implementation, required for circomlibjs nonce derivation compatibility. Hand-rolled
legacy hash + hand-rolled curve arithmetic, both unaudited. Flag for any security review.

**Credential shape** (`doc/protocol.md`): each claim is
`Poseidon([index, encodeString(fieldName), typeTag, encodedValue])`; commitments are
flat-concatenated, one Poseidon over the array gives the digest, and the issuer EdDSA-signs it.
Selective disclosure is **predicate-only by design** — revealing an actual attribute value is
not a supported circuit.

## 3. The missing half (FACT)

`example/example.dart` explicitly instructs the developer to obtain `iden3/circom-witnesscalc`
and `iden3/rapidsnark` themselves, perform their own trusted setup, and prove/verify with
external tooling. There is no Groth16 verifier in Dart, no `.zkey`, no proving artifacts.

`grep -i "revoc|accumulat|nullifier"` across both repos returns **zero hits**.

No test in either repo exercises a ZK proof — because there is no prover.

The only working presentation path today is `VcVerifier.verifyDocument`, which hands the
verifier the **entire plaintext credential including the holder's public key**. Its own doc
comment says it is "intended for tests and local debugging." INFERENCE (strong): anyone
shipping this as-is without wiring rapidsnark ships a fully non-anonymous system.

## 4. Anonymity limits — the part that matters for Naadi

The circuit shape *does* support "I hold a credential from issuer P" without revealing which
holder: `holderAx`/`holderAy` are private inputs, and only `blinded_digest` is output. But the
practical limits are serious and must be stated in any Naadi claim:

1. **The proof system is missing.** Unlinkability is a property of a proof you cannot yet generate.
2. **`issuer_pubkey` is a public signal, deliberately not hidden.** The anonymity set is
   *everyone holding a credential from that exact issuer key*. There is no ring or issuer-set
   proof. For "employee of Department X", that set may be small enough to be worthless — this is
   precisely the whistleblower case.
3. **No revocation at all.** No registry to leak, but also no way to revoke a coerced or leaked
   credential except rotating the issuer key — which invalidates every credential and is itself
   a correlating event.
4. **Blinder factor is holder-chosen and public.** Reuse across sessions is trivially linkable
   and nothing in the code enforces freshness; session/nonce management is left to the app.
5. **Deterministic commitments, no salt.** Low-entropy claims (`age`, `nationality`) are
   brute-forceable if the commitment array ever leaks. Justified in `protocol.md` on the grounds
   that the array stays private — the debug verifier path violates that assumption.
6. **Everything outside the circuit is unaddressed** — IP, TLS fingerprint, timing, transport
   identifiers, push tokens. The doc's "cannot correlate any two presentations" is a claim about
   circuit public signals *only*.

This reinforces the standing caveat in [UBIQUITOUS_LANGUAGE.md](../../../UBIQUITOUS_LANGUAGE.md)
and [TECH-BLOCKS.md §6](../design/TECH-BLOCKS.md): **ZKP identity is partial protection.** Nothing
here changes that; if anything it lowers the ceiling.

## 5. Cloud key custody — the decisive constraint

This is the finding that shapes Naadi's architecture.

| Custody | Effect |
|---|---|
| **Issuer keys in the cloud** | **Fine.** Costs nothing in anonymity — the issuer key is public knowledge. Correct home for a hosted signing service. |
| **Holder keys in the cloud** | **Breaks the anonymity guarantee outright.** |

The untraceability argument rests entirely on `holderAx`/`holderAy` and the raw claim values
being *private circuit witnesses*. A cloud service that holds the holder key and generates the
proof sees the holder identity, the credential, the verifier challenge, and the timestamp of
every presentation. It becomes a **perfect correlation oracle** and a single point of compulsion
(subpoena, insider, breach). The verifier still cannot link presentations — **the custodian can
link all of them, to a named account.**

A hosted-wallet variant is therefore *anonymity theatre*. The compatible split is:
**issuer-side custody in the cloud, holder keys and proof generation strictly on-device.** That
is exactly why the repos ship iOS/Android prebuilds and point at rapidsnark for on-device
proving.

If hosted holder keys were ever a product requirement, the honest options are (a) drop the
anonymity claim, or (b) move to a scheme supporting blind signing/proving — which this stack
does not.

**Deployment caveat (INFERENCE):** the crate takes a raw hex private key at the FFI boundary,
and no standard HSM supports Baby JubJub. So even the issuer key sits in software memory unless
Baby JubJub EdDSA is reimplemented inside the HSM.

## 6. Integration status (FACT)

There is **no VC data-model or DIDComm integration**: no W3C VC JSON-LD, no JWT/SD-JWT
serialization, no DID resolution, no DIDComm envelopes, no `did:key`. The credential is a
bespoke JSON blob; `header['issuer']` is a raw `Ax,Ay` string, and DID resolution is explicitly
"outside this library."

To use this in an SSI stack Naadi would have to build: a DID method publishing Baby JubJub keys,
a VC↔commitment mapping, a presentation-exchange profile carrying proof + public signals, and a
verifier loading the verification key.

## 7. Implication for Naadi

1. **Do not treat Affinidi as Naadi's ZKP dependency.** What Affinidi realistically offers today
   is **standards, vocabulary and relationship** — Trust Task document shapes, DIDs, the VTI
   hosting model — not working ZKP cryptography. See
   [verifiable-trust-infrastructure.md](verifiable-trust-infrastructure.md).
2. **Anon Aadhaar remains the correct citizen-identity choice.** It is a deployed stack with a
   real prover and a working nullifier scheme — everything this one lacks. The
   [TECH-BLOCKS.md §1](../design/TECH-BLOCKS.md) decision stands and is *strengthened* by this
   assessment.
3. **If unlinkable selective disclosure is ever needed for credentials, evaluate BBS+ first** —
   unlinkable presentations with no circuit, no trusted setup, and mature IETF drafts — rather
   than building a Groth16 prover, trusted setup and revocation layer on top of a v0.1.0
   primitive shim.
4. **Officials' credentials are the safe place for this stack.** Signed role attestations with
   cloud-held issuer keys need none of the missing pieces.

## 8. Maturity summary

| Signal | Value |
|---|---|
| Rust crate | `affinidi-zkp-crypto` v0.1.0, Apache-2.0, not on crates.io |
| Dart package | `vc_zkp` v1.2.5 on pub.dev, Dart SDK ^3.10.0 |
| Last commit | 2026-05-11 (both) |
| Tests | ~30 Rust, 24 Dart — all primitive/compat vectors; none exercise a proof |
| Audit | None claimed anywhere |
| Engineering quality | Plumbing is good (CI, melos, prebuilds, `catch_unwind`, `zeroize`); cryptographic scope is immature |
