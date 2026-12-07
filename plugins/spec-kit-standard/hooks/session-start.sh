#!/usr/bin/env bash
# Spec Kit 프로젝트(.specify/ 폴더가 있는 곳)에서만 안내를 넣는다. 그 밖의 프로젝트에서는 아무것도 출력하지 않는다.
DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
[ -d "$DIR/.specify" ] || exit 0

echo "이 프로젝트는 Spec Kit(SDD) 프로젝트다. 어떤 작업이든 시작하기 전에 spec-kit-standard 스킬을 먼저 불러와서 그 지시를 따른다."
echo "특히 5절: 단계가 끝나면 '저장 완료. /clear 후 \`이어서\`라고 입력하면 다음 단계부터 진행합니다.'라고 안내한다."

if [ -f "$DIR/.specify/feature.json" ]; then
  echo "현재 .specify/feature.json 내용(활성 기능):"
  head -c 500 "$DIR/.specify/feature.json"
  echo
fi
exit 0
