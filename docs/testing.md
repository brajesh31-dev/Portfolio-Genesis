# Testing and browser compatibility

## Contents

- [Check layers](#check-layers)
- [Structural checks](#structural-checks)
- [Browser matrix](#browser-matrix)
- [Accessibility checks](#accessibility-checks)
- [Privacy and security checks](#privacy-and-security-checks)
- [Deployment checks](#deployment-checks)
- [Evidence and limits](#evidence-and-limits)

## Check layers

| Layer | Method | Evidence |
| --- | --- | --- |
| Source structure | PowerShell validator | Pass or named assertion failure |
| Artifact | Allowlist build and inspection | Expected files present under `_site` |
| Browser | Chromium and cross-browser spot checks | Viewport screenshots and observed interactions |
| External links | HTTP responses plus manual destination checks | Status code and actual project or account identity |
| Deployment | Pages workflow and live requests | Exact URL, workflow conclusion, live revision and title |
| Search metadata | Canonical and JSON-LD validation | Consistent URLs and valid JSON |

## Structural checks

```powershell
./scripts/Test-Portfolio.ps1
./scripts/Test-Portfolio.ps1 -Online
./scripts/Build-Pages.ps1
```

The offline validator checks identity, heading count, viewport, internal fragments, local asset paths, contact destination, sitemap, JSON-LD entity references, social image, Markdown titles, fences and relative links. It is an assertion script rather than a full HTML, CSS, Markdown or accessibility conformance checker. The online flag adds HTTP HEAD checks for external resources. Some origins block automated clients, so investigate failures with an ordinary browser and separate hard failures from access controls.

## Browser matrix

| Viewport | Inspection |
| --- | --- |
| 1440 × 1000 | Desktop headline, fixed gutters and original gallery composition |
| 820 × 1000 | Adaptive gallery width, compact titles and stacked content gaps |
| 390 × 844 | Navigation wrapping, headline fit, project caption and footer |
| 320 × 800 | Minimum-width layout and mail link visibility |
| 200% zoom | Reflow, reading order and keyboard focus |
| Firefox and Safari | Independently check flex wrapping, sticky behavior and image rendering |

For automated screenshot tools, override the browser viewport with device emulation. A browser window argument alone may be clamped to a desktop minimum width. Record `window.innerWidth` and `document.documentElement.scrollWidth` before judging overflow.

## Accessibility checks

1. Navigate all anchors and footer links with Tab and Shift+Tab.
2. Use Enter on each local anchor and test Back.
3. Open the screen-reader heading list and confirm the one primary heading and meaningful section order.
4. Enable operating system reduced motion and confirm no unwanted animation.
5. Inspect focus ring and text contrast in the primary browser.
6. Inspect project screenshot alternatives and the decorative gallery images.

See [ACCESSIBILITY](../ACCESSIBILITY.md) for limitations and feedback channels.

## Privacy and security checks

Inspect source and Network for unexpected forms, tracking, script domains, cross-origin requests and stored browser state. Confirm the Tailwind version and SHA-384 digest match the CDN response. Confirm all external destinations use HTTPS and email links resolve to the public account. Scan changed files and artifacts for credential material and keep local backups out of Git.

## Deployment checks

1. Check the published Pages job and compare the served `revision.txt` to the workflow commit, not the newest README-only update.
2. Load the root with a trailing slash.
3. Load stylesheet, favicon, preview PNG, sitemap and check content types.
4. Open a deliberately nonexistent nested page. Follow its return link.
5. Navigate to the projects and check each project's repository, demo and screenshot.
6. Inspect the HTML title, canonical and JSON-LD on the deployed response.
7. Record independent webmaster verification and indexing status if observed.

## Evidence and limits

A successful local run does not exercise protected Actions jobs or Pages environment settings. Screenshot review can detect layout changes but does not establish conformance with WCAG. The runtime depends on third-party delivery, so test the site's fallback behavior with an unavailable CDN when making dependency changes.
