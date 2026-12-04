# Markdown Editing Guide

## Features

The Vim environment includes:

- Markdown syntax highlighting.
- Heading folding.
- Table of contents generation.
- Spell checking.
- Word wrapping.
- Text editing improvements.

## Spell checking

Enable spell checking:

```vim
:set spell
```

Configure Spanish and English:

```vim
:set spelllang=es,en
```

Toggle spell checking:

```vim
:set spell!
```

Navigate spelling errors:

```vim
]s
[s
```

Correct word:

```vim
z=
```

Add word to dictionary:

```vim
zg
```

## Folding

| Command | Action |
|---|---|
| za | Toggle section |
| zo | Open section |
| zc | Close section |
| zR | Open all sections |
| zM | Close all sections |

## Table of contents

Open document TOC:

```vim
:Toc
```

Insert TOC:

```vim
:InsertToc
```

## Text formatting

| Command | Action |
|---|---|
| gqap | Format paragraph |
| gqG | Format until end of file |
| vip | Select paragraph |
| V | Select current line |

## Markdown tables

The Tabular plugin provides text alignment.

Example:

```vim
:Tabularize /|
```

## Useful options

```vim
:set wrap
:set linebreak
:set spell
:set spelllang=es,en
:set conceallevel=2
```

