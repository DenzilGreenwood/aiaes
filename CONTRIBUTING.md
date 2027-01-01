# Contributing to AIAES

Thank you for your interest in reviewing and collaborating on **AIAES — AI Audit Evidence Standard**.

AIAES is an independently initiated, vendor-neutral standards proposal seeking community review and participation. It is published in working-draft form as a starting point for technical scrutiny, adversarial critique, and collaborative refinement — not as a finished standard. Perspectives from security engineers, auditors, AI governance practitioners, cryptographers, legal/compliance researchers, and independent implementers are warmly welcome.

## Ways to Participate

You do not need to write code to make a meaningful contribution:

1. **Specification & Trust-Boundary Review**
   Challenge assumptions, identify ambiguities across [`SPEC-01`](specifications/SPEC-01.md) through [`SPEC-14`](specifications/SPEC-14.md) (166 stable requirement IDs), scrutinize policy-versus-host execution boundaries, or propose negative conformance test cases. Reference specific requirement IDs (e.g., `AIAES-S01-R001`) and review [`specifications/REVIEW_STATUS.md`](specifications/REVIEW_STATUS.md) for open design items.
2. **Audit Methodology & Assessor Usability**
   Evaluate whether proposed evidence structures, verification contracts, and bounded assurance claims work in real independent audit and assessment workflows.
3. **Regulatory & Standards Crosswalk Refinement**
   Improve mappings in [`regulatory-mappings/`](regulatory-mappings/), suggest additional jurisdictions or frameworks, clarify applicability and remaining organizational responsibilities, and verify official public references.
4. **Independent Conformance & Interoperability Feedback**
   Share technical lessons learned from prototyping independent implementations in any programming language, serialization format, or infrastructure environment. (Implementation-specific codebases and test results belong in separate implementation repositories.)
5. **Website & Documentation Improvements**
   Fix bugs, improve accessibility, clarify diagrams, or enhance the GitHub Pages explorer at <https://denzilgreenwood.github.io/aiaes/>.

## Where to Engage

- **Questions, ideas, and open-ended standard conversations:** [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions)
- **Specification & trust-boundary critique:** [Open a Specification Feedback issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=spec-feedback.yml)
- **Regulatory crosswalk additions or corrections:** [Open a Crosswalk Update issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=crosswalk-update.yml)
- **Website or documentation bugs:** [Open a Site/Docs issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=site-and-docs.yml)
- **Sensitive security findings:** Follow [SECURITY.md](SECURITY.md) and report via [GitHub Private Vulnerability Reporting](https://github.com/DenzilGreenwood/aiaes/security/advisories/new).

## Editorial & Technical Principles

All contributions should uphold AIAES's core integrity commitments:

- **Strict vendor and framework neutrality:** Keep specifications, examples, and site content independent of any specific model provider, programming language, storage engine, or commercial product. No organization should be required to adopt a particular vendor's technology to conform to AIAES.
- **Bounded, honest claims:** Distinguish technical conformance from operational assurance and legal/regulatory compliance. Never present working-draft proposals as ratified standards, certifications, or automatic legal compliance.
- **Evidence integrity vs. completeness:** Be explicit about what cryptographic verification proves (integrity and declared origin) versus what requires separate operational or independent assessment (capture completeness, reviewer competence, effectiveness).
- **Respect third-party copyrights and boundaries:**
  - Do **not** copy or paste paywalled or licensed standards text (such as full ISO/IEC clause text) into issues, crosswalk files, or pull requests. Keep ISO references topic-level based on public overviews unless properly licensed.
  - Do **not** commit proprietary source code, vendor benchmarks, credentials, or private materials.

## Working with the Regulatory Crosswalk

The informative crosswalk is maintained in three synchronized places:

1. [`regulatory-mappings/CONTROL_CROSSWALK.json`](regulatory-mappings/CONTROL_CROSSWALK.json) — machine-readable JSON source.
2. [`regulatory-mappings/CONTROL_CROSSWALK.csv`](regulatory-mappings/CONTROL_CROSSWALK.csv) — tabular CSV export matching the JSON rows.
3. [`docs/index.html`](docs/index.html) — embedded offline snapshot rendered in the interactive `#crosswalk` explorer.

When updating crosswalk entries:
- Read [`regulatory-mappings/MAPPING_METHODOLOGY.md`](regulatory-mappings/MAPPING_METHODOLOGY.md) first.
- Keep `CONTROL_CROSSWALK.json`, `CONTROL_CROSSWALK.csv`, and the crosswalk rows in `docs/index.html` consistent.
- Always include an official, publicly accessible `source_url`, accurate `applicability`, and explicit `remaining_responsibility`.
- Automated repository checks run on pull requests to verify JSON syntax, CSV/JSON alignment, embedded HTML row count, and relative Markdown links.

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

## Participation Expectations

All participants are expected to follow the [Code of Conduct](CODE_OF_CONDUCT.md) and review [GOVERNANCE.md](GOVERNANCE.md) to understand how feedback and pull requests are evaluated.
