#!/usr/bin/env bash

set -euo pipefail

# ==============================================================================
# Vim Dev Environment - Update
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Updating Vim Dev Environment..."

# Actualizar repositorio
git -C "$SCRIPT_DIR" pull --ff-only

# Actualizar plugins
if command -v vim >/dev/null 2>&1; then
    vim -Nu "$HOME/.vimrc" -c 'PlugUpdate' -c 'qa!'
fi

echo ""
echo "Update completed."
echo ""
echo "Remember to run :CocUpdate if you use coc.nvim."

