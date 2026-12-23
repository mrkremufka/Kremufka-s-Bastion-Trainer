$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$functionRoot = Join-Path $projectRoot 'data/kbt/functions'
$files = @(Get-ChildItem (Join-Path $functionRoot 'routes/creator/showcase') -Filter '*.mcfunction')
$files += Get-ChildItem (Join-Path $functionRoot 'route_browser/catalog/showcase') -Filter '*.mcfunction'
$rowFiles = @(Get-ChildItem (Join-Path $functionRoot 'route_browser/catalog/chat') -Filter 'slot_*.mcfunction')
$files += $rowFiles
$files += Get-Item (Join-Path $functionRoot 'routes/creator/menu/settings.mcfunction')
foreach ($file in $files) {
    foreach ($line in Get-Content -LiteralPath $file.FullName) {
        if ($line.StartsWith('#')) { continue }
        foreach ($reference in [regex]::Matches($line, '(?:^|run )function kbt:([a-z0-9_/-]+)')) {
            if (-not (Test-Path (Join-Path $functionRoot ($reference.Groups[1].Value + '.mcfunction')))) { throw "Missing reference: $line" }
        }
        if ($line -match '(?:^|run )tellraw \S+ (.+)$') { $null = $Matches[1] | ConvertFrom-Json }
    }
}
if ($rowFiles.Count -ne 10) { throw 'Expected ten route browser slots' }
foreach ($rowFile in $rowFiles) {
    $rows = @(Get-Content -LiteralPath $rowFile.FullName | Where-Object { $_.Contains(' [Info]') })
    if ($rows.Count -ne 4) { throw 'Missing selection/favorite variant' }
    foreach ($row in $rows) {
        $components = ($row -replace '^.*?run tellraw @s ', '') | ConvertFrom-Json
        if ($components[-2].text -ne ' [Info]' -or $components[-1].storage -ne 'kbt:route_showcase' -or -not $components[-1].interpret) { throw 'A serialized Showcase component must follow Info in every variant' }
    }
}
Write-Output 'PASS: showcase functions, menu JSON and Showcase beside Info in all 40 browser row variants.'
