#!/bin/bash
# design-system 설정 상태 검증 스크립트
# Usage: ./verify-design-setup.sh

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

MISSING=0

echo "🔍 Design System 설정 검증 중..."
echo "---"

# 1. npm 패키지 확인
if [ -d "node_modules/@design-geniefy/ui" ]; then
  echo -e "${GREEN}✅ npm 패키지: @design-geniefy/ui 설치됨${NC}"
else
  echo -e "${RED}❌ npm 패키지: @design-geniefy/ui 미설치${NC}"
  MISSING=$((MISSING + 1))
fi

# 2. tokens.css import 확인
TOKENS_IMPORTED=false
if [ -f "app/layout.tsx" ] && grep -q "@design-geniefy/ui/tokens.css" "app/layout.tsx" 2>/dev/null; then
  TOKENS_IMPORTED=true
fi
if [ -f "src/main.tsx" ] && grep -q "@design-geniefy/ui/tokens.css" "src/main.tsx" 2>/dev/null; then
  TOKENS_IMPORTED=true
fi
if [ -f "src/index.tsx" ] && grep -q "@design-geniefy/ui/tokens.css" "src/index.tsx" 2>/dev/null; then
  TOKENS_IMPORTED=true
fi

if [ "$TOKENS_IMPORTED" = true ]; then
  echo -e "${GREEN}✅ tokens.css import 완료${NC}"
else
  echo -e "${YELLOW}⚠️ tokens.css import 확인 필요${NC}"
fi

# 3. CLAUDE.md 디자인 시스템 섹션 확인
if [ -f "CLAUDE.md" ] && grep -q "## 디자인 시스템" "CLAUDE.md" 2>/dev/null; then
  echo -e "${GREEN}✅ CLAUDE.md: 디자인 시스템 섹션 있음${NC}"

  # 컴포넌트 생성 규칙 섹션 확인
  if grep -q "컴포넌트 생성 규칙" "CLAUDE.md" 2>/dev/null; then
    echo -e "${GREEN}✅ CLAUDE.md: 컴포넌트 생성 규칙 섹션 있음${NC}"
  else
    echo -e "${RED}❌ CLAUDE.md: 컴포넌트 생성 규칙 섹션 없음${NC}"
    MISSING=$((MISSING + 1))
  fi

  # 설정 버전 관리 섹션 확인
  if grep -q "설정 버전 관리" "CLAUDE.md" 2>/dev/null; then
    echo -e "${GREEN}✅ CLAUDE.md: 설정 버전 관리 섹션 있음${NC}"
  else
    echo -e "${RED}❌ CLAUDE.md: 설정 버전 관리 섹션 없음${NC}"
    MISSING=$((MISSING + 1))
  fi
else
  echo -e "${RED}❌ CLAUDE.md: 디자인 시스템 섹션 없음${NC}"
  MISSING=$((MISSING + 1))
fi

# 4. Hook 설정 확인
if [ -f ".claude/settings.local.json" ]; then
  if grep -q "design-rules.md" ".claude/settings.local.json" 2>/dev/null; then
    echo -e "${GREEN}✅ Hook: UserPromptSubmit (design-rules 로드)${NC}"
  else
    echo -e "${RED}❌ Hook: UserPromptSubmit 미설정${NC}"
    MISSING=$((MISSING + 1))
  fi

  if grep -q "auto-contribute.sh" ".claude/settings.local.json" 2>/dev/null; then
    echo -e "${GREEN}✅ Hook: PostToolUse (auto-contribute)${NC}"
  else
    echo -e "${RED}❌ Hook: PostToolUse (auto-contribute) 미설정${NC}"
    MISSING=$((MISSING + 1))
  fi

  if grep -q "lint-design-rules.sh" ".claude/settings.local.json" 2>/dev/null; then
    echo -e "${GREEN}✅ Hook: PostToolUse (lint-design-rules)${NC}"
  else
    echo -e "${RED}❌ Hook: PostToolUse (lint-design-rules) 미설정${NC}"
    MISSING=$((MISSING + 1))
  fi
else
  echo -e "${RED}❌ Hook 설정 파일 없음${NC}"
  MISSING=$((MISSING + 1))
fi

# 5. 스크립트 파일 확인
if [ -x ".claude/scripts/auto-contribute.sh" ]; then
  echo -e "${GREEN}✅ 스크립트: auto-contribute.sh${NC}"
else
  echo -e "${RED}❌ 스크립트: auto-contribute.sh 없거나 실행 권한 없음${NC}"
  MISSING=$((MISSING + 1))
fi

if [ -x ".claude/scripts/lint-design-rules.sh" ]; then
  echo -e "${GREEN}✅ 스크립트: lint-design-rules.sh${NC}"
else
  echo -e "${RED}❌ 스크립트: lint-design-rules.sh 없거나 실행 권한 없음${NC}"
  MISSING=$((MISSING + 1))
fi

if [ -x ".claude/scripts/verify-design-setup.sh" ]; then
  echo -e "${GREEN}✅ 스크립트: verify-design-setup.sh${NC}"
else
  echo -e "${YELLOW}⚠️ 스크립트: verify-design-setup.sh (현재 실행 중)${NC}"
fi

# 6. 상태 파일 확인
if [ -f ".claude/design-system-state.json" ]; then
  VERSION=$(grep -o '"setupVersion": "[^"]*"' ".claude/design-system-state.json" | cut -d'"' -f4)
  UPDATED=$(grep -o '"lastUpdated": "[^"]*"' ".claude/design-system-state.json" | cut -d'"' -f4)
  echo -e "${GREEN}✅ 상태 파일: v${VERSION} (${UPDATED})${NC}"
else
  echo -e "${YELLOW}⚠️ 상태 파일: .claude/design-system-state.json 없음${NC}"
fi

# 7. Dependabot 설정 확인
if [ -f ".github/dependabot.yml" ] && grep -q "@design-geniefy/ui" ".github/dependabot.yml" 2>/dev/null; then
  echo -e "${GREEN}✅ Dependabot: 자동 업데이트 설정됨${NC}"
else
  echo -e "${YELLOW}⚠️ Dependabot: 미설정 (선택사항)${NC}"
fi

# 결과 출력
echo "---"
if [ $MISSING -eq 0 ]; then
  echo -e "${GREEN}✅ Design System 설정 완료!${NC}"
else
  echo -e "${RED}❌ $MISSING개 항목 누락 - /setup-design 실행 필요${NC}"
fi

exit $MISSING
