<#
.SYNOPSIS
    xMacro Live GitHub Sync Bridge
    Tự động kiểm tra và đồng bộ macro rotation từ kho lưu trữ GitHub BDMacro.
#>

[CmdletBinding()]
param(
    [string]$AddonDir,
    [string]$Repo = "PersonalProjectJob/BDMacro",
    [string]$Branch = "main",
    [int]$IntervalSec = 180,
    [switch]$Watch,
    [switch]$Once
)

$ErrorActionPreference = 'Stop'

# Ép buộc TLS 1.2 cho kết nối an toàn tới GitHub API trên mọi phiên bản Windows
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12 -bor [System.Net.SecurityProtocolType]::Tls11 -bor [System.Net.SecurityProtocolType]::Tls

if (-not $AddonDir) {
    $parent = Split-Path -Parent $PSScriptRoot
    if ((Split-Path -Leaf $parent) -eq "xMacro") {
        $AddonDir = $parent
    } else {
        $AddonDir = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot "..\..\interface\xMacro"))
    }
}
$AddonDir = [IO.Path]::GetFullPath($AddonDir)

$CommitFile = Join-Path $AddonDir "github_commit.txt"
$StatusFile = Join-Path $AddonDir "github_sync_status.jx3dat"
$RequestFile = Join-Path $AddonDir "github_sync_request.jx3dat"

