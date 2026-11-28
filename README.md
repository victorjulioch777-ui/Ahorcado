# Ahorcado — Intel 8086 y Emu8086

Proyecto del curso IC-1400 Fundamentos de Organización de Computadoras, TEC. El único archivo fuente es `Proyecto_Ensamblador_Victor_Harold_Luis.asm`, con modelo SMALL y pila de 256 bytes.

Se conservan Máquina vs. Jugador y Jugador vs. Jugador, las tres categorías y dificultades, selección pseudoaleatoria sin repetir palabras durante una ejecución, comodines, puntuaciones, estadísticas, colores y menú de acciones. No se implementa teclado virtual ni temporizador.

## Archivos y formato

Los nueve TXT están en el directorio del proyecto. Contienen las mismas 27 palabras del banco anterior, en su mismo orden:

- `ANIM_F.TXT`: GATO, LOBO, TIGRE; 19 bytes.
- `ANIM_I.TXT`: JIRAFA, CONEJO, ELEFANTE; 26 bytes.
- `ANIM_D.TXT`: COCODRILO, RINOCERONTE, HIPOPOTAMO; 36 bytes.
- `PAIS_F.TXT`: PERU, CUBA, CHILE; 19 bytes.
- `PAIS_I.TXT`: MEXICO, CANADA, COLOMBIA; 26 bytes.
- `PAIS_D.TXT`: ARGENTINA, VENEZUELA, MADAGASCAR; 34 bytes.
- `COMP_F.TXT`: BYTE, CHIP, RATON; 19 bytes.
- `COMP_I.TXT`: TECLADO, MEMORIA, PROCESO; 27 bytes.
- `COMP_D.TXT`: COMPUTADORA, PROCESADOR, PROGRAMACION; 39 bytes.

Cada archivo contiene exactamente tres palabras, una por línea. Se comprobaron los bytes de las nueve copias del proyecto y de la unidad virtual: son idénticas, ASCII sin BOM y con finales CRLF. El lector también acepta LF, combinaciones de CRLF y LF y una última línea sin salto final.

Se requieren exclusivamente letras ASCII A–Z, en mayúsculas, sin tildes ni Ñ. Longitudes: fácil 4–5, intermedio 6–8 y difícil 9–12 letras. Se rechazan espacios, minúsculas, números, BOM, NUL, Ctrl+Z, CR aislado, líneas vacías o adicionales y palabras duplicadas en cualquier parte del banco.

## Justificación de la elección

Se eligen archivos externos para mantener un banco persistente organizado por categoría y dificultad, que pueda revisarse y editarse sin recompilar. Permiten demostrar apertura, lectura, cierre y tratamiento de errores mediante servicios DOS. Un teclado virtual sirve para introducir caracteres, pero no sustituye el almacenamiento del banco.

Se conserva el teclado físico para introducir letras y opciones y para las palabras secretas de Jugador vs. Jugador. El procedimiento de ingreso de palabras secretas no se modifica.

## Ubicación exacta en Emu8086

