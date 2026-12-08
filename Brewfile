# Brewfile — managed by dotfiles/install.sh
# Run manually: brew bundle

# ── GitHub Actions ────────────────────────────────────────────────────────────
brew "act"           # run Actions locally
brew "actionlint"    # lint workflow files

# ── Shell & terminal ──────────────────────────────────────────────────────────
brew "zsh"
brew "tmux"
brew "fzf"
brew "starship"          # cross-shell prompt

# ── Editors ───────────────────────────────────────────────────────────────────
brew "vim"

# ── Search ────────────────────────────────────────────────────────────────────
brew "the_silver_searcher"   # ag
brew "ripgrep"               # rg

# ── Git ───────────────────────────────────────────────────────────────────────
brew "git"
brew "git-delta"             # prettier diffs
brew "diff-so-fancy"         # even prettier diffs (used as git pager in git/gitconfig)
brew "git-lfs"
brew "gh"                    # GitHub CLI
brew "jj"                    # Jujutsu VCS

# ── GNU coreutils (replaces macOS BSD versions) ───────────────────────────────
brew "coreutils"
brew "findutils"
brew "gnu-sed"
brew "grep"
brew "gawk"
brew "gnu-tar"

# ── Linting ───────────────────────────────────────────────────────────────────
brew "shellcheck"    # lint shell scripts

# ── Misc utilities ────────────────────────────────────────────────────────────
brew "bat"                   # cat with syntax highlighting
brew "btop"                  # system monitor (CPU, memory, disk, network)
brew "curl"
brew "d2"                    # text-to-diagram
brew "difftastic"            # syntax-aware diff
brew "dust"                  # intuitive du
brew "fd"                    # friendlier find
brew "jq"
brew "lsd"                   # ls with icons
brew "mosh"                  # remote shell over UDP
brew "procs"                 # modern ps
brew "sd"                    # find & replace CLI
brew "thefuck"               # corrects previous console commands
brew "tree"

# ── AI tools ──────────────────────────────────────────────────────────────────
brew "rtk"                   # token reduction for Claude Code
tap "PeonPing/tap"
brew "peon-ping"             # audio notifications for Claude Code (game voice lines)

# ── Herdr ─────────────────────────────────────────────────────────────────────
brew "herdr"                 # terminal agent multiplexer (TUI)
tap "atlassian/acli"
brew "acli"                  # Atlassian CLI — the Herdr Jira (Postcards) panel shells out to it
cask "herdr-app"             # Herdr desktop app (install.sh adopts a hand-installed Herdr.app first)

# ── Casks ─────────────────────────────────────────────────────────────────────
cask "1password-cli"
cask "codex"                 # OpenAI Codex desktop app and CLI
cask "iterm2"
cask "font-jetbrains-mono-nerd-font"   # required for tmux/powerline symbols to render correctly
