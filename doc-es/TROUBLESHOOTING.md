# Resolucion de problemas

Este documento recoge los problemas mas habituales que pueden aparecer al utilizar Vim Dev Environment y sus posibles soluciones.

## 1. Error E21: modifiable is off

### Descripcion

El buffer actual tiene desactivada la opcion `modifiable`.

Esto significa que Vim permite visualizar su contenido, pero no modificarlo.

Es habitual en buffers especiales como NERDTree.

### Comprobar el estado

```vim
:set modifiable?
```

Si devuelve:

```text
nomodifiable
```

La modificacion esta desactivada.

### Solucion

Si se trata de un buffer normal que deberia permitir modificaciones:

```vim
:set modifiable
```

No se recomienda activar esta opcion globalmente, ya que puede interferir con el funcionamiento de los plugins.

### Comprobar el tipo de buffer

```vim
:echo &buftype
```

```vim
:set filetype?
```

```vim
:set readonly?
```

## 2. Problemas con el portapapeles

### Descripcion

Vim puede estar compilado sin soporte nativo para el portapapeles del sistema.

Comprobar las caracteristicas:

```bash
vim --version
```

Buscar:

```text
-clipboard
-xterm_clipboard
```

El signo negativo indica que esa funcionalidad no esta disponible en la compilacion instalada.

### Solucion para X11

Instalar xclip:

```bash
sudo apt install xclip
```

Comprobar:

```bash
xclip -version
```

### Solucion para Wayland

Instalar wl-clipboard:

```bash
sudo apt install wl-clipboard
```

Comprobar:

```bash
wl-copy --version
wl-paste --version
```

### Identificar el entorno grafico

```bash
echo $XDG_SESSION_TYPE
```

Resultados habituales:

- x11: utilizar xclip.
- wayland: utilizar wl-clipboard.

### Copiar y pegar desde el terminal

En muchos terminales Linux:

```text
Ctrl + Shift + C
Ctrl + Shift + V
```

Estas combinaciones dependen del emulador de terminal.

## 3. Los plugins no se cargan

### Comprobar el estado

Desde Vim:

```vim
:PlugStatus
```

### Instalar plugins

```vim
:PlugInstall
```

### Actualizar plugins

```vim
:PlugUpdate
```

### Limpiar plugins eliminados de la configuracion

```vim
:PlugClean
```

### Comprobar vim-plug

```bash
ls -l ~/.vim/autoload/plug.vim
```

Si el fichero no existe, sera necesario instalar vim-plug.

## 4. NERDTree no aparece

### Abrir manualmente

```vim
:NERDTree
```

### Mostrar u ocultar

```vim
:NERDTreeToggle
```

### Comprobar el plugin

```vim
:PlugStatus
```

### Comprobar el atajo

```vim
:verbose nmap <F2>
```

### Comprobar que no hay conflictos con netrw

Si se utiliza NERDTree como explorador principal, conviene revisar que los atajos no esten intentando abrir netrw mediante `:Lexplore`.

## 5. coc.nvim no funciona

### Comprobar informacion

```vim
:CocInfo
```

### Comprobar Node.js

```bash
node --version
npm --version
```

### Reiniciar coc.nvim

```vim
:CocRestart
```

### Consultar extensiones

```vim
:CocList extensions
```

### Actualizar extensiones

```vim
:CocUpdate
```

### Comprobar los servidores de lenguaje

Cada extension puede necesitar un servidor de lenguaje externo.

Comprobar que las dependencias correspondientes estan instaladas y disponibles en el PATH.

## 6. FZF no encuentra ficheros

### Comprobar FZF

```bash
fzf --version
```

### Comprobar Ripgrep

```bash
rg --version
```

### Buscar ficheros

Desde Vim:

```vim
:Files
```

### Buscar contenido

```vim
:Rg texto
```

### Comprobar la raiz del proyecto

```bash
pwd
git rev-parse --show-toplevel
```

Si no se encuentra la raiz del repositorio, comprobar la configuracion de vim-rooter.

## 7. Los cambios de Git no aparecen

### Comprobar el estado del repositorio

```bash
git status
```

### Comprobar que estamos dentro de un repositorio

```bash
git rev-parse --is-inside-work-tree
```

### Comprobar Fugitive

Desde Vim:

```vim
:Git
```

### Actualizar GitGutter

```vim
:GitGutter
```

Si los indicadores no aparecen, comprobar que GitGutter esta instalado y que el fichero pertenece a un repositorio Git.

## 8. Errores al cargar vimrc

### Comprobar la configuracion

```bash
vim -Nu NONE -n -es \
    -c 'source ~/.vimrc' \
    -c 'qa!'
```

Consultar el codigo de salida:

```bash
echo $?
```

Resultado esperado:

```text
0
```

### Comprobar el contenido del fichero

```bash
cat -n ~/.vimrc
```

Comprobar caracteres especiales:

```bash
sed -n '1,120l' ~/.vimrc
```

Cada instruccion de Vim debe estar correctamente separada.

## 9. Comprobar el estado del buffer actual

Cuando un comando no funciona como esperamos, conviene comprobar las propiedades del buffer.

```vim
:set filetype?
:set buftype?
:set modifiable?
:set readonly?
:set buflisted?
```

Estas opciones permiten identificar si estamos trabajando con un fichero normal o con un buffer especial de algun plugin.

## 10. Problemas con la indentacion

Consultar las opciones actuales:

```vim
:set tabstop?
:set shiftwidth?
:set softtabstop?
:set expandtab?
```

Establecer cuatro espacios:

```vim
:setlocal tabstop=4
:setlocal shiftwidth=4
:setlocal softtabstop=4
:setlocal expandtab
```

Establecer dos espacios:

```vim
:setlocal tabstop=2
:setlocal shiftwidth=2
:setlocal softtabstop=2
:setlocal expandtab
```

## 11. Problemas con el corrector ortografico

Comprobar si esta activado:

```vim
:set spell?
```

Consultar idiomas:

```vim
:set spelllang?
```

Activar espanol e ingles:

```vim
:set spell
:set spelllang=es,en
```

Si los diccionarios no estan disponibles, comprobar la instalacion de los diccionarios de Vim en el sistema.

## 12. Restaurar la configuracion anterior

Si se produce un problema despues de modificar vimrc, puedes restaurar una copia de seguridad.

Localizar copias:

```bash
ls -la ~/.vimrc.backup.*
```

Restaurar una copia:

```bash
cp ~/.vimrc.backup.FECHA ~/.vimrc
```

Sustituir FECHA por el nombre real del fichero.

## 13. Diagnostico general

Comandos utiles para recopilar informacion:

```bash
vim --version
git --version
node --version
npm --version
fzf --version
rg --version
```

Desde Vim:

```vim
:version
:PlugStatus
:CocInfo
:messages
:scriptnames
```

## 14. Recomendaciones

- Consultar primero el mensaje de error completo.
- Identificar el buffer sobre el que se esta trabajando.
- Comprobar las opciones locales antes de modificar la configuracion global.
- Evitar modificar buffers especiales de los plugins.
- Mantener copias de seguridad de vimrc.
- Comprobar los plugins despues de actualizar.
- Consultar la documentacion oficial cuando sea necesario.

## 15. Referencias

- Vim: https://www.vim.org/
- Vim Help: https://vimhelp.org/
- vim-plug: https://github.com/junegunn/vim-plug
- NERDTree: https://github.com/preservim/nerdtree
- coc.nvim: https://github.com/neoclide/coc.nvim
- vim-fugitive: https://github.com/tpope/vim-fugitive

