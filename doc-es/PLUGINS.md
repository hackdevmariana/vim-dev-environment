# Guia de plugins de Vim

Este documento recoge los plugins instalados en Vim Dev Environment, sus funcionalidades y los comandos mas utiles para trabajar con ellos.

## 1. NERDTree

Explorador de directorios y ficheros integrado en Vim.

### Comandos principales

| Comando | Descripcion |
|---|---|
| `:NERDTree` | Abrir explorador |
| `:NERDTreeToggle` | Mostrar u ocultar explorador |
| `:NERDTreeFind` | Localizar el fichero actual |
| `:NERDTreeClose` | Cerrar explorador |
| `:NERDTreeRefreshRoot` | Actualizar directorio raiz |

### Navegacion dentro del explorador

| Tecla | Accion |
|---|---|
| `Enter` | Abrir fichero o expandir directorio |
| `o` | Abrir fichero |
| `t` | Abrir en una pestana nueva |
| `i` | Abrir en division horizontal |
| `s` | Abrir en division vertical |
| `m` | Menu de operaciones |
| `r` | Actualizar directorio |
| `R` | Actualizar directorio raiz |
| `I` | Mostrar u ocultar archivos ocultos |
| `?` | Mostrar ayuda |

### Recomendaciones

- Utilizar `F2` para mostrar u ocultar el explorador.
- Trabajar desde la raiz del proyecto.
- Utilizar `:NERDTreeFind` para localizar rapidamente el fichero actual.

## 2. vim-rooter

Detecta automaticamente la raiz de un proyecto.

Puede utilizar diferentes marcadores:

- `.git`
- `package.json`
- `composer.json`
- `pyproject.toml`

### Funcionalidad

Cuando se abre un fichero perteneciente a un proyecto, vim-rooter puede cambiar el directorio de trabajo al directorio raiz detectado.

Esto facilita el uso de FZF, Ripgrep y otros comandos.

## 3. FZF

Buscador difuso de ficheros y contenido.

Permite localizar rapidamente ficheros dentro de proyectos grandes.

### Comandos principales

| Comando | Descripcion |
|---|---|
| `:Files` | Buscar ficheros |
| `:Buffers` | Buscar buffers abiertos |
| `:Rg texto` | Buscar texto en el proyecto |
| `:Lines` | Buscar lineas en buffers |
| `:History` | Consultar historial de ficheros |
| `:Commands` | Buscar comandos disponibles |

### Atajos personalizados

| Atajo | Accion |
|---|---|
| `Espacio + ff` | Buscar ficheros |
| `Espacio + fb` | Buscar buffers |
| `Espacio + fg` | Buscar contenido |

### Ejemplos

Buscar un componente:

```vim
:Files
```

Buscar una funcion:

```vim
:Rg nombreFuncion
```

Buscar una palabra en todo el proyecto:

```vim
:Rg palabra
```

## 4. vim-fugitive

Integracion de Git dentro de Vim.

Permite gestionar repositorios sin abandonar el editor.

### Comandos principales

| Comando | Descripcion |
|---|---|
| `:Git` | Abrir estado del repositorio |
| `:Git status` | Consultar estado |
| `:Git add %` | Preparar el fichero actual |
| `:Git add -p` | Preparar cambios por bloques |
| `:Git commit` | Crear commit |
| `:Git push` | Enviar cambios |
| `:Git pull` | Descargar cambios |
| `:Git log` | Consultar historial |
| `:Git blame` | Consultar autoria |
| `:Gdiffsplit` | Comparar versiones |

### Atajos personalizados

| Atajo | Accion |
|---|---|
| `Espacio + gs` | Estado Git |
| `Espacio + gd` | Comparar cambios |
| `Espacio + gb` | Consultar Git blame |
| `Espacio + gl` | Consultar historial |

### Ejemplo de flujo de trabajo

Consultar el estado:

```vim
:Git
```

Preparar el fichero actual:

```vim
:Git add %
```

Crear un commit:

```vim
:Git commit
```

Enviar cambios:

```vim
:Git push
```

## 5. vim-gitgutter

Muestra los cambios realizados respecto a la ultima version confirmada en Git.

Los indicadores aparecen en el margen izquierdo del editor.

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
| `:GitGutterPrevHunk` | Bloque modificado anterior |
| `:GitGutterStageHunk` | Preparar bloque actual |
| `:GitGutterUndoHunk` | Deshacer bloque actual |

## 6. vim-commentary

Permite comentar y descomentar codigo rapidamente.

### Comandos

| Comando | Descripcion |
|---|---|
| `gcc` | Comentar o descomentar linea |
| `gc` | Comentar seleccion |
| `gc3j` | Comentar tres lineas hacia abajo |
| `gcap` | Comentar parrafo |

