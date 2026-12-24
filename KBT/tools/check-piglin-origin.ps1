$ErrorActionPreference = 'Stop'
$functionRoot = Join-Path (Split-Path -Parent $PSScriptRoot) 'data/kbt/functions'
$capture = Get-Content -LiteralPath (Join-Path $functionRoot 'debug/capture.mcfunction') -Raw
if ($capture -match '(?m)^scoreboard players set @s kbt.origin 0\s*$') { throw 'Capture would erase generator origins' }
if (-not $capture.Contains('execute unless score @s kbt.origin matches 1..22 run scoreboard players set @s kbt.origin 0')) { throw 'Missing initialization for entities without a valid origin' }
$fallbackLines = @($capture -split "`n" | Where-Object { $_ -match 'if data storage kbt:debug .*run scoreboard players set @s kbt.origin' })
foreach ($line in $fallbackLines) {
    if (-not $line.StartsWith('execute if score @s kbt.origin matches 0 ')) { throw 'Legacy names must not override generator scores' }
}
$fallbackIds = @([regex]::Matches(($fallbackLines -join "`n"), 'kbt.origin (\d+)') | ForEach-Object { [int]$_.Groups[1].Value } | Sort-Object -Unique)
if (($fallbackIds -join ',') -ne ((1..22) -join ',')) { throw 'Missing legacy classification' }
$routeCapture = Get-Content -LiteralPath (Join-Path $functionRoot 'routes/practice/mobs/capture_one.mcfunction') -Raw
$routeRestore = Get-Content -LiteralPath (Join-Path $functionRoot 'routes/practice/mobs/apply.mcfunction') -Raw
if (-not $routeCapture.Contains('storage kbt:route_mobs current.origin int 1 run scoreboard players get @s kbt.origin')) { throw 'Route mob capture loses origin' }
if (-not $routeRestore.Contains('score @s kbt.origin run data get storage kbt:route_mobs current.origin')) { throw 'Route restore ignores captured origin' }
$stateCapture = Get-Content -LiteralPath (Join-Path $functionRoot 'savestate/capture_entity.mcfunction') -Raw
$stateRestore = Get-Content -LiteralPath (Join-Path $functionRoot 'savestate/bind_entity.mcfunction') -Raw
if (-not $stateCapture.Contains('entity.scores.kbt_origin int 1 run scoreboard players get @s kbt.origin')) { throw 'Savestate capture loses origin' }
if (-not $stateRestore.Contains('score @s kbt.origin run data get storage kbt:savestate entity.scores.kbt_origin')) { throw 'Savestate restore ignores captured origin' }
$show = Get-Content -LiteralPath (Join-Path $functionRoot 'debug/show.mcfunction') -Raw
$shownIds = @([regex]::Matches($show, 'kbt.origin matches (\d+)') | ForEach-Object { [int]$_.Groups[1].Value } | Sort-Object -Unique)
if (($shownIds -join ',') -ne ($fallbackIds -join ',')) { throw 'Capture and display mappings differ' }
Write-Output 'PASS: 22 preserved origin IDs, legacy-name fallback, route mob serialization and savestate serialization.'
