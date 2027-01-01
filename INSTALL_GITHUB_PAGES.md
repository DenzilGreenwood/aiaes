# GitHub Pages Setup & Maintenance

[Live site](https://denzilgreenwood.github.io/aiaes/) · [GitHub Repository](https://github.com/DenzilGreenwood/aiaes) · [README](README.md) · [Contributing](CONTRIBUTING.md)

This repository publishes the public-facing **AIAES — AI Audit Evidence Standard** working-draft site using **GitHub Pages** from the `main` branch (`/docs` directory).

- **Repository:** <https://github.com/DenzilGreenwood/aiaes>
- **Published GitHub Pages URL:** <https://denzilgreenwood.github.io/aiaes/>
- **Site entry point:** [`docs/index.html`](docs/index.html) (with [`docs/favicon.ico`](docs/favicon.ico) and [`docs/.nojekyll`](docs/.nojekyll) to serve static files directly without Jekyll processing)

## Local preview

Open [`docs/index.html`](docs/index.html) directly in a web browser. The page is self-contained and includes responsive layout, navigation, specification search/filter, trust boundaries and technical validation, governance layers, collaboration roadmap, and an interactive regulatory crosswalk. It requires no dependencies, build step, or external network requests.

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
