# Neovim 설정

[kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) 을 fork 한 개인 Neovim 설정.

- `origin`: fork (`leo-prnd/kickstart.nvim`), `upstream`: kickstart 원본
- Neovim 0.12+ 필요. 플러그인은 내장 `vim.pack` 으로 관리한다 (lazy.nvim 아님).

## 구조

- `init.lua`: 설정 대부분 (옵션, 키맵, 플러그인)
- `lua/kickstart/plugins/`: kickstart 선택 모듈. `init.lua` 끝의 `require` 로 켠다.
- `lua/custom/plugins/`: 직접 추가하는 플러그인은 여기에 파일로 둔다.
- `nvim-pack-lock.json`: 플러그인 버전 고정. 플러그인을 추가·업데이트하면 함께 커밋한다.
- `docs/keymaps.md`: 단축키 문서. 키맵을 바꾸면 함께 갱신한다.
- `docs/terminal.md`: 함께 쓰는 Ghostty·Claude Code·Raycast 설정 기록 (저장소 밖 파일). Ghostty 설정은 `~/Library/Application Support/com.mitchellh.ghostty/config` 에 있다. 테마(Modus Operandi Tinted)는 Neovim·Ghostty·Claude Code 세 곳을 함께 바꾼다.

## 변경 후 확인

```sh
nvim --headless -c 'qa!'   # 에러 없이 시작되는지
~/.local/share/nvim/mason/bin/stylua .   # Lua 포맷 (.stylua.toml, Mason 이 설치)
```
