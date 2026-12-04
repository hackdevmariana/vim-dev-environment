# Git Integration

Git integration is provided by vim-fugitive and vim-gitgutter.

## Basic commands

| Command | Description |
|---|---|
| :Git | Git status |
| :Git status | Repository status |
| :Git add % | Stage current file |
| :Git add -p | Stage selected changes |
| :Git commit | Create commit |
| :Git push | Push changes |
| :Git pull | Pull changes |
| :Git log | Show history |
| :Git blame | Show line authorship |

## Diff

Compare current file:

```vim
:Gdiffsplit
```

Compare staged changes:

```vim
:Gdiffsplit HEAD
```

## Git status window

Open:

```vim
:Git
```

Navigate through the status window and use the available Fugitive mappings.

## GitGutter

GitGutter displays changes in the sign column.

- Added lines.
- Modified lines.
- Deleted lines.

Useful commands:

```vim
:GitGutterToggle
:GitGutterNextHunk
:GitGutterPrevHunk
```

