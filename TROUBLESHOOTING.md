# Troubleshoot BrajeshFolio

## Contents

- [Identify the failing layer](#identify-the-failing-layer)
- [Style and asset failures](#style-and-asset-failures)
- [Navigation and layout](#navigation-and-layout)
- [Automation and deployment](#automation-and-deployment)
- [Evidence for a report](#evidence-for-a-report)

## Identify the failing layer

Reproduce the symptom from the repository root, the generated `_site` directory and the deployed page as available. Record the exact address, including scheme, case, path and fragment. Use a private window with browser extensions disabled when comparing results.

## Style and asset failures

| Symptom | Diagnostic | Resolution |
| --- | --- | --- |
| Most layout styling disappears | Inspect Tailwind script status, CORS and SRI | Restore the reviewed version and matching hash |
| Logo or illustration missing only on Pages | Compare exact case and build allowlist | Correct reference and repack |
| Project screenshot missing below the fold | Scroll image into view and inspect its request | Review the upstream file path and branch |
| Stale screenshot on repeat visit | Reload with browser cache disabled | Compare the expected URL and last successful upstream fetch |
| Unstyled error page | Check the custom 404 document | Its presentation is intentionally minimal and independent of the runtime |

## Navigation and layout

If a navigation link scrolls to the wrong place, inspect the fragment and matching unique ID. Check the page at 100% zoom before testing higher zoom. Horizontal scrolling can come from fixed image widths or flex children that refuse to shrink. Inspect the widest element and change its specific layout rule to preserve content visibility.

Sticky panels depend on their containing sections. Inspect parent height and overflow before editing the sticky element. Screen-reader users should be able to find each content section through the heading list.

## Automation and deployment

- **Packaging refuses to run.** Move any existing `_site` aside. The script fails rather than mixing stale and current output.
- **Pages deploy fails.** Confirm repository name, Actions as the Pages source, `github-pages` environment permissions, and successful artifact transfer.
- **README updater fails.** Inspect the GitHub API status and expected start and end comments. Check whether branch rules allow automation writes.
- **Canonical does not match.** Check the Pages deployment output, then synchronize the HTML head, 404 return link, sitemap, workflow health test and docs.
- **Search verification fails.** Confirm the token or verification file actually reached the artifact and the property uses the same URL prefix.

## Evidence for a report

Include browser and version, viewport and zoom, page or fragment, expected result, reproduction steps, status code and screenshot. Remove private account details and messages. For a workflow failure, include the public run link and relevant job name.

See [support](SUPPORT.md), [testing](docs/testing.md), and [SEO](docs/seo.md).
