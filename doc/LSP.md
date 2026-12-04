# Language Server Protocol

Language intelligence is provided by coc.nvim.

## Features

- Autocompletion.
- Go to definition.
- Find references.
- Go to implementation.
- Hover documentation.
- Symbol renaming.
- Diagnostics.
- Code formatting.

## Navigation

| Shortcut | Action |
|---|---|
| gd | Go to definition |
| gr | Find references |
| gi | Go to implementation |
| K | Show documentation |
| Space + rn | Rename symbol |
| Space + d | Show diagnostics |
| Space + f | Format document |
| ]g | Next diagnostic |
| [g | Previous diagnostic |

## Extensions

| Language | Extension |
|---|---|
| PHP | coc-phpls |
| TypeScript | coc-tsserver |
| Vue / Nuxt | @yaegassy/coc-volar |
| Bash | coc-sh |
| Markdown | @yaegassy/coc-marksman |
| JSON | coc-json |
| Python | coc-pyright |

## Installation

```vim
:CocInstall coc-phpls
:CocInstall coc-tsserver
:CocInstall @yaegassy/coc-volar
:CocInstall coc-sh
:CocInstall @yaegassy/coc-marksman
:CocInstall coc-json
:CocInstall coc-pyright
```

## Diagnostics

Show diagnostics:

```vim
:CocDiagnostics
```

Check Coc status:

```vim
:CocInfo
```

Restart Coc:

```vim
:CocRestart
```

Update extensions:

```vim
:CocUpdate
```

