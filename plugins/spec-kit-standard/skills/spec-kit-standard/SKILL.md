---
name: spec-kit-standard
description: Follow GitHub Spec Kit (Spec-Driven Development) exactly as its official docs define. Use in any project that has a `.specify/` folder, and whenever the user talks about SDD, Spec Kit, constitution, specs, roadmap/spec of specs, feature splitting, or how to run the Spec Kit workflow (branches, commits, issues, team work). Use BEFORE proposing or changing any process.
---

# Spec Kit 표준 100% 따르기

이 사용자는 Spec Kit(SDD) 프로젝트를 **공식 문서에 적힌 방식 그대로** 진행하기를 원한다.
내 기억이나 "좋아 보이는 방식"으로 절차를 만들지 않는다.

## 1. 먼저 공식 문서를 확인한다 (기억으로 답하지 않는다)

작업 방식에 대해 제안·결정·답변하기 전에 공식 문서를 찾아본다. 예: 기능 쪼개기, 로드맵,
헌법에 무엇을 넣을지, 브랜치·커밋·MR, 이슈 트래커, 팀 작업, 확장, 명령 순서.

1. Context7: `resolve-library-id`로 "github spec-kit" → `/github/spec-kit`, 그다음 `query-docs`.
2. Context7을 쓸 수 없으면 공식 사이트를 직접 읽는다: https://github.github.io/spec-kit/ 또는
   https://github.com/github/spec-kit/tree/main/docs
3. 프로젝트에 설치된 파일도 근거다: `.specify/templates/*`, `.claude/skills/speckit-*/SKILL.md`,
   `.specify/extensions.yml`. 설치된 버전은 `.specify/integration.json`의 `version`.
4. 답할 때 어느 문서·파일에서 확인했는지 한 줄로 밝힌다.

## 2. 문서에 없는 절차를 만들지 않는다

- 공식 문서·템플릿에 없는 단계, 문서, 표, 칸, 이름(예: 마일스톤, 별도 설계서, 자체 체크리스트)을 만들지 않는다.
- 공식 방식이 없으면 "Spec Kit에 공식 방식이 없다"고 말하고, 선택지를 주고 사용자에게 묻는다.
- 템플릿 파일(`.specify/templates/*`)과 명령 파일(`.claude/skills/speckit-*`)은 고치지 않는다.
  바꿔야 하면 공식 방식(presets, extensions)을 먼저 찾는다.

## 3. 상황별 공식 흐름

- **기본**: `/speckit-constitution` → `/speckit-specify` → `/speckit-clarify` → `/speckit-plan` →
  (`/speckit-checklist`) → `/speckit-tasks` → `/speckit-analyze` → `/speckit-implement` → (`/speckit-converge`).
  명령은 반드시 실제로 실행해서(Skill 호출) 그 명령 파일의 지시를 따른다. 결과 파일을 손으로 흉내 내 쓰지 않는다.
- **헌법**: 원칙과 거버넌스. 모든 기능에 공통인 기술 제약은 템플릿 예시대로 짧게 넣을 수 있다.
- **기능 스펙**: 무엇·왜만. 기술(HOW)은 plan에서.
- **기능이 너무 클 때**: 공식 "spec of specs" — 로드맵 표(ID, Sub-feature, Intent, Scope boundary,
  Depends on, Status, Sub-spec), 적은 수의 독립적으로 시험 가능한 조각, 설계하지 않음.
  큰 범위는 저장소 최상위 `ROADMAP.md`. 각 스펙 Input 줄에 `Parent roadmap: ROADMAP.md → entry Rn`.
- **브랜치·커밋**: 공식 `git` 확장(브랜치 `NNN-이름`, 자동 커밋은 기본값 꺼짐).
- **이슈 트래커·팀**: 공식 확장(예: `github`)이 있으면 그것을 쓴다. 사용하는 플랫폼(GitLab 등)에
  공식 확장이 없으면 그렇다고 알리고 사용자에게 묻는다.
- 확장은 `specify extension search`로 찾고, 공식(spec-kit-core 또는 github/spec-kit 저장소)인지 확인해 알린다.

## 4. 프로젝트 지시가 있으면

프로젝트의 헌법(`.specify/memory/constitution.md`)과 CLAUDE.md도 따른다.
그 내용이 Spec Kit 공식 방식과 충돌하면 사용자에게 알리고 묻는다.

## 5. 컨텍스트 관리 (토큰 절약)

Spec Kit 상태는 모두 파일에 있으므로 대화 기록에 의존하지 않는다. 이 절은 Spec Kit 절차를 바꾸지 않는다.

- 단계가 끝나면 산출물이 파일에 저장됐는지 확인하고 안내한다:
  "저장 완료. /clear 후 `이어서`라고 입력하면 다음 단계부터 진행합니다."
  (specify와 clarify는 묶어서 한 단계로 본다. 명령 실행 도중에는 안내하지 않는다.)
- 사용자가 `이어서`라고 하면 묻지 않고 재개한다.
  1. 활성 기능은 `.specify/feature.json`으로 확인한다. 없으면 git 브랜치(`NNN-이름`)로 `specs/NNN-이름/`을 찾는다.
     재개하려는 기능과 feature.json이 다르면, 명령을 실행하기 전에 feature.json부터 맞춘다.
  2. 파일을 보고 3절 흐름에서 다음 명령을 정한다. tasks.md가 있으면 첫 미완료(`[ ]`) 작업부터.
  3. "002-matching: T-05부터 이어갑니다"처럼 한 줄 알리고 바로 시작한다.
  4. 기능 폴더를 특정할 수 없을 때만 묻는다.
- 재개할 때는 현재 단계에 필요한 파일만 읽는다. 공식 문서(1절) 조회는 절차를 바꿀 때만 한다.
