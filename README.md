# dotfiles

Personal dotfiles for **M1 Mac** and **Linux CDEs** (no sudo required).

## What's included

| Area | Config |
|---|---|
| Shell | zsh — aliases, functions, fzf, autosuggestions, syntax highlighting, forgit |
| Editor | vim — vim-plug, gruvbox theme, fzf integration |
| Multiplexer | tmux — Dracula theme, TPM, session restore |
| Git | gitconfig — diff-so-fancy, useful aliases |
| Search | ag (The Silver Searcher) |
| AI tools | Claude Code, Cursor hooks, Codex defaults, RTK, peon-ping |

## Install

```sh
git clone https://github.com/aws5295/dotfiles ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

`install.sh` does the following (no sudo required):

1. Creates symlinks (`~/.zshrc`, `~/.tmux.conf`, `~/.vim`, `~/.gitconfig`, etc.)
2. Clones zsh plugins into `deps/zsh/`
3. Downloads [vim-plug](https://github.com/junegunn/vim-plug) — **plugins install on first `vim` open** (run `:PlugInstall` manually if they don't)
4. Installs [TPM](https://github.com/tmux-plugins/tpm) — **tmux plugins install on first tmux start** after pressing `Ctrl-A + I`
5. Configures AI coding tools:
   - Claude Code settings and peon-ping hooks
   - Cursor peon-ping hooks
   - Codex global guidance, hooks, stable config defaults, and the `cx` launcher
6. On Linux CDEs, installs [herdr-core](https://herdr.dev) (`hc`) into `~/.local/bin` so the Herdr desktop app can open terminals there

If `vim` or `tmux` aren't installed on the machine, those steps are skipped with a warning.

## Prerequisites

**macOS:** [Homebrew](https://brew.sh) must be installed. All other tools are installed automatically from `Brewfile` when you run `install.sh`.

**Linux CDE:** `git` and `curl` must be available. Tool installation via Homebrew is skipped on Linux — install `zsh`, `vim`, `tmux`, and `fzf` via your package manager or CDE provider before running `install.sh`.

## Post-install

**Vim plugins:** Open vim and run `:PlugInstall`, then restart vim.

**Tmux plugins:** Start tmux and press `Ctrl-A + I` to install TPM plugins.

**Codex:** Use `cx` instead of launching `codex` directly when you are in a
cloud desktop or any environment where the shell may start outside the checkout.
It resolves the repository root and runs `codex --cd <root>`.

```sh
# From inside a checkout
cx

# From a cloud desktop home directory, choose a repo under common workspace dirs
cx

# Explicit repo path
cx ~/co/dotfiles
```

The personal agent instructions in `codex/AGENTS.md` are installed as
`~/.codex/AGENTS.md` for Codex and `~/.claude/CLAUDE.md` for Claude. The Codex
copy also includes the local RTK guidance.

## Ona / EFS

Set `EFS_MOUNT_POINT` in your personal Ona secrets, using a directory such as
`/efs-home`. Ona runs the executable `post-start-install.sh` after startup;
this repository delegates that hook to `work/efs-post-start-install.sh`.

For Claude Code, store a `claude setup-token` token as the Ona user secret
`CLAUDE_CODE_OAUTH_TOKEN` (env var). `work/claude-cde-state.sh` runs at install
and post-start and pre-answers the first-run prompts in `~/.claude.json`:
onboarding, theme, folder trust for `/workspaces/*`, and approval of each
checkout's `.mcp.json` servers.

The current EFS allowlist contains only `~/.zsh_history`. The hook migrates an
existing local history file when EFS is empty, preserves a local copy when EFS
already has history, and is safe to run repeatedly. It intentionally does not
share credentials, tool settings, agent databases, or conversation transcripts.

Codex App remote sessions do not run hooks on the local host machine. For remote
sessions, use Codex App notifications or configure notifications from the remote
host itself. Local Codex terminal sessions use the configured `notify` command to
trigger peon-ping when peon-ping is installed.

RTK for Codex is configured through a generated `~/.codex/AGENTS.md` that
includes `~/.codex/RTK.md` with the machine's absolute path. RTK currently
treats Codex as an instruction-based integration, so Codex is told to prefix
shell commands with `rtk`; there is no Codex `PreToolUse` rewrite hook to
configure.

**iTerm2 font:** The tmux Dracula theme uses powerline symbols that require a Nerd Font. After `install.sh` runs, set the font in iTerm2:
> Preferences → Profiles → Text → Font → **JetBrainsMono Nerd Font**

**iTerm2 theme:** Follow the setup instructions at [draculatheme.com/iterm](https://draculatheme.com/iterm) to apply the Dracula color scheme to iTerm2.

## Verification

```sh
# Shell loads cleanly
zsh -i -c "exit"

# Vim plugins installed
vim +PlugStatus +q

# Tmux config loads
tmux new-session -d && tmux kill-server

# Git pager works
git log --oneline

# Codex config and launcher
codex debug models --bundled
cx --print-root
```

## Updating plugins

```sh
# Zsh plugins
cd ~/.dotfiles
for d in deps/zsh/*/*; do git -C "$d" pull; done

# Vim plugins
vim +PlugUpdate +qall

# Tmux plugins
# prefix + U inside tmux
```
