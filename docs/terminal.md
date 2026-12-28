# 터미널 환경 (Ghostty + Claude Code)

이 Neovim 설정과 함께 쓰는 Ghostty·Claude Code·Raycast 설정 기록. 이 파일들은 저장소 밖에 있어 커밋되지 않는다. 바꾸면 이 문서를 함께 갱신한다.

## 작업 방식

작업 하나 = git worktree 하나 = Ghostty 탭 하나.

- 탭 안에서 왼쪽은 `nvim`, 오른쪽은 Claude (`<leader>ac`, claudecode.nvim 이 Ghostty split 으로 띄운다).
- 진행 중인 작업 목록은 `git worktree list`, 할 일은 Jira 가 맡는다.
- Ghostty 를 다시 켜면 탭·split·작업 디렉터리가 복원된다. 프로세스는 복원되지 않으니 `nvim` 을 다시 열고 `<leader>aC` 로 Claude 대화를 이어 간다.

## Ghostty

설정 파일: `~/Library/Application Support/com.mitchellh.ghostty/config`

- `~/.config/ghostty/config` 가 아니다. 이 경로를 읽는 도구(cmux, Raycast 확장의 Edit Ghostty Config 등)는 이 설정을 못 본다.
- 바꾼 뒤 `ghostty +validate-config` 로 확인하고, Ghostty 에서 `cmd+shift+,` 로 다시 읽는다.

추가한 설정:

| 설정 | 이유 |
|---|---|
| `window-save-state = always` | 재시작 시 창·탭·split·작업 디렉터리 복원 (macOS 전용, `cmd+q` 로 종료해야 저장된다) |
| `theme = Modus Operandi Tinted` | Neovim 테마와 맞춤 |
| `keybind = super+shift+r=prompt_tab_title` | 탭 이름 고정. 셸·Claude Code 가 보내는 제목보다 우선한다. 빈 이름을 넣으면 풀린다 |

단축키:

| 키 | 동작 |
|---|---|
| `cmd+t` / `cmd+1~9` | 새 탭 / n 번째 탭 |
| `cmd+shift+r` | 탭 이름 고정 |
| `cmd+shift+\` | 모든 탭 보기 (macOS 기본) |
| `cmd+shift+,` | 설정 다시 읽기 |
| `cmd+shift+p` | 명령 팔레트 |

폰트: D2Coding. Nerd Font 아이콘은 쓰지 않는다 (Neovim `vim.g.have_nerd_font = false`). neo-tree 는 이 값과 상관없이 Nerd Font 글자를 쓰므로 `lua/kickstart/plugins/neo-tree.lua` 에서 일반 유니코드 기호(폴더 `▸`/`▾`, git 상태 `M`·`A`·`U` 등)로 바꿔 두었다. Symbols Nerd Font 는 설치돼 있어 Ghostty `font-codepoint-map` 이 쓰지만, 다른 플러그인이 아이콘을 남겨도 깨지지 않게 하는 용도일 뿐이다.

macOS 판 Ghostty 에는 세로 탭이 없다 (`gtk-tabs-location` 은 Linux 전용).

## 테마 (세 곳을 맞춘다)

눈 피로 때문에 대비가 높은 라이트 테마 **Modus Operandi Tinted** 를 쓴다. 색을 바꿀 때는 세 곳을 함께 바꾼다.

| 곳 | 설정 |
|---|---|
| Neovim | `init.lua` 의 `modus-themes.nvim` (`variants = { modus_operandi = 'tinted' }`) |
| Ghostty | `theme = Modus Operandi Tinted` |
| Claude Code | 커스텀 테마 `~/.claude/themes/modus-operandi-tinted.json` |

- 배경 `#fbf7f0`, 글자 `#000000`.
- Neovim 마크다운 코드는 원작(Emacs) Modus 의도를 따른다: 코드 블록 배경 `#efe9dd`, 인라인 코드 `#00603f` 에 배경 없음. Neovim 포트가 이걸 빠뜨려서 `on_highlights` 로 덮어쓴다.

## Claude Code

| 파일 | 내용 |
|---|---|
| `~/.claude/settings.json` | `"preferredNotifChannel": "auto"`: 다른 탭의 Claude 가 입력을 기다리면 Ghostty 데스크톱 알림 (기본값을 명시한 것) |
| `~/.claude/themes/modus-operandi-tinted.json` | 커스텀 테마. `base` 는 `light-ansi` (Ghostty 색을 따름), `overrides` 에 Modus 팔레트 값 63 개 |

- 테마는 `/theme` 에서 고른다. 테마 폴더를 Claude Code 가 지켜보고 있어 파일을 고치면 바로 반영된다.
- 색 이름 목록과 형식: https://code.claude.com/docs/en/terminal-config (Create a custom theme)
- 인라인 코드·코드 블록 전용 색 이름은 없다. 인라인 코드가 `permission` 색을 따른다는 추정이 있지만 확인하지 않았다.
- 터미널 제목을 끄려면 환경변수 `CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1` (쓰지 않는 중).

## Claude Code 구성 정리 (2026-12-28)

스킬·플러그인·MCP 가 많아지면 스킬 설명이 잘려 자동으로 불리지 않고, 비슷한 도구가 겹쳐 엉뚱한 것이 골라진다. 그래서 **최근 4주 동안 실제로 쓴 것만** 남겼다. 사용 여부는 `~/.claude/history.jsonl` 의 `/스킬명` 입력과 `~/.claude/projects/**/*.jsonl` 대화 기록의 도구 호출로 셌다 (대화 기록은 최근 몇 주치만 남는다).

