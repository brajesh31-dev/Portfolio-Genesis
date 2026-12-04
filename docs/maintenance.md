# Maintenance and compatibility runbook

## Contents

- [Record the current state](#record-the-current-state)
- [Maintain identity claims](#maintain-identity-claims)
- [Verify project health](#verify-project-health)
- [Review asset dependencies](#review-asset-dependencies)
- [Measure performance](#measure-performance)
- [Check browser behavior](#check-browser-behavior)
- [Correct an incident](#correct-an-incident)
- [Record the outcome](#record-the-outcome)

## Record the current state

Keep provenance, source snapshots, public responses and workflow observations tied to the date and actual commit checked. File modification times are useful for finding material but do not establish historical authorship.

When using the original baseline, verify the paths and hashes from its manifest.

```powershell
Get-Content .baseline/SHA256SUMS.txt | ForEach-Object {
    $hash, $path = $_ -split '  ', 2
    $actual = (Get-FileHash -LiteralPath (Join-Path .baseline $path)).Hash
    if ($actual -ne $hash) { throw "Baseline checksum mismatch for $path" }
}
```

Record `git status --short` before changing source and `git rev-parse HEAD` when a commit exists. Do not mistake the branch HEAD for the deployed SHA. Obtain the deployment SHA from the successful workflow run.

## Maintain identity claims

| Claim type | Confirm with | Recheck when |
| --- | --- | --- |
| Name or handle | Current GitHub profile and maintainer-approved aliases | Handle, domain or profile changes |
| Professional role | Official public portfolio and primary public profile | Employment or description changes |
| Institutional affiliation | First-party public bio or an approved public résumé | Adding academic details |
| Contact | First-party public contact listing | A redirect, bounce, or owner correction appears |
| Contribution | Project history or first-party public account | Introducing a named role or attribution |

Keep historical handles as descriptive identity. Link current destinations using the canonical account name. Check email syntax and the mail handler without sending a message.

## Verify project health

```powershell
$projects = 'EduNexus', 'Taskora', 'SkyCast'
foreach ($project in $projects) {
    $url = "https://brajesh31-dev.github.io/$project/"
    $response = Invoke-WebRequest $url -MaximumRedirection 5
    [pscustomobject]@{ Project = $project; Status = $response.StatusCode }
}
```

A status code says a resource answered. Open the actual demo and ensure the content represents the named project. Check redirects and domain ownership. A parked domain or generic repository page can return a successful response while the intended content is absent.

### Screenshot update procedure

1. Open the screenshot URL and confirm the upstream source.
2. Open the current live project and check that the image still represents it.
3. Compare wide and narrow previews of the portfolio card.
4. Confirm the candidate image can be used and add a credit record.
5. If an old URL fails, replace only the reference after verifying the new content and its actual response.

### Example support notes

| Observation | Interpretation | Action |
| --- | --- | --- |
| Repository loads while demo returns 404 | Source exists, deployment unavailable | Remove or revise the live link after rechecking |
| Demo loads but screenshot is stale | Project availability and site illustration differ | Update image and alternative text |
| API refuses unauthenticated lookup | Provider access or rate limit | Inspect public repository and rerun automation later |
| Archive flag is set | Repository status changed | Compare README status with visible card wording |

## Review asset dependencies

The site depends on unpkg for utility styling and independent asset hosts for photographs and screenshots. Developer Tools > Network reveals each request and its status. Use the initiator column to tie a request to a specific HTML element.

### Tailwind integrity refresh

1. Check which Tailwind package release you intend to use.
2. Inspect the exact version and distribution filename.
3. Fetch those bytes over HTTPS.
4. Compare them against the release's package distribution and compute SHA-384.
5. Update the script URL and SRI digest together.
6. Validate that the page is styled in an uncached browser.

```powershell
$scriptUrl = 'https://unpkg.com/@tailwindcss/browser@4.1.17/dist/index.global.js'
$client = [Net.Http.HttpClient]::new()
try {
    $scriptBytes = $client.GetByteArrayAsync($scriptUrl).GetAwaiter().GetResult()
    $digest = [Security.Cryptography.SHA384]::HashData($scriptBytes)
    'sha384-' + [Convert]::ToBase64String($digest)
} finally {
    $client.Dispose()
}
```

Computing a digest from an HTTP response does not establish trust in a package release. Review the official package and upstream source before changing the pinned version. The checksum protects the bytes accepted by the browser after the review.

## Measure performance

Record device, browser, viewport, throttling profile and whether cache was disabled. Inspect local and remote dependencies independently.

| Measurement | How to inspect | Concern |
| --- | --- | --- |
| HTML document | Network waterfall and response content | Redirects, server response time or wrong deployed commit |
| Tailwind runtime | Initiator and blocked request reason | SRI mismatch, CORS, parsing cost or external availability |
| Hero image | Network and LCP diagnostics | External image latency and source resolution |
| Gallery images | Scroll into range while recording | Number of requests triggered by lazy loading |
| Project screenshots | Navigate to Projects and inspect downloaded dimensions | Large upstream files and cropping |
| Style layout | Inspect resize and scrollbar width | Fixed gutters or image widths that cause overflow |

For a slow hero, first identify whether the image itself loaded late or whether style and layout work delayed its display. A faster network result should be reproduced with comparable cache and throttling before reporting an improvement.

## Check browser behavior

Chromium preview exercises the existing layout with media breakpoints and sticky headings. Add Firefox and Safari checks when changing layout or syntax support. The browser runtime and newer CSS selectors need particular attention on older browsers.

### Check narrow layout numerically

Run this in the browser console after styles load.

```javascript
const root = document.documentElement;
console.table({
    viewport: root.clientWidth,
    document: root.scrollWidth,
    navigationLayout: getComputedStyle(document.querySelector("nav")).display,
    heroImageWidth: document.querySelector(".picture img").naturalWidth,
});
```

A scroll width greater than the client width often indicates overflow. Use the element inspector to find the widened child. Compare one width above and below 760 pixels before narrowing a CSS rule to mobile only.

### Check scroll behavior

1. Land directly on `#projects`.
2. Follow Home and use the browser's Back button.
3. Scroll slowly through both gallery sections.
4. Confirm each sticky panel releases when its own section ends.
5. Turn on keyboard navigation and inspect the focus outline while navigating links.
6. Increase zoom and verify that all key links remain reachable.

## Correct an incident

```mermaid
flowchart TD
    Report[Observed failure] --> Locate{Which layer fails?}
    Locate -->|Local markup| Source[Check source and baseline]
    Locate -->|Remote image or demo| Remote[Verify upstream response and content]
    Locate -->|Published site only| Hosting[Check Pages artifact and deployed SHA]
    Source --> Repair[Apply targeted repair]
    Remote --> Repair
    Hosting --> Repair
    Repair --> Test[Repeat the failing check]
    Test --> Review[Record evidence and publication status]
```

For breaking commits already deployed, use normal Git review and revert. Check current work and remote branch status first. Keep rollback evidence and attribution. A static deployment may need the previous asset paths even when the latest local source previews successfully.

## Record the outcome

Include the exact commit or working-tree distinction, runtime version, content source, browser dimensions and pass/fail details. Note external resources that were blocked during the test. Update [the handoff](../PROJECT_HANDOFF.md) when a genuine maintenance dependency changes.
