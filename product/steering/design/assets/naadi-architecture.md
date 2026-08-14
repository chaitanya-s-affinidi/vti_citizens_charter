# Naadi end-to-end architecture — Mermaid source (alternate view)

> The canonical diagram is `naadi-architecture.html` — a hand-built, icon-based horizontal C4
> strip (plain HTML/CSS, Material Symbols, two ownership colors: green = built by Naadi,
> blue = Affinidi/OpenVTC-VTI stack). This file keeps a Mermaid rendering of the same
> structure for anyone who wants to regenerate or restyle. Non-canonical.

Phases per `../PHASE-PLAN.md`: P1 identity & registration · P2 department VTC attestation ·
P3 authenticated voting + public comments · P4 attested feedback loop. Interim identity =
did:webvh for everyone; end state = Anon Aadhaar for citizens. The backend is pure logic —
all signing happens in the trust services; the VTA is shared by every trust component.
Ledger internals are deliberately not shown — they live inside the VTA.

```mermaid
flowchart LR
    subgraph People["People"]
        CIT([Citizen]):::person
        REP([Elected representative]):::person
        ADM([Government administrator]):::person
    end

    subgraph Apps["Client apps - built by Naadi"]
        CA[Citizen app - mobile]:::naadi
        RP[Representative portal - desktop]:::naadi
        AP[Administrator portal - P1 first]:::naadi
    end

    subgraph Backend["Backend - built by Naadi - pure logic"]
        API[Naadi API]:::naadi
        SNAP[Snapshot and score jobs]:::naadi
    end

    subgraph Trust["Trust services - run by government - Affinidi stack"]
        VTC[Department VTCs - P2]:::affinidi
        SEC[SEC VTC - P1<br/>election-commission VTC]:::affinidi
        DID[did:webvh registry - P1]:::affinidi
        ZK[ZK verifier + nullifier]:::affinidi
        VTA[VTA signing service - shared]:::affinidi
    end

    CIT --> CA
    REP --> RP
    ADM --> AP
    CA -->|posts - public or anonymous| API
    RP --> API
    AP -->|P1: onboarding, dept VTC registry| API
    API -->|every item attested and signed| Trust
    SNAP --- API
    VTC --> VTA
    SEC --> VTA
    DID --> VTA
    ZK --> VTA

    classDef person fill:#FFFFFF,stroke:#23406E,color:#191C20
    classDef naadi fill:#E6F3EA,stroke:#9CCDAD,color:#1F5236
    classDef affinidi fill:#E7F0FE,stroke:#9DBCE8,color:#1D3A66
```
