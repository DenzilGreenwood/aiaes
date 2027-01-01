# Changelog

All notable revisions to the **AIAES (AI Audit Evidence Standard)** working-draft specification library, regulatory crosswalk, and governance process are documented here.

AIAES is an independently initiated, vendor-neutral standards proposal (`Version 0.3 · Working draft`). Entries below record editorial, structural, and governance revisions — not ratification, conformance validation, or standards-body endorsement.

## [0.3-working-draft] — 2026-12-31

### Added
- **Specification Library (`SPEC-01` through `SPEC-14`):** Published 14 vendor-neutral candidate specification modules totaling 166 stable requirement IDs (`AIAES-S01-R001` through `AIAES-S14-R008`), categorized across 144 candidate normative requirements, 15 open proposals, 5 historical verification compatibility items, 1 informative guidance item, and 1 experimental item.
- **Machine-Readable Registers & Integrity Digests:** Added [`specifications/REQUIREMENTS.csv`](specifications/REQUIREMENTS.csv), [`specifications/REVIEW_STATUS.md`](specifications/REVIEW_STATUS.md), [`specifications/SHA256SUMS.txt`](specifications/SHA256SUMS.txt), and compiled single-file working-draft download ([`docs/downloads/aiaes-0.3-working-draft.md`](docs/downloads/aiaes-0.3-working-draft.md)).
- **Public Specification Website:** Published the GitHub Pages specification library at <https://aiauditevidencestandard.org/> with dedicated readable HTML pages for `SPEC-01`–`SPEC-14`, open design questions, interactive regulatory crosswalk explorer (13 informative mappings across 7 frameworks), and specification maturity breakdown.
- **Contribution & Governance Infrastructure:** Established [CONTRIBUTING.md](CONTRIBUTING.md), [GOVERNANCE.md](GOVERNANCE.md), [SECURITY.md](SECURITY.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md), [SUPPORT.md](SUPPORT.md), component [LICENSE](LICENSE) policy with explicit working-draft review permissions, six structured GitHub Issue Templates (`.github/ISSUE_TEMPLATE/`), Pull Request template, `CODEOWNERS`, six initial GitHub Discussions (`#1`–`#6`), and automated repository validation workflow ([`.github/workflows/validate.yml`](.github/workflows/validate.yml)).
- **Search Discoverability & Practical Walkthrough:** Added [`docs/sitemap.xml`](docs/sitemap.xml), [`docs/robots.txt`](docs/robots.txt), 1200×630 Open Graph / Twitter social card ([`docs/assets/og-card.png`](docs/assets/og-card.png)), a prominent homepage core research question callout (`#core-question`), and a 6-step vendor-neutral financial-transaction example (`#example`).

### Changed
- **Strict Vendor & Framework Neutrality:** Removed implementation-specific code reviews, programming-language dependencies, commercial branding, and implementation test results from the public specification portal; reframed validation around technology-neutral trust boundaries and conformance requirements.
- **Custom Domain & HTTPS:** Published on <https://aiauditevidencestandard.org/> with verified domain ownership and enforced HTTPS, plus dedicated project contact (`contact@aiauditevidencestandard.org`) and GitHub Private Vulnerability Reporting for confidential security disclosures.
