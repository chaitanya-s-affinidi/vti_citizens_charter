# Affinidi Integration

## How Naadi Maps to Affinidi's VTI Stack

Naadi could be built on Affinidi's Verifiable Trust Infrastructure:

| Affinidi Capability | Naadi Use Case |
|--------------------|---------------|
| **Affinidi Vault** | Citizen identity wallet — prove residency without revealing address |
| **Verifiable Credentials** | Ward-resident credential, citizen-of-India credential |
| **DID Infrastructure** | Verifiable identifiers for officials, contractors, government bodies |
| **Trust Tasks** | Structured civic interactions (report → acknowledge → resolve → verify) |
| **Selective Disclosure** | ZKP-based anonymous civic reporting |
| **Affinidi Messaging** | Transport layer for Trust Task documents between citizen ↔ government |

---

## Detailed Capability Mapping

### Affinidi Vault → Citizen Identity

**Problem**: Citizens need to prove they're legitimate residents of a ward without revealing their full identity (for protection from retaliation).

**Solution**:
- Citizen holds VC in Affinidi Vault: "Resident of Ward X, City Y"
- When reporting, citizen presents ZKP: "I am a valid ward resident" without revealing name/address
- Vault protects private keys; selective disclosure protects identity

### Verifiable Credentials → Trust Anchors

**Problem**: How do you know a report is from a real citizen, not a bot or outsider?

**Solution**:
- **Citizen-of-India credential** — issued by Aadhaar-linked service (not storing Aadhaar, just proving citizenship)
- **Ward-resident credential** — issued by municipality or derived from utility bills
- Reports signed with these credentials are verified submissions

### DID Infrastructure → Official Accountability

**Problem**: Officials and contractors need public, verifiable identities tied to their roles.

**Solution**:
- Each official gets a DID linked to their role: "Ward Officer, Ward 5, Indore"
- Contractors get DIDs tied to contracts: "Contractor for Road Project X"
- All official actions (acknowledging issues, resolving them) are signed by DIDs
- Public accountability trail that can't be repudiated

### Trust Tasks → Civic Workflow

**Problem**: Civic interactions are unstructured. No common vocabulary for "issue reported" → "issue acknowledged" → "issue resolved."

**Solution**: Define Naadi-specific Trust Task specifications:
- `naadi:report-issue` — citizen submits issue
- `naadi:acknowledge-issue` — official confirms receipt
- `naadi:assign-issue` — official assigns to department/contractor
- `naadi:resolve-issue` — official marks resolution
- `naadi:verify-resolution` — citizen confirms resolution

Each is a signed, timestamped, verifiable document.

### Selective Disclosure → Anonymous Reporting

**Problem**: Citizens fear retaliation for reporting. They need anonymity but also credibility.

**Solution**:
- ZKP proves "I am a valid resident" without revealing who
- Location can be approximate (ward-level, not GPS) if needed
- Photo/description provides evidence without identifying reporter
- Officials see "verified resident report" not "John Doe, 123 Main St"

### Affinidi Messaging → Secure Transport

**Problem**: How do Trust Task documents move between citizen and government?

**Solution**:
- Affinidi Messaging as transport layer
- End-to-end encrypted between citizen Vault and official system
- DIDComm protocol underneath
- WhatsApp bot as user-friendly frontend; Messaging as secure backbone

---

## Public-Good Reference Implementation

Naadi could serve as a **public-good reference implementation** demonstrating Affinidi's VTI stack applied to governance.

**Value for Affinidi:**
- Proof of VTI in high-stakes, high-visibility domain (governance)
- India market showcase
- Government relationship building
- Standards credibility (civic use case for Trust Tasks)

**Value for Naadi:**
- Enterprise-grade identity infrastructure
- ZKP capabilities without building from scratch
- Standards alignment (W3C, DIF, ToIP)
- Credibility from Affinidi/Temasek backing

---

## Integration Architecture (Conceptual)

```
┌─────────────────────────────────────────────────────────────┐
│                    NAADI APPLICATION                         │
├─────────────────────────────────────────────────────────────┤
│  Citizen Interface    │  Official Interface    │  Admin     │
│  (WhatsApp/PWA)       │  (Dashboard)           │  (Config)  │
└───────────┬───────────┴───────────┬────────────┴──────┬─────┘
            │                       │                   │
            ▼                       ▼                   ▼
┌─────────────────────────────────────────────────────────────┐
│                 NAADI BACKEND (Rust)                         │
│  Issue management │ Trust Task orchestration │ Analytics    │
└───────────┬───────────────────────┬─────────────────────────┘
            │                       │
            ▼                       ▼
┌─────────────────────────────────────────────────────────────┐
│                 AFFINIDI VTI LAYER                           │
├─────────────────────────────────────────────────────────────┤
│  Vault SDK        │  Messaging      │  Trust Tasks SDK      │
│  (Citizen ID)     │  (Transport)    │  (Civic workflows)    │
└─────────────────────────────────────────────────────────────┘
```

---

## Next Steps for Integration

1. **Define Naadi Trust Task specs** — submit to Trust Tasks registry
2. **Design citizen credential schema** — ward-resident, citizen-of-India
3. **Prototype ZKP flow** — prove residency without revealing identity
4. **WhatsApp bot → Vault integration** — how does non-technical citizen use Vault?
5. **Official DID provisioning** — how do government officials get DIDs?
