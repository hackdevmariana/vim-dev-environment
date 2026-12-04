# Vim Cheatsheet

Guia de referencia rapida de los comandos fundamentales de Vim.

## 1. Modos de Vim

Vim dispone de diferentes modos de trabajo.

| Tecla | Modo | Descripcion |
|---|---|---|
| `i` | Insercion | Insertar antes del cursor |
| `a` | Insercion | Insertar despues del cursor |
| `o` | Insercion | Abrir linea inferior |
| `O` | Insercion | Abrir linea superior |
| `v` | Visual | Seleccion de caracteres |
| `V` | Visual | Seleccion de lineas |
| `Ctrl + v` | Visual | Seleccion por bloques |
| `Esc` | Normal | Volver al modo normal |
| `:` | Ex | Ejecutar comandos |

## 2. Navegacion

### Movimiento basico

| Comando | Accion |
|---|---|
| `h` | Izquierda |
| `j` | Abajo |
| `k` | Arriba |
| `l` | Derecha |

### Movimiento por palabras

| Comando | Accion |
|---|---|
| `w` | Siguiente palabra |
| `b` | Palabra anterior |
| `e` | Final de palabra |
| `ge` | Final de palabra anterior |
| `W` | Siguiente palabra separada por espacios |
| `B` | Palabra anterior separada por espacios |

### Movimiento dentro de una linea

| Comando | Accion |
|---|---|
| `0` | Inicio de linea |
| `^` | Primer caracter no blanco |
| `$` | Final de linea |
| `g_` | Ultimo caracter no blanco |

### Movimiento por fichero

| Comando | Accion |
|---|---|
| `gg` | Primera linea |
| `G` | Ultima linea |
| `10G` | Ir a la linea 10 |
| `:10` | Ir a la linea 10 |
| `Ctrl + f` | Avanzar una pantalla |
| `Ctrl + b` | Retroceder una pantalla |
| `Ctrl + d` | Avanzar media pantalla |
| `Ctrl + u` | Retroceder media pantalla |
| `%` | Ir al delimitador correspondiente |

## 3. Edicion

| Comando | Accion |
|---|---|
| `x` | Eliminar caracter |
| `X` | Eliminar caracter anterior |
| `dd` | Eliminar linea |
| `D` | Eliminar hasta final de linea |
| `yy` | Copiar linea |
| `Y` | Copiar linea |
| `p` | Pegar despues |
| `P` | Pegar antes |
| `u` | Deshacer |
| `Ctrl + r` | Rehacer |
| `cw` | Cambiar palabra |
| `ciw` | Cambiar palabra completa |
| `dw` | Eliminar palabra |
| `diw` | Eliminar palabra completa |
| `ci"` | Cambiar contenido entre comillas |
| `di"` | Eliminar contenido entre comillas |
| `J` | Unir lineas |
| `.` | Repetir ultima modificacion |

## 4. Seleccion de texto

| Comando | Accion |
|---|---|
| `v` | Seleccion por caracteres |
| `V` | Seleccion por lineas |
| `Ctrl + v` | Seleccion por bloques |
| `vip` | Seleccionar parrafo |
| `viw` | Seleccionar palabra |
| `vi"` | Seleccionar contenido entre comillas |
| `va"` | Seleccionar comillas y contenido |
| `ggVG` | Seleccionar todo el fichero |

## 5. Busquedas

| Comando | Accion |
|---|---|
| `/texto` | Buscar hacia delante |
| `?texto` | Buscar hacia atras |
| `n` | Siguiente resultado |
| `N` | Resultado anterior |
| `*` | Buscar palabra bajo el cursor |
| `#` | Buscar palabra anterior |
| `:%s/old/new/g` | Reemplazar en todo el fichero |
| `:%s/old/new/gc` | Reemplazar con confirmacion |
| `:noh` | Limpiar resaltado |

### Ejemplos

Buscar una funcion:

```vim
/nombreFuncion
```

Reemplazar una palabra en todo el fichero:

```vim
:%s/antiguo/nuevo/g
```

Reemplazar solicitando confirmacion:

```vim
:%s/antiguo/nuevo/gc
```

## 6. Buffers

Un buffer representa un fichero abierto en Vim.

| Comando | Accion |
|---|---|
| `:e fichero` | Abrir fichero |
| `:ls` | Listar buffers |
| `:buffers` | Mostrar buffers |
| `:bnext` | Siguiente buffer |
| `:bprevious` | Buffer anterior |
| `:bdelete` | Cerrar buffer |
| `:buffer 2` | Ir al buffer 2 |
| `:wall` | Guardar todos los buffers |
| `:qall` | Salir de todos los buffers |
| `:wqall` | Guardar y salir |

## 7. Ventanas

