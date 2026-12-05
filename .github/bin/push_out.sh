#!/usr/bin/env bash
# 결과 폴더를 shorts-factory의 out/... 브랜치로 올린다(덮어쓰기). 환경 변수 T = FACTORY_TOKEN.
#   bash .github/bin/push_out.sh <폴더> <브랜치> <메시지> [keep]
# keep이면 그 브랜치에 있던 파일을 먼저 받아 두고 위에 덮는다(검토 결과처럼 여러 번 쌓이는 것).
set -euo pipefail
dir=$1; branch=$2; msg=$3; keep=${4:-}
test -n "${T:-}" || { echo "FACTORY_TOKEN secret이 없음"; exit 1; }
url="${FACTORY_URL:-https://x-access-token:${T}@github.com/HAE-MOO/shorts-factory.git}"
src_dir=$(cd "$dir" && pwd)
work=$(mktemp -d)
cd "$work"
git init -q -b "$branch"
if [ "$keep" = keep ] && git fetch -q --depth 1 "$url" "$branch" 2>/dev/null; then git checkout -q FETCH_HEAD -- . ; fi
cp -a "$src_dir/." .
git config user.name "shorts-factory"
git config user.email "actions@users.noreply.github.com"
git add -A
git commit -q -m "$msg"
git push -q -f "$url" "HEAD:$branch"
echo "pushed $branch"
