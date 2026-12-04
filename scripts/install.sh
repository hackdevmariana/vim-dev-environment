#!/usr/bin/env bash

set -euo pipefail

# ==============================================================================
# Vim Dev Environment - Installer
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

VIM_DIR="$HOME/.vim"
FTPLUGIN_DIR="$VIM_DIR/ftplugin"

echo "=========================================="
echo " Installing Vim Dev Environment"
echo "=========================================="

# Comprobar Vim
if ! command -v vim >/dev/null 2>&1; then
    echo "ERROR: Vim is not installed."
    exit 1
fi

echo "Vim version:"
vim --version | head -1

# Crear directorios
mkdir -p "$VIM_DIR"
mkdir -p "$FTPLUGIN_DIR"
mkdir -p "$VIM_DIR/undo"
mkdir -p "$VIM_DIR/swap"
mkdir -p "$VIM_DIR/plugged"

# Copia de seguridad
if [ -e "$HOME/.vimrc" ] && [ ! -L "$HOME/.vimrc" ]; then
    BACKUP="$HOME/.vimrc.backup.$(date +%Y%m%d%H%M%S)"
    cp "$HOME/.vimrc" "$BACKUP"
    echo "Previous vimrc backed up to: $BACKUP"
fi

# Enlazar vimrc
ln -sfn "$SCRIPT_DIR/vimrc" "$HOME/.vimrc"

# Enlazar configuraciones por lenguaje
for file in "$SCRIPT_DIR"/ftplugin/*.vim; do
    [ -e "$file" ] || continue
    ln -sfn "$file" "$FTPLUGIN_DIR/$(basename "$file")"
done

# Instalar vim-plug si no existe
if [ ! -f "$VIM_DIR/autoload/plug.vim" ]; then
    mkdir -p "$VIM_DIR/autoload"

    curl -fLo "$VIM_DIR/autoload/plug.vim" \
        --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

echo ""
echo "=========================================="
echo " Installation completed"
echo "=========================================="

echo ""
echo "Next steps:"
echo "1. Open Vim: vim"
echo "2. Install plugins: :PlugInstall"
echo "3. Configure coc.nvim extensions"
echo ""

