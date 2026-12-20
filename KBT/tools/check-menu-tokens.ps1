$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$tagPath = Join-Path $projectRoot 'data/kbt/tags/items/menu_tokens.json'
$menuTokens = (Get-Content -LiteralPath $tagPath -Raw | ConvertFrom-Json).values
$usedTypes = @{}
foreach ($file in Get-ChildItem -LiteralPath (Join-Path $projectRoot 'data/kbt/functions') -Recurse -Filter '*.mcfunction') {
    foreach ($line in Get-Content -LiteralPath $file.FullName) {
        if ($line.StartsWith('#')) { continue }
        foreach ($match in [regex]::Matches($line, '(minecraft:[a-z0-9_]+)\{[^\r\n]*?kbt_menu:1b')) {
            $itemType = $match.Groups[1].Value
            $usedTypes[$itemType] = $file.FullName
        }
    }
}
if ($usedTypes.Count -eq 0) { throw 'No menu item definitions found; audit did not run.' }
$missing = @($usedTypes.Keys | Where-Object { $_ -notin $menuTokens })
if ($missing.Count -gt 0) {
    foreach ($itemType in $missing) { Write-Output "$itemType missing from menu_tokens; used in $($usedTypes[$itemType])" }
    throw 'Menu items would escape token cleanup.'
}
Write-Output "PASS: all $($usedTypes.Count) menu item types are covered by token cleanup."
