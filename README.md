# spec-kit-standard (Claude Code 플러그인)

Spec Kit(SDD) 프로젝트에서 Claude Code가
- 공식 문서 방식을 그대로 따르고
- 단계가 끝날 때마다 `/clear` 후 `이어서`로 재개하도록 안내해서 토큰을 아끼게 합니다.

`.specify/` 폴더가 있는 프로젝트에서는 세션이 시작될 때 훅이 스킬을 불러오라고 지시하고,
`.specify/feature.json`(활성 기능)도 함께 알려줍니다. 다른 프로젝트에서는 아무 일도 하지 않습니다.

## 설치

저장소(GitHub/GitLab)에 이 폴더를 올린 뒤, Claude Code에서:

```
/plugin marketplace add <저장소 주소>
/plugin install spec-kit-standard@spec-kit-standard
```

내 컴퓨터에서 바로 시험할 때:

```
/plugin marketplace add /이 폴더의/경로
/plugin install spec-kit-standard@spec-kit-standard
```

설치 후 Claude Code를 다시 시작하세요.

## 사용

- 단계가 끝나면 Claude가 안내하는 대로 `/clear` → `이어서`
- 수정하려면 `plugins/spec-kit-standard/skills/spec-kit-standard/SKILL.md`를 고치고 버전(`plugin.json`)을 올리세요.
