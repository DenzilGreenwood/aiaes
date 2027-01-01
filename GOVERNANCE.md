# Governance — AIAES Working Draft

This document describes how the **AIAES (AI Audit Evidence Standard)** public working-draft repository is stewarded during its collaborative review phase, how decisions are made, and how the project intends to evolve toward broader community or standards governance.

## Project Status

- **Current stage:** Working draft (`0.3`) and public collaboration portal.
- **Not a ratified standard:** AIAES is a proposed technical specification, not a ratified standard, certification scheme, or accredited conformity-assessment program.
- **Separation from originating systems:** Originating research comes from **Denzil James Greenwood / CognitiveInsight** (including CIAF, LCM, and AGEI). AIAES is explicitly structured to remain vendor-, model-, language-, and platform-neutral, distinct from any commercial product or single implementation.

## Roles

### Maintainer / Originating Steward
- **Denzil James Greenwood** ([@DenzilGreenwood](https://github.com/DenzilGreenwood))
- Responsible for repository stewardship, publication-gate clearance, licensing alignment, reviewing and merging pull requests, moderating community spaces, and coordinating security disclosures.

### Contributors
- Anyone who submits issues, participates in GitHub Discussions, proposes crosswalk updates, challenges specification requirements, submits pull requests, or provides independent implementation feedback.

### Domain Reviewers & Collaborators *(Invited)*
- Independent security engineers, cryptographers, AI auditors, governance specialists, regulatory researchers, and implementers invited to scrutinize the architecture, threat model, conformance design, and crosswalk mappings.
- Active, sustained reviewers may be invited to serve as module editors or co-maintainers as the working group formalizes.

## Decision-Making Process

During the working-draft phase, AIAES uses a transparent **rough-consensus and maintainer-stewarded** process:

1. **Proposal / Critique:** Raised via [GitHub Issues](https://github.com/DenzilGreenwood/aiaes/issues) or [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions).
2. **Public Review:** Community members evaluate technical soundness, threat boundaries, auditor usability, neutrality, and honest maturity framing.
3. **Pull Request & Validation:** Proposed changes to repository content, crosswalk mappings, or website code are submitted via PR, pass automated integrity checks, and are reviewed against the principles in [CONTRIBUTING.md](CONTRIBUTING.md).
4. **Resolution:** Substantive changes are merged once review feedback is addressed and neutrality/scope checks are satisfied. Open disagreements or deferred scope items are documented explicitly rather than hidden.

## Publication Gate & Release Scope

Certain materials referenced by the broader working-draft architecture—including the full normative draft texts (`SPEC-01`–`SPEC-14`), charter, formal threat model, conformance test vectors, and reference verification scripts—remain in a private working baseline while publication clearance, naming, and rights review are finalized.

As outlined in [LICENSE](LICENSE):
- Website content and diagrams in this repository are published under **CC BY 4.0**.
- Website HTML, CSS, and JavaScript in this repository are published under **Apache 2.0**.
- Full AIAES specification documents are slated for **CC BY 4.0** subject to publication clearance.
- Newly authored reference implementation and conformance tests are slated for **Apache 2.0** subject to rights review.
- Original CIAF, LCM, and AGEI software and CognitiveInsight commercial products retain their existing licenses separately.

## Path Toward Open Community or Standards Governance

If sufficient independent interest and multi-party implementation emerge, the project intends to evaluate transitioning stewardship to a multi-stakeholder working group, neutral open foundation, or formal standards development organization (SDO) pathway. Governance updates will be proposed publicly via GitHub Discussions before adoption.

## Related Documents

- [README](README.md)
- [Contributing Guidelines](CONTRIBUTING.md)
- [Security Policy](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Licensing](LICENSE)
- [Support](SUPPORT.md)
