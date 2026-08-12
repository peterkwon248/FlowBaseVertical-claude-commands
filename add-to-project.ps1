# 프로젝트 안에 명령을 넣는다 (Windows)
#
#   <프로젝트>/.claude/commands/ 에 복사한다. **커밋되므로 clone하면 따라온다** —
#   핸드폰·웹처럼 홈 디렉터리가 없는 환경에서도 뜬다.
#
#   기기를 여러 대 오가는 프로젝트라면 이쪽을 쓴다.
#
#   실행:  .\add-to-project.ps1 C:\path\to\project
#          .\add-to-project.ps1              # 인자 없으면 현재 디렉터리

param([string]$Project = (Get-Location).Path)

$ErrorActionPreference = "Stop"

$src = Join-Path $PSScriptRoot "commands"
$dst = Join-Path $Project ".claude\commands"

if (-not (Test-Path $Project)) { throw "프로젝트 경로가 없다: $Project" }
if (-not (Test-Path (Join-Path $Project ".git"))) {
  Write-Warning "git 저장소가 아니다 — 커밋되지 않으면 다른 기기로 따라가지 않는다: $Project"
}
if (-not (Test-Path $dst)) { New-Item -ItemType Directory -Force $dst | Out-Null }

foreach ($f in Get-ChildItem $src -Filter *.md) {
  Copy-Item $f.FullName $dst -Force
  Write-Host "  /$([IO.Path]::GetFileNameWithoutExtension($f.Name))"
}

Write-Host ""
Write-Host "복사 완료 → $dst"
Write-Host "커밋해야 다른 기기로 따라간다:"
Write-Host "  git add .claude/commands && git commit -m `"chore: add session commands`""
