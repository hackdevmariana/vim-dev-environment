# Installation Guide

## Requirements

- Linux
- Vim 9.1+
- Git
- Node.js
- npm
- curl

## Clone repository

```bash
git clone https://github.com/USUARIO/vim-dev-environment.git

cd vim-dev-environment
```

## Install dependencies

Ubuntu / Debian:

```bash
sudo apt update

sudo apt install \
    vim \
    git \
    curl \
    fzf \
    ripgrep \
    xclip \
    shellcheck \
    shfmt \
    php-cli
```

For Wayland systems, install wl-clipboard instead of xclip.

## Install configuration

```bash
chmod +x scripts/install.sh

./scripts/install.sh
```

## Install plugins

Open Vim:

```bash
vim
```

Execute:

```vim
:PlugInstall
```

## Configure coc.nvim

```vim 
:CocInstall coc-phpls
:CocInstall coc-tsserver
:CocInstall @yaegassy/coc-volar
:CocInstall coc-sh
:CocInstall @yaegassy/coc-marksman
:CocInstall coc-json
:CocInstall coc-pyright
```

Install the corresponding language servers and external dependencies.

## Verify installation

```bash
vim --version
```

Inside Vim:

```vim
:PlugStatus
:CocInfo
```
