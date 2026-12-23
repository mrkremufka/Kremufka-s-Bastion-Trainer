$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$functionRoot = Join-Path $projectRoot 'data/kbt/functions'
$goldRoot = Join-Path $functionRoot 'misc/gold'
$checkedFiles = @(Get-ChildItem -LiteralPath $goldRoot -Recurse -Filter '*.mcfunction')
$checkedFiles += @(Get-ChildItem -LiteralPath (Join-Path $functionRoot 'routes/practice') -Recurse -Filter '*.mcfunction')
$checkedFiles += Get-Item -LiteralPath (Join-Path $functionRoot 'misc/init.mcfunction')
$checkedFiles += Get-Item -LiteralPath (Join-Path $functionRoot 'routes/identity/build.mcfunction')
$checkedFiles += Get-Item -LiteralPath (Join-Path $functionRoot 'routes/timer/hud.mcfunction')
foreach ($file in $checkedFiles) {
    foreach ($line in Get-Content -LiteralPath $file.FullName) {
        if ($line.StartsWith('#')) { continue }
        foreach ($reference in [regex]::Matches($line, '(?:^|run )function kbt:([a-z0-9_/-]+)')) {
            $target = Join-Path $functionRoot ($reference.Groups[1].Value + '.mcfunction')
            if (-not (Test-Path -LiteralPath $target)) { throw "Missing function in $($file.Name): $target" }
        }
        if ($line -match '(?:^|run )tellraw \S+ (.+)$') {
            $null = $Matches[1] | ConvertFrom-Json
        }
    }
}
$menu = Get-Content -LiteralPath (Join-Path $goldRoot 'menu.mcfunction') -Raw
foreach ($choice in 1..5) {
    if (-not $menu.Contains("/trigger kbt.gb_pick set $choice")) { throw "Missing menu choice $choice" }
}
$shuffle = Get-Content -LiteralPath (Join-Path $goldRoot 'shuffle.mcfunction') -Raw
if ([regex]::Matches($shuffle, 'sort=random,limit=1').Count -ne 4) { throw 'Shuffle must draw four times' }
foreach ($runtimeId in 2000001..2000004) {
    if ([regex]::Matches($shuffle, "kbt.settings $runtimeId(?:\r?\n|$)").Count -ne 1) { throw "Shuffle must contain ID $runtimeId once" }
}
$take = Get-Content -LiteralPath (Join-Path $goldRoot 'shuffle_take.mcfunction') -Raw
if ($take.IndexOf('tag @s remove kbt.gb_shuffle') -gt $take.IndexOf('kill @s')) { throw 'Remove from draw pool before death processing' }
$position = Get-Content -LiteralPath (Join-Path $functionRoot 'routes/practice/job/position.mcfunction') -Raw
$commit = Get-Content -LiteralPath (Join-Path $functionRoot 'routes/practice/job/bind_commit.mcfunction') -Raw
if (-not $position.Contains('snapshot_pos[2] set value 200512.0d') -or -not $position.Contains('from storage kbt:gold_backups snapshot_write_z') -or -not $commit.Contains('layout.snapshot_z set from storage kbt:route_practice snapshot_pos[2]')) { throw 'Snapshot write plane and committed metadata differ' }
foreach ($runtimeId in 2000005..2000010) {
    if (-not $shuffle.Contains("kbt.settings $runtimeId")) { throw "Missing Housing shuffle entry $runtimeId" }
}
$expectedActions = @{ 0 = @(1,2,3,4,5); 1 = @(1,2,5); 2 = @(1,2,3,5); 3 = @(1,5) }
foreach ($menuLine in ($menu -split "`n")) {
    if ($menuLine -match 'matches ([0-3]) run tellraw @s (\[.+)$') {
        $bastion = [int]$Matches[1]
        $components = $Matches[2] | ConvertFrom-Json
        $actions = @($components | ForEach-Object { if ($_.clickEvent.value -match 'set (\d+)$') { [int]$Matches[1] } })
        if (($actions -join ',') -ne ($expectedActions[$bastion] -join ',')) { throw "Incorrect menu actions for bastion $bastion" }
    }
}
$pickText = Get-Content -LiteralPath (Join-Path $goldRoot 'pick_valid.mcfunction') -Raw
$expectedIds = @{ 0 = @(2000001,2000002,2000003,2000004); 1 = @(2000008,2000009); 2 = @(2000005,2000006,2000007); 3 = @(2000010) }
foreach ($bastion in 0..3) {
    $pattern = "kbt.gb_bastion matches $bastion if score @s kbt.gb_pick matches [1-4] run data modify storage kbt:gold_backups session.remaining append value (\d+)"
    $actualIds = @([regex]::Matches($pickText, $pattern) | ForEach-Object { [int]$_.Groups[1].Value })
    if (($actualIds -join ',') -ne ($expectedIds[$bastion] -join ',')) { throw "Incorrect backup mapping for bastion $bastion" }
}
foreach ($sourceId in 22,24,25,26) {
    foreach ($bank in 0,1) {
        $snapshotX = 200000 + $sourceId * 320 + $bank * 160
        if ($snapshotX + 127 -ge 30000000) { throw 'Snapshot outside world border' }
    }
}
Write-Output "PASS: $($checkedFiles.Count) files checked; function references, chat JSON, five menu actions, four unique random draws and snapshot metadata."
$practiceMenu = @($menu -split "`n" | Where-Object { $_ -match '^execute if score #gb_mode kbt.settings matches 1 run tellraw.*trigger kbt.gb_pick set 5' })
if ($practiceMenu.Count -ne 0) { throw 'Practice must start directly without a chat button' }
$selectText = Get-Content -LiteralPath (Join-Path $goldRoot 'select.mcfunction') -Raw
if (-not $selectText.Contains('if score #gb_mode kbt.settings matches 1 run function kbt:misc/gold/start_practice')) { throw 'Missing direct Practice start' }
foreach ($menuLine in ($menu -split "`n" | Where-Object { $_ -match 'run tellraw @s \[.*trigger kbt.gb_pick' })) {
    if (-not $menuLine.Contains('#gb_mode kbt.settings matches 0')) { throw 'Individual/sequence selections must be Learning only' }
}
foreach ($runtimeId in 2000011..2000014) {
    if (-not $pickText.Contains("append value $runtimeId")) { throw "Missing combined Practice identity $runtimeId" }
}
$gate = Get-Content -LiteralPath (Join-Path $goldRoot 'all/check.mcfunction') -Raw
if (-not $gate.Contains('#rp_remaining kbt.settings matches 0') -or -not $gate.Contains('kbt.gb_picked >= #gb_gold_total')) { throw 'Practice completion must require mining and pickup' }
Write-Output 'PASS: Practice combines all backups in one arena; Learning keeps individual/All choices; completion requires both mined targets and picked-up gold.'
