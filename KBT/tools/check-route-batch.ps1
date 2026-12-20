$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$functionRoot = Join-Path $projectRoot 'data/kbt/functions'
$batchRoot = Join-Path $functionRoot 'share/batch'
$manifest = @(Import-Csv -LiteralPath (Join-Path $projectRoot 'backups/route-batch/manifest.tsv') -Delimiter "`t" | Where-Object { $_.status -eq 'queued' })
$dispatch = Get-Content -LiteralPath (Join-Path $batchRoot 'dispatch.mcfunction')
if ($manifest.Count -ne 23 -or $dispatch.Count -ne $manifest.Count) { throw 'Batch size mismatch' }
foreach ($file in Get-ChildItem -LiteralPath $batchRoot -Filter '*.mcfunction') {
    foreach ($line in Get-Content -LiteralPath $file.FullName) {
        foreach ($reference in [regex]::Matches($line, '(?:^|run )function kbt:([a-z0-9_/-]+)')) {
            if (-not (Test-Path -LiteralPath (Join-Path $functionRoot ($reference.Groups[1].Value + '.mcfunction')))) { throw "Missing function: $line" }
        }
        if ($line -match '(?:^|run )tellraw \S+ (.+)$') { $null = $Matches[1] | ConvertFrom-Json }
    }
}
foreach ($index in 0..($manifest.Count-1)) {
    if ($dispatch[$index] -ne "execute if score #batch_cursor kbt.settings matches $index run function kbt:share/batch/route_$index") { throw 'Dispatch order mismatch' }
    $structurePath = Join-Path $projectRoot "data/kbt/structures/batch_routes/route_$index.nbt"
    if (-not (Test-Path -LiteralPath $structurePath)) { throw "Missing structure $index" }
    $loader = Get-Content -LiteralPath (Join-Path $batchRoot "route_$index.mcfunction") -Raw
    if (-not $loader.Contains("kbt:batch_routes/route_$index")) { throw 'Wrong structure reference' }
    if ($manifest[$index].full_snapshot -eq 'true') {
        if (-not $loader.Contains('function kbt:share/import/blocks/begin') -or $loader.Contains('redstone_block') -or $loader.Contains('data merge block')) { throw 'Full snapshots must enter the arena loader directly without changing structure block size or loading into booth' }
    } elseif (-not $loader.Contains('redstone_block')) { throw 'Missing compact load pulse' }
}
$stepText = Get-Content -LiteralPath (Join-Path $batchRoot 'step.mcfunction') -Raw
$boothFailure = @($stepText -split "`n" | Where-Object { $_ -match 'matches 1 .*function kbt:share/batch/failed' })
if ($boothFailure.Count -ne 1 -or -not $boothFailure[0].Contains('if data storage kbt:route_batch state{phase:1}')) { throw 'Booth failure must recheck the live phase after dispatch; full snapshot loading changes phase and booth state in the same tick.' }
Write-Output 'PASS: 23 structures, dispatch, references, chat JSON, loading paths and same-tick full-snapshot transition.'
