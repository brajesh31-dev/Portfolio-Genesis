# Security policy

## Contents

- [Scope](#scope)
- [Dependency integrity](#dependency-integrity)
- [Contact and data boundaries](#contact-and-data-boundaries)
- [Private reporting](#private-reporting)
- [Triage and verification](#triage-and-verification)

## Scope

Review the portfolio HTML and CSS, Pages workflow, README automation, external content links and browser integrations. The site has no account features, backend, API keys or application database.

## Dependency integrity

The Tailwind browser runtime executes third-party JavaScript. Its URL is versioned and the HTML declares an SHA-384 integrity digest and anonymous CORS. A missing or changed resource can leave content styled only by local CSS. Pin GitHub Action commits and inspect changes before allowing permissions or integrations to expand. The repository has no package manifest for a package-manager audit.

## Contact and data boundaries

The contact link delegates to the visitor's client. The portfolio does not accept input fields or send messages. Workflows use the GitHub-issued token only in CI and should keep token values out of logs, generated metadata and commits. Public project sources are referenced as links and image requests. Treat a dependency or vendor outage independently from site logic.

## Private reporting

Report suspected vulnerabilities by email to the published [maintainer address](mailto:brajesh31.dev@gmail.com). Include the affected public URL, commit if known, impact and concise reproduction. Remove tokens, private messages and unrelated files. Share private evidence through a channel agreed with the maintainer.

## Triage and verification

1. Identify the affected layer and verify the public resource or workflow.
2. Limit changes to the affected dependency, file or permission.
3. Re-run local checks and verify the published response after any authorized deployment.
4. If a secret was exposed, revoke it with the issuer and post a disclosure only with authorized scope.

See [privacy](PRIVACY.md) and [testing](docs/testing.md).
