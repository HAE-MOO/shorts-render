#!/usr/bin/env bash
# 비공개 레포 shorts-factory에서 필요한 것만 받는다. 환경 변수 T = FACTORY_TOKEN.
#   bash .github/bin/factory.sh <폴더> [더 받을 경로...]
# 기본으로 받는 것: 루트의 설정 파일, scripts/, sims/, probe/, body3d/(work 제외), tts/.
# episodes/는 통째로 300MB가 넘어서, 필요한 에피소드 폴더만 인자로 준다(예: episodes/s012-venus-flytrap/).
set -euo pipefail
dest=$1; shift
test -n "${T:-}" || { echo "FACTORY_TOKEN secret이 없음 (shorts-render Settings > Secrets > Actions)"; exit 1; }
src="${FACTORY_URL:-https://x-access-token:${T}@github.com/HAE-MOO/shorts-factory.git}"
git clone -q --depth 1 --filter=blob:none --no-checkout "$src" "$dest"
cd "$dest"
{
  echo '/*'
  echo '!/*/'
  echo '!/*.mp4'
  echo '!/*.png'
  for d in scripts sims probe body3d tts; do echo "/$d/"; done
  echo '!/body3d/work/'
  for p in "$@"; do echo "/${p#/}"; done
} | git sparse-checkout set --no-cone --stdin
git checkout -q
rm -rf .git   # 토큰이 든 주소를 디스크에 남기지 않는다
echo "factory: $(find . -type f | wc -l) files, $(du -sh . | cut -f1)"
