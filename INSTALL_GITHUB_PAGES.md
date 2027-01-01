# GitHub Pages Setup & Maintenance

[Live site](https://aiauditevidencestandard.org/) · [GitHub Repository](https://github.com/DenzilGreenwood/aiaes) · [README](README.md) · [Contributing](CONTRIBUTING.md)

This repository publishes the public-facing **AIAES — AI Audit Evidence Standard** working-draft site using **GitHub Pages** from the `main` branch (`/docs` directory).

- **Repository:** <https://github.com/DenzilGreenwood/aiaes>
- **Published Custom Domain URL:** <https://aiauditevidencestandard.org/> (configured via [`docs/CNAME`](docs/CNAME) with HTTPS enforced)
- **Site entry point:** [`docs/index.html`](docs/index.html) (with [`docs/favicon.ico`](docs/favicon.ico), [`docs/assets/spec-page.css`](docs/assets/spec-page.css), [`docs/specifications/`](docs/specifications/spec-01.html), [`docs/downloads/aiaes-0.3-working-draft.md`](docs/downloads/aiaes-0.3-working-draft.md), and [`docs/.nojekyll`](docs/.nojekyll))

## Local preview

Open [`docs/index.html`](docs/index.html) directly in a web browser. All 14 specification pages (`docs/specifications/spec-01.html`–`spec-14.html`) and `docs/specifications/review-status.html` work directly over `file://` or GitHub Pages with no external network requests or build toolchains required.

## Regenerating specification and terminology pages

The version-controlled Markdown and JSON sources of truth live in [`specifications/`](specifications/README.md) and [`terminology/TERMINOLOGY.json`](terminology/TERMINOLOGY.json). After updating any specification Markdown, `REQUIREMENTS.csv`, `REVIEW_STATUS.md`, `TERMINOLOGY.json`, or `CONTROL_CROSSWALK.json`, regenerate the static HTML pages, `TERMINOLOGY.md`, `docs/sitemap.xml`, and compiled draft download with:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build-spec-pages.ps1
```

If specification files in `specifications/` change, also update [`specifications/SHA256SUMS.txt`](specifications/SHA256SUMS.txt) so CI digest verification passes.

## GitHub Pages configuration

The repository is configured to publish from:

- **Source:** Deploy from a branch
- **Branch:** `main`
- **Folder:** `/docs`

Official GitHub documentation: <https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site>

## Maintaining synchronized content

1. **Regulatory crosswalk:** The crosswalk is stored in [`regulatory-mappings/CONTROL_CROSSWALK.json`](regulatory-mappings/CONTROL_CROSSWALK.json) and [`regulatory-mappings/CONTROL_CROSSWALK.csv`](regulatory-mappings/CONTROL_CROSSWALK.csv), and embedded as an offline snapshot in [`docs/index.html`](docs/index.html). Keep all three synchronized whenever mappings change; see [`regulatory-mappings/MAPPING_METHODOLOGY.md`](regulatory-mappings/MAPPING_METHODOLOGY.md).
2. **Automated checks:** The [repository validation workflow](.github/workflows/validate.yml) checks JSON/CSV alignment, embedded HTML crosswalk row count, presence of `docs/favicon.ico` and `docs/.nojekyll`, and relative Markdown links on every push and pull request.
3. **Neutrality & publication boundaries:** Keep this repository vendor- and implementation-neutral. Do not commit implementation-specific code reviews, proprietary source code, paywalled standards text, pending-clearance normative texts, or sensitive files. See [LICENSE](LICENSE) and [GOVERNANCE.md](GOVERNANCE.md).
