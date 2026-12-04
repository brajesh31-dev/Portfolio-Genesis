# Architecture and source guide

## Contents

- [System boundary](#system-boundary)
- [Source and output](#source-and-output)
- [Browser lifecycle](#browser-lifecycle)
- [Page hierarchy](#page-hierarchy)
- [Navigation behavior](#navigation-behavior)
- [Failure isolation](#failure-isolation)
- [Maintenance example](#maintenance-example)

## System boundary

BrajeshFolio serves a static document. The browser parses HTML, applies the local stylesheet, then executes the pinned Tailwind browser runtime to generate utility styles from the classes in the document. The project has no application JavaScript, backend server, account system, database, router or runtime GitHub API integration. GitHub Actions runs in a different context and can query public metadata for repository documentation.

![Deployment architecture from source files through a Pages artifact to the visitor browser](images/architecture.svg)

```mermaid
flowchart LR
    Browser -->|GET index.html and style.css| Pages[GitHub Pages target]
    Browser -->|GET pinned utility runtime| CDN[unpkg]
    Browser -->|GET portrait and screenshots| GitHub[GitHub asset hosts]
    Browser -->|GET decorative photos| Unsplash
    Browser -->|Visitor activates email link| Mail[Local mail handler]
    Actions[GitHub Actions] -->|Static allowlist artifact| Pages
    Actions -->|Public metadata and build status| API[GitHub API]
```

## Source and output

| Path | Job | Failure symptom |
| --- | --- | --- |
| [index.html](../index.html) | Main content, semantic structure, section anchors, Tailwind script and metadata | Missing or outdated page content |
| [style.css](../style.css) | Box sizing, responsive overrides, focus treatment and screenshot fitting | Clipped content or weak focus indicators |
| [assetes](../assetes) | Original local illustrations and new identity assets | Blank image slots or missing favicon |
| [404.html](../404.html) | Error document with a base-path-aware home link | Broken recovery from nested URLs |
| [robots.txt](../robots.txt) and [sitemap.xml](../sitemap.xml) | Published sitemap discovery information | Canonical URL unavailable to sitemap readers |
| [scripts/Build-Pages.ps1](../scripts/Build-Pages.ps1) | Copies the site allowlist into `_site` | Missing artifact or unsupported file omitted |
| [scripts/Test-Portfolio.ps1](../scripts/Test-Portfolio.ps1) | Structural and local link checks | Failing validation before packaging |
| [scripts/Update-Readme.ps1](../scripts/Update-Readme.ps1) | Refreshes the marked status block | Stale README status on API or write failure |

The spelling of `assetes/` is part of the original interface between HTML and the filesystem. GitHub Pages treats deployed paths and filenames as case sensitive. Use `VS-code.png` and the exact directory spelling when editing markup or the artifact allowlist.

## Browser lifecycle

1. A visitor opens the document using HTTPS or a local static server.
2. HTML discovers the local stylesheet and the immutable Tailwind package version.
3. The browser checks the script bytes against the SHA-384 integrity digest.
4. The Tailwind browser script scans markup and emits styles for its utility classes.
5. Local stylesheet overrides apply at their media breakpoints.
6. The browser fetches hero imagery and deferred gallery and project images.
7. The visitor uses local fragments or follows links to independent destinations.

```mermaid
sequenceDiagram
    participant U as Visitor
    participant B as Browser
    participant S as Static server
    participant C as CDN and image hosts
    U->>B: Open portfolio
    B->>S: Fetch document and stylesheet
    S-->>B: HTML and CSS
    B->>C: Fetch pinned runtime and portrait
    C-->>B: JavaScript and image bytes
    B->>B: Check integrity and apply layout
    U->>B: Follow Projects anchor
    B->>B: Scroll to existing section
    B->>C: Resolve deferred screenshot requests
```

## Page hierarchy

```mermaid
flowchart TD
    Main[Main document] --> Nav[Navigation]
    Main --> Hero[Introduction and portrait]
    Main --> About[Biography and skills]
    Main --> Gallery[Two sticky-heading galleries]
    Main --> Projects[Three project cards]
    Main --> Footer[Contact and attribution]
```

The name is the only primary heading. Section headings describe the biography, gallery topics, project collection and contact. Project names are third-level headings. Status and stack labels are text so a screen-reader heading list presents the content outline.

## Navigation behavior

| Link | Fragment | Destination |
| --- | --- | --- |
| Home | `#home` | Main document start |
| About | `#about` | Biography |
| Projects | `#projects` | Selected project cards |
| Contact | `#contact` | Footer and public contact channels |

Fragment actions work with native browser history. A direct visit to the page with `#projects` uses the same HTML file and scrolls to the matching ID. A nonexistent pathname instead invokes the custom 404 document on Pages.

## Failure isolation

The document and local CSS can load when third-party resources are blocked. The browsing experience then becomes less styled because most spacing and sizing still depend on the Tailwind runtime. Remote image failures affect presentation and invoke visual or text fallback. A failed code or demo link cannot modify the portfolio. The README updater can fail independently of the deployed page because it writes documentation through a separate workflow.

## Maintenance example

When adding a local image, retain its precise filename, set meaningful alternative text when the image communicates content, and add it to the build script allowlist. Run the build and check the copied artifact even if the asset already loads when previewing from the repository root.

See [design system](design-system.md) for class and breakpoint behavior, [testing](testing.md) for regression checks, and [deployment](deployment.md) for the publishing boundary.