Las ventanas permiten visualizar varios buffers simultaneamente.

| Comando | Accion |
|---|---|
| `:split` | Division horizontal |
| `:vsplit` | Division vertical |
| `:new` | Nueva ventana horizontal |
| `:vnew` | Nueva ventana vertical |
| `Ctrl + w h` | Ir a ventana izquierda |
| `Ctrl + w j` | Ir a ventana inferior |
| `Ctrl + w k` | Ir a ventana superior |
| `Ctrl + w l` | Ir a ventana derecha |
| `Ctrl + w c` | Cerrar ventana |
| `Ctrl + w o` | Cerrar otras ventanas |
| `Ctrl + w =` | Igualar dimensiones |

## 8. Pestanas

| Comando | Accion |
|---|---|
| `:tabnew` | Nueva pestana |
| `:tabnext` | Siguiente pestana |
| `:tabprevious` | Pestana anterior |
| `:tabclose` | Cerrar pestana |
| `:tabfirst` | Primera pestana |
| `:tablast` | Ultima pestana |
| `gt` | Siguiente pestana |
| `gT` | Pestana anterior |
| `2gt` | Ir a la segunda pestana |

## 9. Plegado de codigo

| Comando | Accion |
|---|---|
| `za` | Alternar plegado |
| `zo` | Abrir plegado |
| `zc` | Cerrar plegado |
| `zR` | Abrir todos los plegados |
| `zM` | Cerrar todos los plegados |
| `zj` | Siguiente plegado |
| `zk` | Plegado anterior |

## 10. Macros

Las macros permiten grabar secuencias de comandos y repetirlas.

| Comando | Accion |
|---|---|
| `qa` | Comenzar grabacion en registro a |
| `q` | Finalizar grabacion |
| `@a` | Ejecutar macro a |
| `@@` | Repetir ultima macro |
| `10@a` | Ejecutar macro a diez veces |

### Ejemplo

Grabar una secuencia:

```vim
qa
```

Realizar las operaciones deseadas.

Finalizar:

```vim
q
```

Repetir:

```vim
@a
```

## 11. Registros

Los registros permiten almacenar diferentes contenidos.

| Comando | Accion |
|---|---|
| `:registers` | Mostrar registros |
| `"ayy` | Copiar linea al registro a |
| `"ap` | Pegar registro a |
| `"byy` | Copiar linea al registro b |
| `"+y` | Copiar al portapapeles del sistema si esta disponible |
| `"+p` | Pegar desde el portapapeles del sistema si esta disponible |
| `"0p` | Pegar ultimo texto copiado con yank |

## 12. Marcas

Las marcas permiten guardar posiciones dentro de un fichero.

| Comando | Accion |
|---|---|
| `ma` | Crear marca a |
| `` `a `` | Ir a posicion exacta de marca a |
| `'a` | Ir al inicio de la linea de marca a |
| `:marks` | Consultar marcas |
| `''` | Volver a posicion anterior |

## 13. Terminal integrada

Abrir terminal:

```vim
:terminal
```

Abrir terminal inferior:

```vim
:botright 15split | terminal
```

Salir del modo terminal:

```text
Ctrl + W
N
```

Volver al modo terminal:

```vim
i
```

## 14. Comandos de configuracion

| Comando | Accion |
|---|---|
| `:set number` | Mostrar numeros de linea |
| `:set relativenumber` | Numeracion relativa |
| `:set nonumber` | Ocultar numeros |
| `:set wrap` | Ajustar lineas largas |
| `:set nowrap` | Desactivar ajuste |
| `:set spell` | Activar corrector |
| `:set spelllang=es,en` | Espanol e ingles |
| `:set paste` | Activar modo pegado |
| `:set nopaste` | Desactivar modo pegado |
| `:set list` | Mostrar caracteres especiales |
| `:set nolist` | Ocultar caracteres especiales |

## 15. Ayuda integrada

Vim dispone de una extensa documentacion integrada.

| Comando | Accion |
|---|---|
| `:help` | Ayuda general |
| `:help comando` | Ayuda de un comando |
| `:help options` | Opciones de configuracion |
| `:help usr_01` | Manual de usuario |
| `:options` | Explorar opciones |
| `:version` | Version instalada |

Ejemplo:

```vim
:help visual-mode
```

## 16. Consejos de productividad

- Aprende primero los movimientos basicos.
- Utiliza operadores combinados con movimientos.
- Aprovecha los registros para copiar diferentes contenidos.
- Utiliza macros para repetir tareas.
- Aprende a trabajar con buffers y ventanas.
- Utiliza busquedas y sustituciones globales.
- Consulta `:help` cuando tengas dudas.

Vim permite combinar operadores, movimientos y objetos de texto para realizar operaciones complejas con muy pocas pulsaciones.