El código utiliza rutas absolutas como `A:\ANIM_F.TXT`. Copiar los nueve TXT directamente a **`<instalación de Emu8086>\vdrive\a\`**. Para la instalación habitual en `C:\emu8086`, deben quedar así:

```text
C:\emu8086\vdrive\a\ANIM_F.TXT
C:\emu8086\vdrive\a\ANIM_I.TXT
C:\emu8086\vdrive\a\ANIM_D.TXT
C:\emu8086\vdrive\a\PAIS_F.TXT
C:\emu8086\vdrive\a\PAIS_I.TXT
C:\emu8086\vdrive\a\PAIS_D.TXT
C:\emu8086\vdrive\a\COMP_F.TXT
C:\emu8086\vdrive\a\COMP_I.TXT
C:\emu8086\vdrive\a\COMP_D.TXT
```

La unidad DOS A: de estas llamadas corresponde a `vdrive\a`, según la [documentación de interrupciones de Emu8086](https://www.gabrielececchetti.it/Teaching/CalcolatoriElettronici/Docs/i8086_and_DOS_interrupts.pdf). No depende del directorio actual ni de MyBuild. Tener los TXT solamente junto al ASM no basta para ejecutarlos en el emulador. Si se utiliza Wine, localizar esta carpeta dentro de la instalación de Emu8086 del prefijo correspondiente. En DOS real, las rutas apuntan a la raíz de la unidad DOS A:.

Los archivos de datos cumplen DOS 8.3. El nombre largo del fuente se conserva para la entrega.

### Instalación local en Linux con Wine

El acceso directo `~/Desktop/emu8086.desktop` de este equipo utiliza el prefijo `/home/victor/.wine-emu8086` y la instalación `C:\emu8086`. Su configuración contiene `VDRIVE_PATH=default`. La carpeta real de la unidad A: es:

```text
/home/victor/.wine-emu8086/drive_c/emu8086/vdrive/A/
```

En Linux se debe utilizar la carpeta existente `A` en mayúscula al copiar desde el sistema anfitrión. Los nueve TXT ya se copiaron allí y se compararon byte por byte con los originales del proyecto. No hay que agregar una unidad A: en `winecfg`: se utiliza la unidad virtual interna de Emu8086.

También se comprobó mediante `wine-stable cmd /c type C:\emu8086\vdrive\a\ANIM_F.TXT`, con ese prefijo, que Wine puede leer GATO, LOBO y TIGRE. Esta comprobación verifica la ruta de Windows; no constituye una ejecución del juego en Emu8086. Tras instalar los TXT basta volver a cargar y ejecutar el programa, sin recompilar.

Si aparece `Error en archivo: A:\ANIM_F.TXT` con código DOS 3, comprobar esta instalación y su carpeta `vdrive/A`: los TXT deben estar dentro de ella. Otra copia de Emu8086 o un prefijo Wine diferente tiene su propio directorio. Después de instalar los archivos, volver a cargar el ejecutable mediante **Emulate** y ejecutarlo desde el inicio. No hace falta cambiar ni recompilar el ASM para instalar o actualizar los TXT.

## Procedimientos e integración

Se agrega la sección **11. Manejo de archivos externos**, con comentarios en español sobre registros, banderas, límites y rutas de salida:

- `cargarBancoPalabras`: recorre los nueve archivos en el orden de `tablaPalabras`, asigna límites y exige que toda la carga tenga éxito.
- `cargarArchivoPalabras`: abre en solo lectura, mide el tamaño, acumula exactamente los bytes pendientes, comprueba de nuevo el tamaño, cierra y llama al analizador. Devuelve el resultado en CF.
- `medirArchivoPalabras`: consulta el tamaño de 32 bits mediante AH = `42h`, rechaza archivos vacíos o mayores de 42 bytes y vuelve al inicio comprobando CF y la posición devuelta.
- `cerrarArchivoPalabras`: cierra el manejador abierto y comprueba CF; registra motivo y código DOS si falla.
- `procesarArchivoPalabras`: interpreta CRLF/LF, valida caracteres, longitudes y cantidad y construye las cadenas terminadas en cero.
- `validarPalabrasArchivo`: compara las palabras recién cargadas con todas las anteriores y rechaza duplicados. Así las marcas existentes por posición también evitan repetir el mismo texto.
- `mostrarErrorArchivo`: imprime ruta, motivo y, cuando corresponde, código de error DOS.

`main` llama al cargador inmediatamente después de inicializar DS. Si falla, finaliza con `INT 21h`, AX = `4C01h`, antes del menú y sin utilizar el banco parcial. Si los nueve archivos son válidos, continúa con el flujo anterior.

Las declaraciones `animal1`…`animal9`, `pais1`…`pais9` y `computacion1`…`computacion9` reservan ahora 13 bytes cada una, inicialmente en cero. Se escriben hasta 12 letras y un terminador cero. `tablaPalabras` mantiene sus nombres, orden y referencias simbólicas; `seleccionarPalabra` y `prepararPalabra` consumen las mismas cadenas sin modificaciones. No existe un banco de respaldo con palabras incrustadas en el ASM.

La carga se realiza una vez por ejecución, también antes de elegir multijugador. `reiniciarJuego` conserva el banco cargado, `palabrasUtilizadas` y `totalPalabrasUsadas`, conforme al comportamiento anterior. Para cargar cambios en los TXT hay que terminar el programa y ejecutarlo nuevamente.

## Interrupciones y límites

- `INT 21h`, AH = `3Dh`: AL = 0 solicita solo lectura; DS:DX apunta al nombre ASCIZ. CF = 0 devuelve el manejador en AX; CF = 1 devuelve el código DOS. Se distinguen archivo/ruta inexistentes y otros errores de apertura.
- `INT 21h`, AH = `42h`: BX contiene el manejador. AL = 2 y CX:DX = 0 consultan el final del archivo y devuelven su tamaño en DX:AX. Se comprueban CF, la mitad alta DX, tamaño cero y límite de 42 bytes. AL = 0 y CX:DX = 0 vuelven al inicio; se exigen CF = 0 y posición devuelta DX:AX = 0. Al terminar la lectura se consulta otra vez el final y se exige que el tamaño siga siendo el mismo.
- `INT 21h`, AH = `3Fh`: BX contiene el manejador, CX los bytes pendientes del tamaño medido y DS:DX la zona libre. Se comprueban CF y 0 < AX ≤ CX. Las lecturas parciales se acumulan hasta completar el tamaño exacto. AX = 0 antes de completarlo indica lectura incompleta. No se hace una lectura adicional para buscar EOF.
- `INT 21h`, AH = `3Eh`: BX contiene el manejador que se cierra. Se comprueba CF antes de analizar los datos o abrir otro archivo.

El archivo válido más grande ocupa 42 bytes: tres palabras de 12 letras y tres finales CRLF. Se conserva la reserva de 43 bytes del búfer, pero se escriben como máximo 42. Un archivo de 43 bytes o más se rechaza por su tamaño antes de leerlo; se comprueba también DX para no confundir archivos de 65536 bytes o más con uno pequeño. El analizador solo recorre los bytes realmente leídos; comprueba la longitud antes de escribir y nunca consulta una cuarta entrada de tabla. Sigue rechazando cualquier NUL real del TXT.

Toda apertura correcta pasa por el cierre, incluso ante medición o reposicionamiento fallidos, lectura incompleta, archivo vacío, tamaño excesivo o cambio de tamaño durante la carga. Si el cierre mismo falla, se informa y se termina con AH = `4Ch`; en DOS la terminación libera los manejadores del proceso. No se continúa después de ningún error de carga. La comparación de tamaño no detecta una edición concurrente que conserve exactamente el mismo tamaño; los TXT deben editarse con el programa detenido.

### Causa del rechazo de ANIM_F.TXT en Emu8086 4.05

El contenido real de `ANIM_F.TXT` tiene 19 bytes:

```text
47 41 54 4F 0D 0A 4C 4F 42 4F 0D 0A 54 49 47 52 45 0D 0A
 G  A  T  O CR LF  L  O  B  O CR LF  T  I  G  R  E CR LF
