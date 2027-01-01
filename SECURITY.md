# Security Policy

Security, cryptographic rigor, and explicit threat-boundary analysis are central to the **AIAES (AI Audit Evidence Standard)** proposal. Responsible security research, adversarial protocol analysis, and vulnerability disclosures are welcomed.

## Scope

This policy covers:

1. **AIAES specification & protocol design findings** — cryptographic weaknesses, canonicalization or commitment ambiguities, replay/TOCTOU or authority-binding flaws, evidence-completeness misconceptions, and threat-model gaps in the proposed architecture.
2. **Website & repository security** — security issues affecting the GitHub Pages site (`docs/index.html`, client-side JavaScript, static assets), repository workflows, or distributed crosswalk artifacts.

### Out of Scope for This Repository

- **Independent or third-party software implementations** — implementations built by any vendor, researcher, or organization are maintained in their own repositories under their own licenses and security disclosure processes.

## How to Report a Security Issue

Please **do not** open a public GitHub issue for sensitive vulnerabilities, exploitable website bugs, or security findings that require coordinated disclosure.

Report privately using **GitHub Private Vulnerability Reporting**:

- <https://github.com/DenzilGreenwood/aiaes/security/advisories/new>

### What to Include in Your Report

- A clear description of the vulnerability, protocol flaw, or threat-model bypass.
- Affected specification domain (`SPEC-01`–`SPEC-14`), file path, or website component.
- Reproduction steps, proof-of-concept inputs, or formal/adversarial reasoning.
- Potential impact and any suggested mitigations or specification language improvements.
- Whether and how you would like to be credited upon coordinated disclosure.

## What to Expect

| Milestone | Target timeline |
|---|---|
| Initial acknowledgment | Within **5 business days** |
| Triage and scope assessment | Within **14 calendar days** |
| Remediation / advisory plan | Communicated upon triage |

Coordinated disclosure is practiced for confirmed findings. Once a reported issue is assessed and addressed (or documented as an explicit threat-model boundary or specification remediation target), a summary will be published with credit to reporters who wish to be acknowledged.

## Public Architectural & Adversarial Critique

Non-sensitive adversarial feedback, threat-model discussion, and specification hardening proposals are actively encouraged in public channels:

- Open a [Technical Concern issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=technical-concern.yml) or [Specification Amendment issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=specification-amendment.yml) for public architectural, cryptographic, or conformance critique.
- Join [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions) for broader security architecture, trust boundaries, and assurance-claim discussions.

## Related Documents

- [Contributing Guidelines](CONTRIBUTING.md)
- [Project Governance](GOVERNANCE.md)
- [Licensing](LICENSE)
- [Live AIAES Specification Library](https://aiauditevidencestandard.org/)
