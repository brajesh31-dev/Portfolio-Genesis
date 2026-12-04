$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$output = Join-Path $root _site
$files = @('index.html', 'style.css', '404.html', 'robots.txt', 'sitemap.xml', 'humans.txt')
$assets = @('html-5.png', 'java-script.png', 'VS-code.png', 'css-3_5968242.png', 'science.png', 'great.png', 'arrows.png', 'favicon.svg', 'social-preview.png')
if (Test-Path -LiteralPath $output) {
    throw 'Use a fresh checkout or move the previous _site directory before packaging.'
}
New-Item -ItemType Directory -Path (Join-Path $output assetes) | Out-Null
foreach ($file in $files) {
    Copy-Item -LiteralPath (Join-Path $root $file) -Destination $output
}
foreach ($asset in $assets) {
    Copy-Item -LiteralPath (Join-Path $root assetes $asset) -Destination (Join-Path $output assetes)
}
