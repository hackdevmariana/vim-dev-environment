# Vim Cheatsheet

## Modes

| Key | Mode |
|---|---|
| i | Insert before cursor |
| a | Insert after cursor |
| o | Open line below |
| O | Open line above |
| v | Visual mode |
| V | Visual line mode |
| Ctrl + v | Visual block mode |
| Esc | Normal mode |

## Navigation

| Command | Action |
|---|---|
| h | Left |
| j | Down |
| k | Up |
| l | Right |
| w | Next word |
| b | Previous word |
| e | End of word |
| 0 | Start of line |
| $ | End of line |
| gg | First line |
| G | Last line |
| 10G | Go to line 10 |
| % | Matching bracket |

## Editing

| Command | Action |
|---|---|
| x | Delete character |
| dd | Delete line |
| yy | Copy line |
| p | Paste after |
| P | Paste before |
| u | Undo |
| Ctrl + r | Redo |
| cw | Change word |
| ciw | Change inner word |
| dw | Delete word |
| D | Delete to end of line |
| C | Change to end of line |
| J | Join lines |
| . | Repeat last change |

## Search

| Command | Action |
|---|---|
| /text | Search forward |
| ?text | Search backward |
| n | Next result |
| N | Previous result |
| * | Search current word |
| :noh | Clear highlighting |

## Replace

| Command | Action |
|---|---|
| :s/old/new | Replace first occurrence |
| :s/old/new/g | Replace all occurrences in line |
| :%s/old/new/g | Replace throughout file |
| :%s/old/new/gc | Replace with confirmation |

## Buffers

| Command | Action |
|---|---|
| :e file | Open file |
| :ls | List buffers |
| :bnext | Next buffer |
| :bprevious | Previous buffer |
| :bdelete | Close buffer |
| :buffer 2 | Switch to buffer 2 |

## Windows

| Command | Action |
|---|---|
| :split | Horizontal split |
| :vsplit | Vertical split |
| Ctrl + w h | Move left |
| Ctrl + w j | Move down |
| Ctrl + w k | Move up |
| Ctrl + w l | Move right |
| Ctrl + w c | Close window |
| Ctrl + w o | Close other windows |

## Tabs

| Command | Action |
|---|---|
| :tabnew | New tab |
| :tabnext | Next tab |
| :tabprevious | Previous tab |
| :tabclose | Close tab |
| :tabfirst | First tab |
| :tablast | Last tab |

## Folding

| Command | Action |
|---|---|
| za | Toggle fold |
| zo | Open fold |
| zc | Close fold |
| zR | Open all folds |
| zM | Close all folds |

## Macros

| Command | Action |
|---|---|
| qa | Start recording in register a |
| q | Stop recording |
| @a | Execute macro a |
| @@ | Repeat last macro |

## Registers

| Command | Action |
|---|---|
| :registers | List registers |
| "ayy | Copy line to register a |
| "ap | Paste register a |

## Help

| Command | Action |
|---|---|
| :help | General help |
| :help command | Help for command |
| :options | List Vim options |
| :version | Vim version |

