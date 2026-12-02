# Antigravity 全局规则一键安装 / 同步更新脚本（Windows PowerShell）
# 远程一键安装/更新（无需克隆仓库）：
#   irm https://raw.githubusercontent.com/2914alexwang/antigravity-global-rules/main/install.ps1 | iex
# 本地克隆后安装：
#   powershell -ExecutionPolicy Bypass -File .\install.ps1

$ErrorActionPreference = "Stop"

$RepoRawBase = "https://raw.githubusercontent.com/2914alexwang/antigravity-global-rules/main/rules"
$RuleNames = @(
    "chinese-language.md",
    "review-mode-advisor.md",
    "anti-sycophancy-strict-qa.md",
    "self-verify-before-asking.md",
    "image-generation-quota.md",
    "idea-vault.md",
    "amazon-listing-overrides.md",
    "local-product-assets-first.md"
)

$TargetDir = Join-Path $env:USERPROFILE ".gemini\config\rules"
if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
    Write-Host "已创建目标目录：$TargetDir" -ForegroundColor Cyan
}

# 如目标目录已有同名规则文件，自动备份以防误覆盖
$Existing = @()
foreach ($name in $RuleNames) {
    $dest = Join-Path $TargetDir $name
    if (Test-Path $dest) { $Existing += $dest }
}

if ($Existing.Count -gt 0) {
    $Stamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $BackupDir = Join-Path $TargetDir "backup_$Stamp"
    New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null
    foreach ($old in $Existing) {
        Copy-Item -Path $old -Destination $BackupDir -Force
    }
    Write-Host "已备份 $($Existing.Count) 个已有同名规则到：$BackupDir" -ForegroundColor Yellow
}

$LocalSourceDir = if ($PSScriptRoot) { Join-Path $PSScriptRoot "rules" } else { "" }
$UseLocal = ($LocalSourceDir -ne "") -and (Test-Path $LocalSourceDir)

if ($UseLocal) {
    Write-Host "模式：本地目录导入 ($LocalSourceDir)" -ForegroundColor Cyan
    foreach ($name in $RuleNames) {
        $srcFile = Join-Path $LocalSourceDir $name
        if (-not (Test-Path $srcFile)) {
            Write-Error "缺少本地规则文件：$srcFile"
            exit 1
        }
        Copy-Item -Path $srcFile -Destination (Join-Path $TargetDir $name) -Force
        Write-Host "  [OK] 已导入 $name" -ForegroundColor Green
    }
} else {
    Write-Host "模式：GitHub 在线拉取 ($RepoRawBase)" -ForegroundColor Cyan
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    foreach ($name in $RuleNames) {
        $url = "$RepoRawBase/$name"
        $dest = Join-Path $TargetDir $name
        Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
        Write-Host "  [OK] 已同步 $name" -ForegroundColor Green
    }
}

Write-Host "`n全部 $($RuleNames.Count) 条 Antigravity 全局规则已同步完成！请新开一个 Antigravity 对话以生效。" -ForegroundColor Cyan
