# Atajos de teclado

Este documento recoge los atajos personalizados de Vim Dev Environment.

La tecla Leader esta configurada como espacio (`Space`).

## 1. Atajos generales

| Atajo | Accion |
|---|---|
| `Espacio + w` | Guardar fichero |
| `Espacio + q` | Salir |
| `Espacio + x` | Guardar y salir |
| `Espacio + h` | Limpiar resaltado de busqueda |
| `Espacio + n` | Siguiente buffer |
| `Espacio + p` | Buffer anterior |
| `Espacio + bd` | Cerrar buffer |

## 2. Explorador de proyectos

| Atajo | Accion |
|---|---|
| `F2` | Mostrar u ocultar NERDTree |
| `Espacio + e` | Mostrar u ocultar NERDTree |

### Navegacion dentro de NERDTree

| Tecla | Accion |
|---|---|
| `Enter` | Abrir fichero o directorio |
| `o` | Abrir fichero |
| `t` | Abrir en pestana nueva |
| `i` | Abrir en division horizontal |
| `s` | Abrir en division vertical |
| `m` | Menu de operaciones |
| `r` | Actualizar directorio |
| `R` | Actualizar directorio raiz |
| `I` | Mostrar u ocultar archivos ocultos |
| `?` | Mostrar ayuda |

## 3. Busqueda de ficheros

| Atajo | Accion |
|---|---|
| `Espacio + ff` | Buscar ficheros |
| `Espacio + fb` | Buscar buffers abiertos |
| `Espacio + fg` | Buscar contenido |

## 4. Navegacion entre ventanas

| Atajo | Accion |
|---|---|
| `Ctrl + h` | Ir a la ventana izquierda |
| `Ctrl + j` | Ir a la ventana inferior |
| `Ctrl + k` | Ir a la ventana superior |
| `Ctrl + l` | Ir a la ventana derecha |

## 5. Redimensionar ventanas

| Atajo | Accion |
|---|---|
| `Ctrl + Arriba` | Aumentar altura |
| `Ctrl + Abajo` | Reducir altura |
| `Ctrl + Izquierda` | Reducir anchura |
| `Ctrl + Derecha` | Aumentar anchura |

## 6. Git

| Atajo | Accion |
|---|---|
| `Espacio + gs` | Mostrar estado Git |
| `Espacio + gd` | Comparar cambios |
| `Espacio + gb` | Consultar Git blame |
| `Espacio + gl` | Consultar historial |

## 7. Autocompletado y LSP

| Atajo | Accion |
|---|---|
| `gd` | Ir a definicion |
| `gr` | Buscar referencias |
| `gi` | Ir a implementacion |
| `K` | Mostrar documentacion contextual |
| `Espacio + rn` | Renombrar simbolo |
| `Espacio + d` | Mostrar diagnosticos |
| `Espacio + f` | Formatear documento |
| `]g` | Siguiente diagnostico |
| `[g` | Diagnostico anterior |

## 8. Terminal integrada

| Atajo | Accion |
|---|---|
| `Espacio + t` | Abrir terminal |
| `Espacio + T` | Abrir terminal inferior |

## 9. Copiar y pegar

La configuracion utiliza la tecla Leader para interactuar con el portapapeles del sistema.

| Atajo | Accion |
|---|---|
| `Espacio + y` | Copiar seleccion visual |
| `Espacio + p` | Pegar contenido del portapapeles |

La disponibilidad depende de la configuracion del portapapeles y de las herramientas instaladas.

## 10. Atajos de Vim que conviene recordar

| Atajo | Accion |
|---|---|
| `i` | Entrar en modo insercion |
| `Esc` | Volver a modo normal |
| `v` | Seleccionar caracteres |
| `V` | Seleccionar lineas |
| `Ctrl + v` | Seleccion por bloques |
| `dd` | Eliminar linea |
| `yy` | Copiar linea |
| `p` | Pegar despues |
| `P` | Pegar antes |
| `u` | Deshacer |
| `Ctrl + r` | Rehacer |
| `.` | Repetir ultima modificacion |
| `/texto` | Buscar texto |
| `n` | Siguiente resultado |
| `N` | Resultado anterior |

## 11. Consultar los atajos

Para consultar los atajos definidos:

```vim
:map
```

Consultar asignaciones normales:

```vim
:nmap
```

Consultar asignaciones visuales:

```vim
:vmap
```

Consultar una tecla concreta:

```vim
:verbose nmap <F2>
```

Esto permite comprobar donde se ha definido una asignacion.

