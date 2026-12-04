# Guia de edicion Markdown

Esta guia recoge las funcionalidades de Vim Dev Environment orientadas a la escritura de documentacion Markdown.

## 1. Funcionalidades

La configuracion incluye:

- Resaltado de sintaxis Markdown.
- Plegado de encabezados.
- Generacion de tablas de contenidos.
- Corrector ortografico.
- Ajuste visual de lineas.
- Navegacion por secciones.
- Alineacion de tablas.
- Mejoras para escritura de textos largos.

## 2. Corrector ortografico

Activar el corrector:

```vim
:set spell
```

Configurar espanol e ingles:

```vim
:set spelllang=es,en
```

Desactivar el corrector:

```vim
:set nospell
```

Alternar el corrector:

```vim
:set spell!
```

### Navegacion por errores

| Comando | Accion |
|---|---|
| `]s` | Siguiente error ortografico |
| `[s` | Error ortografico anterior |
| `z=` | Mostrar sugerencias |
| `zg` | Anadir palabra al diccionario |
| `zw` | Marcar palabra como incorrecta |
| `zug` | Deshacer inclusion en diccionario |

### Diccionarios

Consultar la configuracion:

```vim
:set spelllang?
```

Configurar ambos idiomas:

```vim
:set spelllang=es,en
```

## 3. Plegado de secciones

El plugin vim-markdown permite plegar encabezados y secciones.

| Comando | Accion |
|---|---|
| `za` | Alternar plegado |
| `zo` | Abrir seccion |
| `zc` | Cerrar seccion |
| `zR` | Abrir todos los plegados |
| `zM` | Cerrar todos los plegados |
| `zj` | Siguiente plegado |
| `zk` | Plegado anterior |

Ejemplo de documento:

```markdown
# Proyecto

## Instalacion

### Requisitos

### Dependencias

## Configuracion

## Desarrollo
```

## 4. Tabla de contenidos

El plugin vim-markdown permite generar una tabla de contenidos.

Mostrar la tabla:

```vim
:Toc
```

Insertar una tabla de contenidos:

```vim
:InsertToc
```

## 5. Formateo de texto

Vim dispone de comandos para reformatear parrafos.

| Comando | Accion |
|---|---|
| `gqap` | Reformatear parrafo |
| `gqG` | Reformatear hasta el final |
| `gqip` | Reformatear parrafo actual |
| `vip` | Seleccionar parrafo |
| `V` | Seleccionar linea |

El formateo depende de las opciones de anchura y formato configuradas.

## 6. Tablas Markdown

El plugin Tabular permite alinear las columnas de una tabla.

Ejemplo inicial:

```markdown
| Nombre | Edad | Ciudad |
| Juan | 30 | Madrid |
| Ana | 25 | Sevilla |
```

Situar el cursor en la tabla y ejecutar:

```vim
:Tabularize /|
```

El resultado tendra las columnas alineadas.

## 7. Enlaces e imagenes

Ejemplos de sintaxis Markdown:

### Enlaces

```markdown
[Nombre del enlace](https://example.com)
```

### Imagenes

```markdown
![Descripcion de la imagen](imagen.png)
```

### Enlaces de referencia

```markdown
[Documentacion][docs]

[docs]: https://example.com/docs
```

## 8. Listas

### Lista desordenada

```markdown
- Primer elemento
- Segundo elemento
- Tercer elemento
```

### Lista ordenada

```markdown
1. Primer paso
2. Segundo paso
3. Tercer paso
```

### Lista de tareas

```markdown
- [x] Tarea completada
- [ ] Tarea pendiente
```

## 9. Bloques de codigo

Utilizar tres comillas invertidas para crear bloques de codigo.

Ejemplo:

````markdown
```bash
echo "Hola mundo"
```
````

Es recomendable indicar el lenguaje para facilitar el resaltado de sintaxis en los visores Markdown.

## 10. Opciones utiles

Consultar las opciones actuales:

```vim
:set wrap?
:set linebreak?
:set spell?
:set spelllang?
:set conceallevel?
```

Activar ajuste de linea:

```vim
:set wrap
:set linebreak
```

Desactivar ajuste:

```vim
:set nowrap
```

## 11. Consejos de productividad

- Utiliza encabezados jerarquicos.
- Genera tablas de contenidos en documentos largos.
- Activa el corrector ortografico.
- Utiliza tablas para organizar informacion.
- Mantiene una estructura consistente.
- Utiliza bloques de codigo con el lenguaje correspondiente.
- Divide la documentacion extensa en varios ficheros.

## 12. Referencias

- vim-markdown: https://github.com/preservim/vim-markdown
- vim-pencil: https://github.com/preservim/vim-pencil
- tabular: https://github.com/godlygeek/tabular
- Documentacion Markdown: https://www.markdownguide.org/

