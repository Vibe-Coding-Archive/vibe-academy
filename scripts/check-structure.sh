#!/usr/bin/env bash
# scripts/check-structure.sh
# 저장소 필수 파일과 폴더의 존재를 검사한다.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FAILED=0

check_file() {
  local path="$REPO_ROOT/$1"
  if [ -e "$path" ]; then
    echo "  [OK]  $1"
  else
    echo "  [MISSING]  $1"
    FAILED=1
  fi
}

check_dir() {
  local path="$REPO_ROOT/$1"
  if [ -d "$path" ]; then
    echo "  [OK]  $1/"
  else
    echo "  [MISSING]  $1/"
    FAILED=1
  fi
}

echo "=== vibe-academy 저장소 구조 검사 ==="
echo ""

echo "--- 필수 문서 ---"
check_file "README.md"
check_file "AGENTS.md"
check_file "CLAUDE.md"
check_file "CONTRIBUTING.md"

echo ""
echo "--- 폴더 구조 ---"
check_dir "docs"
check_dir "docs/curriculum"
check_dir "docs/research"
check_dir "docs/reviews"
check_dir "docs/decisions"
check_dir "content"
check_dir "presentations"
check_dir "presentations/shared"
check_dir "design-system"
check_dir "agents"
check_dir "scripts"
check_dir "tests"
check_dir ".github"

echo ""
echo "--- 디자인 시스템 ---"
check_file "design-system/tokens.css"
check_file "design-system/components.css"
check_file "design-system/presentation.css"
check_file "design-system/README.md"

echo ""
echo "--- 공통 스크립트 ---"
check_file "presentations/shared/presentation.js"

echo ""
echo "--- Agent 역할 파일 ---"
check_file "agents/orchestrator.md"
check_file "agents/researcher.md"
check_file "agents/reviewer.md"
check_file "agents/curriculum-writer.md"
check_file "agents/presentation-builder.md"

echo ""

if [ "$FAILED" -eq 0 ]; then
  echo "=== 모든 검사를 통과했습니다. ==="
  exit 0
else
  echo "=== 누락된 항목이 있습니다. 위의 [MISSING] 항목을 확인하세요. ==="
  exit 1
fi
