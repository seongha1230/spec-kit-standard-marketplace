# spec-kit-standard (Claude Code 플러그인)

Spec Kit(SDD) 프로젝트에서 Claude Code가
- 공식 문서 방식을 그대로 따르고
- 단계가 끝날 때마다 `/clear` 후 `이어서`로 재개하도록 안내해서 토큰을 아끼게 합니다.

`.specify/` 폴더가 있는 프로젝트에서는 세션이 시작될 때 훅이 스킬을 불러오라고 지시하고,
`.specify/feature.json`(활성 기능)도 함께 알려줍니다. 다른 프로젝트에서는 아무 일도 하지 않습니다.

## 설치

공개 저장소라 GitHub 계정 없이 누구나 설치할 수 있습니다. Claude Code 입력창에서 차례로 실행하세요.

```
/plugin marketplace add seongha1230/spec-kit-standard-marketplace
/plugin install spec-kit-standard@spec-kit-standard
```

| 명령 | 뜻 |
| --- | --- |
| `marketplace add 계정/저장소` | 이 GitHub 저장소를 플러그인 마켓플레이스로 등록합니다 (아직 설치는 안 됨) |
| `install 플러그인@마켓플레이스` | 등록한 마켓플레이스에서 플러그인을 설치합니다. 여기서는 둘 다 이름이 `spec-kit-standard`입니다 |

터미널에서 할 때:

```bash
claude plugin marketplace add seongha1230/spec-kit-standard-marketplace
claude plugin install spec-kit-standard@spec-kit-standard
```

설치 후 Claude Code를 다시 시작(새 세션)하세요.

### 팀 프로젝트에 넣어두기

팀원이 각자 설치하지 않아도 되게, 프로젝트의 `.claude/settings.json`에 아래를 넣고 커밋하세요.
팀원이 그 프로젝트를 Claude Code로 열면 플러그인을 설치할지 물어보고, 수락하면 설치됩니다.

```json
{
  "extraKnownMarketplaces": {
    "spec-kit-standard": {
      "source": { "source": "github", "repo": "seongha1230/spec-kit-standard-marketplace" }
    }
  },
  "enabledPlugins": {
    "spec-kit-standard@spec-kit-standard": true
  }
}
```

### 업데이트

새 버전이 올라오면 각자 실행하세요.

```
/plugin marketplace update spec-kit-standard
```

### 내 컴퓨터에서 바로 시험할 때

```
/plugin marketplace add /이 폴더의/경로
/plugin install spec-kit-standard@spec-kit-standard
```

## 사용

- 단계가 끝나면 Claude가 안내하는 대로 `/clear` → `이어서`
- 수정하려면 `plugins/spec-kit-standard/skills/spec-kit-standard/SKILL.md`를 고치고 버전(`plugin.json`)을 올린 뒤 push하세요. 수정은 저장소 주인만 할 수 있습니다.
