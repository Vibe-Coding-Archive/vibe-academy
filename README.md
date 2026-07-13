# vibe-academy

바이브코딩 아카데미의 리서치, 검토, 강의 콘텐츠, HTML 발표자료를 관리하는 저장소다.

---

## 저장소 목적

이 저장소는 다음 작업을 관리한다.

- 커리큘럼 기준 문서
- 콘텐츠 리서치와 통합본
- 근거·논리·교육 적합성 검토
- 주요 결정 기록
- 주차·교시별 강의 콘텐츠
- 실습 자료와 강사 노트
- HTML 기반 발표자료
- 공통 디자인 시스템
- Agent 역할과 작업 흐름
- 자동 검증 및 GitHub 협업

## 관리하지 않는 범위

- 인스타그램 콘텐츠 운영
- AI 뉴스 정기 수집
- 뉴스레터 및 카카오 발송
- 아카이브 자동화
- 실제 수강생 개인정보

---

## 전체 작업 흐름

```
docs/curriculum        커리큘럼 기준 확인
→ docs/research        리서치 및 통합본 작성
→ docs/reviews         근거·논리·교육 적합성 검토
→ docs/decisions       사람의 결정 기록
→ content/             주차·교시별 강의 콘텐츠 작성
→ presentations/       디자인 시스템 기반 발표자료 제작
→ tests/               테스트 및 최종 검토
```

---

## 폴더별 역할

| 폴더 | 역할 |
|------|------|
| `docs/curriculum/` | 커리큘럼 기준 문서. 승인된 학습 목표와 주차별 구성 |
| `docs/research/` | 리서치 통합본. 출처, 사실, 교육적 단순화, 담당 추천 포함 |
| `docs/reviews/` | 검토 결과. 근거 충분성, 교육 적합성, 사람이 결정할 항목 정리 |
| `docs/decisions/` | 승인된 주요 결정과 그 이유 기록 |
| `content/` | 주차·교시별 강의 콘텐츠. lesson, exercise, instructor-notes 포함 |
| `presentations/` | HTML 기반 발표자료. 디자인 시스템 사용 |
| `design-system/` | 공통 CSS 변수, 컴포넌트, 프레젠테이션 스타일, 템플릿 |
| `agents/` | Orchestrator, Researcher, Reviewer, Curriculum Writer, Presentation Builder 역할 정의 |
| `scripts/` | 저장소 검증 스크립트 |
| `tests/` | 검사 항목 정의 및 테스트 계획 |
| `.github/` | Issue 템플릿, PR 템플릿, CI Workflow, CODEOWNERS |

---

## 기본 작업 원칙

- 모든 작업은 GitHub Issue를 기준으로 시작한다.
- Agent가 작성한 결과는 사람이 승인하기 전까지 최종본이 아니다.
- 리서치, 검토, 콘텐츠, 발표자료 단계를 구분한다.
- 승인되지 않은 리서치 내용을 발표자료에 바로 사용하지 않는다.
- 중요한 결정은 `docs/decisions/`에 남긴다.
- 실제 작업 결과는 대화가 아니라 저장소 파일과 PR에 기록한다.

---

## 관련 문서

- [AGENTS.md](./AGENTS.md) — Codex 및 Agent 공통 작업 규칙
- [CLAUDE.md](./CLAUDE.md) — Claude Code 프로젝트 지침
- [CONTRIBUTING.md](./CONTRIBUTING.md) — Git 작업 규칙과 PR 원칙
- [design-system/README.md](./design-system/README.md) — 디자인 시스템 사용 방법
