#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
bash "$DOTFILES/work/claude-cde-state.sh" || echo "[warn] Claude CDE state setup failed"
exec bash "$DOTFILES/work/efs-post-start-install.sh"
