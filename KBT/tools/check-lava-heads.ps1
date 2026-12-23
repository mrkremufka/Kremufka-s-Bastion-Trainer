param([switch]$Generate)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$functionRoot = Join-Path $projectRoot 'data/kbt/functions'
$heads = @{}
function Read-HeadPositions([string]$FunctionName, [int]$X, [int]$Y, [int]$Z) {
    foreach ($line in Get-Content -LiteralPath (Join-Path $functionRoot ($FunctionName + '.mcfunction'))) {
        if ($line -match 'execute positioned \^(-?\d*) \^(-?\d*) \^(-?\d*) .*run function kbt:(\S+)') {
            Read-HeadPositions $Matches[4] ($X + [int]$Matches[1]) ($Y + [int]$Matches[2]) ($Z + [int]$Matches[3])
        } elseif ($line -match '(?:^|run )function kbt:(\S+)') {
            Read-HeadPositions $Matches[1] $X $Y $Z
        }
        if ($line -match 'setblock \^(-?\d*) \^(-?\d*) \^(-?\d*) (?:minecraft:)?piston_head') {
            $heads["$($X+[int]$Matches[1]),$($Y+[int]$Matches[2]),$($Z+[int]$Matches[3])"] = $true
        }
        if ($line -match 'fill \^(-?\d*) \^(-?\d*) \^(-?\d*) \^(-?\d*) \^(-?\d*) \^(-?\d*) (?:minecraft:)?piston_head') {
            $coords = @(1..6 | ForEach-Object { [int]$Matches[$_] })
            foreach ($dx in ($coords[0]..$coords[3])) { foreach ($dy in ($coords[1]..$coords[4])) { foreach ($dz in ($coords[2]..$coords[5])) {
                $heads["$($X+$dx),$($Y+$dy),$($Z+$dz)"] = $true
            } } }
        }
    }
}
Read-HeadPositions 'arena/lava_fix/full/place_piston_heads' 0 0 0
if ($heads.Count -lt 20) { throw 'Head placement audit found too few cells' }
$cells = @{}
$offsets = @(@(0,0,0),@(1,0,0),@(-1,0,0),@(0,1,0),@(0,-1,0),@(0,0,1),@(0,0,-1))
foreach ($key in $heads.Keys) {
    $pos = @($key.Split(',') | ForEach-Object { [int]$_ })
    foreach ($offset in $offsets) { $cells["$($pos[0]+$offset[0]),$($pos[1]+$offset[1]),$($pos[2]+$offset[2])"] = $true }
}
$commands = @('# Generated from Lava Fix head placement functions, including adjacent movement cells.')
foreach ($key in ($cells.Keys | Sort-Object)) {
    $pos = $key.Split(',')
    $commands += "execute positioned ^$($pos[0]) ^$($pos[1]) ^$($pos[2]) run function kbt:arena/lava_fix/repair_cell"
}
$outputPath = Join-Path $functionRoot 'arena/lava_fix/repair_aligned.mcfunction'
if ($Generate) { [System.IO.File]::WriteAllLines($outputPath, [string[]]$commands, (New-Object System.Text.UTF8Encoding($false))) }
$actual = @(Get-Content -LiteralPath $outputPath)
if (($actual -join "`n") -ne ($commands -join "`n")) { throw 'Head placement coverage changed; regenerate repair_aligned' }
$schedule = Get-Content (Join-Path $functionRoot 'arena/lava_fix/schedule.mcfunction') -Raw
if (-not $schedule.Contains('finish 34t') -or -not $schedule.Contains('kbt.settings 37')) { throw 'Cleanup and wait timing mismatch' }
$finish = Get-Content (Join-Path $functionRoot 'arena/lava_fix/finish.mcfunction') -Raw
if ($finish.Contains('kbt.settings 3') -or -not $finish.Contains('settle 2t')) { throw 'Lava Fix must not become ready before deferred refresh' }
$cancel = Get-Content (Join-Path $functionRoot 'arena/lava_fix/cancel.mcfunction') -Raw
if (-not $cancel.Contains('schedule clear kbt:arena/lava_fix/settle')) { throw 'A stale callback could alter the next arena' }
$origins = @('991.5 130 991.5','992.5 130 991.5','992.5 130 992.5','1000.5 130 1000.5')
$repair = Get-Content (Join-Path $functionRoot 'arena/lava_fix/repair_heads.mcfunction') -Raw
foreach ($origin in $origins) { if (-not $repair.Contains("positioned $origin rotated 0 0")) { throw "Missing shift origin $origin" } }
Write-Output "PASS: $($heads.Count) head placements, $($cells.Count) repair cells, four shifts, deferred cleanup timing and cancellation."
