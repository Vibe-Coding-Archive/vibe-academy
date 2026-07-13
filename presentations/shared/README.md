# presentations/shared/

발표자료에서 공통으로 사용하는 파일을 보관한다.

---

## 파일

| 파일 | 역할 |
|------|------|
| `presentation.js` | 키보드 슬라이드 이동 스크립트 |

---

## presentation.js 사용법

HTML 파일의 `</body>` 직전에 다음 태그를 추가한다.

```html
<script src="../../shared/presentation.js" defer></script>
```

경로는 발표자료 파일 위치에 맞게 조정한다.

예: `presentations/week-01/lesson-01/index.html` 기준

```html
<script src="../../shared/presentation.js" defer></script>
```

---

## 지원 키보드 단축키

| 키 | 동작 |
|----|------|
| `→` (오른쪽 방향키) | 다음 슬라이드 |
| `PageDown` | 다음 슬라이드 |
| `←` (왼쪽 방향키) | 이전 슬라이드 |
| `PageUp` | 이전 슬라이드 |
| `Home` | 첫 번째 슬라이드 |
| `End` | 마지막 슬라이드 |

---

## 동작 방식

- `.slide` 클래스를 가진 모든 요소를 슬라이드로 인식한다.
- 초기 실행 시 첫 번째 슬라이드에 `.active` 클래스를 추가한다.
- 현재 슬라이드만 화면에 표시된다 (`display: flex`).
- 외부 라이브러리 없이 동작한다.

---

## 슬라이드 HTML 구조

```html
<div class="presentation">
  <section class="slide active">...</section>
  <section class="slide">...</section>
  <section class="slide">...</section>
</div>
```
