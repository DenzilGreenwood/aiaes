# AIAES — AI Audit Evidence Standard

**An independently initiated, vendor-neutral standards proposal for AI lifecycle auditability, evidence integrity, and independent verification.**

`Version 0.3 · Working draft · Seeking community review and participation`

AIAES proposes a technology-neutral way to establish evidence of what an AI system was authorized to do, what it attempted, what occurred, and what an independent assessor can verify — without requiring any organization to adopt a specific vendor's software, programming language, cloud infrastructure, or governance platform.

> **Status:** Independently initiated working draft seeking external review and participation. AIAES is not a ratified standard, certification scheme, or accredited conformity-assessment program, and no independent governing body currently exists. Technical conformance does not establish legal or regulatory compliance.

[Live Specification Library](https://aiauditevidencestandard.org/) · [Common Terminology](TERMINOLOGY.md) ([web](https://aiauditevidencestandard.org/terminology.html)) · [Specification Index](#specification-index) · [Maturity](#specification-maturity) · [Regulatory Alignment](https://aiauditevidencestandard.org/#crosswalk) · [Open Questions](specifications/REVIEW_STATUS.md) · [Contribute](CONTRIBUTING.md) · [Security](SECURITY.md)

## Why AIAES?

AI governance requirements can be defined through policies, regulations, and management systems. To evaluate whether those controls operated, organizations and independent assessors also need trustworthy, portable, and appropriately scoped evidence.

AIAES aims to standardize how audit evidence is **generated, preserved, exchanged, and independently verified** across heterogeneous AI environments. The proposal emerged from recurring conversations about AI governance and the difficulty of agreeing on common terminology, required evidence, trust boundaries, and independent verification criteria.

## Trust boundaries and technical validation

AIAES defines technology-neutral requirements that **any qualifying implementation** should be able to demonstrate and have independently evaluated:

- **Common governance terminology and decision semantics** — versioned schemas for actors, requests, policies, governance outcomes (`APPROVE`, `INSPECT`, `ESCALATE`, `DENY`), and lineage ([SPEC-03](specifications/SPEC-03.md), [SPEC-04](specifications/SPEC-04.md)).
- **Identity and delegated authority** — verifiable bindings between organizational authority, delegation scope, and human oversight decisions ([SPEC-04](specifications/SPEC-04.md)).
- **Cryptographic evidence integrity** — canonicalization, domain-separated hashing, digital signatures, and transparency proofs ([SPEC-01](specifications/SPEC-01.md), [SPEC-02](specifications/SPEC-02.md)).
- **Pre-action authorization requirements** — request-bound approvals, single-use authorization consumption, and durable pre-action proof before consequential external dispatch ([SPEC-05](specifications/SPEC-05.md)).
- **Execution and reconciliation boundaries** — distinguishing policy evaluation from host enforcement guarantees, and reconciling authorized intent against independently observed downstream outcomes ([SPEC-05](specifications/SPEC-05.md), [SPEC-06](specifications/SPEC-06.md)).
- **Evidence retention and recoverability** — adaptive evidence collection, selective disclosure, durable custody, legal holds, and privacy safeguards ([SPEC-08](specifications/SPEC-08.md), [SPEC-10](specifications/SPEC-10.md)).
- **Independent verification** — offline audit-package verification, bounded assurance claims, and structured compliance exchange ([SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md), [SPEC-12](specifications/SPEC-12.md)).
- **Conformance and cross-language interoperability** — modular capability profiles, negative test vectors, and independent verification across distinct implementations ([SPEC-14](specifications/SPEC-14.md)).

See [Trust Boundaries and Technical Validation](https://aiauditevidencestandard.org/#validation) on the live site. Implementation-specific source code, benchmarks, and test reports are intentionally kept outside this specification portal in separate implementation repositories.

## Where AIAES fits

![Venn diagram: AI governance, cybersecurity and digital evidence intersect at AIAES](docs/assets/aiaes-positioning.svg)

| Intersection | Technical contribution |
|---|---|
| AI governance + cybersecurity | Authorization: enforceable organizational authority and policy |
| AI governance + digital evidence | Accountability: traceability, oversight, and evidence of governance |
| Cybersecurity + digital evidence | Execution integrity: protected, tamper-evident records and reconciliation |
| All three | AIAES: standardized technical audit evidence and independent verification |

This conceptual positioning is not a claim of complete coverage of the three fields, nor a substitute for an AI management system, a cybersecurity program, or independent judgment.

## Conceptual architecture

```mermaid
flowchart TD
    A("Purpose, identity and delegated authority") --> B("Policy evaluation and human oversight")
    B --> C("Governance decision")
    C -->|Approve| D("Pre-action authorization and evidence")
    C -->|Inspect or escalate| B
    C -->|Deny| F
    D --> E("Protected execution and outcome recording")
    E --> R("Independent outcome reconciliation")
    B -.-> F("Evidence preservation and custody")
    D -.-> F
    E -.-> F
    R --> F
    F --> G("Portable audit evidence package")
    G --> H("Independent verification")
    H --> I("Assessment and conclusions with defined limitations")

    classDef navy fill:#0b3a63,stroke:#1f6fa5,stroke-width:1.5px,color:#f4f8fb
    classDef green fill:#154728,stroke:#2f855a,stroke-width:1.5px,color:#f0fff4
    classDef slate fill:#1c354a,stroke:#527996,stroke-width:1.5px,color:#edf2f7
    classDef purple fill:#2d1c42,stroke:#7c4da6,stroke-width:1.5px,color:#faf5ff

    class A,B,C,R navy
    class D,E green
    class F,G slate
    class H,I purple

```

This flow describes the protected-execution profile. Observation-only and lifecycle-provenance implementations can select applicable modules without claiming enforcement capabilities.

## Specification index

The website serves as the public-facing **specification library** while GitHub remains the version-controlled source of truth ([`specifications/`](specifications/README.md)).

| ID | Candidate specification | Classification | Criteria | Read / Source |
|---|---|---|---:|---|
| SPEC-01 | Cryptographic foundations and digital signatures | Core | 16 | [Web](https://aiauditevidencestandard.org/specifications/spec-01.html) · [Markdown](specifications/SPEC-01.md) |
| SPEC-02 | Evidence commitments and transparency proofs | Core | 15 | [Web](https://aiauditevidencestandard.org/specifications/spec-02.html) · [Markdown](specifications/SPEC-02.md) |
| SPEC-03 | Canonical AI audit evidence data models | Core | 18 | [Web](https://aiauditevidencestandard.org/specifications/spec-03.html) · [Markdown](specifications/SPEC-03.md) |
| SPEC-04 | Identity, authority, and human oversight | Enforcement | 10 | [Web](https://aiauditevidencestandard.org/specifications/spec-04.html) · [Markdown](specifications/SPEC-04.md) |
| SPEC-05 | Consequential action authorization and execution | Enforcement | 12 | [Web](https://aiauditevidencestandard.org/specifications/spec-05.html) · [Markdown](specifications/SPEC-05.md) |
| SPEC-06 | Independent execution reconciliation | Enforcement | 8 | [Web](https://aiauditevidencestandard.org/specifications/spec-06.html) · [Markdown](specifications/SPEC-06.md) |
| SPEC-07 | Independent verification and audit evidence exchange | Core | 8 | [Web](https://aiauditevidencestandard.org/specifications/spec-07.html) · [Markdown](specifications/SPEC-07.md) |
| SPEC-08 | Adaptive evidence collection and materialization | Extension | 18 | [Web](https://aiauditevidencestandard.org/specifications/spec-08.html) · [Markdown](specifications/SPEC-08.md) |
| SPEC-09 | Dataset and model lifecycle provenance | Lifecycle | 15 | [Web](https://aiauditevidencestandard.org/specifications/spec-09.html) · [Markdown](specifications/SPEC-09.md) |
| SPEC-10 | Evidence preservation, retention, and privacy | Core | 14 | [Web](https://aiauditevidencestandard.org/specifications/spec-10.html) · [Markdown](specifications/SPEC-10.md) |
| SPEC-11 | Assurance profiles and verification claims | Assurance | 7 | [Web](https://aiauditevidencestandard.org/specifications/spec-11.html) · [Markdown](specifications/SPEC-11.md) |
| SPEC-12 | Regulatory and compliance interoperability | Interoperability | 8 | [Web](https://aiauditevidencestandard.org/specifications/spec-12.html) · [Markdown](specifications/SPEC-12.md) |
| SPEC-13 | Digital artifact provenance | Extension | 9 | [Web](https://aiauditevidencestandard.org/specifications/spec-13.html) · [Markdown](specifications/SPEC-13.md) |
| SPEC-14 | Technical conformance and interoperability testing | Conformance | 8 | [Web](https://aiauditevidencestandard.org/specifications/spec-14.html) · [Markdown](specifications/SPEC-14.md) |
| **Total** | | | **166** | [Complete draft (.md)](https://aiauditevidencestandard.org/downloads/aiaes-0.3-working-draft.md) · [CSV](specifications/REQUIREMENTS.csv) |

## Specification maturity

Every criterion carries a stable requirement ID (`AIAES-S01-R001` through `AIAES-S14-R008`) and explicit maturity classification. See [Open Design & Validation Questions](specifications/REVIEW_STATUS.md) ([web view](https://aiauditevidencestandard.org/specifications/review-status.html)) for unresolved contracts and release-gate prerequisites.

| Classification | Criteria |
|---|---:|
| Candidate normative requirements | 144 |
| Open proposals | 15 |
| Historical compatibility | 5 |
| Informative guidance | 1 |
| Experimental | 1 |
| **Total** | **166** |

> **Scope of this working draft:** All 14 specification documents are editorial review drafts, not a finalized wire protocol, ratified standard, or conformance claim. Exact registries, wire schemas, portable test vectors, and final release publication clearance remain open.

## Start here

### Specification library & technical data

- [Public Specification Library (`aiauditevidencestandard.org`)](https://aiauditevidencestandard.org/) — common language overview, dedicated `SPEC-01`–`SPEC-14` pages, worked example, maturity breakdown, trust boundaries, and regulatory mapping.
- [Shared Terminology Register](TERMINOLOGY.md) ([searchable web glossary](https://aiauditevidencestandard.org/terminology.html) · [JSON](terminology/TERMINOLOGY.json)) — 72 shared definitions classified by origin (`Established`, `Adapted`, `AIAES proposed`, `Technical`, `Jurisdiction-dependent`), 7 fundamental questions, 4 standard governance decision outcomes, and plain-language wording guide.
- [Specification Directory Overview](specifications/README.md) · [Open Design Questions](specifications/REVIEW_STATUS.md) · [Requirements CSV](specifications/REQUIREMENTS.csv) · [SHA-256 Package Digests](specifications/SHA256SUMS.txt).
- [Download Complete Working Draft (.md)](https://aiauditevidencestandard.org/downloads/aiaes-0.3-working-draft.md) · [Repository ZIP Archive](https://github.com/DenzilGreenwood/aiaes/archive/refs/heads/main.zip).
- [Regulatory Crosswalk Methodology](regulatory-mappings/MAPPING_METHODOLOGY.md) · [JSON](regulatory-mappings/CONTROL_CROSSWALK.json) · [CSV](regulatory-mappings/CONTROL_CROSSWALK.csv).
- [Changelog](CHANGELOG.md) · [GitHub Pages Setup & Maintenance](INSTALL_GITHUB_PAGES.md).

### Participation, security & governance

- [Contributing Guidelines](CONTRIBUTING.md) — 6-step contribution process, Issues vs. Discussions guide, and structured amendment workflow.
- [Security Policy](SECURITY.md) — GitHub Private Vulnerability Reporting and adversarial specification review.
- [Governance](GOVERNANCE.md) — initial stewardship, neutrality commitments, publication gate, and future standards pathway.
- [Code of Conduct](CODE_OF_CONDUCT.md) — participation standards.
- [Support & Engagement Channels](SUPPORT.md) — GitHub Discussions, all six issue templates, and direct contact.
- [Licensing](LICENSE) — copyright, attribution, and component licensing terms.

## Regulatory and standards alignment

The informative crosswalk links candidate specification capabilities to **EU AI Act, GDPR, ISO/IEC 42001, ISO/IEC 42006, ISO/IEC 23894, NIST AI RMF 1.0, and NIST OSCAL**. It distinguishes technical contributions, illustrative evidence, remaining organizational obligations, and validation status.

- [Crosswalk explorer (live site)](https://aiauditevidencestandard.org/#crosswalk) · [Governance layers (live site)](https://aiauditevidencestandard.org/#layers)
- [Mapping methodology](regulatory-mappings/MAPPING_METHODOLOGY.md)
- [Machine-readable JSON](regulatory-mappings/CONTROL_CROSSWALK.json) · [CSV](regulatory-mappings/CONTROL_CROSSWALK.csv)

These are informative candidate mappings, not demonstrated compliance or a certification claim. ISO mappings are topic-level based on public overviews; detailed clause review remains open.

## Ways to participate

AIAES follows a transparent contribution lifecycle: **Community feedback → Open discussion → Formal issue or amendment proposal → Technical and community review → Proposed revision via pull request → Recorded decision and versioned draft** (see [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md)).

- **Join the discussion:** Start with our five open review threads in [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions) — [Community Need (#2)](https://github.com/DenzilGreenwood/aiaes/discussions/2), [Standards Overlap (#3)](https://github.com/DenzilGreenwood/aiaes/discussions/3), [Auditor Perspectives (#4)](https://github.com/DenzilGreenwood/aiaes/discussions/4), [Technical Feasibility (#5)](https://github.com/DenzilGreenwood/aiaes/discussions/5), and [Collaboration (#6)](https://github.com/DenzilGreenwood/aiaes/discussions/6).
- **Review the specifications:** Read [`SPEC-01`](specifications/SPEC-01.md)–[`SPEC-14`](specifications/SPEC-14.md), walk through the [worked financial-transaction example](https://aiauditevidencestandard.org/#example), or inspect the [open design questions](specifications/REVIEW_STATUS.md).
- **Propose a change:** Submit a [Specification Amendment](https://github.com/DenzilGreenwood/aiaes/issues/new?template=specification-amendment.yml), [Missing Requirement](https://github.com/DenzilGreenwood/aiaes/issues/new?template=missing-requirement.yml), [Technical Concern](https://github.com/DenzilGreenwood/aiaes/issues/new?template=technical-concern.yml), [Regulatory Mapping Correction](https://github.com/DenzilGreenwood/aiaes/issues/new?template=regulatory-mapping.yml), or [Documentation Correction](https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml) issue.
- **Contribute to independent validation:** Propose test vectors via [Conformance Proposal](https://github.com/DenzilGreenwood/aiaes/issues/new?template=conformance-proposal.yml), prototype independent implementations in separate repositories, or download the [complete working draft](https://aiauditevidencestandard.org/downloads/aiaes-0.3-working-draft.md).
- **Contact the founding author:** Email **contact@aiauditevidencestandard.org** for direct stewardship inquiries, or use [GitHub Private Vulnerability Reporting](https://github.com/DenzilGreenwood/aiaes/security/advisories/new) for confidential security concerns (see [SECURITY.md](SECURITY.md)).

## Authorship, copyright, and licensing

- **Founding author and initial project steward:** James Greenwood (Denzil James Greenwood · [@DenzilGreenwood](https://github.com/DenzilGreenwood)) — *IAPP Certified AI Governance Professional (AIGP)*
- **Contact:** contact@aiauditevidencestandard.org
- **Copyright:** © 2026 Denzil James Greenwood

AIAES is vendor- and framework-neutral: no organization is required to use any specific software, infrastructure, or service to implement or conform to the proposed specification.

| Component | Licensing status |
|---|---|
| Website content and diagrams | [CC BY 4.0](LICENSE-CC-BY-4.0) |
| Website source code | [Apache 2.0](LICENSE-APACHE) |
| Candidate specifications | [Working-draft review permissions apply](LICENSE#permitted-review-use-of-published-working-drafts) |
| Future specification release | Intended CC BY 4.0, pending rights clearance |
| Future neutral reference implementations | Intended Apache 2.0, pending rights review |
| Independent or third-party implementations | Retain their own existing licenses |

See [LICENSE](LICENSE) for full copyright, attribution, and licensing details. A public GitHub Pages site is not a substitute for formal standards recognition.
