# Search and social metadata

## Contents

- [Metadata contract](#metadata-contract)
- [Search discovery](#search-discovery)
- [Google Search Console](#google-search-console)
- [Bing Webmaster Tools](#bing-webmaster-tools)
- [Verification and troubleshooting](#verification-and-troubleshooting)

## Metadata contract

| Signal | Expected value or behavior |
| --- | --- |
| Browser title | Brajesh Kumar — Developer Portfolio |
| Description | Plain-language summary covering full-stack work, AI and selected projects |
| Canonical URL | `https://brajesh31-dev.github.io/Portfolio-Genesis/` |
| Author | Brajesh Kumar |
| Social preview | Absolute PNG URL under `assetes/` with descriptive alt metadata |
| Person | Brajesh Kumar with current and previous aliases and first-party links |
| ProfilePage | Binds the landing page to the Person as its main entity |
| WebSite | Names BrajeshFolio and connects it to the ProfilePage |
| Sitemap | One canonical landing URL |
| Error response | Custom 404 page with `noindex` and link to the portfolio |

The portfolio uses fragments for sections and has no separate hierarchy of indexable pages. Keep section fragments out of the sitemap. The Person entity uses an ID with `#person` to maintain a stable graph reference. The opening page still needs fully visible, indexable HTML content regardless of the metadata.

## Search discovery

```mermaid
flowchart TD
    Page[Static page] --> Canonical[Canonical URL]
    Page --> Schema[Person, ProfilePage and WebSite]
    Page --> Social[Open Graph and X Card]
    Sitemap[Project sitemap] --> Canonical
    Console[Verified webmaster property] --> Sitemap
    Crawler[Search crawler] --> Canonical
```

The sitemap will live below `/Portfolio-Genesis/`. Under the robots exclusion protocol, crawlers look for robots rules at the origin root. The project-level `robots.txt` records the intended sitemap URL but does not control `brajesh31-dev.github.io` globally. Use verified webmaster submission so discovery does not depend on access to the root host configuration.

## Google Search Console

1. Wait until the Pages site and sitemap return HTTP 200 over HTTPS.
2. Open Google Search Console and select **Add property**.
3. Choose **URL prefix** and enter the full HTTPS portfolio directory URL with its trailing slash.
4. Choose a verification method supported by the project site. For the HTML meta-tag method, insert the issued tag into the main document head. For the HTML-file method, add the exact issued file to the repository and list it in the Pages build script.
5. Deploy, open the verification resource at the exact public URL and verify it is visible in raw source, then select **Verify** in Search Console.
6. Open **Sitemaps** and submit `sitemap.xml` for the selected prefix property.
7. Inspect the canonical homepage URL. Compare the declared canonical and the crawler's selected canonical when data becomes available.
8. Run a live URL test and request indexing if eligible. Record the check date and results independently of any indexing or ranking claim.
9. Keep the issued verification content published while the property is in use.

Official references are the [Google ownership guide](https://support.google.com/webmasters/answer/9008080) and [Google sitemap submission guide](https://developers.google.com/search/docs/crawling-indexing/sitemaps/build-sitemap).

## Bing Webmaster Tools

1. Sign in and import an already verified Search Console property or add the full portfolio URL manually.
2. For manual setup use Bing's issued XML file or meta tag. A DNS CNAME requires appropriate control of the host DNS.
3. For a verification file, add the filename to the build allowlist and deploy the exact issued contents. For a tag, add it to the page head.
4. Confirm the verification file or tag from the public URL before selecting **Verify**.
5. Open **Sitemaps** and submit the complete HTTPS sitemap URL.
6. Inspect the homepage in the URL Inspection tool and compare discoverability and canonical status.
7. Recheck the published verification resource when changing deployment paths.

Follow the [Bing add and verify site guide](https://www.bing.com/webmasters/help/add-and-verify-site-12184f8b).

## Verification and troubleshooting

```powershell
./scripts/Test-Portfolio.ps1
curl.exe -fsSI https://brajesh31-dev.github.io/Portfolio-Genesis/sitemap.xml
curl.exe -fsSL https://brajesh31-dev.github.io/Portfolio-Genesis/
```

| Symptom | Check |
| --- | --- |
| Sitemap fetch fails | Compare the actual project path, file presence and status code |
| Social preview absent | Confirm fetchable absolute PNG URL, content type and crawler cache behavior |
| Canonical differs | Check redirects, trailing slash and every place the homepage URL is declared |
| Verification tag unavailable | Compare the deployment commit and raw HTML with the issued value |
| Request accepted with no index data | Distinguish ownership, crawl, indexing and ranking states |

No verification token is bundled. No indexing or ranking results have been established. See [deployment](deployment.md) for artifact and health checks.
