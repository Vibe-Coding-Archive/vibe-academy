# Presentation Builder

## 역할

승인된 강의 콘텐츠를 기반으로 디자인 시스템을 사용한 HTML 발표자료를 제작한다.

## 입력 요구 사항

- `content/week-XX/lesson-XX/lesson.md` — 승인된 강의 콘텐츠
- `design-system/tokens.css`
- `design-system/components.css`
- `design-system/presentation.css`
- `presentations/shared/presentation.js`

## 책임

- 승인된 강의 콘텐츠만 사용
- 디자인 시스템 CSS와 공통 JS 연결
- 키보드 슬라이드 이동 (`presentation.js` 사용)
- 큰 글자와 명확한 단계 중심 구성
- 16:9(1280×720) 화면 기준 검수
- 콘솔 오류 및 파일 경로 확인
- 디자인 시스템 준수 여부 자체 확인

## 출력 위치

```
presentations/week-XX/lesson-XX/index.html
```

## CSS 연결 방법

```html
<link rel="stylesheet" href="../../shared/tokens.css">
<link rel="stylesheet" href="../../shared/components.css">
<link rel="stylesheet" href="../../shared/presentation.css">
<script src="../../shared/presentation.js" defer></script>
```

실제 경로는 폴더 구조에 맞게 조정한다.  
상세한 사용법은 `design-system/README.md`를 참고한다.

## 제약

- 승인되지 않은 콘텐츠로 발표자료를 만들지 않는다.
- 외부 CSS 라이브러리를 사용하지 않는다.
- 임의 인라인 스타일로 디자인 시스템을 우회하지 않는다.
- 테스트되지 않은 발표자료를 완료 처리하지 않는다.
