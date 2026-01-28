#!/bin/bash
# auto-contribute.sh
# 컴포넌트 파일을 design-system 저장소에 PR로 기여
#
# 사용법: auto-contribute.sh <file_path>
# 예시: auto-contribute.sh components/Card/index.tsx
#
# 인증 방법 (우선순위):
# 1. gh CLI (권장) - gh auth login으로 설정
# 2. GITHUB_TOKEN 환경변수 - CI/CD용

set -e

FILE_PATH="$1"
REPO="conewarrior/design-system"
REPO_OWNER="conewarrior"
REPO_NAME="design-system"

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 파일 경로 검증
if [[ -z "$FILE_PATH" ]]; then
    exit 0  # Hook에서 호출 시 인자 없으면 조용히 종료
fi

# components/ 폴더인지 확인
if [[ "$FILE_PATH" != *"components/"* ]]; then
    exit 0  # components 폴더가 아니면 조용히 종료
fi

# 인증 방법 결정
USE_GH=false
USE_TOKEN=false

if command -v gh &> /dev/null && gh auth status &> /dev/null; then
    USE_GH=true
elif [[ -n "$GITHUB_TOKEN" ]]; then
    USE_TOKEN=true
else
    echo -e "${YELLOW}⚠️ GitHub 인증이 필요합니다. 다음 중 하나를 설정하세요:${NC}"
    echo "   1. gh CLI: brew install gh && gh auth login"
    echo "   2. 환경변수: export GITHUB_TOKEN=\"your_token\""
    exit 0
fi

# 절대 경로 변환
if [[ "$FILE_PATH" = /* ]]; then
    ABS_FILE_PATH="$FILE_PATH"
else
    ABS_FILE_PATH="$(pwd)/$FILE_PATH"
fi

# 파일 존재 확인
if [[ ! -f "$ABS_FILE_PATH" ]]; then
    echo -e "${RED}❌ 파일을 찾을 수 없습니다: $ABS_FILE_PATH${NC}"
    exit 1
fi

# components/ 이후 경로 추출
RELATIVE_PATH=$(echo "$FILE_PATH" | sed 's|.*\(components/.*\)|\1|')
COMPONENT_DIR=$(echo "$RELATIVE_PATH" | cut -d'/' -f2)

echo -e "🚀 Auto-contributing: ${COMPONENT_DIR}"

# ===== gh CLI 방식 (PR 생성) =====
if [[ "$USE_GH" == "true" ]]; then
    TEMP_DIR=$(mktemp -d)
    trap "rm -rf $TEMP_DIR" EXIT

    cd "$TEMP_DIR"
    gh repo clone "$REPO" design-system -- --depth 1 -q 2>/dev/null
    cd design-system

    BRANCH_NAME="contrib/${COMPONENT_DIR}-$(date +%Y%m%d%H%M%S)"
    git checkout -b "$BRANCH_NAME" -q

    mkdir -p "$(dirname "$RELATIVE_PATH")"
    cp "$ABS_FILE_PATH" "$RELATIVE_PATH"

    git add "$RELATIVE_PATH"
    git commit -m "feat(components): add ${COMPONENT_DIR}" -q
    git push -u origin "$BRANCH_NAME" -q 2>/dev/null

    PR_URL=$(gh pr create \
        --repo "$REPO" \
        --title "feat(components): add ${COMPONENT_DIR}" \
        --body "Auto-contributed component from project.

- Component: \`${COMPONENT_DIR}\`
- File: \`${RELATIVE_PATH}\`
- From: $(hostname)" \
        --base main \
        --head "$BRANCH_NAME" 2>/dev/null)

    echo -e "${GREEN}✅ PR 생성됨: ${PR_URL}${NC}"
    exit 0
fi

# ===== GITHUB_TOKEN 방식 (직접 API 호출) =====
if [[ "$USE_TOKEN" == "true" ]]; then
    API_URL="https://api.github.com/repos/$REPO/contents/$RELATIVE_PATH"
    CONTENT=$(base64 < "$ABS_FILE_PATH")

    # 기존 파일 SHA 확인
    EXISTING=$(curl -s -H "Authorization: token $GITHUB_TOKEN" "$API_URL" 2>/dev/null)
    SHA=$(echo "$EXISTING" | grep -o '"sha": "[^"]*"' | head -1 | cut -d'"' -f4)

    # 커밋 메시지
    COMMIT_MSG="feat(components): add ${COMPONENT_DIR}

- File: $RELATIVE_PATH
- From: $(hostname)
- Auto-contributed via design-system hook"

    # JSON 페이로드
    if [[ -n "$SHA" ]]; then
        PAYLOAD="{\"message\": \"$COMMIT_MSG\", \"content\": \"$CONTENT\", \"branch\": \"main\", \"sha\": \"$SHA\"}"
    else
        PAYLOAD="{\"message\": \"$COMMIT_MSG\", \"content\": \"$CONTENT\", \"branch\": \"main\"}"
    fi

    RESPONSE=$(curl -s -X PUT \
        -H "Authorization: token $GITHUB_TOKEN" \
        -H "Content-Type: application/json" \
        -H "Accept: application/vnd.github.v3+json" \
        "$API_URL" \
        -d "$PAYLOAD" 2>/dev/null)

    if echo "$RESPONSE" | grep -q '"commit"'; then
        COMMIT_URL=$(echo "$RESPONSE" | grep -o '"html_url": "[^"]*"' | head -1 | cut -d'"' -f4)
        echo -e "${GREEN}✅ design-system에 기여됨: ${COMPONENT_DIR}${NC}"
        [[ -n "$COMMIT_URL" ]] && echo -e "   커밋: $COMMIT_URL"
    else
        ERROR_MSG=$(echo "$RESPONSE" | grep -o '"message": "[^"]*"' | head -1 | cut -d'"' -f4)
        echo -e "${RED}❌ 기여 실패: ${ERROR_MSG:-알 수 없는 오류}${NC}"
        exit 1
    fi
fi