| 구분 | 전 → 후 | 남은 것 |
|---|---|---|
| 전역 스킬 (`~/.claude/skills`) | 약 60 → 9 | 회사 저장소에서 링크한 업무 스킬만 |
| 플러그인 | 12 → 6 | slack, atlassian, datadog, figma, pyright-lsp, lua-lsp |
| MCP (직접 등록) | 9 → 3 | sentry, notion, figma-remote-mcp |

제거한 것과 이유:

- **gstack** (스킬 28 개): 대부분 한 번도 안 씀. 링크를 지우고 원본 폴더는 휴지통으로 옮겼다.
- **오래되거나 일회성인 스킬**: 새 버전으로 대체됐거나 특정 작업용이던 것. 링크로 걸린 것은 원본 저장소에 남아 있다.
- **플러그인**: sentry (같은 Sentry 를 MCP 로 따로 씀), context7 (미사용·미로그인), swift-lsp (Swift 코드 없음), browser-use (Claude in Chrome 과 겹침), skill-creator, gitkraken-hooks (도구 호출마다 `gk` 실행).
- **MCP**: serena, image-viewer (미사용), playwright (Claude in Chrome 으로 대체), github (`gh` CLI 를 훨씬 많이 씀), 폴더별로 켜지던 예전 Figma 데스크톱 서버와 중복 notion.
- 기타: 상위 폴더에 있던 공용 `CLAUDE.md` (저장소별 규칙과 충돌), 쓰지 않는 개인 명령, 잡동사니 파일.

되돌리기:

- 스킬: `ln -s <원본 스킬 폴더> ~/.claude/skills/<이름>`. 직접 만든 스킬 폴더는 휴지통에서 꺼낸다.
- 플러그인: `/plugin` 화면에서 다시 설치.
- MCP: `claude mcp add` 로 다시 등록.

claude.ai 계정의 커넥터(Google Drive 등)는 여기서 관리하지 않는다. 로그인 안 된 커넥터는 claude.ai 설정 → Connectors 에서 끈다.

## `~/Workspace` 정리 (2026-12-28)

작업 하나 = worktree 하나로 일하다 보니 worktree 와 오래된 사본이 쌓였다. 항목 약 110 개 → 16 개 (업무 저장소 14 개 + 메모 2 개), worktree 약 100 개를 정리했다.

원칙:

- **지우지 않고 휴지통으로 옮긴다.** 커밋 안 된 변경·로컬에만 있는 커밋도 휴지통에서 되살릴 수 있다. 며칠 써 보고 비운다.
- **worktree 는 PR 이 머지(또는 닫힘)됐거나 기본 브랜치에 이미 들어갔고, 커밋 안 된 변경이 없는 것만** 지운다. 판정은 `gh pr list --state merged --author @me` 와 `git merge-base --is-ancestor`. 브랜치는 남긴다.
- **실행 중인 프로세스가 쓰는 폴더는 건너뛴다.** `lsof -a -d cwd -Fn` 로 각 프로세스의 현재 폴더를 모아 대조한다. Claude 세션이 잠근 worktree(`git worktree list` 의 `locked`)도 건너뛴다.
- 서브모듈이 있는 worktree 는 `git worktree remove` 가 거부한다. `--force` 대신 변경이 없는지 확인한 뒤 폴더를 휴지통으로 옮기고 `git worktree prune` 한다.
- 업무 도구가 따로 관리하는 worktree(내용이 master 에 들어가도 늘 "커밋 안 됨"으로 보이는 것)는 git 상태로 판단하지 않고 그 도구의 정리 기능에 맡긴다.
- 지우거나 이름을 바꾸기 전에 **그 경로를 참조하는 곳**을 찾는다: `~/.claude` 의 스킬 링크, 업무 도구 설정 파일, `~/.zshrc`, Orca 저장소 등록, Claude 대화 기록 폴더(`~/.claude/projects/-Users-...`). 원격 저장소 이름과 다른 폴더 이름은 팀 문서·스킬의 경로와 어긋나므로 바꾸지 않는다.
- 비밀번호·DB 덤프로 보이는 파일은 열지 않고 옮겼다. 셸 설정에 평문으로 있던 API 키도 지웠다. 비밀값은 비밀번호 관리자에 둔다.

## Raycast

Ghostty 탭 목록을 띄우는 용도. `brew install --cask raycast` 로 설치했다.

- Store 의 **Ghostty** 확장 (https://www.raycast.com/jarry_chung/ghostty) 의 **Search Ghostty Tabs**: 모든 탭·split 을 제목·작업 디렉터리·실행 중인 프로세스로 검색해 이동한다. Ghostty 1.4 의 AppleScript 를 쓴다.
- 단축키는 Raycast 설정 → Extensions → Ghostty → Search Ghostty Tabs 의 Hotkey 에서 지정한다. `cmd+shift+t` 는 Ghostty 의 탭 되살리기와 겹치니 피한다.
- 확장 UI 는 아쉬운 점이 있어 나중에 직접 고쳐 볼 생각이다. 소스: `raycast/extensions` 저장소의 `extensions/ghostty`.

## 검토했지만 쓰지 않은 것

- **tmux**: Ghostty 를 꺼도 프로세스가 살아 있지만, claudecode.nvim 의 Ghostty split 연동을 포기해야 한다. 복원이 귀찮아지면 다시 검토한다.
- **persistence.nvim**: Neovim 세션 복원. 효과가 애매해서 보류했다.
- **Macterm, cmux 등 Ghostty 기반 앱**: 세로 탭 사이드바가 있지만 사용자층이 작아서 쓰지 않는다.
