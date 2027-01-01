# AIAES — AI Audit Evidence Standard: specification library

**Version:** 0.3 working draft · **Status:** Proposed, not ratified  
**Originating author and initial steward:** Denzil James Greenwood

AIAES proposes language-, platform- and vendor-neutral technical evidence requirements for AI lifecycle auditability, consequential-action governance, evidence custody, exchange and independent verification. The proposal complements organizational governance and applicable obligations; it is not an approval, certification or legal assessment.

This directory contains the 14 requirement-level candidate specification modules (166 stable requirement IDs). It is an editorial review draft, not a completed normative wire protocol or approved release. Independent implementations may implement applicable modules using their own architecture, language, infrastructure and policy definitions. Observation-only, protected execution, lifecycle provenance and artifact extensions have distinct claims.

## Specification index

| Module | Candidate specification | Classification | Criteria |
|---|---|---|---:|
| [SPEC-01](SPEC-01.md) | Cryptographic foundations and digital signatures | Core | 16 |
| [SPEC-02](SPEC-02.md) | Evidence commitments and transparency proofs | Core | 15 |
| [SPEC-03](SPEC-03.md) | Canonical AI audit evidence data models | Core | 18 |
| [SPEC-04](SPEC-04.md) | Identity, authority and human oversight | Enforcement | 10 |
| [SPEC-05](SPEC-05.md) | Consequential action authorization and execution | Enforcement | 12 |
| [SPEC-06](SPEC-06.md) | Independent execution reconciliation | Enforcement | 8 |
| [SPEC-07](SPEC-07.md) | Independent verification and audit evidence exchange | Core | 8 |
| [SPEC-08](SPEC-08.md) | Adaptive evidence collection and materialization | Extension | 18 |
| [SPEC-09](SPEC-09.md) | Dataset and model lifecycle provenance | Lifecycle | 15 |
| [SPEC-10](SPEC-10.md) | Evidence preservation, retention and privacy | Core | 14 |
| [SPEC-11](SPEC-11.md) | Assurance profiles and verification claims | Assurance | 7 |
| [SPEC-12](SPEC-12.md) | Regulatory and compliance interoperability | Interoperability | 8 |
| [SPEC-13](SPEC-13.md) | Digital artifact provenance | Extension | 9 |
| [SPEC-14](SPEC-14.md) | Technical conformance and interoperability testing | Conformance | 8 |
| **Total** | | | **166** |

## How to read these drafts

Each criterion has a stable ID and a status. Dependencies identify related modules; they do not constitute a finalized conformance profile.

| Status | Meaning | Count |
|---|---|---:|
| Candidate normative | Proposed mandatory behavior, subject to review and ratification. | 144 |
| Open proposal | Design or requirement still needing agreement and validation. | 15 |
| Historical verification only | Optional explicit compatibility for previously recorded evidence; no new production format. | 5 |
| Informative | Guidance rather than a mandatory technical criterion. | 1 |
| Experimental / excluded from initial conformance | Outside initial conformance scope. | 1 |

The machine-readable [requirements register](REQUIREMENTS.csv) preserves the same IDs and text. The [review status](REVIEW_STATUS.md) documents unresolved technical contracts and evidence needed for a future release. [SHA256SUMS.txt](SHA256SUMS.txt) records package file integrity, not conformance.

## Trust and independence

No particular commercial solution, programming language, database or hosting provider is required. Verification should use independently established trust anchors, not access to private signing keys. Evidence integrity, trusted origin, completeness, operational effectiveness and legal conclusions are different claims. A signed record alone does not prove real-world truth, complete coverage or authorization.

## Review and publication

Propose changes by requirement ID with a use case, threat or deficiency, proposed text, interoperability impact and positive/negative tests. The initial steward records decisions and rationale; wider contributor governance and formal standards development are proposed, not established.

This overlay contains neutral candidate prose only. It does not grant a new license or include private research baselines, source implementations, third-party vectors, secrets, or claimed test results. Confirm rights, author attribution, applicable licenses, contributor arrangements and intended release scope before public distribution. Existing repository licensing and notices are not modified by this package.

## Repository installation

Extract the ZIP at the repository root so that each module is at `specifications/SPEC-01.md`, etc. Review Git changes before committing; do not overwrite unrelated project files. This directory is suitable for repository Markdown review. A GitHub Pages deployment using `/docs` does not automatically serve files outside that folder; link from the site to the repository-rendered documents or publish approved copies under the Pages source after clearance.
