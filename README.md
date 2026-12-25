# BrajeshFolio

![BrajeshFolio banner for Brajesh Kumar](assetes/banner.svg)

![GitHub Actions status for portfolio checks and Pages](https://github.com/brajesh31-dev/Portfolio-Genesis/actions/workflows/deploy-pages.yml/badge.svg?branch=main)
![GitHub Actions status for README refresh](https://github.com/brajesh31-dev/Portfolio-Genesis/actions/workflows/readme-update.yml/badge.svg?branch=main)

BrajeshFolio is the developer portfolio of Brajesh Kumar, an AI engineer and full-stack developer. Brajesh previously used the handle `brajesh31` and now publishes on GitHub as `brajesh31-dev`.

The portfolio is published through GitHub Actions to [BrajeshFolio on GitHub Pages](https://brajesh31-dev.github.io/Portfolio-Genesis/). The [handoff](PROJECT_HANDOFF.md) records the hosting configuration.

## Contents

- [Developer profile](#developer-profile)
- [Using the portfolio](#using-the-portfolio)
- [Selected projects](#selected-projects)
- [Design and preservation](#design-and-preservation)
- [Architecture](#architecture)
- [Source tree](#source-tree)
- [Local development](#local-development)
- [Profile and asset maintenance](#profile-and-asset-maintenance)
- [Search and social previews](#search-and-social-previews)
- [Accessibility](#accessibility)
- [Performance](#performance)
- [Security and privacy](#security-and-privacy)
- [Testing](#testing)
- [Repository checklist](docs/CHECKLIST.csv)
- [Deployment](#deployment)
- [Worked maintenance examples](#worked-maintenance-examples)
- [Repository status](#repository-status)
- [Troubleshooting](#troubleshooting)
- [Frequently asked questions](#frequently-asked-questions)
- [Project limits and future scope](#project-limits-and-future-scope)
- [Contribution and governance](#contribution-and-governance)
- [Maintainer and acknowledgment](#maintainer-and-acknowledgment)
- [License and third-party rights](#license-and-third-party-rights)

## Developer profile

Brajesh builds web applications, AI tooling and developer workflows. Their official portfolio documents full-stack development at Arexa and community work at BharatXR. It also lists participation in Social Summer of Code and Open Source Connect India. The public GitHub bio lists G.L. Bajaj Group of Institutions. The degree and graduation details are left unspecified.

| Profile detail | Public evidence |
| --- | --- |
| Public GitHub and README | [Brajesh Kumar on GitHub](https://github.com/brajesh31-dev) and [profile source repository](https://github.com/brajesh31-dev/brajesh31-dev) |
| Professional work and experience | [Official portfolio](https://brajesh31.com/) |
| Language and tooling examples | React, TypeScript, JavaScript, Vite, Tailwind CSS, Python and Git, documented across public work |
| Professional contact | Public address shown in the official portfolio and the BrajeshFolio footer |

See [personalization](docs/personalization.md) for per-field evidence and remaining gaps.

## Using the portfolio

Use Home for the introduction and public GitHub avatar. Open About for the profile and tools, or scroll through the two sticky-heading image galleries. The Projects link moves directly to the three project cards. Contact opens the footer with public GitHub, portfolio, Instagram, X, YouTube and email links.

| Need | Where to go |
| --- | --- |
| Start at the introduction | Home |
| Find professional focus and affiliation | About |
| Inspect a project screenshot | Projects |
| Read implementation details | Follow the project's source and docs link |
| Try a working interface | Follow the project's demo link |
| Compose a message | Follow Email in the footer |

These actions use links and ordinary browser history. Use Back after activating a section link or visiting an external project. A working mail handler is needed for the email action.

### Workspace previews

| Desktop | Mobile |
| --- | --- |
| ![Desktop capture of the BrajeshFolio hero and navigation](docs/images/desktop.png) | ![Mobile capture of the BrajeshFolio hero and navigation](docs/images/mobile.png) |

The screenshots show local Chromium captures. The deployment status is recorded separately.

## Selected projects

| Project | What it demonstrates | Technology | Evidence |
| --- | --- | --- | --- |
| EduNexus | Student management in a portable console and a browser roster demo | C++17 and JavaScript | [Repository and documentation](https://github.com/brajesh31-dev/EduNexus) · [Demo](https://brajesh31-dev.github.io/EduNexus/) |
| Taskora | A browser task list that preserves entries in local storage | HTML, CSS and JavaScript | [Repository and documentation](https://github.com/brajesh31-dev/Taskora) · [Demo](https://brajesh31-dev.github.io/Taskora/) |
| SkyCast | Current weather lookup by city | React and OpenWeather | [Repository and documentation](https://github.com/brajesh31-dev/SkyCast) · [Demo](https://brajesh31-dev.github.io/SkyCast/) |

Project screenshots come from these repositories. Each card keeps the source and demo links visible even if image delivery fails. Project pages use their own technology stacks. The use of React in SkyCast does not introduce React into this portfolio.

A public demo label indicates the demonstration URL responded during review. It does not measure activity or guarantee uptime. Public repository status is maintained separately by the README updater.

## Design and preservation

The earlier HTML template established the oversized opening headline, open whitespace, a wide hero image, technology illustrations, staggered galleries, sticky headings and asymmetric showcase. BrajeshFolio still uses these same structures with personalized content. Inherited PNG assets retain their paths, including the spelling of `assetes/`.

Design changes address concrete problems. The name resizes to preserve the hero layout. Gallery tiles stay inside their columns. Smaller viewports allow navigation, card and footer text to wrap or stack. Native focus outlines and descriptive headings improve navigation while keeping the original visual language.

### What to inspect by viewport

| Width | Primary checks |
| --- | --- |
| 1440 px | Original spacing, headline and title alignment, staggered gallery composition |
| 820 px | Gallery columns, title scaling and project-card text |
| 390 px | Stacked navigation and hero, project images and contact links |
| 320 px | Narrow text wrapping and horizontal overflow |

See [design system](docs/design-system.md) for responsive selectors, headings and sticky behavior.

## Architecture

BrajeshFolio is a buildless site. GitHub Pages serves fixed files. The main document includes visible content and structured metadata. CSS and the pinned Tailwind browser runtime handle styling. User actions use fragment links, ordinary HTTPS links and one mail link.

```mermaid
flowchart LR
    Source[HTML, CSS and public assets] --> Artifact[Allowlisted static artifact]
    Artifact --> Pages[GitHub Pages target]
    Pages --> Browser[Visitor browser]
    Browser --> CDN[Tailwind and remote images]
    Browser --> Projects[Independent projects]
    Workflow[README scheduler] --> Public[GitHub API]
    Public --> Status[README status block]
```

### Technology choices

| Technology | Responsibility | Local prerequisite |
| --- | --- | --- |
| HTML | Layout structure, profile and metadata | Browser |
| CSS | Utility-based styling and responsive overrides | Browser |
| Tailwind browser package | Preserve the template's utility-class behavior | Network access to unpkg |
| PowerShell 7 | Local tests, artifact packaging and README refresh | Installed only for developer checks |
| GitHub Actions | File verification, static deployment and README scheduling | GitHub repository settings |
| GitHub Pages | HTTPS static hosting | Enabled Actions publishing source |

The architecture has no bundler, client router, server process or application database. For the browser sequence and external failure behavior, see [architecture](docs/architecture.md).

## Source tree

```text
.
├── index.html
├── style.css
├── 404.html
├── robots.txt
├── sitemap.xml
├── humans.txt
├── assetes/
├── docs/
├── scripts/
└── .github/
```

| Entry | Change it when |
| --- | --- |
| `index.html` | Updating content, organization, anchors, images or search metadata |
| `style.css` | Fixing responsive styling, focus appearance or screenshot fit |
| `404.html` | Correcting the return URL or error content |
| `sitemap.xml` | Canonical location changes |
| `robots.txt` | Sitemap reference changes |
| `humans.txt` | Maintainer or stack changes |
| `assetes/` | Adding verified branding or maintaining existing assets |
| `scripts/` | Updating validation, artifact contents or status retrieval |
| `.github/` | Updating workflow infrastructure and contribution templates |

The source repository includes additional governance and academic documentation. The Pages artifact is narrower and contains only the files copied by the build script.

## Local development

### Preview

From the open workspace, open `index.html` directly or run an existing local static server. If Python 3 is installed, an optional local command is:

```text
python -m http.server 8000 --bind 127.0.0.1
```

Open `http://127.0.0.1:8000/` and follow all four nav links. If you are checking nested 404 recovery, serve the site under the production project prefix or verify the actual Pages response.

### Edit

1. Compare the existing markup and intended change.
2. Update the visible content and any relevant metadata.
3. Keep paths case sensitive and local files relative.
4. Update evidence and attribution when changing public claims or images.
5. Run local checks and open a narrow and wide viewport.

### Validate

```powershell
./scripts/Test-Portfolio.ps1
./scripts/Test-Portfolio.ps1 -Online
./scripts/Build-Pages.ps1
```

The online option tests external resource responses. A third-party client restriction may need a manual browser check. The build expects a clean output path. Move an existing `_site` aside before running it again.

See [installation](INSTALLATION.md) for prerequisites and [troubleshooting](TROUBLESHOOTING.md) for failure handling.

## Profile and asset maintenance

Visible profile content lives in `index.html`. The embedded JSON-LD mirrors the identity details used by search systems. Update the same field in the visible copy and structured content, then document the evidence in the profile guide.

### Add a project to an existing showcase slot

1. Confirm the repository and demo are publicly accessible and identify the project's owner or group attribution.
2. Use descriptions supported by project code or documentation.
3. Use an authentic screenshot that can be linked or published with permission.
4. Confirm the screenshot URL serves an image and add meaningful alternative text.
5. Update the visible project's label, status and links together.
6. Review [third-party rights](THIRD_PARTY_LICENSES.md) before including any local copy.

### Change contact information

1. Find the new professional contact on a verified first-party source.
2. Update the footer and the validation rule that asserts the expected recipient.
3. Review the privacy and security policies for mirrored contact references.
4. Activate the link in a test browser and verify the recipient without sending a message.

### Change a bundled image

Keep the file path or update both the markup and artifact allowlist. Preserve a confirmed license notice for redistributed images. Differentiate informative images, which require alternative text, from decorative images, which use an empty attribute.

## Search and social previews

The canonical address identifies the Pages landing page. JSON-LD describes the Person and connects the ProfilePage and WebSite. Social platforms receive absolute PNG image URLs. Sitemap and canonical URLs should remain identical. The custom 404 carries a `noindex` signal.

| Check | Expected result |
| --- | --- |
| HTML title | Brajesh Kumar — Developer Portfolio |
| Canonical | The specified HTTPS Pages root, including project path and trailing slash |
| Person alternate names | brajesh31 and brajesh31-dev |
| ProfilePage main entity | The Person entity ID |
| Social cards | Absolute PNG URL and descriptive alt metadata |
| Sitemap | Canonical homepage only |

Submit the sitemap after the portfolio is publicly accessible. See [Google and Bing setup](docs/seo.md) for property creation, verification and URL inspection.

## Accessibility

The page uses a single primary heading, section headings, labeled navigation, a footer and ordinary focusable links. Decorative images stay out of the assistive technology description. Project images and the public avatar have relevant alternatives.

Check focus rings, text resizing, reflow, color contrast and keyboard activation after editing any layout or link. The page uses CSS sticky positioning for scroll behavior with no timed visual animation. Accessibility claims should follow observed behavior on browsers and assistive technology. See [accessibility](ACCESSIBILITY.md).

## Performance

The HTML needs one runtime JavaScript request for Tailwind and no app bundle. Gallery and showcase images are loaded lazily because they sit below the first viewport. The hero image is fetched with high priority. External delivery times affect total loading time, even when the HTML and CSS are available immediately.

For performance investigations, capture network timings with a cold cache. Compare initial render to gallery image discovery while scrolling, and distinguish blocked external traffic from slow local requests. No laboratory or field performance score is claimed.

## Security and privacy

Unpkg hosts the pinned Tailwind runtime. The browser verifies its SHA-384 digest. External still images use HTTPS. The public site has no login, first-party storage, analytics, fetch-based application data or submission endpoint.

| Boundary | Handling |
| --- | --- |
| Portfolio | Serves static HTML and assets |
| Mail handler | On activation, the visitor decides whether to send a message |
| External demo | Separate site with its own requests and policies |
| GitHub automation | Retrieves repository and workflow metadata and writes only its marked README section |
| Baseline backup | Local and excluded from Git and Pages |

See [SECURITY](SECURITY.md) and [PRIVACY](PRIVACY.md).

## Testing

The validation script checks local assets, anchors, single primary heading, canonical and sitemap consistency, JSON-LD references, professional email and documentation links. Chromium preview covers viewport and image behavior. A complete accessibility assessment needs independent assistive technology testing. Production verification needs a reachable deployment.

| Test trigger | What to inspect |
| --- | --- |
| Personal content change | Source evidence, name, aliases, titles, alt text, footer and metadata |
| Image or style change | Desktop and mobile screenshots, network requests and width |
| URL change | Canonical, sitemap, social image and 404 recovery |
| Workflow change | Permissions, pinned action references, triggers and artifact contents |
| Documentation change | Heading links, relative links, code fences and procedure accuracy |

See [testing and compatibility](docs/testing.md).

## Deployment

The Pages workflow runs validation before packaging the static site. The resulting artifact is uploaded and deployed using GitHub Actions. Pages deployment writes use a separate job with Pages and OpenID permissions. The health check asserts the specific portfolio URL and fetches its title, styles, favicon, preview, sitemap and robots file.

The Pages path is tied to the repository slug, `Portfolio-Genesis`. Follow the [deployment guide](docs/deployment.md) for settings, the README schedule and recovery.

## Worked maintenance examples

### Trace a portfolio request

Use this example when the home page loads but the project cards look incomplete. Open browser developer tools before reloading and enable the option to preserve the request log. Keep the page at the top on the first load.

1. Find the `index.html` request and inspect its response title.
2. Find `style.css` and the Tailwind distribution request in the network waterfall.
3. Compare the origin for the hero image with the one serving the document.
4. Follow the Projects anchor.
5. Look for the three deferred screenshot requests and record their response types.
6. Open the screenshot responses in the request inspector to confirm that each belongs to the intended card.
7. Expand the current document in the Elements panel and inspect the matching card markup.

This sequence distinguishes the portfolio document, presentation runtime and upstream media. A successful markup request alone cannot establish whether the runtime or images loaded. Conversely, a failed screenshot does not explain a missing stylesheet.

| Network observation | Where to investigate |
| --- | --- |
| HTML points to a different site title | Deployed artifact and selected repository |
| CSS appears twice from different origins | HTML links and extension-injected styles |
| Tailwind file responds but browser rejects it | Subresource Integrity, CORS, and exact package bytes |
| Images are initially absent from the waterfall | Scroll into range and inspect native lazy loading |
| Card image responds with HTML | Upstream file was moved or access requires authentication |
| Projects anchor changes the hash without scrolling | Duplicate or missing IDs and actual document height |

### Verify a newly approved public résumé

A verified résumé should be added only when the maintainer supplies or publishes a stable professional URL. Use a descriptive text link near the biography or footer to keep the navigation structure intact.

1. Open the source on the maintainer's official profile or portfolio.
2. Check whether the link points to an actual PDF, a public HTML résumé or a document viewer with additional access rules.
3. Verify that a visitor without authentication can open it.
4. Confirm with the public source that the visible document is intended for use as a résumé.
5. Link to the existing public resource. Copy the file locally only when distribution permission and the review of public contents are clear.
6. Review contact details in the résumé and keep unwanted personal identifiers out of the portfolio itself.
7. Include a precise source record in the profile guide.

A remote PDF link may open the browser's PDF viewer. A same-origin downloadable file needs an allowlist entry and deliberate `download` behavior. Test both keyboard activation and a touch device. Use a filename that identifies the owner and the document without encoding private account information.

### Check an external social profile

The first-party profile README can establish that Brajesh links a social account. It can also contain older references, multiple URLs for the same network, or badges that a simplified page reader omits. Check the raw Markdown source as well as its rendered view.

| Signal | Meaning | Follow-up |
| --- | --- | --- |
| First-party link matches destination title | Evidence of a publicly identified account | Confirm correct URL in footer and JSON-LD |
| Protected account returns a login prompt | Content is not independently visible | Confirm the handle through another first-party source before making profile claims |
| Destination returns a successful generic page | The network works, but identity is unconfirmed | Inspect canonical link or page metadata |
| Conflicting URLs for one network | Source is ambiguous | Keep the evidence register current and omit an uncertain destination |
| Platform blocks automated clients | Automated check cannot establish page identity | Perform a browser-based check and record the access restriction |

When correcting a link, open the final destination in an ordinary browser with a clean profile. Keep direct links in the portfolio, with no embedded account scripts or social widgets. Add `sameAs` only where the source and destination identify the same maintainer or an explicitly managed channel.

### Check JSON-LD without a hosted site

The structured data lives inside the opening document head. This local example loads the same graph used by crawlers and projects the entity types and identifiers.

```powershell
$source = Get-Content index.html -Raw
$pattern = '(?s)<script type="application/ld\+json">(.+?)</script>'
$json = [regex]::Match($source, $pattern).Groups[1].Value
$graph = ($json | ConvertFrom-Json).'@graph'
$graph | Select-Object '@type', '@id', url
```

Read `ProfilePage.mainEntity` and verify that its ID is the Person ID. Read `ProfilePage.isPartOf` and verify that its ID is the WebSite ID. These connections represent the existing page rather than separate navigable content.

If the canonical slug changes, the HTML canonical link, the Open Graph URL, both absolute social image references, schema entity IDs, the sitemap, the robots sitemap reference and the 404 return link must agree. Check the exact leading capital letters and trailing slash. Update the deployment health check too.

### Review the actual Pages artifact

Generate the artifact locally after source and docs validation. Then run this example to compare the copied HTML and CSS with their source bytes.

```powershell
foreach ($path in 'index.html', 'style.css', '404.html', 'sitemap.xml') {
    $source = Get-FileHash -LiteralPath $path
    $artifact = Get-FileHash -LiteralPath (Join-Path _site $path)
    [pscustomobject]@{
        File = $path
        Identical = $source.Hash -eq $artifact.Hash
    }
}
```

This packaging model copies source bytes. Unexpected differences indicate that you inspected an older artifact, changed the source after packaging, or changed the build contract. Browser runtime styling is generated after the artifact is loaded and does not affect file hashes.

To check case-sensitive paths, compare the actual directory listing with references. This matters on Windows because a locally valid reference with different casing can fail on GitHub Pages.

```powershell
Get-ChildItem -LiteralPath _site/assetes -File |
    Sort-Object Name |
    Select-Object Name, Length
```

Check that the actual response to a future request for the preview file has an image content type. A custom 404 body can contain attractive branded text and still be the wrong response for an asset. Do not judge solely by text or screenshot.

### Follow a deployment or README failure

The Pages workflow has a separate validation job and deployment job. Use the first failed step to identify which boundary to review.

```mermaid
flowchart TD
    Run[Open latest relevant workflow run] --> Validate{Validation successful?}
    Validate -->|No| Source[Read assertion or artifact failure]
    Validate -->|Yes| Upload{Artifact uploaded on main?}
    Upload -->|No| Branch[Inspect trigger and branch]
    Upload -->|Yes| Deploy{Pages deploy succeeded?}
    Deploy -->|No| Settings[Inspect source and environment permissions]
    Deploy -->|Yes| Health[Compare URL, title and public resources]
```

| Failure message or situation | Meaning | Inspect |
| --- | --- | --- |
| Unknown fragment | Link references an absent section | `href` and matching `id` in the HTML |
| Unknown heading | Markdown target does not resolve | Link destination and heading slug |
| `_site` already present | Build refuses to combine an older artifact with current files | Move previous output aside and rerun |
| Upload step skipped | Main-branch condition was false | Trigger, ref and event name |
| Deploy step skipped | Branch or dependency did not qualify | Main-branch condition and validation conclusion |
| Deployment succeeded but health check failed | Published address or page evidence differs | Pages output URL and HTTP responses |
| README block missing | Status updater could not identify its target | Both HTML comment markers in the README |
| README workflow produced no commit | Generated text matched current repository text | Inspect job result independent of Git history |

The README updater reads the GitHub deployment workflow's completed run and its jobs separately. It can report successful validation and skipped deployment on the same run. That distinction keeps the status row from implying that a verified artifact is already public.

### Review external branches and commit provenance

Independent project screenshots currently follow the public `main` branches of their own repositories. Review their requests when upstream projects reorganize screenshots or assets. Consider an immutable upstream commit URL for a screenshot when stable visual reproduction is more important than reflecting the newest documentation image. Verify that the referenced provenance and rights remain valid.

For BrajeshFolio changes, use the actual date and explicit authorship. A filesystem snapshot or archive timestamp is an inventory clue. It does not identify an author or justify a historical Git date. Keep the local baseline and worktree diff available for comparison, and use Git to prove the one-file commit boundary.

```text
git show --name-only --format=oneline HEAD
git log --date=iso-strict --format="%h %ad %s" -5
git status --short
```

When the destination is genuinely available and authorized, compare `main` with its configured upstream before publishing. A divergent remote needs a normal reconciliation that preserves existing history. The portfolio baseline is not part of the Pages artifact.

### Evaluate CSS reflow at a breakpoint

1. Open the page at 820 pixels and inspect the original horizontal hero arrangement.
2. Reduce the viewport to 761 pixels and inspect the last width before the mobile stack.
3. Reduce it to 760 pixels and confirm the selected flex groups stack.
4. Compare the new gallery and image dimensions with the desktop baseline.
5. Inspect the widest `img` and right-hand hero group for minimum width issues.
6. Repeat with browser zoom and a long project title in a temporary developer-tools edit.
7. Reload the unmodified document and inspect the actual supported content.

CSS flex children can grow based on their contents; shrinking a container alone may not fix overflow. Start by finding the specific child with the overflow and check its `min-width`, fixed dimensions, margins and any unbroken text. Preserve the original width of desktop galleries where possible.

Use the following console check after the style runtime has loaded.

```javascript
const root = document.documentElement;
const viewport = root.clientWidth;
const overflow = root.scrollWidth - viewport;
console.table({ viewport, overflow });
```

The result should be interpreted with scrollbars, browser zoom and true device emulation in mind. An outer browser window argument does not guarantee that exact CSS viewport.

### Know what a local result can establish

| Verified locally | Requires a live or independent check |
| --- | --- |
| A canonical tag and sitemap agree | Crawler has discovered the deployed address |
| The JSON-LD parses | Search engine has indexed a profile result |
| A card has a matching link and screenshot | Demo remains available after upstream changes |
| A keyboard focus outline appears in Chromium | Accessibility across assistive technology combinations |
| A workflow YAML passes static lint | The authenticated hosted job can deploy |
| An updater preserves non-dynamic README text with sample input | Public GitHub API data and permissions when scheduled |
| The source archive hash matches the original inventory | Historical authorship of earlier, unavailable revisions |

For periodic follow-up, see the [technical maintenance runbook](docs/maintenance.md). For a compact explanation of the terms used here, see the [glossary](docs/glossary.md).

## Repository status

<!-- portfolio-status:start -->

- Portfolio repository · 0 stars · 0 forks.
- GitHub profile · 188 public repositories.
- Technical documentation · 11 Markdown files.
- Latest completed [workflow run](https://github.com/brajesh31-dev/Portfolio-Genesis/actions/runs/49641407916) · checks success · deployment success.

Featured public repositories

- [EduNexus](https://github.com/brajesh31-dev/EduNexus) · public, non-archived
- [Taskora](https://github.com/brajesh31-dev/Taskora) · public, non-archived
- [SkyCast](https://github.com/brajesh31-dev/SkyCast) · public, non-archived

<!-- portfolio-status:end -->

The scheduled README job requests observations at 09:00 and 21:00 IST. Changes are limited to the marked block and published only when data differs. Check GitHub Actions for actual job times and outcomes.

## Troubleshooting

| Symptom | First check |
| --- | --- |
| Bare page with little styling | Tailwind network request and integrity |
| Blank project screenshot | Upstream repository image URL and loading after scroll |
| Mobile layout spills sideways | Browser viewport and width of flex children |
| Pages returns 404 | Repository slug, publication rights, Pages source and environment |
| README badge unavailable | Whether the target repository and workflow are publicly reachable |
| Custom 404 home link fails locally | Local server base path |
| Sitemap cannot be fetched | Published path, status and sitemap registration |

See the [full troubleshooting guide](TROUBLESHOOTING.md).

## Frequently asked questions

**Can I run this without installing a frontend stack?**  
Yes. Open the HTML directly. The browser fetches Tailwind and remote images at runtime.

**Why is the site still HTML and CSS?**  
The project adapts a working composition with minimal changes to its technical architecture.

**Where do I find the project report and presentation material?**  
Use the [academic project report](docs/project-report.md) and [viva guide](docs/viva-questions.md).

**Are baseline files uploaded?**  
The local baseline is excluded through Git ignore rules and the Pages allowlist.

**Which uptime and search results are verified?**  
Project demo responses are point-in-time evidence. The Pages deployment, crawler indexing and ranking must each be independently verified.

See [FAQ](FAQ.md) for evidence and contact questions.

## Project limits and future scope

The browser Tailwind runtime is a third-party network dependency. The portfolio can still expose its text and links if it fails, though utility-based layout styling may be missing. The avatar is the public GitHub account image. A verified résumé and LinkedIn destination are absent. The three demos are maintained separately.

Publication permission for the existing portfolio template and bundled assets is recorded in [NOTICE](NOTICE.md); it does not authorize downstream relicensing or new uses. Priorities for future work include repeatable release verification, cross-browser testing and production performance measurements. See [roadmap](ROADMAP.md).

## Contribution and governance

Read [contributing](CONTRIBUTING.md), [code of conduct](CODE_OF_CONDUCT.md), and [agent instructions](AGENTS.md). Keep commits limited to one changed file for maintainer-directed work. Follow the [project handoff](PROJECT_HANDOFF.md) for ongoing maintenance and the [contribution report](CONTRIBUTION_REPORT.md) for authorship and history.

To raise a content correction, point to the relevant claim and an authoritative public source. For responsive issues, include viewport, browser and screenshots. See [support](SUPPORT.md).

## Maintainer and acknowledgment

Brajesh Kumar maintains BrajeshFolio. The supplied template credits Piyush Mherwal and its core composition is preserved. See [authors](AUTHORS.md), [maintainers](MAINTAINERS.md) and [acknowledgments](ACKNOWLEDGMENTS.md).

BrajeshFolio © 2026 · Maintained by Brajesh Kumar

Made with 💛 by brajesh31-dev

## License and third-party rights

Brajesh Kumar's original BrajeshFolio contributions are available under the [MIT License](LICENSE). See the [attribution notice](NOTICE.md) and [third-party register](THIRD_PARTY_LICENSES.md) for the inherited template, bundled artwork and externally hosted assets.
