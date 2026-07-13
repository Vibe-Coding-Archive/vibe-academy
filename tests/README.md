# tests/

저장소 및 발표자료 검증 계획을 관리한다.

현재 단계에서는 `scripts/check-structure.sh`를 통한 구조 검증만 자동화되어 있다.

---

## 현재 자동 검사 (`scripts/check-structure.sh`)

- 필수 문서 존재 여부 (README.md, AGENTS.md, CLAUDE.md, CONTRIBUTING.md)
- 필수 폴더 존재 여부 (docs, content, presentations, design-system, agents, .github)
- 디자인 시스템 파일 존재 여부
- Agent 역할 파일 존재 여부

실행 방법:

```bash
bash scripts/check-structure.sh
```

---

## 향후 검사 항목

### 문서 검증

- [ ] 필수 frontmatter 존재 여부 (review-template, decision-template)
- [ ] Markdown 링크 유효성 검사

### 발표자료 검증

- [ ] index.html 브라우저에서 오류 없이 열리는지 확인
- [ ] 콘솔 오류 없음 확인
- [ ] 슬라이드 키보드 이동 동작 확인 (ArrowRight, ArrowLeft, Home, End)
- [ ] 16:9 화면 기준 슬라이드 넘침 없음 확인

### 디자인 시스템 준수

- [ ] 인라인 스타일 남용 감지
- [ ] 외부 라이브러리 의존성 감지
- [ ] 정의되지 않은 색상 사용 감지

### CSS 검증

- [ ] CSS 문법 오류 없음
- [ ] 필수 CSS 변수 존재 여부

---

## 테스트 추가 기준

새로운 검사 항목을 추가할 때는 다음을 고려한다.

1. 반복적으로 놓칠 수 있는 오류인가?
2. 자동화가 사람의 검토보다 효율적인가?
3. 오탐(false positive)이 많지 않은가?
