$ErrorActionPreference = 'Stop'
$functionRoot = Join-Path (Split-Path -Parent $PSScriptRoot) 'data/kbt/functions'

# Execute the actual drop-routing commands against one simulated player.
# Generation and lobby transfers are recorded at their entry boundaries.
function Test-Range($value, [string]$range) {
    if ($null -eq $value) { return $false }
    if ($range -notmatch '\.\.') { return $value -eq [int]$range }
    $bounds = $range -split '\.\.'
    return (($bounds[0] -eq '' -or $value -ge [int]$bounds[0]) -and ($bounds[1] -eq '' -or $value -le [int]$bounds[1]))
}
function Test-Selector([string]$selector) {
    foreach ($match in [regex]::Matches($selector, 'tag=(!?)([\w.]+)')) {
        $hasTag = $script:tags.Contains($match.Groups[2].Value)
        if ($hasTag -eq ($match.Groups[1].Value -eq '!')) { return $false }
    }
    if ($selector -match 'gamemode=(\w+)' -and $Matches[1] -ne $script:mode) { return $false }
    if ($selector.Contains('predicate=kbt:in_nether') -and !$script:nether) { return $false }
    foreach ($match in [regex]::Matches($selector, '(kbt\.[\w.]+)=(-?\d+(?:\.\.-?\d*)?)')) {
        if (!(Test-Range $script:scores[('@s/' + $match.Groups[1].Value)] $match.Groups[2].Value)) { return $false }
    }
    return $true
}
function Invoke-CommandLine([string]$line) {
    if ($line.StartsWith('execute ')) {
        $parts = $line.Substring(8) -split ' run ', 2
        $tokens = $parts[0] -split ' '
        for ($i = 0; $i -lt $tokens.Count;) {
            if ($tokens[$i] -eq 'at') { $i += 2; continue }
            if ($tokens[$i] -eq 'as') {
                if (!(Test-Selector $tokens[$i + 1])) { return }
                $i += 2; continue
            }
            $invert = $tokens[$i] -eq 'unless'
            if ($tokens[$i] -notin @('if', 'unless')) { throw "Unsupported condition: $line" }
            switch ($tokens[$i + 1]) {
                'score' {
                    if ($tokens[$i + 4] -ne 'matches') { throw "Unsupported score comparison: $line" }
                    $ok = Test-Range $script:scores[($tokens[$i + 2] + '/' + $tokens[$i + 3])] $tokens[$i + 5]
                    $i += 6
                }
                'entity' { $ok = Test-Selector $tokens[$i + 2]; $i += 3 }
                'predicate' {
                    if ($tokens[$i + 2] -ne 'kbt:is_sneaking') { throw "Unsupported predicate: $line" }
                    $ok = $script:sneaking; $i += 3
                }
                default { throw "Unsupported condition: $line" }
            }
            if ($ok -eq $invert) { return }
        }
        Invoke-CommandLine $parts[1]
    } elseif ($line -match '^scoreboard players set (\S+) (\S+) (-?\d+)$') {
        $script:scores[($Matches[1] + '/' + $Matches[2])] = [int]$Matches[3]
    } elseif ($line -match '^function kbt:(.+)$') {
        $target = $Matches[1]
        if ($target -in @('practice/reset', 'practice/restart', 'routes/practice/return_lobby', 'routes/practice/phase/restart')) {
            $script:actions.Add($target)
            if ($target -eq 'routes/practice/return_lobby') { $null = $script:tags.Remove('kbt.rp_context') }
            Invoke-Function 'practice/clear_drops'
        } else { Invoke-Function $target }
    } elseif ($line.Trim() -ne '' -and !$line.StartsWith('#')) { throw "Unsupported command: $line" }
}
function Invoke-Function([string]$name) {
    foreach ($line in [System.IO.File]::ReadAllLines((Join-Path $functionRoot ($name + '.mcfunction')))) { Invoke-CommandLine $line }
}
function Reset-PlayerState([string]$gameMode, [int]$timer, [int]$run, [int]$reverse, [bool]$shift) {
    $script:mode = $gameMode; $script:nether = $true; $script:sneaking = $shift
    $script:tags = [System.Collections.Generic.HashSet[string]]::new()
    $script:actions = [System.Collections.Generic.List[string]]::new()
    $script:scores = @{'@s/kbt.gp_timer'=$timer; '@s/kbt.run'=$run; '@s/kbt.hp'=20; '#reverse_pickaxe/kbt.settings'=$reverse; '#rp_active/kbt.settings'=1}
    foreach ($material in @('wood','stone','iron','gold','diamond','nether')) { $script:scores[('@s/kbt.drop_' + $material)] = 0 }
    $script:scores['@s/kbt.drop_iron'] = 1
}
function Assert-Action([string]$expected) {
    if ($script:actions.Count -ne 1 -or $script:actions[0] -ne $expected) { throw "Expected $expected, got $($script:actions -join ', ')" }
    if ($script:scores['@s/kbt.drop_iron'] -ne 0) { throw 'Drop statistic was not consumed' }
}
$cases = 0
foreach ($gameMode in @('survival','creative','adventure','spectator')) {
    foreach ($timer in @(0,1,2)) { foreach ($run in @(1,2)) { foreach ($reverse in @(0,1)) { foreach ($shift in @($false,$true)) {
        Reset-PlayerState $gameMode $timer $run $reverse $shift
        Invoke-Function 'practice/drop'
        $expected = 'practice/reset'
        if ($shift -ne ($reverse -eq 1)) { $expected = 'practice/restart' }
        Assert-Action $expected; $cases++
    } } } }
}
$routeDropLine = Get-Content (Join-Path $functionRoot 'routes/practice/tick.mcfunction') | Where-Object { $_ -match 'run function kbt:routes/practice/controls/drop_tick$' }
foreach ($gameMode in @('survival','creative','adventure','spectator')) {
    foreach ($reverse in @(0,1)) { foreach ($shift in @($false,$true)) {
        Reset-PlayerState $gameMode 0 2 $reverse $shift
        $null = $script:tags.Add('kbt.rp_runner'); $null = $script:tags.Add('kbt.rp_context')
        Invoke-CommandLine $routeDropLine
        if ($script:scores['@s/kbt.drop_iron'] -gt 0) { Invoke-Function 'practice/drop' }
        $expected = 'routes/practice/return_lobby'
        if ($shift -ne ($reverse -eq 1)) { $expected = 'routes/practice/phase/restart' }
        Assert-Action $expected; $cases++
    } }
}
foreach ($invalid in @('lobby','dead','overworld')) {
    Reset-PlayerState 'creative' 0 2 0 $true
    if ($invalid -eq 'lobby') { $script:scores['@s/kbt.run'] = 0 }
    if ($invalid -eq 'dead') { $script:scores['@s/kbt.hp'] = 0 }
    if ($invalid -eq 'overworld') { $script:nether = $false }
    Invoke-Function 'practice/drop'; Assert-Action 'practice/reset'; $cases++
}
# A route-context lobby transfer removes its tag; it must not fall through into General Practice.
Reset-PlayerState 'creative' 0 0 0 $false
$null = $script:tags.Add('kbt.rp_context')
Invoke-Function 'practice/drop'; Assert-Action 'routes/practice/return_lobby'; $cases++
Write-Output "PASS: $cases drop-routing cases across gamemodes, aborted/running timers, armed/running practice, reverse/Shift controls and lobby/death/dimension guards. Generation itself requires an in-game check."