function Write-SyncStatus([string]$status, [string]$sha, [string]$msg, [bool]$newUpdate) {
    $nowStr = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    $shortSha = if ($sha -and $sha.Length -ge 7) { $sha.Substring(0, 7) } else { $sha }
    $escapedMsg = ([string]$msg).Replace('\', '\\').Replace('"', '\"').Replace("`r", "").Replace("`n", " ")
    $content = @"
return {
  ["status"] = "$status",
  ["sha"] = "$shortSha",
  ["full_sha"] = "$sha",
  ["message"] = "$escapedMsg",
  ["updated_at"] = "$nowStr",
  ["new_update"] = $(if ($newUpdate) { "true" } else { "false" })
}
"@
    $bytes = [Text.Encoding]::UTF8.GetBytes($content)
    $bom = [byte[]]@(0xEF, 0xBB, 0xBF)
    [IO.File]::WriteAllBytes($StatusFile, $bom + $bytes)
}

$pathHash = [BitConverter]::ToString(
    ([Security.Cryptography.SHA256]::Create()).ComputeHash([Text.Encoding]::UTF8.GetBytes($AddonDir.ToUpperInvariant()))
).Replace("-", "")
$syncMutex = New-Object System.Threading.Mutex($false, "Local\xMacroSync-$pathHash")

function Check-And-Update() {
    $lockAcquired = $false
    try {
        try {
            $lockAcquired = $syncMutex.WaitOne([TimeSpan]::FromSeconds(60))
        } catch [Threading.AbandonedMutexException] {
            $lockAcquired = $true
        }
        if (-not $lockAcquired) { throw "Another xMacro update is still running." }

        $currentSha = if (Test-Path -LiteralPath $CommitFile) {
            (Get-Content -LiteralPath $CommitFile -Raw).Trim()
        }
        $headers = @{
            "User-Agent" = "xMacro-BDMacro-SyncBridge"
            "Accept" = "application/vnd.github.v3+json"
        }
        $resp = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/commits/$Branch" -Headers $headers -TimeoutSec 15
        $latestSha = $resp.sha
        if ($latestSha -notmatch '^[0-9a-f]{40}$') { throw "GitHub returned an invalid commit SHA." }
        $commitMsg = ($resp.commit.message -split "`n")[0]
        if ($currentSha -eq $latestSha) {
            if (-not (Test-Path -LiteralPath $StatusFile)) {
                Write-SyncStatus -status "UP_TO_DATE" -sha $latestSha -msg $commitMsg -newUpdate $false
            }
            return
        }

        $zipUrl = "https://raw.githubusercontent.com/$Repo/$latestSha/releases/xMacro-v80-HCNC-0.9.7-addon.zip"
        $tempRoot = Join-Path $env:TEMP ("xmacro_update_" + [guid]::NewGuid().ToString("N"))
        $tempZip = Join-Path $tempRoot "release.zip"
        $tempExtract = Join-Path $tempRoot "release"
        try {
            New-Item -ItemType Directory -Path $tempRoot | Out-Null
            Invoke-WebRequest -Uri $zipUrl -Headers $headers -OutFile $tempZip -TimeoutSec 40 -UseBasicParsing
            Expand-Archive -LiteralPath $tempZip -DestinationPath $tempExtract

            $extractedAddon = Join-Path $tempExtract "interface\xMacro"
            if (-not (Test-Path -LiteralPath $extractedAddon)) {
                $extractedAddon = Join-Path $tempExtract "xMacro-v80-HCNC-0.9.7-addon\interface\xMacro"
            }
            $files = @("Runtime.lua", "manifest.json", "Tools\Sync-GitHub.ps1", "Tools\verify_macro.py", "start_xmacro.bat", "info.ini")
            $folders = @("Native", "Schools", "api")
            foreach ($name in ($files + $folders)) {
                if (-not (Test-Path -LiteralPath (Join-Path $extractedAddon $name))) {
                    throw "The release package is missing $name."
                }
            }

            $manifest = Get-Content -LiteralPath (Join-Path $extractedAddon "manifest.json") -Raw | ConvertFrom-Json
            if ($manifest.loadOrder[-1] -ne "Native/XM14_Dispatch.lua") {
                throw "The release package does not use the current xMacro layout."
            }
            foreach ($slot in $manifest.loadOrder) {
                if ($slot -notmatch '^Native/XM[0-9]{2}_[a-zA-Z]+\.lua$') {
                    throw "Invalid native module path in the release package."
                }
                $hash = Get-FileHash -LiteralPath (Join-Path $extractedAddon $slot) -Algorithm SHA256
                if ($hash.Hash -ne $manifest.files.$slot.sha256) {
                    throw "The release package contains a mismatched $slot."
                }
            }

            foreach ($folder in ($folders + "Tools")) {
                New-Item -ItemType Directory -Path (Join-Path $AddonDir $folder) -Force | Out-Null
            }
            foreach ($folder in $folders) {
                Copy-Item -Path (Join-Path $extractedAddon "$folder\*") -Destination (Join-Path $AddonDir $folder) -Recurse -Force
            }
            foreach ($file in $files) {
                Copy-Item -LiteralPath (Join-Path $extractedAddon $file) -Destination (Join-Path $AddonDir $file) -Force
            }
            foreach ($retiredFile in @("Native\XM15_KeySpam.lua", "Tools\KeySpam\engine.py", "KeySpam.exe")) {
                $retiredPath = Join-Path $AddonDir $retiredFile
                if (Test-Path -LiteralPath $retiredPath) {
                    Remove-Item -LiteralPath $retiredPath -Force -ErrorAction Continue
                }
            }

            Set-Content -LiteralPath $CommitFile -Value $latestSha -NoNewline -Encoding UTF8
            Write-SyncStatus -status "UPDATED" -sha $latestSha -msg $commitMsg -newUpdate $true
            Write-Output ("[xMacro Sync] Updated to commit: " + $latestSha.Substring(0, 7) + " - " + $commitMsg)
        } finally {
            if (Test-Path -LiteralPath $tempRoot) {
                Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    } catch {
        Write-Warning ("[xMacro Sync] " + $_.Exception.Message)
    } finally {
        if ($lockAcquired) { $syncMutex.ReleaseMutex() }
    }
}

Check-And-Update

if ($Once) { exit 0 }

# Vòng lặp lắng nghe signal từ in-game /xmacro sync và định kỳ
$elapsed = 0
while ($true) {
    Start-Sleep -Seconds 3
    $elapsed += 3

    if (Test-Path -LiteralPath $RequestFile) {
        Remove-Item -LiteralPath $RequestFile -Force -ErrorAction SilentlyContinue
        Check-And-Update
        $elapsed = 0
    }
    elseif ($elapsed -ge $IntervalSec) {
        Check-And-Update
        $elapsed = 0
    }
}
