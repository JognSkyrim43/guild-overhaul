# Points the OStim VN Studio at the packs in this repo: replaces out\studio\<pack> in the OStim VN repo with a
# directory junction to packs\<pack> here. The original folder is moved to a backup first.
#   powershell -ExecutionPolicy Bypass -File tools\link-packs.ps1            link (stops if a pack differs)
#   powershell -ExecutionPolicy Bypass -File tools\link-packs.ps1 -WhatIf    show what it would do
#   powershell -ExecutionPolicy Bypass -File tools\link-packs.ps1 -Force     link even if the Studio's copy differs
# The OStim VN repo comes from -OStimVnRepo or "ostimVnRepo" in local.config.json. Close the Studio first.
# Undo: remove the junction (Remove-Item <junction>, which leaves the target alone) and move the backup back.
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$OStimVnRepo,
    [string[]]$Packs = @('guild-college', 'guild-companions'),
    [string]$BackupDir,
    [switch]$Force
)
$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
if (-not $OStimVnRepo) {
    $cfgFile = Join-Path $root 'local.config.json'
    if (Test-Path $cfgFile) { $OStimVnRepo = (Get-Content $cfgFile -Raw -Encoding UTF8 | ConvertFrom-Json).ostimVnRepo }
}
if (-not $OStimVnRepo) { throw 'set -OStimVnRepo or "ostimVnRepo" in local.config.json' }
$studio = Join-Path $OStimVnRepo 'out\studio'
if (-not (Test-Path $studio)) { throw "no Studio folder: $studio" }
# backups go next to out\studio, not inside it, so the Studio doesn't list them as packs
if (-not $BackupDir) { $BackupDir = Join-Path $OStimVnRepo 'out\studio-backups' }
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

function Get-Tree([string]$dir) {
    $h = @{}
    Get-ChildItem $dir -Recurse -File | ForEach-Object {
        $h[$_.FullName.Substring($dir.Length).TrimStart('\')] = (Get-FileHash $_.FullName -Algorithm SHA256).Hash
    }
    return $h
}

foreach ($pack in $Packs) {
    $ours = (Resolve-Path (Join-Path $root "packs\$pack")).Path
    $link = Join-Path $studio $pack
    $item = Get-Item $link -ErrorAction SilentlyContinue

    if ($item -and $item.LinkType -eq 'Junction') {
        $target = @($item.Target)[0]
        if ($target -and ((Resolve-Path $target).Path -eq $ours)) { Write-Host "$pack : already linked"; continue }
        throw "$pack : $link is a junction to $target, not to $ours; fix it by hand"
    }

    if ($item) {
        # the Studio's copy may have edits made after the repo copy was taken: compare before moving it away
        $a = Get-Tree $item.FullName; $b = Get-Tree $ours
        $diff = @($a.Keys + $b.Keys | Sort-Object -Unique | Where-Object { $a[$_] -ne $b[$_] })
        if ($diff.Count -gt 0) {
            Write-Host "$pack : the Studio's copy and packs\$pack differ in $($diff.Count) file(s):"
            $diff | ForEach-Object { Write-Host "    $_" }
            if (-not $Force) { throw "$pack : copy the newer files into packs\$pack first, or run with -Force (the backup keeps the Studio's copy)" }
        }
        $backup = Join-Path $BackupDir "$pack-$stamp"
        if ($PSCmdlet.ShouldProcess($link, "move to $backup")) {
            New-Item -ItemType Directory -Force $BackupDir | Out-Null
            Move-Item $item.FullName $backup
            Write-Host "$pack : backed up to $backup"
        }
    }

    if ($PSCmdlet.ShouldProcess($link, "junction to $ours")) {
        New-Item -ItemType Junction -Path $link -Target $ours | Out-Null
        Write-Host "$pack : $link -> $ours"
    }
}
