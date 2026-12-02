$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
foreach ($file in Get-ChildItem -LiteralPath $root -Recurse -Filter '*.md') {
    $content = [IO.File]::ReadAllText($file.FullName)
    foreach ($match in [regex]::Matches($content, '\]\(([^)]+)\)')) {
        $target = $match.Groups[1].Value.Split('#')[0]
        if (!$target -or $target -match '^[a-z]+:') { continue }
        if (!(Test-Path -LiteralPath (Join-Path $file.DirectoryName $target))) {
            throw "Missing target $target in $($file.Name)"
        }
    }
}
Write-Output 'All local Markdown file references resolve.'