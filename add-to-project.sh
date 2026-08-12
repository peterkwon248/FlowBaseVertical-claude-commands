#!/usr/bin/env bash
# 프로젝트 안에 명령을 넣는다 (macOS / Linux)
#
#   <프로젝트>/.claude/commands/ 에 복사한다. **커밋되므로 clone하면 따라온다** —
#   핸드폰·웹처럼 홈 디렉터리가 없는 환경에서도 뜬다.
#
#   기기를 여러 대 오가는 프로젝트라면 이쪽을 쓴다.
#
#   실행:  ./add-to-project.sh /path/to/project
#          ./add-to-project.sh            # 인자 없으면 현재 디렉터리
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/commands"
project="${1:-$PWD}"
dst="$project/.claude/commands"

[ -d "$project" ] || { echo "프로젝트 경로가 없다: $project" >&2; exit 1; }
[ -d "$project/.git" ] || echo "경고: git 저장소가 아니다 — 커밋되지 않으면 다른 기기로 따라가지 않는다" >&2

mkdir -p "$dst"
for f in "$src"/*.md; do
  cp "$f" "$dst/"
  echo "  /$(basename "$f" .md)"
done

echo ""
echo "복사 완료 → $dst"
echo "커밋해야 다른 기기로 따라간다:"
echo "  git add .claude/commands && git commit -m \"chore: add session commands\""
