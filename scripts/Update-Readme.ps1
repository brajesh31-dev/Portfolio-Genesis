param([string]$Repository = $env:GITHUB_REPOSITORY)
$ErrorActionPreference = 'Stop'
if ($Repository -cne 'brajesh31-dev/Portfolio-Genesis') { throw 'Unexpected repository' }

$path = Join-Path (Split-Path $PSScriptRoot) README.md
$original = Get-Content -LiteralPath $path -Raw
$pattern = '(?s)<!-- portfolio-status:start -->.*?<!-- portfolio-status:end -->'
if ([regex]::Matches($original, $pattern).Count -ne 1) { throw 'Expected one README status block' }

$publicApi = 'https://api.github.com'
$headers = @{ 'User-Agent' = 'BrajeshFolio'; Accept = 'application/vnd.github+json' }
$repo = Invoke-RestMethod "$publicApi/repos/$Repository" -Headers $headers -TimeoutSec 20
if ($repo.private) { throw 'README updater only publishes data from public repositories' }
$profile = Invoke-RestMethod "$publicApi/users/brajesh31-dev" -Headers $headers -TimeoutSec 20
$projects = foreach ($name in 'EduNexus', 'Taskora', 'SkyCast') {
    $project = Invoke-RestMethod "$publicApi/repos/brajesh31-dev/$name" -Headers $headers -TimeoutSec 20
    if ($project.private) { throw "Expected a public project: $name" }
    $status = if ($project.archived) { 'archived' } else { 'public, non-archived' }
    "- [$name]($($project.html_url)) · $status"
}

$statusHeaders = $headers.Clone()
if ($env:BRAJESHFOLIO_GITHUB_TOKEN) { $statusHeaders.Authorization = "Bearer $env:BRAJESHFOLIO_GITHUB_TOKEN" }
$runs = Invoke-RestMethod "$publicApi/repos/$Repository/actions/workflows/deploy-pages.yml/runs?branch=main&status=completed&per_page=1" -Headers $statusHeaders -TimeoutSec 20
$run = $runs.workflow_runs | Select-Object -First 1
if ($run) {
    $jobs = (Invoke-RestMethod $run.jobs_url -Headers $statusHeaders -TimeoutSec 20).jobs
    $checks = ($jobs | Where-Object name -eq validate).conclusion
    $deployment = ($jobs | Where-Object name -eq deploy).conclusion
    if (-not $checks) { $checks = 'unavailable' }
    if (-not $deployment) { $deployment = 'unavailable' }
    $runStatus = "Latest completed [workflow run]($($run.html_url)) · checks $checks · deployment $deployment."
} else {
    $runStatus = 'GitHub reports no completed main workflow run.'
}

$docs = (Get-ChildItem (Join-Path (Split-Path $PSScriptRoot) docs) -Filter *.md -File -Recurse).Count
$lines = @(
    '<!-- portfolio-status:start -->'
    ''
    "- Portfolio repository · $($repo.stargazers_count) stars · $($repo.forks_count) forks."
    "- GitHub profile · $($profile.public_repos) public repositories."
    "- Technical documentation · $docs Markdown files."
    "- $runStatus"
    ''
    'Featured public repositories'
    ''
) + $projects + @('', '<!-- portfolio-status:end -->')
$new = [regex]::Replace($original, $pattern, [Text.RegularExpressions.MatchEvaluator]{ param($match) $lines -join "`n" })
if ($original -cne $new) { Set-Content -LiteralPath $path -Value $new -NoNewline -Encoding utf8 }
