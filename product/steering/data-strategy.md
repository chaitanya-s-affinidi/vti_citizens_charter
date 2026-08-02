# Data Strategy

## The Upstream Data Problem

Government data is unstructured — PDFs, gazetted notifications, buried in PWD files. Machine-readable data on "who built this road, how much was budgeted, what standard applied" largely doesn't exist.

---

## Phased Approach

### Phase 1: RTI + Crowdsource

- Use RTI (Right to Information) requests to extract baseline data
- Crowdsource: citizens photo/report issues (potholes, broken infrastructure)
- AI-assisted extraction from government gazette notifications
- No judicial-grade evidence required at this stage — just visibility

### Phase 2: Structured Government Integration

- Partner with municipalities that volunteer
- Integrate with existing e-governance portals (CPGRAMS, state grievance systems)
- Standardize: project → budget → contractor → timeline → quality standard → responsible officer

### Phase 3: Verifiable Audit Trail

- Every project gets a verifiable record: allocation, contractor, timeline, completion, quality assessment
- Citizen reports linked to specific projects/officials
- Historical performance scores per ward, per representative

---

## Garbage-In-Garbage-Out Mitigation

| Strategy | Implementation |
|----------|---------------|
| Document quality flagging | Community verification by multiple citizens |
| Source attribution | RTI-sourced vs. crowdsourced vs. official (clearly labeled) |
| Confidence scoring | Verified > partially verified > unverified |
| AI classification | Photo → issue type (pothole, garbage, drainage, etc.) |
| Location verification | GPS coordinates embedded in reports |

---

## Data Model (Conceptual)

```
Ward
├── Representative (name, party, term)
├── Projects[]
│   ├── Project ID
│   ├── Type (road, drainage, etc.)
│   ├── Budget allocated
│   ├── Contractor
│   ├── Timeline (start → expected completion)
│   ├── Responsible official
│   └── Quality standard applied
├── Issues[]
│   ├── Issue ID
│   ├── Type (pothole, garbage, etc.)
│   ├── Location (GPS)
│   ├── Reported by (anonymous ZKP)
│   ├── Photos/voice notes
│   ├── Status (reported → acknowledged → resolved → verified)
│   └── Linked project (if applicable)
└── Performance metrics
    ├── Issues reported (count)
    ├── Issues resolved (count, %)
    ├── Avg. resolution time
    └── Citizen satisfaction score
```
