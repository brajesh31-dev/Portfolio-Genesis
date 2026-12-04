# Viva questions and answers

## Contents

- [Foundations](#foundations)
- [Implementation](#implementation)
- [Advanced maintenance](#advanced-maintenance)

## Foundations

### What problem does BrajeshFolio solve?

It provides a public, single-page introduction to Brajesh Kumar, with links to engineering projects and verified professional contact channels.

### Which technologies run the public page?

HTML represents content, local CSS adds targeted rules, and Tailwind's browser runtime applies the existing utility classes. The site has no application server.

### Why retain the template?

The project is a controlled adaptation. Reuse preserves the inherited visual structure and reduces the scope of personalized changes and visual regression review.

### What counts as an original contribution?

Verified content, metadata, corrected links and responsiveness, validation and deployment automation are BrajeshFolio changes. The initial composition and existing art belong to the supplied template and its upstream creators.

### Why use actual screenshots?

They show the independent projects' interfaces and provide concrete context for the descriptions. The card text and links remain useful if a screenshot fails.

## Implementation

### What is the difference between a fragment and a route?

A fragment such as `#projects` points to an element in the currently loaded document. A pathname is handled by the server and can return a custom 404.

### How do sticky headings work?

CSS positions them relative to normal flow until they reach the top threshold, pins them while the parent remains available, then releases them at the parent's boundary.

### How is responsive behavior implemented?

Media queries adjust spacing, widths and flex direction. Smaller gallery dimensions and wrapping keep content within the viewport while preserving the section order.

### How is project status sourced?

The page describes publicly reachable demos. Scheduled documentation updates query repository and workflow metadata. The public page does not poll a GitHub API.

### Does the mail link submit information?

Activating it opens the visitor's mail handler with a recipient. The visitor chooses whether to compose and send a message.

### Why is JSON-LD embedded?

Search engines can parse the entity graph directly from HTML without requesting a second data file. Using IDs connects the Person, ProfilePage and WebSite.

## Advanced maintenance

### What makes the README update idempotent?

The workflow compares deterministic output with the marked block already committed. When the data and block are identical, it exits without writing or committing.

### How do artifact boundaries protect private files?

The build script copies named public files into an output directory. Git history, local archives and other workspace files never enter the artifact unless explicitly added to the allowlist.

### What is the consequence of changing the repository slug?

The standard Pages project path changes. Update canonical and social metadata, the sitemap and robots reference, the 404 link, the deployment health assertion and documentation together.

### How is a third-party script update reviewed?

Pin the exact CDN version, verify the bytes against a trusted package source, recompute the integrity digest, inspect the dependency change and test layout and network behavior.

### Does a valid sitemap prove indexing?

A sitemap is a discovery hint. Ownership verification, retrieval, crawl, indexing and ranking require independent evidence.

### What limits confidence in inherited asset rights?

The supplied workspace included no license or sourcing records for the HTML design and several PNGs. Attribution can identify an author but does not establish permission to redistribute.

### How would you recover from a failed Pages deployment?

Inspect the failing job and artifact. Fix the smallest demonstrated cause or revert the offending source commit, then use a successful main workflow run to publish and verify the outcome.

See the [academic report](project-report.md) and [architecture](architecture.md).
