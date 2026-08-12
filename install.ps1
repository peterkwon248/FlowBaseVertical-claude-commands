# 이 기기의 모든 프로젝트에 명령을 설치한다 (Windows)
#
#   ~/.claude/commands/  에 복사한다. 여기 있으면 이 기기에서 여는 모든 프로젝트에서
#   /before-work · /after-work 가 뜬다.
#
#   단, 이 경로는 기기 로컬이다 — 핸드폰·웹처럼 홈 디렉터리가 없는 환경에는
#   `add-to-project.ps1`로 프로젝트 안에 넣어야 한다.
#
#   실행:  .\install.ps1

$ErrorActionPreference = "Stop"

$src = Join-Path $PSScriptRoot "commands"
$dst = Join-Path $env:USERPROFILE ".claude\commands"

if (-not (Test-Path $src)) { throw "commands/ 가 없다: $src" }
if (-not (Test-Path $dst)) { New-Item -ItemType Directory -Force $dst | Out-Null }

$copied = @()
foreach ($f in Get-ChildItem $src -Filter *.md) {
  Copy-Item $f.FullName $dst -Force
  $copied += $f.Name
}

Write-Host "설치 완료 → $dst"
foreach ($n in $copied) { Write-Host "  /$([IO.Path]::GetFileNameWithoutExtension($n))" }
Write-Host ""
Write-Host "새 세션부터 뜬다. 이미 열린 세션에는 반영되지 않는다."
