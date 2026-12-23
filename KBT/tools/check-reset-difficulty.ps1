$ErrorActionPreference = 'Stop'
$functionRoot = Join-Path (Split-Path -Parent $PSScriptRoot) 'data/kbt/functions'
# Entry and completion boundaries cover both ordinary generation and async snapshot restores.
$easyFirst = @(
    'arena/reset_state', 'arena/generate_selected', 'practice/reset_player',
    'practice/loading/finish_ready', 'routes/practice/death', 'routes/practice/return_lobby',
    'routes/practice/regenerate/begin', 'routes/practice/regenerate/complete_ready',
    'routes/practice/launch_ready', 'savestate/restore', 'savestate/resume_finish'
)
foreach ($function in $easyFirst) {
    $commands = @(Get-Content -LiteralPath (Join-Path $functionRoot ($function + '.mcfunction')) | Where-Object { $_.Trim() -ne '' -and -not $_.StartsWith('#') })
    if ($commands[0] -ne 'difficulty easy') { throw "Missing Easy before reset/resume actions: $function" }
}
$jobBegin = Get-Content -LiteralPath (Join-Path $functionRoot 'routes/practice/job/begin.mcfunction') -Raw
if (-not $jobBegin.StartsWith('execute if score #rp_request kbt.settings matches 2 run difficulty easy')) { throw 'Restoring a route must set Easy before copying' }
$jobComplete = Get-Content -LiteralPath (Join-Path $functionRoot 'routes/practice/job/complete.mcfunction') -Raw
$easyIndex = $jobComplete.IndexOf('execute if score #rp_completed_job kbt.settings matches 2 run difficulty easy')
if ($easyIndex -lt 0 -or $easyIndex -gt $jobComplete.IndexOf('function kbt:routes/practice/job/restore_mode')) { throw 'Restore must finish on Easy before returning the player' }
$saveStart = Get-Content -LiteralPath (Join-Path $functionRoot 'savestate/library/enter.mcfunction') -Raw
if ($saveStart.IndexOf('difficulty easy') -lt 0 -or $saveStart.IndexOf('difficulty easy') -gt $saveStart.IndexOf('function kbt:savestate/restore')) { throw 'Save Start must normalize difficulty before restoring entities' }
$otherDifficulties = @(Get-ChildItem -LiteralPath $functionRoot -Recurse -Filter '*.mcfunction' | Select-String -Pattern '(?:^|run )difficulty (?:peaceful|normal|hard)(?:\s|$)')
if ($otherDifficulties.Count -gt 0) { throw ('A function still overrides Easy: ' + ($otherDifficulties -join ', ')) }
Write-Output 'PASS: reset/generation, death/lobby, route and phase restore, async resume and savestate boundaries set Easy; no non-Easy overrides remain.'
