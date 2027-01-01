# Contributing to AIAES

Thank you for your interest in reviewing, challenging, and helping develop **AIAES — AI Audit Evidence Standard**.

AIAES is an independently initiated, vendor-neutral standards proposal seeking community review and participation. GitHub serves as the version-controlled source of truth while <https://aiauditevidencestandard.org/> provides the public-facing specification library.

## Issues vs. Discussions

Use **GitHub Discussions** for open-ended conversations and **GitHub Issues** for concrete, trackable changes:

| GitHub Discussions | GitHub Issues |
|---|---|
| Is AIAES needed? | `SPEC-05` is missing a requirement |
| How could auditors use this? | Incorrect cryptographic terminology |
| Does this overlap with existing standards? | Proposed amendment to `SPEC-08` |
| What should the scope be? | Missing negative conformance test |
| General feedback and research | Specific, actionable changes |

- **Start an open conversation:** [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions)
- **Confidential security concerns:** Do **not** use public issues or discussions — report privately via [GitHub Private Vulnerability Reporting](https://github.com/DenzilGreenwood/aiaes/security/advisories/new) (see [SECURITY.md](SECURITY.md)).

## Structured Issue Templates

When proposing a trackable change, choose the matching [GitHub Issue template](https://github.com/DenzilGreenwood/aiaes/issues/new/choose):

| Issue template | Purpose |
|---|---|
| [Specification Amendment](https://github.com/DenzilGreenwood/aiaes/issues/new?template=specification-amendment.yml) | Propose changes to existing requirements (`AIAES-S01-R001`–`AIAES-S14-R008`) |
| [Missing Requirement](https://github.com/DenzilGreenwood/aiaes/issues/new?template=missing-requirement.yml) | Identify gaps or unaddressed requirements in the specification |
| [Technical Concern](https://github.com/DenzilGreenwood/aiaes/issues/new?template=technical-concern.yml) | Identify public security, trust-boundary, or architectural weaknesses |
| [Regulatory Mapping Correction](https://github.com/DenzilGreenwood/aiaes/issues/new?template=regulatory-mapping.yml) | Improve or expand the informative regulatory crosswalk |
| [Conformance Proposal](https://github.com/DenzilGreenwood/aiaes/issues/new?template=conformance-proposal.yml) | Suggest positive/negative test vectors and verification criteria |
| [Documentation Correction](https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml) | Correct wording, terminology, broken links, or website issues |

## Contribution Process

AIAES follows a six-step transparent review lifecycle so every decision about why requirements are added, changed, accepted, or rejected is publicly traceable:

1. **Community feedback** — Initial questions, audit-practice insights, or research observations.
2. **Open discussion** — Explore scope, trade-offs, and overlap with existing standards in [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions).
3. **Formal issue or amendment proposal** — File a structured [GitHub Issue](https://github.com/DenzilGreenwood/aiaes/issues/new/choose) citing affected module(s) and requirement ID(s).
4. **Technical and community review** — Evaluate vendor neutrality, threat boundaries, interoperability impact, and positive/negative testability.
5. **Proposed revision via pull request** — Submit targeted Markdown, CSV, or site updates following the [PR checklist](.github/PULL_REQUEST_TEMPLATE.md).
6. **Recorded decision and versioned draft** — Record rationale on the issue/PR and summarize accepted changes in [CHANGELOG.md](CHANGELOG.md).

## Editorial & Technical Principles

All contributions should uphold AIAES's core integrity commitments:

- **Strict vendor and framework neutrality:** Keep specifications, examples, and site content independent of any specific model provider, programming language, storage engine, or commercial product. No organization should be required to adopt a particular vendor's technology to conform to AIAES.
- **Bounded, honest claims:** Distinguish technical conformance from operational assurance and legal/regulatory compliance. Never present working-draft proposals as ratified standards, certifications, or automatic legal compliance.
- **Evidence integrity vs. completeness:** Be explicit about what cryptographic verification proves (integrity and declared origin) versus what requires separate operational or independent assessment (capture completeness, reviewer competence, effectiveness).
- **Respect third-party copyrights and boundaries:**
  - Do **not** copy or paste paywalled or licensed standards text (such as full ISO/IEC clause text) into issues, crosswalk files, or pull requests. Keep ISO references topic-level based on public overviews unless properly licensed.
  - Do **not** commit proprietary source code, vendor benchmarks, credentials, or private materials.

## Working with Specifications, Terminology, and the Crosswalk

- **Common terminology register:** [`TERMINOLOGY.md`](TERMINOLOGY.md), [`terminology/TERMINOLOGY.json`](terminology/TERMINOLOGY.json), and [`docs/terminology.html`](docs/terminology.html). Because changing a controlled definition can change how multiple specifications are interpreted, always propose definition revisions through a [GitHub Issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml) or [GitHub Discussion](https://github.com/DenzilGreenwood/aiaes/discussions) first, then update `terminology/TERMINOLOGY.json` and run `scripts/build-spec-pages.ps1`.
- **Specification source of truth:** [`specifications/SPEC-01.md`](specifications/SPEC-01.md) through [`specifications/SPEC-14.md`](specifications/SPEC-14.md), [`specifications/REQUIREMENTS.csv`](specifications/REQUIREMENTS.csv), [`specifications/REVIEW_STATUS.md`](specifications/REVIEW_STATUS.md), and [`specifications/SHA256SUMS.txt`](specifications/SHA256SUMS.txt). When editing specification files, regenerate the static HTML pages via `scripts/build-spec-pages.ps1` and refresh `SHA256SUMS.txt`.
- **Regulatory crosswalk:** Keep [`regulatory-mappings/CONTROL_CROSSWALK.json`](regulatory-mappings/CONTROL_CROSSWALK.json), [`regulatory-mappings/CONTROL_CROSSWALK.csv`](regulatory-mappings/CONTROL_CROSSWALK.csv), and the embedded snapshot in [`docs/index.html`](docs/index.html) synchronized. Review [`regulatory-mappings/MAPPING_METHODOLOGY.md`](regulatory-mappings/MAPPING_METHODOLOGY.md) first and always include official public source URLs.
- **Automated validation:** Every pull request runs [`.github/workflows/validate.yml`](.github/workflows/validate.yml) to check `SHA256SUMS.txt`, 166-criteria sync, crosswalk alignment, and relative Markdown links.

## Pull Request Workflow

1. **Discuss larger changes first:** Open a Discussion or structured Issue before submitting major specification amendments.
2. **Fork and branch:** Create a focused branch from `main` (e.g., `amendment/spec-05-atomicity` or `crosswalk/refine-gdpr-32`).
3. **Preview locally:** If editing `docs/`, open [`docs/index.html`](docs/index.html) directly in a browser to check layout, filtering, and links.
4. **Open a Pull Request:** Complete the [PR checklist](.github/PULL_REQUEST_TEMPLATE.md) referencing the issue/discussion ID and explaining motivation and test/verification impact.

## Licensing of Contributions

By contributing to this repository, you agree to license your contributions according to the component licensing policy in [LICENSE](LICENSE):

- **Website content, documentation, crosswalk data, and diagrams:** [CC BY 4.0](LICENSE-CC-BY-4.0) (`CC-BY-4.0`).
- **Website HTML, CSS, JavaScript, and repository scripts:** [Apache 2.0](LICENSE-APACHE) (`Apache-2.0`).

## Participation Expectations

All participants are expected to follow the [Code of Conduct](CODE_OF_CONDUCT.md) and review [GOVERNANCE.md](GOVERNANCE.md) to understand how proposals are evaluated and recorded.
