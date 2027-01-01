# AIAES Informative Regulatory Crosswalk

Version 0.1 working draft · 31 December 2026

[Interactive crosswalk explorer](https://aiauditevidencestandard.org/#crosswalk) · [JSON dataset](CONTROL_CROSSWALK.json) · [CSV dataset](CONTROL_CROSSWALK.csv) · [README](../README.md) · [Contribute](../CONTRIBUTING.md)

These are candidate topic mappings, not normative requirements, legal opinions, or compliance claims. The underlying regulation or standard governs applicability and requirements. The core AIAES specification remains jurisdiction-neutral. ISO mappings are based on public abstracts/overviews, not a full clause review. NIST AI RMF references explicitly target 1.0, not any subsequent revision. OSCAL is a technology exchange target; the 1.1.2 profile requires official schema validation. Review actual applicable legal text, dates, roles, and exceptions with qualified counsel.

## Classification

- **Direct technical support:** candidate mechanism addresses a technical aspect of a requirement, not the entire obligation.
- **Supporting evidence:** produces evidence relevant to a separate assessment.
- **Conditional support:** contribution depends on configuration, deployment, and complementary controls.
- **Interoperability:** proposed exchange with external assessment format.
- **Outside scope:** no sufficient contribution; do not interpret unlisted entries as covered.

## Maintenance & Verification

For each row, record source/edition, topic, applicability, primary architectural layer, relevant specifications, relationship, candidate evidence, remaining responsibilities, and review status. No row is an implementation validation result. Test evidence quality, coverage, effectiveness, and independence separately. Identify missing or contradictory evidence explicitly. No blanket percentage coverage or certification claims.

Source-linked machine-readable rows appear in [`CONTROL_CROSSWALK.json`](CONTROL_CROSSWALK.json) and [`CONTROL_CROSSWALK.csv`](CONTROL_CROSSWALK.csv). The [GitHub Pages explorer](https://aiauditevidencestandard.org/#crosswalk) ([`docs/index.html`](../docs/index.html)) embeds the same reviewed snapshot for offline viewing. Maintain all files in version control and update the embedded HTML snapshot whenever rows change.

## Proposing Changes

To propose a new framework mapping, correction, or refinement:

1. Open a [Regulatory Mapping Correction issue](https://github.com/DenzilGreenwood/aiaes/issues/new?template=regulatory-mapping.yml) or submit a pull request per [CONTRIBUTING.md](../CONTRIBUTING.md).
2. Always include an official, publicly accessible source URL.
3. Do **not** copy or paste paywalled or licensed standards text (such as full ISO/IEC clause text); keep ISO mappings topic-level based on public overviews unless properly licensed.
