<#
.SYNOPSIS
  一键同步并发布《深海与太空：Boss大冒险》到 GitHub Pages (DreamSummer34/battle)。
  自动完成：递增 app-version 版本号 -> 同步 index.html 到 xiaoguotie.html -> git commit -> git push。
#>
param(
  [string]$Message = "chore: 更新游戏版本",
  [switch]$NoBump
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$indexPath = Join-Path $PSScriptRoot "index.html"
$targetPath = Join-Path $PSScriptRoot "xiaoguotie.html"

$html = [System.IO.File]::ReadAllText($indexPath, [System.Text.UTF8Encoding]::new($false))

if (-not $NoBump) {
  $m = [regex]::Match($html, '<meta\s+name="app-version"\s+content="v(\d+)"')
  if ($m.Success) {
    $oldVer = "v" + $m.Groups[1].Value
    $newNum = [int]$m.Groups[1].Value + 1
    $newVer = "v" + $newNum
    $html = $html -replace ('content="' + $oldVer + '"'), ('content="' + $newVer + '"')
    $html = $html -replace ("const APP_VERSION = '" + $oldVer + "'"), ("const APP_VERSION = '" + $newVer + "'")
    $html = $html -replace ("· " + $oldVer + "</div>"), ("· " + $newVer + "</div>")
    [System.IO.File]::WriteAllText($indexPath, $html, [System.Text.UTF8Encoding]::new($false))
    Write-Host "[publish] 版本号已自动升级: $oldVer -> $newVer"
  }
}

Copy-Item -Force $indexPath $targetPath
Write-Host "[publish] 已同步 index.html -> xiaoguotie.html"

git add index.html xiaoguotie.html .nojekyll publish.ps1 DEPLOY.md
$diff = git diff --cached --name-only
if ($diff) {
  git commit -m $Message
} else {
  Write-Host "[publish] 无新改动需要提交"
}

git push -u origin main
Write-Host "[publish] 推送完成！等待 30~60 秒后访问: https://dreamsummer34.github.io/battle/xiaoguotie"
