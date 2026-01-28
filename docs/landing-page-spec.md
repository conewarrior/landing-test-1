# Geniefy Design System 랜딩 페이지 기획서

> **목적**: 디자인 시스템의 구성과 제작 과정을 소개하는 원페이지 랜딩
> **CTA**: 문서 사이트로 이동 (https://docs-ashy-five.vercel.app)

---

## 1. 페이지 구조

```
┌─────────────────────────────────────────────────────────────┐
│  Hero Section                                               │
├─────────────────────────────────────────────────────────────┤
│  Problem Section                                            │
├─────────────────────────────────────────────────────────────┤
│  Solution Overview                                          │
├─────────────────────────────────────────────────────────────┤
│  Architecture Section                                       │
├─────────────────────────────────────────────────────────────┤
│  Components Showcase                                        │
├─────────────────────────────────────────────────────────────┤
│  Automation Section                                         │
├─────────────────────────────────────────────────────────────┤
│  CTA Section                                                │
├─────────────────────────────────────────────────────────────┤
│  Footer                                                     │
└─────────────────────────────────────────────────────────────┘
```

---

## 2. 섹션별 상세

### 2.1 Hero Section

**목적**: 첫인상, 프로젝트 한 줄 요약

| 요소 | 내용 |
|------|------|
| Label | `2026 · Design System` |
| Headline | **조직 공용 디자인 시스템** |
| Subheadline | 토큰 기반 설계 · AI 협업 최적화 · 자동화 배포 |
| CTA Button | `문서 보기 →` |
| Secondary | `GitHub →` |

**비주얼**:
- 브랜드 컬러 그라데이션 배경 (Orange → Warm)
- 우측에 컴포넌트 미리보기 이미지 또는 애니메이션

---

### 2.2 Problem Section

**목적**: 왜 이 프로젝트가 필요했는지

| 요소 | 내용 |
|------|------|
| Section Title | `문제` |
| Headline | **각자 만드는 UI, 반복되는 비효율** |

**3개 카드 구성**:

| 아이콘 | 제목 | 설명 |
|--------|------|------|
| (일관성 깨짐) | 파편화된 스타일 | 프로젝트마다 다른 색상, 간격, 컴포넌트 |
| (반복 작업) | 중복 개발 | 같은 버튼을 여러 번 만드는 시간 낭비 |
| (소통 비용) | 디자인-개발 간극 | "이 색상이 뭐죠?" 반복되는 질문 |

---

### 2.3 Solution Overview

**목적**: 해결 방향 제시

| 요소 | 내용 |
|------|------|
| Section Title | `솔루션` |
| Headline | **단일 소스, 자동 동기화** |
| Subheadline | 토큰과 컴포넌트를 한 곳에서 관리하고, 모든 프로젝트에 자동 반영 |

**3개 카드 구성**:

| 아이콘 | 제목 | 설명 |
|--------|------|------|
| (토큰) | Design Tokens | 색상, 간격, 타이포 등 CSS 변수로 중앙 관리 |
| (컴포넌트) | React Components | 22개 재사용 가능한 UI 컴포넌트 |
| (자동화) | AI 협업 규칙 | LLM이 일관된 코드를 생성하도록 강제 |

---

### 2.4 Architecture Section

**목적**: 기술 구조 설명

| 요소 | 내용 |
|------|------|
| Section Title | `아키텍처` |
| Headline | **이중 배포 구조** |

**다이어그램 또는 인포그래픽**:

```
┌─────────────────────────────────────────────────────────────┐
│                    design-system repo                       │
│  ┌─────────────┐              ┌─────────────────────────┐   │
│  │ tokens.css  │──── CDN ────→│ 모든 프로젝트 즉시 반영  │   │
│  └─────────────┘              └─────────────────────────┘   │
│  ┌─────────────┐              ┌─────────────────────────┐   │
│  │ components/ │──── npm ────→│ 버전 관리 + 설치        │   │
│  └─────────────┘              └─────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

**2개 카드**:

| 배포 방식 | 대상 | 특징 |
|-----------|------|------|
| jsDelivr CDN | `tokens.css` | push 즉시 반영, 캐시 무효화 |
| npm Registry | `@design-geniefy/ui` | 시맨틱 버전, 의존성 관리 |

---

### 2.5 Components Showcase

**목적**: 컴포넌트 갤러리

| 요소 | 내용 |
|------|------|
| Section Title | `컴포넌트` |
| Headline | **22개 프로덕션 레디 컴포넌트** |

**그리드 레이아웃 (4열)**:

```
Button    Input     Select    Checkbox
Modal     Toast     Tooltip   Dropdown
Card      Table     Tabs      Accordion
Badge     Avatar    Progress  Spinner
Skeleton  Switch    Radio     Textarea
Blockquote InfoTable
```

각 카드:
- 컴포넌트 이름
- 작은 미리보기 이미지
- 클릭 시 docs 해당 페이지로 이동

---

### 2.6 Automation Section

**목적**: 자동화 파이프라인 강조

| 요소 | 내용 |
|------|------|
| Section Title | `자동화` |
| Headline | **커밋 한 번으로 전체 동기화** |

**플로우 다이어그램**:

```
main push
    │
    ├─→ GitHub Actions
    │       │
    │       ├─→ npm publish (컴포넌트)
    │       └─→ CDN 캐시 무효화 (토큰)
    │
    └─→ 모든 프로젝트 자동 업데이트
```

**핵심 포인트 3개**:

| 포인트 | 설명 |
|--------|------|
| Zero Config | `/setup-design` 한 번으로 프로젝트 설정 완료 |
| Auto Sync | 토큰 변경 시 CDN 즉시 반영 |
| AI Guard | Hook으로 규칙 위반 자동 차단 |

---

### 2.7 CTA Section

**목적**: 행동 유도

| 요소 | 내용 |
|------|------|
| Headline | **지금 시작하세요** |
| Subheadline | 문서 사이트에서 설치 가이드와 컴포넌트 API를 확인하세요 |
| Primary CTA | `문서 사이트 보기` → https://docs-ashy-five.vercel.app |
| Secondary CTA | `GitHub` → https://github.com/conewarrior/design-system |

---

### 2.8 Footer

| 요소 | 내용 |
|------|------|
| 로고 | Geniefy Design System |
| 링크 | Docs · GitHub · npm |
| 카피라이트 | © 2026 Geniefy |

---

## 3. 디자인 가이드라인

### 3.1 컬러

| 용도 | 토큰 | 값 |
|------|------|-----|
| Primary | `--primary-500` | `#f97316` (Geniefy Orange) |
| Background | `--color-bg-default` | `#fafafa` |
| Text | `--color-text-default` | `#171717` |
| Muted | `--color-text-secondary` | `#525252` |

### 3.2 타이포그래피

| 요소 | 사이즈 | Weight |
|------|--------|--------|
| Hero Headline | 48px (`--font-size-5xl`) | Bold |
| Section Headline | 32px (`--font-size-4xl`) | Semibold |
| Body | 16px (`--font-size-base`) | Normal |
| Caption | 14px (`--font-size-sm`) | Normal |

### 3.3 간격

| 용도 | 토큰 | 값 |
|------|------|-----|
| 섹션 간격 | `--spacing-24` | 96px |
| 카드 간격 | `--spacing-6` | 24px |
| 내부 패딩 | `--spacing-4` | 16px |

### 3.4 반응형 브레이크포인트

| 이름 | 너비 | 레이아웃 |
|------|------|----------|
| Mobile | < 640px | 1열 |
| Tablet | 640-1024px | 2열 |
| Desktop | > 1024px | 3-4열 |

---

## 4. 기술 스택

| 항목 | 선택 |
|------|------|
| Framework | Next.js 14 (App Router) |
| Styling | CSS Variables (tokens.css) |
| Hosting | Vercel |
| 애니메이션 | Framer Motion (선택) |

---

## 5. 페이지 메타

```html
<title>Geniefy Design System - 조직 공용 디자인 시스템</title>
<meta name="description" content="토큰 기반 설계, AI 협업 최적화, 자동화 배포가 적용된 React 컴포넌트 라이브러리" />
<meta property="og:image" content="/og-image.png" />
```

---

## 6. 개발 우선순위

| 순서 | 섹션 | 난이도 |
|------|------|--------|
| 1 | Hero | 낮음 |
| 2 | Problem | 낮음 |
| 3 | Solution | 낮음 |
| 4 | CTA + Footer | 낮음 |
| 5 | Components Showcase | 중간 |
| 6 | Architecture | 중간 (다이어그램) |
| 7 | Automation | 중간 (애니메이션) |

---

## 7. 예상 결과물

- **URL**: `https://geniefy-design-system.vercel.app` (또는 서브도메인)
- **페이지 수**: 1 (원페이지)
- **예상 개발 시간**: 4-6시간
- **성과 지표**: 문서 사이트 유입률