El tipo de comentario se adapta al lenguaje del fichero.

## 7. vim-surround

Facilita la manipulacion de delimitadores.

Permite trabajar con:

- Comillas simples.
- Comillas dobles.
- Parentesis.
- Corchetes.
- Llaves.
- Etiquetas HTML.

### Comandos

| Comando | Descripcion |
|---|---|
| `ysiw"` | Rodear palabra con comillas dobles |
| `cs"'` | Cambiar comillas dobles por simples |
| `ds"` | Eliminar comillas dobles |
| `yss)` | Rodear una linea con parentesis |
| `cs)]` | Cambiar parentesis por corchetes |

## 8. coc.nvim

Proporciona funcionalidades de autocompletado e integracion con servidores de lenguaje.

### Funcionalidades

- Autocompletado.
- Navegacion a definiciones.
- Busqueda de referencias.
- Navegacion a implementaciones.
- Documentacion contextual.
- Renombrado de simbolos.
- Diagnosticos.
- Formateo de codigo.

### Comandos principales

| Comando | Descripcion |
|---|---|
| `:CocInfo` | Informacion de coc.nvim |
| `:CocList extensions` | Listar extensiones |
| `:CocList diagnostics` | Consultar diagnosticos |
| `:CocRestart` | Reiniciar servicio |
| `:CocInstall nombre` | Instalar extension |
| `:CocUninstall nombre` | Desinstalar extension |
| `:CocUpdate` | Actualizar extensiones |

### Extensiones recomendadas

| Lenguaje | Extension |
|---|---|
| PHP | `coc-phpls` |
| TypeScript | `coc-tsserver` |
| Vue / Nuxt | `@yaegassy/coc-volar` |
| Bash | `coc-sh` |
| Markdown | `@yaegassy/coc-marksman` |
| JSON | `coc-json` |
| Python | `coc-pyright` |

### Navegacion

| Atajo | Accion |
|---|---|
| `gd` | Ir a definicion |
| `gr` | Buscar referencias |
| `gi` | Ir a implementacion |
| `K` | Mostrar documentacion |
| `Espacio + rn` | Renombrar simbolo |
| `Espacio + d` | Mostrar diagnosticos |
| `Espacio + f` | Formatear documento |
| `]g` | Siguiente diagnostico |
| `[g` | Diagnostico anterior |

## 9. vim-markdown

Amplia las funcionalidades de Vim para trabajar con Markdown.

### Funcionalidades

- Resaltado de sintaxis.
- Plegado de secciones.
- Navegacion por encabezados.
- Generacion de tablas de contenidos.
- Soporte para enlaces y listas.

### Comandos

| Comando | Descripcion |
|---|---|
| `:Toc` | Mostrar tabla de contenidos |
| `:InsertToc` | Insertar tabla de contenidos |

## 10. vim-pencil

Mejora la experiencia de escritura y edicion de textos.

Esta especialmente orientado a:

- Markdown.
- Documentacion.
- Textos largos.
- Parrafos.
- Escritura tecnica.

## 11. tabular

Permite alinear texto mediante separadores.

Especialmente util para tablas Markdown.

### Ejemplo

Antes:

```text
| Nombre | Edad | Ciudad |
| Juan | 30 | Madrid |
| Ana | 25 | Sevilla |
```

Ejecutar:

```vim
:Tabularize /|
```

Permite alinear las columnas de la tabla.

## 12. vim-airline

Mejora la barra de estado de Vim.

Muestra informacion como:

- Modo actual.
- Nombre del fichero.
- Rama Git.
- Tipo de fichero.
- Estado de modificacion.
- Posicion del cursor.

## 13. Gestion general de plugins

Instalar plugins:

```vim
:PlugInstall
```

Actualizar plugins:

```vim
:PlugUpdate
```

Eliminar plugins que ya no aparecen en la configuracion:

```vim
:PlugClean
```

Consultar estado:

```vim
:PlugStatus
```

Actualizar extensiones de coc.nvim:

```vim
:CocUpdate
```

## 14. Referencias

- NERDTree: https://github.com/preservim/nerdtree
- vim-rooter: https://github.com/airblade/vim-rooter
- FZF: https://github.com/junegunn/fzf
- vim-fugitive: https://github.com/tpope/vim-fugitive
- vim-gitgutter: https://github.com/airblade/vim-gitgutter
- vim-commentary: https://github.com/tpope/vim-commentary
- vim-surround: https://github.com/tpope/vim-surround
- coc.nvim: https://github.com/neoclide/coc.nvim
- vim-markdown: https://github.com/preservim/vim-markdown
- vim-pencil: https://github.com/preservim/vim-pencil
- tabular: https://github.com/godlygeek/tabular
- vim-airline: https://github.com/vim-airline/vim-airline

