# Integracion de Git en Vim

La integracion con Git esta proporcionada principalmente por dos plugins:

- vim-fugitive: gestion de repositorios Git desde Vim.
- vim-gitgutter: visualizacion de cambios en el codigo.

El objetivo es poder realizar las operaciones habituales de Git sin abandonar el editor.

## 1. vim-fugitive

vim-fugitive permite trabajar con repositorios Git directamente desde Vim.

### Comandos principales

| Comando | Descripcion |
|---|---|
| `:Git` | Mostrar estado del repositorio |
| `:Git status` | Consultar estado |
| `:Git add %` | Preparar el fichero actual |
| `:Git add -p` | Preparar cambios por bloques |
| `:Git commit` | Crear un commit |
| `:Git push` | Enviar cambios al remoto |
| `:Git pull` | Descargar cambios del remoto |
| `:Git fetch` | Consultar cambios del remoto |
| `:Git log` | Consultar historial |
| `:Git blame` | Consultar autoria |
| `:Gdiffsplit` | Comparar versiones |

### Atajos personalizados

| Atajo | Accion |
|---|---|
| `Espacio + gs` | Mostrar estado Git |
| `Espacio + gd` | Comparar cambios |
| `Espacio + gb` | Consultar Git blame |
| `Espacio + gl` | Consultar historial |

## 2. Consultar el estado del repositorio

Abrir la ventana de estado:

```vim
:Git
```

Esta ventana permite consultar:

- Ficheros modificados.
- Ficheros nuevos.
- Ficheros eliminados.
- Cambios preparados.
- Cambios pendientes de preparar.

Tambien permite realizar operaciones sobre los ficheros utilizando los comandos de Fugitive.

## 3. Preparar cambios

Preparar el fichero actual:

```vim
:Git add %
```

Preparar todos los cambios:

```vim
:Git add -A
```

Preparar cambios de forma interactiva:

```vim
:Git add -p
```

Consultar el estado:

```vim
:Git status
```

## 4. Crear commits

Crear un commit:

```vim
:Git commit
```

Crear un commit con mensaje:

```vim
:Git commit -m "Update project configuration"
```

Consultar los commits:

```vim
:Git log
```

## 5. Sincronizar con el repositorio remoto

Enviar cambios:

```vim
:Git push
```

Descargar cambios:

```vim
:Git pull
```

Consultar actualizaciones sin integrarlas:

```vim
:Git fetch
```

## 6. Comparar cambios

Abrir una comparacion del fichero actual:

```vim
:Gdiffsplit
```

Comparar con HEAD:

```vim
:Gdiffsplit HEAD
```

La comparacion permite visualizar las diferencias entre versiones.

Cerrar la ventana de comparacion:

```vim
:q
```

## 7. Consultar autoria de codigo

Mostrar quien modifico cada linea:

```vim
:Git blame
```

Tambien puedes consultar el historial del repositorio:

```vim
:Git log
```

## 8. vim-gitgutter

vim-gitgutter muestra los cambios de Git directamente en el margen izquierdo del editor.

### Indicadores

| Indicador | Significado |
|---|---|
| `+` | Linea anadida |
| `~` | Linea modificada |
| `-` | Linea eliminada |

### Comandos

| Comando | Descripcion |
|---|---|
| `:GitGutterEnable` | Activar indicadores |
| `:GitGutterDisable` | Desactivar indicadores |
| `:GitGutterToggle` | Alternar indicadores |
| `:GitGutterNextHunk` | Siguiente bloque modificado |
| `:GitGutterPrevHunk` | Bloque anterior |
| `:GitGutterStageHunk` | Preparar bloque actual |
| `:GitGutterUndoHunk` | Deshacer bloque actual |

## 9. Flujo de trabajo recomendado

Un flujo habitual de trabajo seria:

### Consultar el estado

```vim
:Git
```

### Preparar el fichero actual

```vim
:Git add %
```

### Revisar los cambios

```vim
:Gdiffsplit
```

### Crear un commit

```vim
:Git commit
```

### Enviar los cambios

```vim
:Git push
```

## 10. Trabajar con ramas

Consultar las ramas:

```vim
:Git branch
```

Crear una rama:

```vim
:Git switch -c feature/nueva-funcionalidad
```

Cambiar de rama:

```vim
:Git switch main
```

Consultar el estado:

```vim
:Git status
```

## 11. Referencias

- vim-fugitive: https://github.com/tpope/vim-fugitive
- vim-gitgutter: https://github.com/airblade/vim-gitgutter
- Documentacion Git: https://git-scm.com/doc
