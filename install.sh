#!/usr/bin/env bash
# 이 기기의 모든 프로젝트에 명령을 설치한다 (macOS / Linux)
#
#   ~/.claude/commands/ 에 복사한다. 여기 있으면 이 기기에서 여는 모든 프로젝트에서
#   /before-work · /after-work 가 뜬다.
#
#   단, 이 경로는 기기 로컬이다 — 핸드폰·웹처럼 홈 디렉터리가 없는 환경에는
#   `add-to-project.sh`로 프로젝트 안에 넣어야 한다.
#
#   실행:  ./install.sh
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/commands"
dst="$HOME/.claude/commands"

[ -d "$src" ] || { echo "commands/ 가 없다: $src" >&2; exit 1; }
mkdir -p "$dst"

for f in "$src"/*.md; do
  cp "$f" "$dst/"
  echo "  /$(basename "$f" .md)"
done

echo ""
echo "설치 완료 → $dst"
echo "새 세션부터 뜬다. 이미 열린 세션에는 반영되지 않는다."
