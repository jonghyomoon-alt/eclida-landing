#!/usr/bin/env bash
# 에클리다 랜딩 페이지 배포 스크립트
# 저장소(jonghyomoon-alt/eclida-landing)가 만들어진 뒤에 실행한다.
set -euo pipefail

OWNER="jonghyomoon-alt"
REPO="eclida-landing"
DIR="/workspace/eclida-landing"

cd "$DIR"

if [ ! -d .git ]; then
  git init -b main
fi
git config user.name "moonjonghyo"
git config user.email "jonghyomoon@users.noreply.github.com"
git add -A
git commit -m "ECLIDA brand landing page (www.eclida.com)" || echo "nothing to commit"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${OWNER}/${REPO}.git"
git push -u origin main

echo "--- enable GitHub Pages ---"
gh api -X POST "repos/${OWNER}/${REPO}/pages" \
  -f "source[branch]=main" -f "source[path]=/" 2>&1 || echo "PAGES_API_BLOCKED"

echo "--- pages state ---"
gh api "repos/${OWNER}/${REPO}/pages" 2>&1 || true
