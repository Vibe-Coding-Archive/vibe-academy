# CLAUDE.md

Claude Code가 이 저장소에서 작업할 때 따르는 프로젝트 지침이다.

---

## 저장소 목적

이 저장소는 리서치 → 검토 → 강의 콘텐츠 → HTML 발표자료의 순차적 제작을 목적으로 한다.  
각 단계는 독립적으로 관리되며, 이전 단계가 승인되지 않으면 다음 단계로 넘어가지 않는다.

---

## Agent 운영 원칙

- 복잡한 작업은 역할별 Agent 또는 서브에이전트로 분리한다.
- 한 Agent가 작성과 최종 승인을 동시에 담당하지 않는다.
- 여러 Agent가 동일한 파일을 동시에 수정하지 않는다.
- 독립적인 교시 작업은 병렬 처리가 가능하다.
- 모든 판단 근거와 변경사항은 파일 또는 PR에 남긴다.
- 중요한 결정은 사람이 담당하며 Agent는 선택지와 추천만 제공한다.

---

## 역할 흐름

```
Orchestrator
→ Researcher          docs/research/
→ Reviewer            docs/reviews/
→ Human Decision      docs/decisions/
→ Curriculum Writer   content/
→ Reviewer            docs/reviews/
→ Presentation Builder presentations/
→ Reviewer            docs/reviews/
→ Human Approval
```

---

## 공통 규칙 참조

- [`AGENTS.md`](./AGENTS.md) — Codex 및 Agent 공통 작업 규칙
- [`README.md`](./README.md) — 저장소 목적, 폴더 역할, 작업 원칙

---

## 파일 작성 규칙

- 새 파일 생성 전 해당 폴더의 README와 기존 파일을 먼저 확인한다.
- 기존 파일을 임의로 삭제하거나 덮어쓰지 않는다.
- 검증되지 않은 내용을 완료된 것처럼 표시하지 않는다.
- 작업 결과에는 변경 파일, 검증 결과, 남은 위험을 포함한다.

---

## 디자인 시스템

- 발표자료는 반드시 `design-system/` CSS를 사용한다.
- 임의 인라인 스타일, 외부 라이브러리, 무작위 색상을 사용하지 않는다.
- 자세한 규칙은 [`design-system/README.md`](./design-system/README.md)를 참고한다.
