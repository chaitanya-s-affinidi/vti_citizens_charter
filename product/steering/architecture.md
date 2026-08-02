# Architecture

## Why Decentralized

| Requirement | Rationale |
|-------------|-----------|
| Immutability | Politicians cannot delete complaints or alter records |
| Censorship resistance | Buy time before power structures realize the platform's strength. Once large enough, too costly to shut down |
| Privacy (ZKP) | Protect citizen reporters — confirm they're Indian citizens without revealing identity. Location of report may be inferrable, but reporter identity must not be |
| No single point of seizure | Non-profit trust + decentralized data = nothing to raid, nothing to seize |

---

## NOT Blockchain-First

Decentralized ≠ blockchain. Architecture should use:

- **Append-only verifiable data structures** (Merkle trees, certificate transparency-style logs)
- **Zero-knowledge proofs** for citizen identity verification ("is Indian citizen" without revealing who)
- **Federated/replicated storage** (no single server to seize)
- **End-to-end encryption** for reporter identity
- **Open-source code** (can't be suppressed — anyone can fork and redeploy)

---

## Technology Stack (Indicative)

| Layer | Approach |
|-------|----------|
| Citizen interface | PWA + WhatsApp bot + Telegram bot. Voice-note capable. Local language NLP. |
| Identity | DID-based. Verifiable credential proving ward residency. ZKP for anonymous reporting. |
| Data | Federated append-only stores. Merkle-tree verifiable. No single server. |
| Official interface | Dashboard per ward. Resolution workflow. Public performance metrics. |
| AI layer | Photo → issue classification. Voice → text. Gazette → structured data extraction. |
| Open source | Full codebase public. Anyone can audit. Anyone can fork. |

---

## Affinidi/VTI Relevance

The architecture maps directly to Affinidi's Verifiable Trust Infrastructure:

- **Verifiable credentials** to prove citizenship without revealing identity
- **DID-based identity** for officials/contractors (public accountability tied to verifiable identifiers)
- **Trust Tasks** framework for structured civic-governance interactions
- **Selective disclosure** — citizen proves jurisdiction/ward residency without revealing address

See [affinidi-integration.md](affinidi-integration.md) for detailed capability mapping.
