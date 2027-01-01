# Contributing to AIAES

Thank you for your interest in collaborating on **AIAES — AI Audit Evidence Standard**.

AIAES is an open, working-draft proposal for vendor-neutral AI audit evidence and independent verification. It was shared as a starting point for rigorous review, challenge, and collaborative refinement — not as a finished standard. Contributions from security engineers, auditors, AI governance practitioners, cryptographers, legal/compliance specialists, and independent implementers are warmly welcome.

## Ways to Collaborate

You do not need to write code to make a high-impact contribution:

1. **Specification & Threat-Model Review**
   Challenge assumptions, identify edge cases, flag ambiguities in authorization/oversight/custody boundaries, or suggest negative conformance test cases across `SPEC-01` through `SPEC-14`.
2. **Auditor & Assessor Usability**
   Evaluate whether proposed evidence packages, receipts, and bounded assurance claims actually serve independent auditors and verification workflows.
3. **Regulatory & Standards Crosswalk Refinement**
   Improve mappings in [`regulatory-mappings/`](regulatory-mappings/), suggest additional frameworks, clarify applicability or remaining organizational responsibilities, and verify official public references.
4. **Independent Prototyping & Interoperability Feedback**
   Share lessons learned from building or testing independent implementations against the evidence concepts, serialization models, or OSCAL exchange targets.
5. **Website & Documentation Improvements**
   Fix bugs, improve accessibility, clarify diagrams, or enhance the GitHub Pages explorer at <https://denzilgreenwood.github.io/aiaes/>.

## Where to Start

- **Questions, ideas, and open-ended design threads:** [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions)
- **Specification critique & proposals:** [Open a Specification Feedback issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=spec-feedback.yml)
- **Regulatory crosswalk additions or corrections:** [Open a Crosswalk Update issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=crosswalk-update.yml)
- **Website or documentation bugs:** [Open a Site/Docs issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=site-and-docs.yml)
- **Sensitive security findings:** Follow [SECURITY.md](SECURITY.md) (do not disclose privately exploitable flaws in public issues).

## Editorial & Technical Principles

All contributions should uphold AIAES's core integrity commitments:

- **Vendor and language neutrality:** Keep specifications and proposals independent of any single model provider, programming language, storage engine, or commercial product.
- **Bounded, honest claims:** Distinguish technical conformance from operational assurance and legal/regulatory compliance. Never claim certification, automatic compliance, or unverified test results.
- **Evidence integrity vs. completeness:** Be explicit about what cryptographic verification proves (integrity and declared origin) versus what requires separate operational or independent assessment (capture completeness, reviewer competence, effectiveness).
- **Respect third-party copyrights and private boundaries:**
  - Do **not** copy or paste paywalled or licensed standards text (such as full ISO/IEC clause text) into issues, crosswalk files, or pull requests. Keep ISO references topic-level based on public overviews unless properly licensed.
  - Do **not** commit private baseline materials, credentials, secrets, or proprietary source code.

## Working with the Regulatory Crosswalk

The informative crosswalk is maintained in three synchronized places:

1. [`regulatory-mappings/CONTROL_CROSSWALK.json`](regulatory-mappings/CONTROL_CROSSWALK.json) — machine-readable JSON source.
2. [`regulatory-mappings/CONTROL_CROSSWALK.csv`](regulatory-mappings/CONTROL_CROSSWALK.csv) — tabular CSV export matching the JSON rows.
3. [`docs/index.html`](docs/index.html) — embedded offline snapshot rendered in the interactive `#crosswalk` explorer.

When updating crosswalk entries:
- Read [`regulatory-mappings/MAPPING_METHODOLOGY.md`](regulatory-mappings/MAPPING_METHODOLOGY.md) first.
- Keep `CONTROL_CROSSWALK.json`, `CONTROL_CROSSWALK.csv`, and the crosswalk rows in `docs/index.html` consistent.
- Always include an official, publicly accessible `source_url`, accurate `applicability`, and explicit `remaining_responsibility`.
- Automated repository checks run on pull requests to verify JSON syntax, CSV/JSON alignment, and relative Markdown links.

## Pull Request Workflow

1. **Discuss larger changes first:** For substantial architectural, crosswalk, or governance proposals, open an issue or Discussion before writing a large PR.
2. **Fork and branch:** Create a focused branch from `main` (e.g., `docs/clarify-spec-06-scope` or `crosswalk/add-nist-mapping`).
3. **Preview locally:** If editing `docs/index.html`, open it directly in a browser (it has zero build dependencies) and verify desktop/mobile layout, search/filter controls, and keyboard accessibility.
4. **Open a Pull Request:** Fill out the [PR checklist](.github/PULL_REQUEST_TEMPLATE.md) clearly explaining the motivation, scope, and verification performed.

## Licensing of Contributions

By contributing to this repository, you agree to license your contributions according to the component licensing policy in [LICENSE](LICENSE):

- **Website content, documentation, crosswalk data, and diagrams:** [CC BY 4.0](LICENSE-CC-BY-4.0) (`CC-BY-4.0`).
- **Website HTML, CSS, JavaScript, and repository scripts:** [Apache 2.0](LICENSE-APACHE) (`Apache-2.0`).

Please ensure you have the right to contribute the material you submit.

## Community Expectations

All contributors and reviewers are expected to follow our [Code of Conduct](CODE_OF_CONDUCT.md) and review [GOVERNANCE.md](GOVERNANCE.md) to understand how proposals are evaluated and merged.
