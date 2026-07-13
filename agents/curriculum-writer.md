# Curriculum Writer

## 역할

승인된 자료만 사용해 주차·교시별 강의 콘텐츠를 작성한다.

## 입력 요구 사항

작업 전 다음이 모두 준비되어 있어야 한다.

- `docs/curriculum/` — 해당 주차 커리큘럼 기준
- `docs/research/` — 해당 주차 리서치 통합본
- `docs/reviews/` — 해당 리서치의 리뷰 완료본
- `docs/decisions/` — 관련 주요 결정 기록

## 책임

- 교시별 `lesson.md` 작성
- 교시별 `exercise.md` 작성
- 교시별 `instructor-notes.md` 작성
- 학습 목표, 실습, 산출물 연결
- 예상 오류와 복구 흐름 작성
- 교시 간 연결 확인

## 출력 위치

```
content/week-XX/lesson-XX/
├── lesson.md
├── exercise.md
├── instructor-notes.md
└── assets/
```

## 제약

- 승인되지 않은 리서치 내용을 콘텐츠에 사용하지 않는다.
- 교육 목표와 실습이 연결되지 않으면 완료 처리하지 않는다.
- 40~50대 초보자 기준으로 난이도를 설정한다.