```

En el motor real de Emu8086 4.05 ejecutado mediante Wine se observó que la lectura anterior pedía CX = 43 y devolvía CF = 0, AX = `0014h` (20): los 19 bytes válidos y un NUL adicional ajeno al archivo. La lectura siguiente devolvía AX = 0. Por eso `bytesArchivo` quedaba en 20, aunque el archivo físico tenía 19 bytes. La corrección usa el tamaño real y pide CX = 19; se observó AX = `0013h` (19) en el motor real, sin el byte añadido.

Con esos 19 bytes, el recorrido esperado de `procesarArchivoPalabras` es:

1. GATO tiene longitud 4; después de consumir CRLF, SI = 6, DH = 1 palabra completa y DL = 0 letras pendientes.
2. LOBO tiene longitud 4; después de CRLF, SI = 12, DH = 2 y DL = 0.
3. TIGRE tiene longitud 5; después de CRLF, SI = 19, DH = 3 y DL = 0.
4. SI coincide con `bytesArchivo` = 19 y hay tres palabras completas: el analizador devuelve CF = 0.

Antes de corregir la lectura, el analizador intentaba procesar el NUL ficticio en la posición 19 porque `bytesArchivo` valía 20, y lo rechazaba al haber completado ya tres palabras. La validación era correcta; la cantidad suministrada por la lectura de Emu8086 excedía el tamaño real. No se solucionó ignorando NUL ni reduciendo las validaciones.

## Ejecución y pruebas manuales

1. Copiar los nueve TXT a `vdrive\a\` de la instalación utilizada.
2. Abrir `Proyecto_Ensamblador_Victor_Harold_Luis.asm` en Emu8086, compilar y ejecutar. Con los nueve archivos válidos debe aparecer el menú habitual.
3. Probar Máquina vs. Jugador en las nueve combinaciones: tres palabras por grupo, sin repetición; al agotarlas debe pedirse otra combinación.
4. Reiniciar desde el menú de acciones: se restablecen configuración, ronda y estadísticas, pero las palabras utilizadas siguen excluidas en esa ejecución.
5. Probar Jugador vs. Jugador, ingreso secreto, comodines, rendición, puntuaciones, colores y estadísticas con el flujo habitual.
6. Con el programa terminado, respaldar un TXT y probar por separado: retirarlo de `vdrive\a`, vaciarlo, agregar minúsculas o espacios, quitar/agregar una palabra, exceder longitudes, repetir una palabra o agregar líneas vacías. Debe indicarse ruta y motivo y terminar antes del menú. Restaurar después de cada prueba.
7. Probar LF, CRLF y ausencia de salto final: deben aceptarse con tres palabras válidas. CR sin LF debe rechazarse. Para demostrar el origen externo, sustituir temporalmente GATO por PUMA en `ANIM_F.TXT`, ejecutar de nuevo sin recompilar y comprobar el cambio. Restaurar el banco de entrega.

## Verificaciones y limitaciones

Se ensambló el fuente completo corregido con JWasm, opción `-0` (CPU 8086), `-W4` y `-mz`: **0 errores y 0 advertencias**. Se repitió con `OPTION NOLJMP`: **0 errores y 0 advertencias**, sin expansión automática de saltos condicionales. Ambos binarios son idénticos. Código: 4860 bytes; datos: 4746; pila: 256. Se revisaron PUSH/POP y accesos a memoria. Los ejecutables y listados de comprobación se generaron únicamente en `/tmp`.

Se ejecutaron **730 casos, todos correctos**, sobre las instrucciones del binario de 16 bits mediante Unicorn con servicios DOS simulados. Incluyeron carga exacta de las 27 palabras, CRLF/LF y última línea sin salto, lecturas parciales, errores CF de apertura/medición/reposicionamiento/lectura/cierre, posiciones incorrectas, EOF prematuro, cantidades incorrectas, cambios de tamaño, archivos faltantes/vacíos/inválidos, duplicados y límites de tamaño, registros y memoria. También se verificaron tres selecciones únicas por cada uno de los nueve grupos, rechazo de la cuarta y conservación del banco y las marcas al reiniciar. Se modeló además el byte adicional de Emu8086 cuando se pide más allá del tamaño real. Las interrupciones DOS de este arnés se simulan: estas pruebas se distinguen de la observación en el motor real. El arnés temporal es `/tmp/probar_cargador_ahorcado.py` y su informe `/tmp/ahorcado-resultados.json`.

La comparación con el fuente recibido confirmó que los 53 procedimientos anteriores distintos de `main` quedaron idénticos, incluidas las correcciones de entrada, estadísticas y reinicio. En `main` solo se añadió la carga inicial; se conservaron los finales CRLF del ASM y se comprobó que cada TXT coincide con sus tres palabras originales.

**Sí se observó la lectura en el motor real de Emu8086 4.05 mediante Wine**, tanto el defecto anterior como la solicitud exacta corregida. El binario corregido usado en esta comprobación se ensambló con JWasm y se cargó en Emu8086; se vio que la carga avanzaba a los archivos siguientes. Esta evidencia no equivale todavía a verificar el menú final ni a compilar la versión corregida con el ensamblador interno de Emu8086. Sigue pendiente la prueba final de compilación e interacción completa en ese entorno. La ejecución requiere los nueve TXT válidos en la instalación indicada. No se realizó commit ni push.

Desarrollado por Victor, Harold y Luis — Ingeniería en Computación, TEC, II semestre de 2026.
