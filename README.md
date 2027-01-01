# AIAES — AI Audit Evidence Standard

**Technical specification proposal for AI lifecycle auditability, evidence integrity, and independent verification.**

`Version 0.3 · Working draft · Public collaboration repository`

AIAES proposes a technology-neutral way to establish evidence of what an AI system was authorized to do, what it attempted, what occurred, and what an independent assessor can verify.

> **Status:** Open working draft for collaborative review. AIAES is not a ratified standard or a certification scheme. The working name and publication rights for the full normative specification documents remain under review. Technical conformance does not establish legal or regulatory compliance.

[Live GitHub Pages site](https://denzilgreenwood.github.io/aiaes/) · [Specification index](#specification-index) · [Regulatory crosswalk](https://denzilgreenwood.github.io/aiaes/#crosswalk) · [Implementation review](IMPLEMENTATION_REVIEW.md) · [Contribute](CONTRIBUTING.md) · [Security](SECURITY.md)

## Why AIAES?

AI governance requirements can be defined through policies, regulations, and management systems. To evaluate whether those controls operated, organizations also need trustworthy, portable, and appropriately scoped evidence.

AIAES aims to standardize how evidence is **generated, preserved, exchanged, and independently verified** without requiring a particular model provider, programming language, storage technology, or governance platform.

The proposal arose from conversations about AI governance and the difficulty of agreeing on common terminology, required evidence, and independent verification. Existing research and implementations provide a basis for collaborative review, not a claim of an established standard.

## Engineering foundation

The 31 December 2026 static review examined 2,061 lines of a Blood policy kernel containing 22 test definitions. It identified direct decision logic for authority and oversight ([SPEC-04](https://denzilgreenwood.github.io/aiaes/#spec-04)), consequential-action predicates ([SPEC-05](https://denzilgreenwood.github.io/aiaes/#spec-05)), and adaptive evidence materialization ([SPEC-08](https://denzilgreenwood.github.io/aiaes/#spec-08)). Other modules have partial, supporting, or external scope. The kernel was not compiled or executed in this review, the complete host was not supplied, and the 22 test definitions are not a test pass count.

- [Implementation review and specification coverage (live site)](https://denzilgreenwood.github.io/aiaes/#reference)
- [Engineering review notes and validation scope](IMPLEMENTATION_REVIEW.md)

The separate synthetic sealed-manifest pilot previously passed 19/19 tests; this is not evidence of kernel execution or full AIAES conformance.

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

> **Scope of this public repository:** This repository hosts the public-facing proposal website, static implementation review summary, informative regulatory crosswalk, and community collaboration materials. The full normative candidate specification texts (`SPEC-01`–`SPEC-14`), charter, formal threat model, conformance test vectors, and synthetic sealed-manifest pilot scripts remain in the private working baseline pending publication clearance and rights review.

## Working draft at a glance

| Current artifact | Status |
|---|---|
| Neutral candidate specifications | 14 |
| Traceable requirements | 166 |
| Candidate technical conformance modules | 10 |
| Synthetic sealed-manifest pilot | 19 of 19 tests passed (limited synthetic scope) |
| Full independent interoperability | Pending |
| Normative spec & reference code publication clearance | Pending |

The 19 tests apply only to the limited synthetic sealed-manifest pilot (using a synthetic, publicly known demo key to check a pinned-key manifest signature and listed file contents), not to the entire specification, kernel execution, or original implementations. See [IMPLEMENTATION_REVIEW.md](IMPLEMENTATION_REVIEW.md) for explicit validation boundaries.

## Start here

### Public site & technical materials

- [Interactive AIAES Explorer (GitHub Pages)](https://denzilgreenwood.github.io/aiaes/) — specification search, governance layers, engineering review, and regulatory crosswalk (source: [`docs/index.html`](docs/index.html)).
- [Implementation Review](IMPLEMENTATION_REVIEW.md) — static kernel review scope, coverage table, and technical remediation register.
- [Regulatory Crosswalk Methodology](regulatory-mappings/MAPPING_METHODOLOGY.md) — classification rules and review boundaries.
- [Crosswalk Data (JSON)](regulatory-mappings/CONTROL_CROSSWALK.json) · [Crosswalk Data (CSV)](regulatory-mappings/CONTROL_CROSSWALK.csv) — machine-readable informative mappings.
- [GitHub Pages Setup & Maintenance](INSTALL_GITHUB_PAGES.md) — local preview and publishing notes.

### Collaboration, security & governance

- [Contributing Guidelines](CONTRIBUTING.md) — how to review requirements, refine crosswalk mappings, and submit pull requests.
- [Security Policy](SECURITY.md) — private vulnerability reporting and adversarial specification review.
- [Governance](GOVERNANCE.md) — working-draft stewardship, publication gate, and proposed standards pathway.
- [Code of Conduct](CODE_OF_CONDUCT.md) — community participation standards.
- [Support & Community Channels](SUPPORT.md) — where to ask questions, open issues, or join discussions.
- [Licensing](LICENSE) — component-by-component licensing terms.

## Regulatory and standards alignment

The informative crosswalk links candidate specification capabilities to **EU AI Act, GDPR, ISO/IEC 42001, ISO/IEC 42006, ISO/IEC 23894, NIST AI RMF 1.0, and NIST OSCAL**. It distinguishes technical contributions, example evidence, remaining obligations, and validation status.

- [Crosswalk explorer (live site)](https://denzilgreenwood.github.io/aiaes/#crosswalk) · [Governance layers (live site)](https://denzilgreenwood.github.io/aiaes/#layers)
- [Mapping methodology](regulatory-mappings/MAPPING_METHODOLOGY.md)
- [Machine-readable JSON](regulatory-mappings/CONTROL_CROSSWALK.json) · [CSV](regulatory-mappings/CONTROL_CROSSWALK.csv)

These are informative candidate mappings, not demonstrated compliance or a certification claim. ISO mappings are topic-level based on public overviews; detailed clause review remains open.

## Development roadmap & collaboration

**Existing foundation:** neutral working draft, 14 candidate specifications, 166 mapped criteria, deterministic policy kernel source review, and limited synthetic sealed-manifest pilot.

**Technical work to complete:** strict commitment and input validation; authenticated attestation contracts; deployment isolation; atomic execution and durability validation; configurable policies; requirement-to-test traceability; cross-language and independent interoperability results.

**Collaboration sought:** security and adversarial review, auditor usability, regulatory crosswalk refinement, independent implementations, and community governance. Join us via:

- [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions) — open design, threat-model, and governance threads.
- [GitHub Issues](https://github.com/DenzilGreenwood/aiaes/issues/new/choose) — structured templates for specification feedback, crosswalk updates, and site bugs.
- [Private Vulnerability Reporting](https://github.com/DenzilGreenwood/aiaes/security/advisories/new) — responsible security disclosures (see [SECURITY.md](SECURITY.md)).

## Attribution and licensing

Originating research: **Denzil James Greenwood / CognitiveInsight**, including CIAF, LCM, and AGEI. AIAES separates the candidate specification from the originating technologies and commercial implementations. Historical cryptographic contracts and attribution are preserved in the private working baseline.

| Component | License |
|---|---|
| AIAES website content and diagrams | [CC BY 4.0](LICENSE-CC-BY-4.0) |
| Website HTML, CSS, and JavaScript | [Apache 2.0](LICENSE-APACHE) |
| AIAES specification documents | CC BY 4.0, subject to publication clearance |
| Newly authored reference implementation and conformance tests | Apache 2.0, subject to rights review |
| Original CIAF, LCM, and AGEI software | Retain existing licenses |
| CognitiveInsight commercial products | Retain existing commercial licensing |

See [LICENSE](LICENSE) for full licensing details. A public GitHub Pages site is not a substitute for formal standards recognition.
