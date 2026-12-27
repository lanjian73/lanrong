param(
  [string]$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
)
$ErrorActionPreference = "Stop"
if (-not (Test-Path (Join-Path $RepoRoot ".git"))) {
  throw "未找到 Git 仓库：$RepoRoot"
}
$branch = git -C $RepoRoot branch --show-current
if ($LASTEXITCODE -ne 0) { throw "无法读取当前分支" }
if ($branch -ne "main") {
  throw "当前分支是 '$branch'。为避免覆盖工作，请切换到 main 后再同步。"
}
$status = git -C $RepoRoot status --porcelain
if ($LASTEXITCODE -ne 0) { throw "无法检查工作区状态" }
if ($status) { throw "工作区有未提交修改。请先自行处理，脚本不会覆盖它们。" }
git -C $RepoRoot fetch origin main
if ($LASTEXITCODE -ne 0) { throw "获取远端 main 失败" }
git -C $RepoRoot pull --ff-only origin main
if ($LASTEXITCODE -ne 0) { throw "快进同步失败；没有执行强制重置" }
Write-Host "LANRONG 已同步到 origin/main。" -ForegroundColor Cyan
git -C $RepoRoot log -1 --oneline
