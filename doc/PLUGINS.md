# Vim Plugins Guide

## NERDTree

Project file explorer.

### Commands

| Command | Description |
|---|---|
| :NERDTree | Open explorer |
| :NERDTreeToggle | Toggle explorer |
| :NERDTreeFind | Locate current file |
| :NERDTreeClose | Close explorer |

### Navigation

| Key | Action |
|---|---|
| Enter | Open file / expand directory |
| o | Open |
| t | Open in new tab |
| i | Open horizontal split |
| s | Open vertical split |
| m | File operations menu |
| r | Refresh directory |

## FZF

Fuzzy file finder.

| Command | Description |
|---|---|
| :Files | Find files |
| :Buffers | Find open buffers |
| :Rg text | Search text |
| :Lines | Search buffer lines |
| :History | File history |

## Fugitive

Git integration.

| Command | Description |
|---|---|
| :Git | Git status |
| :Git add % | Add current file |
| :Git commit | Create commit |
| :Git push | Push changes |
| :Git pull | Pull changes |
| :Git blame | Show file history |
| :Gdiffsplit | Compare changes |
| :Git log | Show commit history |

## vim-commentary

| Command | Description |
|---|---|
| gcc | Comment current line |
| gc | Comment selection |
| gc3j | Comment three lines |

## vim-surround

| Command | Description |
|---|---|
| ysiw" | Surround word with quotes |
| cs"' | Change double quotes to single quotes |
| ds" | Delete surrounding quotes |
| yss) | Surround line with parentheses |

## vim-gitgutter

Displays Git changes in the sign column.

| Command | Description |
|---|---|
| :GitGutterEnable | Enable indicators |
| :GitGutterDisable | Disable indicators |
| :GitGutterToggle | Toggle indicators |
| :GitGutterNextHunk | Next changed block |
| :GitGutterPrevHunk | Previous changed block |

## coc.nvim

Language server integration.

| Command | Description |
|---|---|
| :CocInfo | Show Coc information |
| :CocList extensions | List extensions |
| :CocList diagnostics | Show diagnostics |
| :CocRestart | Restart Coc |
| :CocInstall name | Install extension |
| :CocUpdate | Update extensions |

## vim-markdown

Markdown editing.

| Command | Description |
|---|---|
| :Toc | Open document table of contents |
| :InsertToc | Insert table of contents |

## vim-airline

Status line customization.

Provides information about:

- Current mode.
- Current file.
- File format.
- Git branch.
- Modified buffers.
- Cursor position.

