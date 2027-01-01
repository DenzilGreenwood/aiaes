# AIAES — AI Audit Evidence Standard

**An independently initiated, vendor-neutral standards proposal for AI lifecycle auditability, evidence integrity, and independent verification.**

`Version 0.3 · Working draft · Seeking community review and participation`

AIAES proposes a technology-neutral way to establish evidence of what an AI system was authorized to do, what it attempted, what occurred, and what an independent assessor can verify — without requiring any organization to adopt a specific vendor's software, programming language, cloud infrastructure, or governance platform.

> **Status:** Independently initiated working draft seeking external review and participation. AIAES is not a ratified standard, certification scheme, or accredited conformity-assessment program, and no independent governing body currently exists. Technical conformance does not establish legal or regulatory compliance.

[Live GitHub Pages site](https://denzilgreenwood.github.io/aiaes/) · [Trust boundaries & validation](https://denzilgreenwood.github.io/aiaes/#validation) · [Specification index](#specification-index) · [Regulatory crosswalk](https://denzilgreenwood.github.io/aiaes/#crosswalk) · [Contribute](CONTRIBUTING.md) · [Security](SECURITY.md)

## Why AIAES?

AI governance requirements can be defined through policies, regulations, and management systems. To evaluate whether those controls operated, organizations and independent assessors also need trustworthy, portable, and appropriately scoped evidence.

AIAES aims to standardize how audit evidence is **generated, preserved, exchanged, and independently verified** across heterogeneous AI environments. The proposal emerged from recurring conversations about AI governance and the difficulty of agreeing on common terminology, required evidence, trust boundaries, and independent verification criteria.

## Trust boundaries and technical validation

AIAES defines technology-neutral requirements that **any qualifying implementation** should be able to demonstrate and have independently evaluated:

- **Common governance terminology and decision semantics** — versioned schemas for actors, requests, policies, governance outcomes (`APPROVE`, `INSPECT`, `ESCALATE`, `DENY`), and lineage ([SPEC-03](https://denzilgreenwood.github.io/aiaes/#spec-03), [SPEC-04](https://denzilgreenwood.github.io/aiaes/#spec-04)).
- **Identity and delegated authority** — verifiable bindings between organizational authority, delegation scope, and human oversight decisions ([SPEC-04](https://denzilgreenwood.github.io/aiaes/#spec-04)).
- **Cryptographic evidence integrity** — canonicalization, domain-separated hashing, digital signatures, and transparency proofs ([SPEC-01](https://denzilgreenwood.github.io/aiaes/#spec-01), [SPEC-02](https://denzilgreenwood.github.io/aiaes/#spec-02)).
- **Pre-action authorization requirements** — request-bound approvals, single-use authorization consumption, and durable pre-action proof before consequential external dispatch ([SPEC-05](https://denzilgreenwood.github.io/aiaes/#spec-05)).
- **Execution and reconciliation boundaries** — distinguishing policy evaluation from host enforcement guarantees, and reconciling authorized intent against independently observed downstream outcomes ([SPEC-05](https://denzilgreenwood.github.io/aiaes/#spec-05), [SPEC-06](https://denzilgreenwood.github.io/aiaes/#spec-06)).
- **Evidence retention and recoverability** — adaptive evidence collection, selective disclosure, durable custody, legal holds, and privacy safeguards ([SPEC-08](https://denzilgreenwood.github.io/aiaes/#spec-08), [SPEC-10](https://denzilgreenwood.github.io/aiaes/#spec-10)).
- **Independent verification** — offline audit-package verification, bounded assurance claims, and structured compliance exchange ([SPEC-07](https://denzilgreenwood.github.io/aiaes/#spec-07), [SPEC-11](https://denzilgreenwood.github.io/aiaes/#spec-11), [SPEC-12](https://denzilgreenwood.github.io/aiaes/#spec-12)).
- **Conformance and cross-language interoperability** — modular capability profiles, negative test vectors, and independent verification across distinct implementations ([SPEC-14](https://denzilgreenwood.github.io/aiaes/#spec-14)).

See [Trust Boundaries and Technical Validation](https://denzilgreenwood.github.io/aiaes/#validation) on the live site. Implementation-specific source code, benchmarks, and test reports are intentionally kept outside this specification portal in separate implementation repositories.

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
    A[Identity, purpose and delegated authority] --> B[Policy and human oversight]
    B --> C[Pre-action proof and protected authorization]
    C --> D[Execution and outcome evidence]
    D --> E[Independent downstream reconciliation]
    D --> F[Evidence preservation and custody]
    E --> F
    F --> G[Portable audit evidence package]
    G --> H[Independent verification and bounded claims]
```

This flow describes the protected-execution profile. Observation-only and lifecycle-provenance implementations can select applicable modules without claiming enforcement capabilities.

## Specification index

Each entry links to its candidate overview in the [interactive specification library](https://denzilgreenwood.github.io/aiaes/#specifications).

| ID | Candidate specification | Classification |
|---|---|---|
| [SPEC-01](https://denzilgreenwood.github.io/aiaes/#spec-01) | Cryptographic foundations and digital signatures | Core |
| [SPEC-02](https://denzilgreenwood.github.io/aiaes/#spec-02) | Evidence commitments and transparency proofs | Core |
| [SPEC-03](https://denzilgreenwood.github.io/aiaes/#spec-03) | Canonical AI audit evidence data models | Core |
| [SPEC-04](https://denzilgreenwood.github.io/aiaes/#spec-04) | Identity, authority, and human oversight | Enforcement |
| [SPEC-05](https://denzilgreenwood.github.io/aiaes/#spec-05) | Consequential action authorization and execution | Enforcement |
| [SPEC-06](https://denzilgreenwood.github.io/aiaes/#spec-06) | Independent execution reconciliation | Enforcement |
| [SPEC-07](https://denzilgreenwood.github.io/aiaes/#spec-07) | Independent verification and audit evidence exchange | Core |
| [SPEC-08](https://denzilgreenwood.github.io/aiaes/#spec-08) | Adaptive evidence collection and materialization | Extension |
| [SPEC-09](https://denzilgreenwood.github.io/aiaes/#spec-09) | Dataset and model lifecycle provenance | Lifecycle |
| [SPEC-10](https://denzilgreenwood.github.io/aiaes/#spec-10) | Evidence preservation, retention, and privacy | Core |
| [SPEC-11](https://denzilgreenwood.github.io/aiaes/#spec-11) | Assurance profiles and verification claims | Assurance |
| [SPEC-12](https://denzilgreenwood.github.io/aiaes/#spec-12) | Regulatory and compliance interoperability | Interoperability |
| [SPEC-13](https://denzilgreenwood.github.io/aiaes/#spec-13) | Digital artifact provenance | Extension |
| [SPEC-14](https://denzilgreenwood.github.io/aiaes/#spec-14) | Technical conformance and interoperability testing | Conformance |

> **Scope of this repository:** This public repository hosts the vendor-neutral AIAES working-draft website, informative regulatory crosswalk, and review/collaboration materials. Full normative candidate specification texts (`SPEC-01`–`SPEC-14`), formal threat model, and conformance test vectors remain pending publication clearance.

## Working draft at a glance

| Specification artifact | Status |
|---|---|
| Neutral candidate specifications | 14 |
| Traceable candidate criteria | 166 |
| Candidate technical conformance modules | 10 |
| Informative regulatory & standards mappings | 13 (across 7 frameworks) |
| Cross-language independent interoperability | Sought / pending |
| Full normative specification publication clearance | Pending |

## Start here

### Site & technical materials

- [Interactive AIAES Explorer (GitHub Pages)](https://denzilgreenwood.github.io/aiaes/) — specification search, trust boundaries & validation, governance layers, and regulatory crosswalk (source: [`docs/index.html`](docs/index.html)).
- [Regulatory Crosswalk Methodology](regulatory-mappings/MAPPING_METHODOLOGY.md) — classification rules and review boundaries.
- [Crosswalk Data (JSON)](regulatory-mappings/CONTROL_CROSSWALK.json) · [Crosswalk Data (CSV)](regulatory-mappings/CONTROL_CROSSWALK.csv) — machine-readable informative mappings.
- [GitHub Pages Setup & Maintenance](INSTALL_GITHUB_PAGES.md) — local preview and publishing notes.

### Review, security & governance

- [Contributing Guidelines](CONTRIBUTING.md) — how to challenge requirements, refine crosswalk mappings, and submit pull requests.
- [Security Policy](SECURITY.md) — GitHub Private Vulnerability Reporting and adversarial specification review.
- [Governance](GOVERNANCE.md) — initial stewardship, neutrality commitments, publication gate, and future standards pathway.
- [Code of Conduct](CODE_OF_CONDUCT.md) — participation standards.
- [Support & Engagement Channels](SUPPORT.md) — GitHub Discussions, issue templates, and security reporting.
- [Licensing](LICENSE) — copyright, attribution, and component licensing terms.

## Regulatory and standards alignment

The informative crosswalk links candidate specification capabilities to **EU AI Act, GDPR, ISO/IEC 42001, ISO/IEC 42006, ISO/IEC 23894, NIST AI RMF 1.0, and NIST OSCAL**. It distinguishes technical contributions, illustrative evidence, remaining organizational obligations, and validation status.

- [Crosswalk explorer (live site)](https://denzilgreenwood.github.io/aiaes/#crosswalk) · [Governance layers (live site)](https://denzilgreenwood.github.io/aiaes/#layers)
- [Mapping methodology](regulatory-mappings/MAPPING_METHODOLOGY.md)
- [Machine-readable JSON](regulatory-mappings/CONTROL_CROSSWALK.json) · [CSV](regulatory-mappings/CONTROL_CROSSWALK.csv)

These are informative candidate mappings, not demonstrated compliance or a certification claim. ISO mappings are topic-level based on public overviews; detailed clause review remains open.

## Roadmap & participation

**Current draft:** 14 vendor-neutral candidate specifications, 166 mapped criteria, 10 candidate conformance modules, trust-boundary framing, and an informative 7-framework regulatory crosswalk.

**Technical work to advance:** formalized canonical serialization and commitment rules; authenticated attestation and verifier-trust contracts; concurrency, atomic authorization, and durability requirements; requirement-to-test traceability; negative test vectors; and independent cross-language interoperability validation.

**Review & collaboration sought:** security and adversarial analysis, auditor usability and audit-methodology critique, regulatory crosswalk refinement, independent prototype implementations, and future community governance design. Engage via:

- [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions) — open conversations about the standard, trust boundaries, audit methodology, and conformance.
- [GitHub Issues](https://github.com/DenzilGreenwood/aiaes/issues/new/choose) — structured templates for specification feedback, crosswalk updates, and site issues.
- [Private Vulnerability Reporting](https://github.com/DenzilGreenwood/aiaes/security/advisories/new) — responsible disclosure of sensitive protocol or site security issues (see [SECURITY.md](SECURITY.md)).

## Authorship, copyright, and licensing

- **Originating author and initial project steward:** Denzil James Greenwood ([@DenzilGreenwood](https://github.com/DenzilGreenwood))
- **Copyright:** © 2026 Denzil James Greenwood

AIAES is vendor- and framework-neutral: no organization is required to use any specific software, infrastructure, or service to implement or conform to the proposed specification.

| Component | License |
|---|---|
| AIAES website content and diagrams | [CC BY 4.0](LICENSE-CC-BY-4.0) |
| Website HTML, CSS, and JavaScript | [Apache 2.0](LICENSE-APACHE) |
| AIAES specification documents | CC BY 4.0, subject to publication clearance |
| Newly authored neutral reference implementation and conformance tests | Apache 2.0, subject to rights review |
| Prior, independent, or third-party software implementations | Retain their own existing licenses |

See [LICENSE](LICENSE) for full copyright, attribution, and licensing details. A public GitHub Pages site is not a substitute for formal standards recognition.
