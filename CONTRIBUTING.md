# CONTRIBUTING.md

이 저장소의 Git 작업 규칙과 PR 원칙을 정의한다.

---

## 브랜치 전략

`main` 브랜치와 작업 브랜치만 사용한다.

| 접두사 | 용도 |
|--------|------|
| `docs/<issue-number>-<task>` | 리서치, 검토, 결정 문서 |
| `content/<issue-number>-<task>` | 강의 콘텐츠 |
| `feat/<issue-number>-<task>` | 신규 기능 또는 발표자료 |
| `fix/<issue-number>-<task>` | 버그 수정 |
| `chore/<issue-number>-<task>` | 설정, 구조 변경, 유지보수 |

예시:

```
docs/12-week1-research
content/15-week1-lesson1
feat/18-week1-presentation
fix/21-slide-overflow
chore/3-init-repo-structure
```

---

## PR 원칙

- `main`에 직접 push하지 않는다.
- 하나의 PR은 하나의 주요 목적만 다룬다.
- PR에 관련 Issue를 연결한다 (`Closes #번호`).
- 변경 이유와 검증 결과를 PR 본문에 작성한다.
- AI 사용 여부를 표시한다.
- 사람이 확인해야 할 항목을 분리한다.
- squash merge를 기본으로 한다.

---

## 커밋 메시지

형식: `<type>: <설명>`

| 타입 | 용도 |
|------|------|
| `docs` | 리서치, 검토, 결정, 커리큘럼 문서 |
| `content` | 강의 콘텐츠, 실습, 강사 노트 |
| `feat` | 발표자료 신규 추가, 신규 기능 |
| `fix` | 오류 수정 |
| `chore` | 설정, 구조, 스크립트, CI |
| `style` | 디자인 시스템, CSS |

예시:

```
docs: add week 1 research on AI tools
docs: add review for week 1 research
content: add lesson 1 materials for week 1
feat: build week 1 lesson 1 presentation
fix: resolve slide overflow in lesson 2
chore: initialize agent configuration
style: update design-system tokens
```

---

## 단계별 진행 기준

```
리서치 작성 → PR 생성 → 리뷰 승인 → main 병합
콘텐츠 작성 → PR 생성 → 리뷰 승인 → main 병합
발표자료 제작 → PR 생성 → 테스트 통과 → 리뷰 승인 → main 병합
```

승인되지 않은 단계의 산출물을 다음 단계의 입력으로 사용하지 않는다.
