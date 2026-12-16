[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string] $GameRoot,
    [string] $BaseScripts,
    [switch] $BaseGameOnly
)

$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$gamePath = (Resolve-Path -LiteralPath $GameRoot).Path
$compiler = Join-Path $gamePath 'tools/redmod/bin/scc.exe'
if (-not $BaseScripts) {
    $BaseScripts = Join-Path $gamePath 'r6/cache/final.redscripts'
    $backup = "$BaseScripts.bk"
    if ((Test-Path -LiteralPath $backup) -and
        (Get-FileHash -LiteralPath $BaseScripts).Hash -ne (Get-FileHash -LiteralPath $backup).Hash) {
        throw 'The installed script blob differs from its backup. Pass the matching vanilla blob with -BaseScripts.'
    }
}
$baseBlob = (Resolve-Path -LiteralPath $BaseScripts).Path

$source = Join-Path $projectRoot 'source'
$tweakNames = @('pafs.json')
$expansionPath = Join-Path $gamePath 'archive/pc/ep1'
if (-not $BaseGameOnly -and (Test-Path -LiteralPath $expansionPath -PathType Container) -and
    (Get-ChildItem -LiteralPath $expansionPath -File -Filter '*.archive' | Select-Object -First 1)) {
    $tweakNames += 'pafs_phantom_liberty.json'
}
foreach ($name in $tweakNames) {
    $null = Get-Content -LiteralPath (Join-Path $source "tweaks/$name") -Raw | ConvertFrom-Json
}

$build = Join-Path $projectRoot ('build/local-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$c77 = Join-Path $build 'r6/c77'
$module = Join-Path $c77 'PAFS-ModIO'
$moduleAbout = Join-Path $module 'about.json'
$blob = Join-Path $module 'final.redscripts'
New-Item -Path $module -ItemType Directory | Out-Null
'{"ModInfo":{"ModName":"PAFS-ModIO","Dependencies":[],"OptionalDependencies":[]}}' |
    Set-Content -LiteralPath $moduleAbout -Encoding ASCII

$compileLog = Join-Path $build 'compile.log'
& $compiler -compile (Join-Path $source 'r6/scripts') $blob -optionalPrecompiledBlobPath $baseBlob -optionalProjectJson $moduleAbout |
    Tee-Object -FilePath $compileLog
$status = $LASTEXITCODE
if ($status -ne 0 -or -not (Test-Path -LiteralPath $blob) -or -not (Test-Path -LiteralPath "$blob.h64")) {
    throw "PAFS compilation failed with exit code $status. See $compileLog."
}

$tweaks = Join-Path $c77 'tweaks'
New-Item -Path $tweaks -ItemType Directory | Out-Null
foreach ($name in $tweakNames) {
    Copy-Item -LiteralPath (Join-Path $source "tweaks/$name") -Destination $tweaks
}
Write-Output "Local c77 build ready at $c77"
