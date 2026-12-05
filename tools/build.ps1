# Guild Overhaul build: compile src/papyrus/*.psc and copy the scripts, their sources and GuildOverhaul.esp into the
# MO2 mod folder. MO2 may stay open (this writes only inside the mod folder), but close the game first.
#   powershell -ExecutionPolicy Bypass -File tools\build.ps1            compile + deploy
#   powershell -ExecutionPolicy Bypass -File tools\build.ps1 -NoDeploy  compile into build\Scripts only
# Paths come from local.config.json at the repo root (git-ignored; copy local.config.example.json and fill it in).
param([switch]$NoDeploy, [string]$RaceMenuSource)
$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$cfgFile = Join-Path $root 'local.config.json'
if (-not (Test-Path $cfgFile)) { throw "missing $cfgFile (copy local.config.example.json and fill in your paths)" }
$cfg = Get-Content $cfgFile -Raw -Encoding UTF8 | ConvertFrom-Json
function Get-Cfg([string]$key, [switch]$Optional) {
    $v = $cfg.$key
    if (-not $v -and -not $Optional) { throw "local.config.json: '$key' is not set" }
    return $v
}

$game     = Get-Cfg 'gameRoot'           # folder with SkyrimSE.exe, Papyrus Compiler\ and Data\Source\Scripts
$mods     = Get-Cfg 'mods'               # the MO2 mods folder
$modName  = Get-Cfg 'modName' -Optional
if (-not $modName) { $modName = 'Guild Overhaul' }
$modDir   = Join-Path $mods $modName
$src      = Join-Path $root 'src\papyrus'
$out      = Join-Path $root 'build\Scripts'
$compiler = Join-Path $game 'Papyrus Compiler\PapyrusCompiler.exe'
$flags    = Join-Path $game 'Data\Source\Scripts\TESV_Papyrus_Flags.flg'

# Import order: ours, OStim VN (OStimVN.psc), OStim NG, SKSE, stubs for OStim's own SkyUI/NiOverride imports, vanilla.
# Not OStim VN's dll\papyrus\stubs: its OActor/StringUtil stubs hide the functions the helper needs.
if (-not $RaceMenuSource) { $RaceMenuSource = Get-Cfg 'raceMenuSource' -Optional }
$imports = @(
    $src,
    (Get-Cfg 'ostimVnPapyrus'),          # OStim VN repo: dll\papyrus (OStimVN.psc)
    (Get-Cfg 'ostimNgSource'),           # OStim NG source: data\Scripts\Source
    (Join-Path $mods 'Skyrim Script Extender (SKSE64)\Scripts\Source'),
    (Join-Path $mods 'OBody NG\Source\Scripts'),
    $RaceMenuSource,                     # optional: RaceMenu's script sources (else the NiOverride stub is used)
    (Join-Path $root 'build-stubs'),
    # what OStim NG's own scripts import
    (Join-Path $mods 'JContainers SE\Scripts\Source'),
    (Join-Path $mods 'PapyrusUtil SE - Modders Scripting Utility Functions\Source\Scripts'),
    (Join-Path $mods 'ConsoleUtilSSE NG\Scripts\Source'),
    (Join-Path $mods 'Magelight UI\Source\Scripts'),
    (Join-Path $game 'Data\Source\Scripts')
)
$extra = Get-Cfg 'extraImports' -Optional  # more import folders, before vanilla (e.g. other mods' Source folders)
if ($extra) { $imports = $imports[0..($imports.Count - 2)] + @($extra) + $imports[-1] }
$imports = ($imports | Where-Object { $_ -and (Test-Path $_) }) -join ';'

New-Item -ItemType Directory -Force $out | Out-Null
# GO_HelperScript first: the other two use its type
$order = @('GO_HelperScript.psc', 'GO_ControlScript.psc', 'GO_PlayerAliasScript.psc')
foreach ($f in $order) {
    & $compiler (Join-Path $src $f) "-i=$imports" "-o=$out" "-f=$flags" -op
    if ($LASTEXITCODE -ne 0) { throw "compile failed: $f" }
}

if ($NoDeploy) { return }
New-Item -ItemType Directory -Force (Join-Path $modDir 'Scripts\Source') | Out-Null
Copy-Item (Join-Path $out 'GO_*.pex') (Join-Path $modDir 'Scripts') -Force
Copy-Item (Join-Path $src 'GO_*.psc') (Join-Path $modDir 'Scripts\Source') -Force
# plugin: copy only if ours is newer; if the mod's copy is newer (a record tool wrote it), copy it back into plugin\
$espOurs = Join-Path $root 'plugin\GuildOverhaul.esp'
$espMod  = Join-Path $modDir 'GuildOverhaul.esp'
if (-not (Test-Path $espMod)) {
    Copy-Item $espOurs $modDir
} elseif ((Get-Item $espOurs).LastWriteTimeUtc -gt (Get-Item $espMod).LastWriteTimeUtc) {
    Copy-Item $espOurs $espMod -Force
} elseif ((Get-Item $espMod).LastWriteTimeUtc -gt (Get-Item $espOurs).LastWriteTimeUtc) {
    Copy-Item $espMod $espOurs -Force
    Write-Host "NOTE: the mod's GuildOverhaul.esp was newer; copied it back into plugin\ (commit it)"
}
Write-Host "deployed to $modDir"
