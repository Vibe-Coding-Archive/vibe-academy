# design-system/

HTML 발표자료가 공통 규칙을 따르도록 하는 기반 CSS와 템플릿을 제공한다.

---

## CSS 파일 역할

| 파일 | 역할 |
|------|------|
| `tokens.css` | 색상, 글자 크기, 여백, 슬라이드 크기 변수 정의 |
| `components.css` | 재사용 컴포넌트 스타일 (카드, 박스, 테이블 등) |
| `presentation.css` | 슬라이드 레이아웃 구조 |

---

## HTML에서 연결하는 방법

```html
<link rel="stylesheet" href="../../design-system/tokens.css">
<link rel="stylesheet" href="../../design-system/components.css">
<link rel="stylesheet" href="../../design-system/presentation.css">
<script src="../../presentations/shared/presentation.js" defer></script>
```

실제 경로는 발표자료 파일의 위치에 맞게 조정한다.

---

## 지원 컴포넌트

### 컴포넌트 (`components.css`)

| 클래스 | 용도 |
|--------|------|
| `.concept-card` | 핵심 개념 강조 박스 |
| `.step-list` | 번호가 있는 단계 목록 |
| `.exercise-box` | 실습 안내 박스 (파란색 테두리) |
| `.warning-box` | 주의 사항 박스 (주황색 테두리) |
| `.comparison-table` | 항목 비교 테이블 |
| `.source-note` | 슬라이드 하단 출처 표기 |
| `.checklist` | 체크 박스 목록 |

### 레이아웃 (`presentation.css`)

| 클래스 | 용도 |
|--------|------|
| `.presentation` | 발표자료 전체 컨테이너 |
| `.slide` | 개별 슬라이드 (기본 숨김) |
| `.slide.active` | 현재 표시되는 슬라이드 |
| `.slide-title` | 슬라이드 제목 (52px) |
| `.slide-content` | 슬라이드 본문 영역 |
| `.centered` | 중앙 정렬 |
| `.two-column` | 2단 그리드 레이아웃 |
| `.full-screen` | 배경이 primary 색인 강조 슬라이드 |
| `.slide-number` | 우하단 슬라이드 번호 |

---

## 템플릿 파일

| 파일 | 용도 |
|------|------|
| `templates/basic.html` | 일반 강의 슬라이드 기본 구조 |
| `templates/section.html` | 섹션 구분 및 비교 슬라이드 |
| `templates/exercise.html` | 실습 단계 슬라이드 |
| `templates/recap.html` | 정리 및 요약 슬라이드 |

새 발표자료를 만들 때는 용도에 맞는 템플릿을 `presentations/week-XX/lesson-XX/index.html`로 복사해서 시작한다.

---

## 발표자료 작성 원칙

- 슬라이드 크기는 1280×720(16:9)을 기준으로 한다.
- 본문 글자 크기는 최소 26px(`--font-body`)를 유지한다.
- 제목은 52px(`--font-title`), 소제목은 38px(`--font-heading`)을 사용한다.
- 슬라이드 한 장에 핵심 내용 하나만 담는다.
- 글머리 항목은 3~5개로 제한한다.

---

## 접근성 및 가독성 기준

- 배경과 글자 색 대비를 충분히 유지한다 (WCAG AA 기준).
- 색상으로만 정보를 전달하지 않는다 (텍스트와 함께 사용).
- 40~50대 초보자 기준으로 글자가 작지 않도록 한다.

---

## 임의 스타일 사용 금지

- `tokens.css`에 정의되지 않은 색상을 임의로 인라인 스타일로 넣지 않는다.
- 외부 CSS 라이브러리를 추가하지 않는다.
- 새로운 스타일이 필요하면 `tokens.css` 또는 `components.css`에 추가하고 PR로 공유한다.
