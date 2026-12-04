# Guia de instalacion

Esta guia explica como instalar Vim Dev Environment en un equipo Linux desde cero.

## 1. Requisitos

### Software necesario

- Linux.
- Vim 9.1 o superior.
- Git.
- Node.js.
- npm.
- curl.
- FZF.
- Ripgrep.

### Herramientas adicionales

| Herramienta | Uso |
|---|---|
| PHP CLI | Desarrollo PHP |
| ShellCheck | Analisis estatico de Bash |
| shfmt | Formateo de Bash |
| Prettier | Formateo de codigo |
| ESLint | Analisis de JavaScript y TypeScript |
| xclip | Portapapeles en X11 |
| wl-clipboard | Portapapeles en Wayland |

## 2. Instalar dependencias

En Ubuntu o Debian:

```bash
sudo apt update

sudo apt install \
    vim \
    git \
    curl \
    fzf \
    ripgrep \
    php-cli \
    shellcheck \
    shfmt \
    npm \
    xclip
```

Si utilizas Wayland, instala:

```bash
sudo apt install wl-clipboard
```

Comprueba las versiones:

```bash
vim --version
git --version
node --version
npm --version
```

## 3. Instalar Node.js

coc.nvim necesita Node.js.

Comprueba si ya esta instalado:

```bash
node --version
```

Si no esta disponible, instala una version LTS compatible con coc.nvim.

Comprueba tambien npm:

```bash
npm --version
```

## 4. Clonar el repositorio

```bash
git clone https://github.com/USUARIO/vim-dev-environment.git

cd vim-dev-environment
```

Sustituye USUARIO por tu nombre de usuario de GitHub.

## 5. Ejecutar el instalador

Dar permisos de ejecucion:

```bash
chmod +x scripts/install.sh
```

Ejecutar:

```bash
./scripts/install.sh
```

El instalador realiza las siguientes operaciones:

- Comprueba que Vim esta instalado.
- Crea los directorios necesarios.
- Guarda una copia de seguridad de la configuracion anterior.
- Instala vim-plug si no existe.
- Crea el enlace simbolico de vimrc.
- Enlaza las configuraciones especificas de cada lenguaje.

## 6. Instalar plugins

Abrir Vim:

```bash
vim
```

Ejecutar:

```vim
:PlugInstall
```

Esperar a que termine la instalacion.

Comprobar el estado:

```vim
:PlugStatus
```

## 7. Configurar coc.nvim

Instalar las extensiones necesarias:

```vim
:CocInstall coc-phpls
:CocInstall coc-tsserver
:CocInstall @yaegassy/coc-volar
:CocInstall coc-sh
:CocInstall @yaegassy/coc-marksman
:CocInstall coc-json
:CocInstall coc-pyright
```

Estas extensiones proporcionan funcionalidades de lenguaje para PHP, TypeScript, Vue, Bash, Markdown, JSON y Python.

Es necesario disponer tambien de los servidores de lenguaje y dependencias externas correspondientes.

## 8. Comprobar la instalacion

Comprobar Vim:

```bash
vim --version
```

Comprobar los plugins:

```vim
:PlugStatus
```

Comprobar coc.nvim:

```vim
:CocInfo
```

Comprobar la configuracion:

```bash
vim -Nu NONE -n -es \
    -c 'source ~/.vimrc' \
    -c 'qa!'

echo $?
```

El resultado esperado es:

```text
0
```

## 9. Actualizar la configuracion

Para actualizar el repositorio:

```bash
./scripts/update.sh
```

Para actualizar los plugins manualmente:

```vim
:PlugUpdate
```

Para actualizar las extensiones de coc.nvim:

```vim
:CocUpdate
```

## 10. Restaurar una configuracion anterior

El instalador conserva una copia de seguridad del fichero `.vimrc` anterior.

Para localizarla:

```bash
ls -la ~/.vimrc.backup.*
```

Para restaurar una copia:

```bash
cp ~/.vimrc.backup.FECHA ~/.vimrc
```

Sustituye FECHA por el nombre real del fichero de copia de seguridad.

## 11. Estructura de directorios de Vim

La instalacion utiliza los siguientes directorios:

```text
~/.vim/
|
+-- autoload/
|   +-- plug.vim
|
+-- plugged/
|
+-- undo/
|
+-- swap/
|
+-- ftplugin/
|
+-- vimrc -> repositorio/vimrc
|
+-- ~/.vimrc -> repositorio/vimrc
```

La configuracion principal y los ficheros ftplugin estan vinculados simbolicamente al repositorio.

De esta forma, los cambios realizados en el repositorio se reflejan directamente en la configuracion activa.

