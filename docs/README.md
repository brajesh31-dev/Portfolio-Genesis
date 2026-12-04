# BrajeshFolio documentation

## Contents

- [Browse by task](#browse-by-task)
- [Read by audience](#read-by-audience)
- [Documentation acceptance](#documentation-acceptance)

## Browse by task

| Task | Guide |
| --- | --- |
| Understand the page, source tree and browser lifecycle | [Architecture and source guide](architecture.md) |
| Maintain personal details, public profiles and projects | [Personalization and project evidence](personalization.md) |
| Review typography, spacing, galleries and sticky behavior | [Design and responsive behavior](design-system.md) |
| Build, publish and troubleshoot Pages or Actions | [Deployment and automation](deployment.md) |
| Maintain structured data and webmaster verification | [SEO](seo.md) |
| Run local checks and inspect the browser and live site | [Testing and compatibility](testing.md) |
| Maintain the site and diagnose external dependencies | [Maintenance runbook](maintenance.md) |
| Present or defend the work in an academic setting | [Project report](project-report.md) and [viva guide](viva-questions.md) |
| Look up a technical term | [Glossary](glossary.md) |

## Read by audience

Visitors can find the usage walkthrough in the [README](../README.md#using-the-portfolio). Engineers should start with [installation](../INSTALLATION.md), then trace the behavior in [architecture](architecture.md). Reviewers can use [testing](testing.md) alongside [accessibility](../ACCESSIBILITY.md) to evaluate observed behavior.

Maintainers can find responsibilities and continuity procedures in the [handoff](../PROJECT_HANDOFF.md). [Notice](../NOTICE.md) and the [third-party register](../THIRD_PARTY_LICENSES.md) govern provenance when adding or publishing material.

## Documentation acceptance

1. Verify code references against the current checkout.
2. Test commands from the repository root and identify their prerequisites.
3. Resolve every relative link, including heading links.
4. Check diagrams against the workflow and source files they describe.
5. Label goals, prerequisites and checks independently of observed results.

Run `./scripts/Test-Portfolio.ps1` after edits. Preview Mermaid diagrams in a renderer such as GitHub and check that labels remain legible at ordinary zoom.
