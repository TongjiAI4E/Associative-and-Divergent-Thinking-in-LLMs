param(
    [ValidateRange(1, 100)] [int]$PerQuery = 10,
    [string]$Family
)
$ErrorActionPreference = 'Stop'
$queries = Import-Csv (Join-Path $PSScriptRoot '../assets/keywords.csv')
if ($Family) {
    $queries = @($queries | Where-Object family -eq $Family)
    if (!$queries.Count) { throw "Unknown task family: $Family" }
}
$papers = [ordered]@{}
foreach ($item in $queries) {
    $query = [uri]::EscapeDataString($item.query)
    $uri = "https://api.crossref.org/works?query.bibliographic=$query&rows=$PerQuery"
    $response = Invoke-RestMethod -Uri $uri -TimeoutSec 45
    foreach ($work in $response.message.items) {
        if (!$work.DOI) { continue }
        if (!$papers.Contains($work.DOI)) {
            $papers[$work.DOI] = [ordered]@{
                doi = $work.DOI
                title = ($work.title -join ' ')
                url = $work.URL
                families = @()
            }
        }
        $record = $papers[$work.DOI]
        if ($item.family -notin $record.families) { $record.families += $item.family }
    }
    Start-Sleep -Milliseconds 1000
}
ConvertTo-Json -InputObject @($papers.Values | ForEach-Object { $_ }) -Depth 5
