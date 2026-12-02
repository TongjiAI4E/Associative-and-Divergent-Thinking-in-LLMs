$ErrorActionPreference = 'Stop'
$papers = Get-Content (Join-Path $PSScriptRoot '../assets/papers.json') -Raw -Encoding utf8 | ConvertFrom-Json
$papers | Group-Object year | Sort-Object { [int]$_.Name } | ForEach-Object {
    [pscustomobject]@{ year = [int]$_.Name; cited_works = $_.Count }
}
