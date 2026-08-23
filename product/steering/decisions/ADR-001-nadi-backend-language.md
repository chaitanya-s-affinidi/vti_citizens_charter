---
id: ADR-001
type: decision-record
title: Nadi backend language — Rust vs Go
date: 2026-08-13
status: accepted
feature: nadi-backend-language
---

# ADR-001: Nadi backend language — Rust vs Go

## Context

Nadi's backend language was never actually decided, and the repo contradicts itself: the engineering docs (`tenants/naadi/engg/README.md`, `README.md`, `index.html`) say Go (Phase 2, "leave it alone"), while `tenants/naadi/product/steering/affinidi-integration.md` labels the backend box "NAADI BACKEND (Rust)" sitting on the Affinidi VTI layer. The workathon needs one durable answer. The backend's job is a thin append/read gateway over a Merkle log (`product/steering/design/TECH-BLOCKS.md` §8) whose hot path is I/O-bound: many concurrent citizen report submissions, each making an outbound Affinidi VTI / Trust-Task call ("VTA") that is the real bottleneck, not CPU.

## Options Considered

1. **Go** — existing `idiomatic-go` tooling, Chai's mastery of Go concurrency, fastest to ship in a week; but diverges from the all-Rust Affinidi stack.
2. **Rust (Tokio/Axum)** — aligns with the all-Rust Affinidi/VTI stack (TDK, WebVH) for reuse, company-preferred, a deliberate learning goal, and stronger memory/tail behavior at high concurrency; but slower first week and a steeper authoring curve.

## Decision

Adopt **Rust (Tokio + Axum)** as Nadi's durable backend language. Week 1 of the workathon still proceeds on Go as planned; the public API contract is kept language-agnostic (Trust-Task document shapes adopted now per TECH-BLOCKS §3) so the Go-to-Rust swap is a transport change, not a redesign.

## Rationale

A runnable I/O-bound benchmark (`sessions/06-backend-rust-vs-go/benchmark/`, mocked VTA call = random 50-250ms sleep) confirmed the workload is latency-bound: at low concurrency Go and Rust are indistinguishable (N=100: both ~400 req/s, p50 ~150ms). So raw concurrency does not decide it, which removes Go's assumed advantage rather than proving one for Rust. Where they diverge is the tail under citizen-scale load: at N=50,000 in-flight, Rust held wall time near the ideal ~250ms floor (278ms, 28MB peak RSS) while Go drifted to 610ms at 108MB — roughly 4x the memory per in-flight task and materially worse tail latency exactly at the scale Nadi targets. With performance a wash-to-Rust-favorable, the strategic axes carry the decision: the Affinidi stack is all-Rust, so Rust gives direct TDK/WebVH reuse and one language across the org; the company prefers Rust; and Chai wants to learn Rust clean-code through this build. Go was rejected because its only real edge was ship-speed, which the parallel week-1 Go track already captures without committing the durable codebase to it.

## Consequences

- Week 1 ships on Go; the durable rebuild is in Rust, so there is a deliberate throwaway/rewrite cost accepted in exchange for stack alignment and the learning goal.
- The Rust clean-architecture tooling was updated in this session to enforce explicit domain/usecase/adapter layering (previously only the Go tooling did), including a named home for the external VTI/VTA client adapter behind an `Arc<dyn VtiClient>` port. See `tools/coding/rust/agents/rust-clean-architecture.md` and `tools/coding/rust/skills/new-rust-feature/`.
- The API contract must stay language-agnostic (Trust-Task shapes) until the Rust cutover, or the swap stops being a transport change.
- Team velocity dips short-term while Rust proficiency ramps; this is an accepted, intentional cost of the learning goal, not an oversight.
