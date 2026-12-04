# Vim Dev Environment

Configuracion personal de Vim 9.1 orientada al desarrollo de software y escritura tecnica.

El objetivo es disponer de un entorno de desarrollo ligero, potente y portable, que pueda instalarse facilmente en cualquier equipo con GNU/Linux.

## Caracteristicas

### Lenguajes soportados

- PHP
- JavaScript
- TypeScript
- React
- Vue.js / Nuxt
- Python
- Bash
- Markdown

### Funcionalidades

- Explorador de proyectos mediante NERDTree.
- Busqueda rapida de ficheros con FZF.
- Busqueda de contenido mediante Ripgrep.
- Integracion con Git mediante Fugitive.
- Indicadores de cambios Git mediante GitGutter.
- Autocompletado inteligente mediante coc.nvim.
- Navegacion entre definiciones y referencias.
- Deteccion de errores y diagnosticos.
- Corrector ortografico para Markdown.
- Terminal integrada.
- Configuracion especifica para cada lenguaje.
- Soporte para raton y portapapeles del sistema.
- Persistencia del historial de deshacer.
- Configuracion de ventanas y multiples buffers.

## Estructura del proyecto

```text
vim-dev-environment/
|
+-- README.md
+-- vimrc
|
+-- ftplugin/
|   +-- php.vim
|   +-- typescript.vim
|   +-- javascript.vim
|   +-- sh.vim
|   +-- python.vim
|   +-- markdown.vim
|
+-- doc/
|   +-- INSTALLATION.md
|   +-- PLUGINS.md
|   +-- KEYBOARD-SHORTCUTS.md
|   +-- VIM-CHEATSHEET.md
|   +-- MARKDOWN.md
|   +-- GIT.md
|   +-- LSP.md
|   +-- TROUBLESHOOTING.md
|
+-- scripts/
|   +-- install.sh
|   +-- update.sh
|
+-- LICENSE
```

## Requisitos

- GNU/Linux.
- Vim 9.1 o superior.
- Git.
- Node.js y npm.
- vim-plug.
- FZF.
- Ripgrep.

Herramientas adicionales segun el lenguaje:

- PHP CLI.
- ShellCheck.
- shfmt.
- Prettier.
- ESLint.
- xclip o wl-clipboard para integracion con el portapapeles.

## Instalacion rapida

### 1. Clonar el repositorio

```bash
git clone https://github.com/hackdevmariana/vim-dev-environment.git
```

### 2. Entrar en el directorio

```bash
cd vim-dev-environment
```

### 3. Ejecutar el instalador

```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

El instalador preparara la configuracion de Vim y los directorios necesarios.

### 4. Abrir Vim

```bash
vim
```

### 5. Instalar los plugins

Desde Vim ejecutar:

```vim
:PlugInstall
```

### 6. Instalar las extensiones de coc.nvim

```vim
:CocInstall coc-phpls
:CocInstall coc-tsserver
:CocInstall @yaegassy/coc-volar
:CocInstall coc-sh
:CocInstall @yaegassy/coc-marksman
:CocInstall coc-json
:CocInstall coc-pyright
```

Consultar la documentacion de instalacion para conocer los requisitos adicionales de cada servidor de lenguaje.

## Plugins incluidos

| Plugin | Funcionalidad |
|---|---|
| NERDTree | Explorador de proyectos |
| vim-rooter | Deteccion de la raiz del proyecto |
| fzf.vim | Busqueda de ficheros |
| vim-fugitive | Integracion con Git |
| vim-gitgutter | Indicadores de cambios Git |
| vim-commentary | Comentar y descomentar codigo |
| vim-surround | Manipulacion de delimitadores |
| coc.nvim | Autocompletado y funcionalidades LSP |
| vim-markdown | Soporte avanzado para Markdown |
| vim-pencil | Escritura y edicion de textos |
| tabular | Alineacion de texto y tablas |
| vim-airline | Barra de estado |

## Atajos principales

La tecla lider (Leader) esta configurada como espacio.

| Atajo | Accion |
|---|---|
| F2 | Mostrar u ocultar NERDTree |
| Space + e | Abrir NERDTree |
| Space + ff | Buscar ficheros |
| Space + fg | Buscar contenido |
| Space + fb | Buscar buffers |
| Space + gs | Mostrar estado Git |
| Space + gd | Comparar cambios Git |
| Space + gb | Consultar Git blame |
| Space + gl | Consultar historial Git |
| Space + w | Guardar fichero |
| Space + q | Salir |
| Space + x | Guardar y salir |
| Space + t | Abrir terminal |
| Space + n | Siguiente buffer |
| Space + p | Buffer anterior |
| Space + bd | Cerrar buffer |
| gd | Ir a definicion |
| gr | Buscar referencias |
| gi | Ir a implementacion |
| K | Mostrar documentacion contextual |
| Space + rn | Renombrar simbolo |
| Space + f | Formatear documento |
| Space + d | Mostrar diagnosticos |
| Space + h | Limpiar resaltado de busqueda |

## Configuracion por lenguaje

El directorio `ftplugin/` contiene configuraciones especificas para cada lenguaje.

| Fichero | Lenguaje |
|---|---|
| php.vim | PHP |
| typescript.vim | TypeScript |
| javascript.vim | JavaScript y React |
| sh.vim | Bash |
| python.vim | Python |
| markdown.vim | Markdown |

Estas configuraciones permiten establecer reglas particulares de indentacion, formato, comprobacion de sintaxis y atajos.

## Documentacion

La documentacion completa esta organizada en los siguientes documentos:

| Documento | Descripcion |
|---|---|
| [INSTALLATION.md](doc/INSTALLATION.md) | Instalacion en nuevos equipos |
| [PLUGINS.md](doc/PLUGINS.md) | Documentacion y comandos de los plugins |
| [KEYBOARD-SHORTCUTS.md](doc/KEYBOARD-SHORTCUTS.md) | Atajos de teclado |
| [VIM-CHEATSHEET.md](doc/VIM-CHEATSHEET.md) | Chuleta general de Vim |
| [MARKDOWN.md](doc/MARKDOWN.md) | Edicion y escritura en Markdown |
| [GIT.md](doc/GIT.md) | Integracion con Git |
| [LSP.md](doc/LSP.md) | Autocompletado y servidores de lenguaje |
| [TROUBLESHOOTING.md](doc/TROUBLESHOOTING.md) | Problemas frecuentes y soluciones |

## Mantenimiento

### Actualizar plugins

Desde Vim:

```vim
:PlugUpdate
```

### Comprobar el estado de los plugins

```vim
:PlugStatus
```

### Actualizar coc.nvim

```vim
:CocUpdate
```

### Actualizar el repositorio

```bash
git pull
```

### Consultar la version de Vim

```bash
vim --version
```

## Filosofia del proyecto

Este proyecto busca mantener un entorno de desarrollo:

- Ligero y rapido.
- Basado en terminal.
- Portable entre equipos con GNU/Linux.
- Compatible con Vim clasico.
- Adaptado a diferentes lenguajes de programacion.
- Facil de mantener y ampliar.
- Documentado para facilitar su uso diario.

La configuracion pretende ofrecer una experiencia de desarrollo similar a la de un IDE moderno, manteniendo la flexibilidad, velocidad y filosofia de Vim.

## Versionado

El proyecto utiliza versionado mediante etiquetas Git.

Version inicial prevista:

```text
v1.0.0
```

Los cambios importantes se documentaran mediante commits y nuevas versiones.

## Licencia

MIT License.
