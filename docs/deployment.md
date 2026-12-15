# GitHub Pages deployment and automation

## Contents

- [Publication prerequisites](#publication-prerequisites)
- [Artifact contract](#artifact-contract)
- [Repository configuration](#repository-configuration)
- [Workflow execution](#workflow-execution)
- [Scheduled README updates](#scheduled-readme-updates)
- [Health and recovery](#health-and-recovery)

## Publication prerequisites

The canonical Pages target is `https://brajesh31-dev.github.io/Portfolio-Genesis/`, based on the current repository name. BrajeshFolio is the portfolio's public brand. The maintainer's publication permission for inherited materials is recorded in [NOTICE](../NOTICE.md).

## Artifact contract

The build script copies a fixed list of web files into `_site` and writes the tracked source commit in `revision.txt`. Local backup directories, Git internals, Markdown documentation and build scripts stay outside the artifact.

```mermaid
flowchart TD
    Commit[Main branch commit] --> Check[Validate page and documentation]
    Check --> Build[Copy static allowlist]
    Build --> Artifact[Upload Pages artifact]
    Artifact --> Deploy[Deploy to github-pages]
    Deploy --> Verify[Check revision, URL, title and assets]
```

| Request | Artifact file |
| --- | --- |
| Project directory root | `index.html` |
| Site stylesheet | `style.css` |
| Path that does not exist | `404.html` served by Pages |
| Shared social card | `assetes/social-preview.png` |
| Sitemap | `sitemap.xml` |
| Deployed source identity | `revision.txt` |
| Crawler notes | `robots.txt` under the project path |

## Repository configuration

1. Verify provenance in [NOTICE](../NOTICE.md) and [third-party licenses](../THIRD_PARTY_LICENSES.md).
2. Confirm access to `brajesh31-dev/Portfolio-Genesis` and use `main` only after reviewing the remote history.
3. Under repository **Settings → Pages → Build and deployment**, select **GitHub Actions** as the source.
4. Keep deployment permissions scoped to the Pages job. The validation job uses read-only contents.
5. Set the repository website to the successful Pages URL once verified. Add topics such as `portfolio`, `developer-portfolio`, `github-pages`, `html`, `css`, `tailwindcss` and `brajeshfolio`.
6. Upload [the PNG preview](../assetes/social-preview.png) separately through repository settings if administrator access is available.

See [GitHub's publishing-source guide](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).

## Workflow execution

Pull requests run local structural checks and packaging. Main pushes and manual main runs upload artifacts and deploy after validation. A resolved, pinned action revision is used for checkout, upload and deployment. GitHub supplies an OpenID token to the deployment job. The site needs no application secret.

Post-deployment health checks require the expected project URL, the current workflow SHA in the served revision marker and the page title. If a CDN is still serving the previous revision, the check retries briefly before reporting a mismatch. They also fetch stylesheet, favicon, PNG preview, robots file and sitemap. A stale or unrelated page at a reachable URL can still fail these checks.

## Scheduled README updates

| Trigger | UTC | IST |
| --- | --- | --- |
| Morning schedule | 03:30 | 09:00 |
| Evening schedule | 15:30 | 21:00 |
| Manual | On demand | On demand |

GitHub may delay scheduled runs. The script queries public repository metadata, three project records and the latest completed main Pages workflow. It refreshes only the marked status block. A no-change result creates no commit. API failure ends the script before writing. The workflow rebases before pushing and leaves conflicts visible as failures. Commits sent through the workflow token do not recursively trigger this repository's push workflows.

```mermaid
flowchart LR
    Schedule[Schedule or manual dispatch] --> Read[Fetch public metadata and latest jobs]
    Read --> Compare[Render and compare marked block]
    Compare -->|Changed| Commit[Commit README only]
    Compare -->|Same| Exit[Exit without commit]
    Read -->|API error| Fail[Fail before writing]
```

## Health and recovery

After a successful run, load the deployed site and follow [the browser and URL test matrix](testing.md). Confirm that nested routes receive the expected 404, and then compare the structured metadata with [SEO requirements](seo.md). Revert faulty source changes with a regular commit and deploy again. An Actions job success alone cannot prove indexing, browser compatibility or the validity of every third-party asset.

For stylesheet or image issues on Pages, inspect actual request paths before changing canonical settings or replacing the HTML.
