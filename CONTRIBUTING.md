# Contributing

## Contents

- [Scope](#scope)
- [Prepare and review](#prepare-and-review)
- [Submit evidence](#submit-evidence)

## Scope

Preserve the HTML/CSS architecture, existing folders and recognizable layout. Content changes require first-party evidence. Check with the maintainer before broad design, framework or service changes.

## Prepare and review

1. Read [AGENTS](AGENTS.md), [architecture](docs/architecture.md) and [NOTICE](NOTICE.md).
2. Reproduce the behavior and capture matching screenshots for layout changes.
3. Make the smallest coherent edit. Keep public metadata aligned with visible content.
4. Run the structural checks and assemble the Pages artifact.
5. Review each change for new dependencies, added third-party calls and provenance.

```powershell
./scripts/Test-Portfolio.ps1
./scripts/Build-Pages.ps1
git diff --check
```

## Submit evidence

Use conventional commit messages and one changed file per commit for this maintainer workflow. Document expected run output, affected device sizes and any blocked verification. Include the original source and rights record for new images. Use the repository PR template when contributing through a pull request.
