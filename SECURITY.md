# Security Policy

Security, cryptographic rigor, and honest threat-boundary analysis are central to the **AIAES (AI Audit Evidence Standard)** proposal. We welcome responsible security research, adversarial protocol analysis, and vulnerability disclosures from the community.

## Scope

This policy covers:

1. **AIAES specification & protocol design findings** — cryptographic weaknesses, canonicalization or commitment ambiguities, replay/TOCTOU or authority-binding flaws, evidence-completeness misconceptions, and threat-model gaps in the proposed architecture.
2. **Website & repository security** — security issues affecting the GitHub Pages site (`docs/index.html`, client-side JavaScript, assets), repository workflows, or distributed crosswalk artifacts.

### Out of Scope for This Repository

- **Originating research codebases and commercial products** (such as CIAF, LCM, AGEI, or CognitiveInsight commercial products) are maintained separately under their own licenses and security processes and are not hosted in this repository.
- **Confirmed implementation vulnerabilities vs. static review targets:** Items listed in [IMPLEMENTATION_REVIEW.md](IMPLEMENTATION_REVIEW.md) represent static code-review priorities for an external policy kernel snapshot, not confirmed exploitable vulnerabilities in a deployed service.

## How to Report a Security Issue

Please **do not** open a public GitHub issue for sensitive vulnerabilities, exploitable website bugs, or security issues that could put users or downstream implementers at risk.

Instead, report privately through either of these channels:

1. **GitHub Private Vulnerability Reporting (Preferred):**
   Submit a private advisory directly on GitHub:
   <https://github.com/DenzilGreenwood/aiaes/security/advisories/new>
2. **Email:**
   Send a detailed report to **founder@cognitiveinsight.ai** with the subject line `[AIAES Security] <short summary>`.

### What to Include in Your Report

- A clear description of the vulnerability, protocol flaw, or threat-model bypass.
- Affected specification area (e.g., `SPEC-01`–`SPEC-14`), file path, or website component.
- Reproduction steps, proof-of-concept inputs, or formal/adversarial reasoning.
- Potential impact and any suggested mitigations or specification language improvements.
- Whether and how you would like to be credited upon coordinated disclosure.

## What to Expect

| Milestone | Target timeline |
|---|---|
| Initial acknowledgment | Within **5 business days** |
| Triage and scope assessment | Within **14 calendar days** |
| Remediation / advisory plan | Communicated upon triage |

We practice **coordinated disclosure**. Once a reported issue is assessed and addressed (or documented as an explicit threat-model boundary or specification remediation item), we will publish an advisory or changelog entry and credit reporters who wish to be acknowledged.

## Public Architectural & Adversarial Critique

Non-sensitive adversarial feedback, threat-model discussion, and specification hardening proposals are actively encouraged in public channels:

- Open a [Specification Feedback issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=spec-feedback.yml) for concrete specification proposals or gap reports.
- Join [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions) for broader security architecture, threat modeling, and assurance-boundary discussions.

## Related Documents

- [Implementation Review & Remediation Targets](IMPLEMENTATION_REVIEW.md)
- [Contributing Guidelines](CONTRIBUTING.md)
- [Project Governance](GOVERNANCE.md)
- [Live AIAES Specification Overview](https://denzilgreenwood.github.io/aiaes/)
