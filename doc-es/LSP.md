# Language Server Protocol (LSP)

La inteligencia de codigo de Vim Dev Environment esta proporcionada por coc.nvim.

coc.nvim permite incorporar funcionalidades propias de los IDE modernos, como autocompletado, navegacion entre simbolos, diagnosticos y documentacion contextual.

## 1. Funcionalidades

- Autocompletado inteligente.
- Navegacion a definiciones.
- Busqueda de referencias.
- Navegacion a implementaciones.
- Documentacion contextual.
- Renombrado de simbolos.
- Deteccion de errores.
- Diagnosticos.
- Formateo de codigo.

## 2. Extensiones recomendadas

| Lenguaje | Extension |
|---|---|
| PHP | coc-phpls |
| TypeScript | coc-tsserver |
| Vue / Nuxt | @yaegassy/coc-volar |
| Bash | coc-sh |
| Markdown | @yaegassy/coc-marksman |
| JSON | coc-json |
| Python | coc-pyright |

## 3. Instalar extensiones

Desde Vim:

```vim
:CocInstall coc-phpls
:CocInstall coc-tsserver
:CocInstall @yaegassy/coc-volar
:CocInstall coc-sh
:CocInstall @yaegassy/coc-marksman
:CocInstall coc-json
:CocInstall coc-pyright
```

Cada extension puede necesitar dependencias externas o un servidor de lenguaje.

## 4. Navegacion por el codigo

### Ir a definicion

Situarse sobre una funcion, variable o clase:

```vim
gd
```

### Buscar referencias

```vim
gr
```

### Ir a implementacion

```vim
gi
```

### Mostrar documentacion contextual

```vim
K
```

### Renombrar simbolo

```vim
:call CocAction('rename')
```

Tambien se puede utilizar el atajo:

```text
Espacio + rn
```

## 5. Diagnosticos

Los diagnosticos permiten detectar problemas en el codigo.

Mostrar diagnosticos:

```vim
:CocDiagnostics
```

Siguiente diagnostico:

```vim
]g
```

Diagnostico anterior:

```vim
[g
```

Tambien se pueden consultar los mensajes desde la lista de diagnosticos.

## 6. Formateo de codigo

Formatear el documento actual:

```vim
:CocCommand editor.action.formatDocument
```

Atajo personalizado:

```text
Espacio + f
```

El formateo depende del servidor de lenguaje y de las herramientas disponibles para cada proyecto.

## 7. Autocompletado

coc.nvim proporciona sugerencias de codigo mientras escribes.

Entre sus funcionalidades destacan:

- Sugerencias de funciones.
- Variables y constantes.
- Clases y metodos.
- Propiedades de objetos.
- Modulos e importaciones.
- Documentacion de simbolos.

La aceptacion de sugerencias depende de la configuracion de coc.nvim y del servidor de lenguaje.

## 8. Comandos de administracion

| Comando | Descripcion |
|---|---|
| `:CocInfo` | Mostrar informacion de coc.nvim |
| `:CocList extensions` | Listar extensiones |
| `:CocList diagnostics` | Consultar diagnosticos |
| `:CocRestart` | Reiniciar coc.nvim |
| `:CocInstall nombre` | Instalar extension |
| `:CocUninstall nombre` | Desinstalar extension |
| `:CocUpdate` | Actualizar extensiones |

## 9. Comprobar el funcionamiento

Consultar informacion:

```vim
:CocInfo
```

Consultar extensiones:

```vim
:CocList extensions
```

Consultar diagnosticos:

```vim
:CocDiagnostics
```

Comprobar Node.js:

```bash
node --version
npm --version
```

## 10. Configuracion adicional

coc.nvim permite personalizar su comportamiento mediante:

```text
~/.vim/coc-settings.json
```

Este fichero puede utilizarse para configurar:

- Formateadores.
- Servidores de lenguaje.
- Preferencias de autocompletado.
- Diagnosticos.
- Importaciones automaticas.
- Reglas especificas por lenguaje.

## 11. Consideraciones por lenguaje

### PHP

Se recomienda disponer de un servidor de lenguaje PHP y de PHP CLI.

### TypeScript y JavaScript

Se recomienda utilizar los servidores de lenguaje correspondientes y herramientas como ESLint y Prettier cuando el proyecto las necesite.

### Vue y Nuxt

Se recomienda utilizar Volar para proporcionar inteligencia de codigo en componentes Vue.

### Bash

Se recomienda instalar ShellCheck para detectar errores habituales y mejorar la calidad de los scripts.

### Python

Se recomienda utilizar Pyright para analizar tipos y detectar posibles problemas.

### Markdown

Se recomienda utilizar Marksman para disponer de navegacion y funcionalidades adicionales en documentos Markdown.

## 12. Referencias

- coc.nvim: https://github.com/neoclide/coc.nvim
- coc-phpls: https://github.com/yaegassy/coc-intelephense
- coc-tsserver: https://github.com/neoclide/coc-tsserver
- coc-volar: https://github.com/yaegassy/coc-volar
- coc-sh: https://github.com/josa42/coc-sh
- coc-pyright: https://github.com/fannheyward/coc-pyright

