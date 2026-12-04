# Install and preview BrajeshFolio

## Contents

- [Prerequisites](#prerequisites)
- [Preview from the workspace](#preview-from-the-workspace)
- [Package the Pages artifact](#package-the-pages-artifact)
- [Verify the result](#verify-the-result)
- [Typical mistakes](#typical-mistakes)

## Prerequisites

Use the existing workspace and a modern browser. The page uses HTML, CSS and the pinned Tailwind browser runtime. A package install is unnecessary. PowerShell 7 is used for repository checks and artifact packaging. Python 3 is optional for the example static server.

| Requirement | Why |
| --- | --- |
| Internet access | Fetch the Tailwind runtime, avatar, gallery photos and project screenshots |
| PowerShell 7 | Run the project checks and package files |
| Python 3 or an existing static-server extension | Preview over HTTP to reproduce hosting behavior more closely |
| Git | Review changes and retain file-level history |

## Preview from the workspace

1. Set the terminal working directory to the one containing `index.html`.
2. Open the file in the browser for the fastest inspection.
3. For an HTTP preview, run the following from the root.
4. Open the localhost URL and navigate to About, Projects and Contact.
5. Stop the server with Ctrl+C after inspection.

```text
python -m http.server 8000 --bind 127.0.0.1
```

Open `http://127.0.0.1:8000/` in the browser. The 404 home link is absolute to the production project path, so testing that link locally requires serving the artifact under `/Portfolio-Genesis/`. See the [Python HTTP server reference](https://docs.python.org/3/library/http.server.html).

## Package the Pages artifact

```powershell
./scripts/Test-Portfolio.ps1
./scripts/Build-Pages.ps1
Get-ChildItem -Recurse _site
```

The packager expects no existing `_site`. Move an old artifact to a local backup location before rebuilding. A successful artifact includes the main document, local CSS, custom 404 page, crawler files and the allowlisted `assetes/` files. Preview the generated artifact separately to catch missing allowlist entries.

## Verify the result

Open browser developer tools and check the Console for integrity or script failures. In Network inspect the Tailwind response, avatar, and deferred screenshots after scrolling into the project section. Verify the footer mail link exposes the public professional address. If the mail client opens, cancel the draft during testing.

## Typical mistakes

- Opening the Markdown README as if it were the site. Use `index.html`.
- Running a package install for an application with no runtime package manifest.
- Correcting the spelling of `assetes/` without updating references and the artifact.
- Assuming a preview from the repository root contains exactly the files published by Pages.

See [troubleshooting](TROUBLESHOOTING.md) and [deployment](docs/deployment.md).
