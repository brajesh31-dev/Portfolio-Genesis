param([switch]$Online)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$siteUrl = 'https://brajesh31-dev.github.io/Portfolio-Genesis/'
$html = Get-Content (Join-Path $root index.html) -Raw
$css = Get-Content (Join-Path $root style.css) -Raw

function Require($condition, [string]$message) {
    if (-not $condition) { throw $message }
}

Require ($html -match '<title>Brajesh Kumar — Developer Portfolio</title>') 'Unexpected page title'
Require ([regex]::Matches($html, '<h1\b').Count -eq 1) 'Expected one primary heading'
Require ($html -match '<meta name="viewport"') 'Missing viewport'
Require ($css -match ':focus-visible') 'Missing focus treatment'
Require ($css -match '@media') 'Missing responsive styles'
Require ($html -notmatch 'Lorem ipsum|Britania|Orange Splash|Palm Jumerah|GeekyHood|thisispiyushdev|BasicPortifolio') 'Stale site content'
Require ($html -notmatch '<form\b|<iframe\b|http://') 'Unexpected form, frame, or insecure dependency'
Require ([regex]::Matches($html, 'mailto:[^"]+').Value -join '' -ceq 'mailto:brajesh31.dev@gmail.com') 'Unexpected email destination'

$canonical = [regex]::Match($html, '<link rel="canonical" href="([^"]+)"').Groups[1].Value
Require ($canonical -ceq $siteUrl) 'Canonical differs from deployment URL'
[xml]$sitemap = Get-Content (Join-Path $root sitemap.xml) -Raw
Require ($sitemap.urlset.url.loc -ceq $canonical) 'Sitemap differs from canonical'
Require ((Get-Content (Join-Path $root robots.txt) -Raw).Contains("Sitemap: ${siteUrl}sitemap.xml")) 'Incorrect sitemap discovery URL'

$json = [regex]::Match($html, '(?s)<script type="application/ld\+json">(.+?)</script>').Groups[1].Value
$data = $json | ConvertFrom-Json
$entities = $data.'@graph'
$person = $entities | Where-Object '@type' -eq Person
$page = $entities | Where-Object '@type' -eq ProfilePage
$website = $entities | Where-Object '@type' -eq WebSite
Require ($person.name -ceq 'Brajesh Kumar' -and $person.alternateName.Count -eq 2) 'Identity metadata mismatch'
Require ($page.mainEntity.'@id' -ceq $person.'@id') 'ProfilePage must reference the Person'
Require ($page.isPartOf.'@id' -ceq $website.'@id') 'ProfilePage must reference the WebSite'
Require (@($page.url, $website.url | Where-Object { $_ -cne $canonical }).Count -eq 0) 'Structured canonical mismatch'
Require ($html.Contains('<meta property="og:image" content="' + $siteUrl + 'assetes/social-preview.png"')) 'Missing social image'

$ids = [regex]::Matches($html, '\bid="([^"]+)"') | ForEach-Object { $_.Groups[1].Value }
Require (@($ids | Group-Object | Where-Object Count -gt 1).Count -eq 0) 'Duplicate IDs'
foreach ($image in [regex]::Matches($html, '<img\s[^>]+>')) {
    Require ($image.Value -match '\balt="[^"]*"') 'Image without alt attribute'
}
$external = [Collections.Generic.HashSet[string]]::new()
foreach ($match in [regex]::Matches($html, '\b(?:href|src)="([^"]+)"')) {
    $target = [Net.WebUtility]::HtmlDecode($match.Groups[1].Value)
    if ($target.StartsWith('#')) {
        Require ($ids -ccontains $target.Substring(1)) "Unknown anchor $target"
    } elseif ($target.StartsWith('https://')) {
        if (-not $target.StartsWith($siteUrl)) { [void]$external.Add($target) }
    } elseif (-not $target.StartsWith('mailto:')) {
        Require (Test-Path -LiteralPath (Join-Path $root $target) -PathType Leaf) "Missing local asset $target"
    }
}

$docs = @(Get-ChildItem $root -Filter *.md -File) +
    @(Get-ChildItem (Join-Path $root docs) -Filter *.md -File -Recurse) +
    @(Get-ChildItem (Join-Path $root .github) -Filter *.md -File -Recurse)
foreach ($doc in $docs) {
    $content = Get-Content -LiteralPath $doc.FullName -Raw
    $body = $content -replace '(?s)\A---\r?\n.*?\r?\n---\r?\n\s*', ''
    Require ($body -match '\A# ') "Missing title in $($doc.Name)"
    Require ([regex]::Matches($content, '(?m)^```').Count % 2 -eq 0) "Unbalanced fences in $($doc.Name)"
    foreach ($match in [regex]::Matches($content, '\]\(([^)\s]+)\)')) {
        $target = $match.Groups[1].Value
        if ($target -match '^https://|^mailto:') { continue }
        $path, $fragment = $target -split '#', 2
        $destination = if ($path) { Join-Path $doc.DirectoryName ([uri]::UnescapeDataString($path)) } else { $doc.FullName }
        Require (Test-Path -LiteralPath $destination) "Broken documentation link $target in $($doc.Name)"
        if ($fragment -and $destination.EndsWith('.md')) {
            $headings = Get-Content -LiteralPath $destination | Where-Object { $_ -match '^#+\s' } | ForEach-Object {
                ($_ -replace '^#+\s+', '').ToLowerInvariant() -replace '[^\p{L}\p{N} _-]', '' -replace ' ', '-'
            }
            Require ($headings -contains $fragment) "Unknown heading $target in $($doc.Name)"
        }
    }
}

if ($Online) {
    foreach ($target in ($external | Sort-Object)) {
        try {
            $response = Invoke-WebRequest -Uri $target -Method Head -TimeoutSec 20 -MaximumRedirection 5
            Require ($response.StatusCode -ge 200 -and $response.StatusCode -lt 300) "Unexpected status $($response.StatusCode)"
        } catch {
            throw "External URL failed: $target ($($_.Exception.Message))"
        }
    }
}

Write-Host "Portfolio checks passed. Audited $($docs.Count) Markdown files and found $($external.Count) external page resources."
