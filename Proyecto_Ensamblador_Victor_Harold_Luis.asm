.model small
.stack 100h

.data

;====================
;1. Mensajes y textos
;====================

mensajeAcierto DB 0Dh, 0Ah, "Letra correcta!$"
mensajeError DB 0Dh, 0Ah, "Letra incorrecta!$"
mensajeIngresar DB 0Dh, 0Ah, "Ingrese una letra u opcion: $"
mensajeDerrota DB 0Dh, 0Ah, "Has perdido!$"
mensajeVictoria DB 0Dh, 0Ah, "Has ganado!$"
mensajeRepetida DB 0Dh, 0Ah, "Ya ingresaste esa letra!$"
mensajeInvalido DB 0Dh, 0Ah, "Ingrese solo letras de A a Z!$"
mensajePalabra DB 0Dh, 0Ah, "Palabra: $"
mensajeIntentos DB 0Dh, 0Ah, "Intentos restantes: $"
mensajeLetrasUsadas DB 0Dh, 0Ah, "Letras utilizadas: $"
mensajeNinguna DB "Ninguna$"
mensajeRevelar DB 0Dh, 0Ah, "La palabra era: $"

mensajeTitulo DB "=========== AHORCADO ===========$"

dibujo0 DB 0Dh, 0Ah
        DB "    +-------+", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "=============", 0Dh, 0Ah, "$"

dibujo1 DB 0Dh, 0Ah
        DB "    +-------+", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "    O       |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "=============", 0Dh, 0Ah, "$"

dibujo2 DB 0Dh, 0Ah
        DB "    +-------+", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "    O       |", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "=============", 0Dh, 0Ah, "$"

dibujo3 DB 0Dh, 0Ah
        DB "    +-------+", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "    O       |", 0Dh, 0Ah
        DB "   /|       |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "=============", 0Dh, 0Ah, "$"

dibujo4 DB 0Dh, 0Ah
        DB "    +-------+", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "    O       |", 0Dh, 0Ah
        DB "   /|\      |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "=============", 0Dh, 0Ah, "$"

dibujo5 DB 0Dh, 0Ah
        DB "    +-------+", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "    O       |", 0Dh, 0Ah
        DB "   /|\      |", 0Dh, 0Ah
        DB "   /        |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "=============", 0Dh, 0Ah, "$"

dibujo6 DB 0Dh, 0Ah
        DB "    +-------+", 0Dh, 0Ah
        DB "    |       |", 0Dh, 0Ah
        DB "    O       |", 0Dh, 0Ah
        DB "   /|\      |", 0Dh, 0Ah
        DB "   / \      |", 0Dh, 0Ah
        DB "            |", 0Dh, 0Ah
        DB "=============", 0Dh, 0Ah, "$"

mensajeVictoriaFinal DB 0Dh, 0Ah
                     DB "========== HAS GANADO! ==========$"

mensajeDerrotaFinal DB 0Dh, 0Ah
                    DB "========= HAS PERDIDO! ==========$"

mensajeLeyenda DB 0Dh, 0Ah
               DB "Verde: Correcta | Rojo: Incorrecta", "$"

mensajeMenu DB 0Dh, 0Ah
            DB "Seleccione la modalidad:", 0Dh, 0Ah
            DB "1. Maquina vs Jugador", 0Dh, 0Ah
            DB "2. Jugador vs Jugador", 0Dh, 0Ah
            DB "3. Salir", 0Dh, 0Ah
            DB "Opcion: $"

mensajeNickname1 DB 0Dh, 0Ah
                 DB "Nickname del jugador 1: $"

mensajeNickname2 DB 0Dh, 0Ah
                 DB "Nickname del jugador 2: $"

mensajeErrorNickname DB 0Dh, 0Ah
                     DB "Debe ingresar entre 3 y 10 caracteres.$"

mensajeOpcionInvalida DB 0Dh, 0Ah
                      DB "Opcion invalida.$"

mensajeDificultad DB 0Dh, 0Ah
                  DB "Seleccione la dificultad:", 0Dh, 0Ah
                  DB "1. Facil", 0Dh, 0Ah
                  DB "2. Intermedio", 0Dh, 0Ah
                  DB "3. Dificil", 0Dh, 0Ah
                  DB "Opcion: $"

mensajeRondas DB 0Dh, 0Ah
              DB "Cantidad de rondas (2 o 4): $"

mensajeJugadorActual DB 0Dh, 0Ah
                     DB "Jugador: $"

mensajeNivelActual DB 0Dh, 0Ah
                   DB "Dificultad: $"

textoFacil DB "Facil$"
textoIntermedio DB "Intermedio$"
textoDificil DB "Dificil$"

mensajeConfirmacion DB 0Dh, 0Ah
                    DB "Configuracion guardada.$"

mensajeContinuar DB 0Dh, 0Ah
                 DB "Presione una tecla para continuar...$"

mensajeCategorias DB 0Dh, 0Ah
                  DB "Seleccione una categoria:", 0Dh, 0Ah
                  DB "1. Animales", 0Dh, 0Ah
                  DB "2. Paises", 0Dh, 0Ah
                  DB "3. Computacion", 0Dh, 0Ah
                  DB "Opcion: $"

mensajeCategoriaActual DB 0Dh, 0Ah
                       DB "Categoria: $"

textoAnimales DB "Animales$"
textoPaises DB "Paises$"
textoComputacion DB "Computacion$"

mensajeOtraPartida DB 0Dh, 0Ah
                   DB "Desea jugar otra partida?", 0Dh, 0Ah
                   DB "[1] Si | [2] No. Opcion: $"

mensajeSinPalabras DB 0Dh, 0Ah
                   DB "No quedan palabras disponibles", 0Dh, 0Ah
                   DB "en esta categoria y dificultad.", 0Dh, 0Ah
                   DB "Seleccione otra combinacion.$"

mensajeBancoAgotado DB 0Dh, 0Ah
                    DB "Ha utilizado todas las palabras", 0Dh, 0Ah
                    DB "del banco de palabras.$"

; MENSAJES DE MULTIJUGADOR

mensajeTurnoSecreto DB 0Dh, 0Ah
                    DB "Jugador que escribe: $"

mensajeIngresarSecreta DB 0Dh, 0Ah
                       DB "Ingrese la palabra secreta: $"

mensajeNoMirar DB 0Dh, 0Ah
               DB "El otro jugador no debe mirar.", 0Dh, 0Ah, "$"

mensajeSecretaGuardada DB 0Dh, 0Ah
                       DB "Palabra secreta guardada.$"

mensajeSecretaInvalida DB 0Dh, 0Ah
                       DB "Palabra invalida.", 0Dh, 0Ah
                       DB "Use solo letras y respete la longitud.$"

mensajeLongitudFacil DB 0Dh, 0Ah
                     DB "Longitud: 4 a 5 letras.$"

mensajeLongitudIntermedio DB 0Dh, 0Ah
                          DB "Longitud: 6 a 8 letras.$"

mensajeLongitudDificil DB 0Dh, 0Ah
                       DB "Longitud: 9 a 12 letras.$"

mensajeTurnoAdivinar DB 0Dh, 0Ah
                     DB "Turno para adivinar: $"

mensajeRondaActual DB 0Dh, 0Ah
                   DB "Ronda: $"

mensajeFinRondas DB 0Dh, 0Ah
                 DB "================================", 0Dh, 0Ah
                 DB "      PARTIDA FINALIZADA        ", 0Dh, 0Ah
                 DB "================================", 0Dh, 0Ah, "$"

; MENSAJES DE PUNTUACION

mensajePuntaje DB 0Dh, 0Ah
               DB "Puntaje acumulado: $"

mensajePuntosRonda DB 0Dh, 0Ah
                   DB "Puntos obtenidos: $"

mensajePalabrasAdivinadas DB 0Dh, 0Ah
                         DB "Palabras adivinadas: $"

; MENSAJES DE COMODINES

mensajeComodines DB 0Dh, 0Ah
                 DB "Comodines disponibles: $"

mensajeOpcionComodin DB 0Dh, 0Ah
                     DB "[1] Utilizar comodin | [2] Rendirse | [3] Reiniciar juego | [4] Salir$"

mensajeComodinUsado DB 0Dh, 0Ah
                    DB "Comodin utilizado! Letra revelada: $"

mensajeSinComodines DB 0Dh, 0Ah
                    DB "No quedan comodines disponibles.$"

mensajeComodinBloqueado DB 0Dh, 0Ah
                        DB "Solo falta una letra distinta.", 0Dh, 0Ah
                        DB "No puede utilizar el comodin.$"

; MENSAJES DEL MENU DE ACCIONES

mensajeConfirmarRendicion DB 0Dh, 0Ah
                         DB "Desea rendirse?$"

mensajeConfirmarReinicio DB 0Dh, 0Ah
                        DB "Desea reiniciar todo el juego?$"

mensajeConfirmarSalida DB 0Dh, 0Ah
                       DB "Desea salir del juego?$"

mensajeConfirmarAccion DB 0Dh, 0Ah
                      DB "[1] Si | [2] No. Opcion: $"

mensajeRendicion DB 0Dh, 0Ah
                 DB "El jugador se ha rendido.$"

mensajeGanadorRendicion DB 0Dh, 0Ah
                       DB "Ganador por rendicion: $"

; MENSAJES DE ESTADISTICAS FINALES

mensajeEstadisticasFinales DB "================================", 0Dh, 0Ah
                          DB "     ESTADISTICAS FINALES       ", 0Dh, 0Ah
                          DB "================================$"

mensajeModalidadFinal DB 0Dh, 0Ah, "Modalidad: $"
textoMaquinaJugador DB "Maquina vs Jugador$"
textoJugadorJugador DB "Jugador vs Jugador$"
mensajePuntajeFinal DB 0Dh, 0Ah, "Puntaje final acumulado: $"
mensajeRondasJugadas DB 0Dh, 0Ah, "Rondas jugadas: $"
mensajeErroresTotales DB 0Dh, 0Ah, "Total de errores acumulados: $"
mensajeVictoriasRendicion DB 0Dh, 0Ah, "Victorias por rendicion del rival: $"
mensajeResultadoPuntaje DB 0Dh, 0Ah, "Resultado por puntaje acumulado: $"
mensajeUltimaRonda DB 0Dh, 0Ah, "Resultado de la ultima ronda completada: $"
textoGanador DB "GANADOR$"
textoPerdedor DB "PERDEDOR$"
textoEmpate DB "EMPATE$"
textoSinRondas DB "SIN RONDAS COMPLETADAS$"
textoPorRendicion DB " (RENDICION)$"
mensajeRondaInconclusa DB 0Dh, 0Ah, "Ronda inconclusa de: $"
mensajeNoContabilizada DB 0Dh, 0Ah, "No incluida en los resultados acumulados.$"
mensajeHistorialFinal DB 0Dh, 0Ah, 0Dh, 0Ah
                     DB "INTENTOS FALLIDOS POR RONDA", 0Dh, 0Ah
                     DB "Numeracion de rondas completadas por este jugador.$"
mensajeRondaHistorial DB 0Dh, 0Ah, "Ronda completada $"
textoSeparadorErrores DB ": $"

;=============================
;2. Variables de los jugadores
;=============================

letraJugador DB 0

nickname1 DB 12, 0, 12 DUP(0)
nickname2 DB 12, 0, 12 DUP(0)

modalidad DB 0 ; 1 = maquina, 2 = multijugador.
dificultad DB 0 ; Nivel de dificultad seleccionado.
categoria DB 0 ; Categoria seleccionada.

jugadorActual DB 1 ; Jugador que intenta adivinar.
jugadorSecreto DB 1 ; Jugador que propone la palabra.

cantidadRondas DB 1 ; Numero de rondas configuradas.
rondaActual DB 1 ; Numero de ronda en curso.

;========================
;3. Palabras y categorias
;========================

; Cada palabra ocupa hasta 12 letras y un cero final.

; Facil
animal1 DB 13 DUP(0)
animal2 DB 13 DUP(0)
animal3 DB 13 DUP(0)

; Intermedio
animal4 DB 13 DUP(0)
animal5 DB 13 DUP(0)
animal6 DB 13 DUP(0)

; Dificil
animal7 DB 13 DUP(0)
animal8 DB 13 DUP(0)
animal9 DB 13 DUP(0)


; CATEGORIA 2: PAISES

; Facil
pais1 DB 13 DUP(0)
pais2 DB 13 DUP(0)
pais3 DB 13 DUP(0)

; Intermedio
pais4 DB 13 DUP(0)
pais5 DB 13 DUP(0)
pais6 DB 13 DUP(0)

; Dificil
pais7 DB 13 DUP(0)
pais8 DB 13 DUP(0)
pais9 DB 13 DUP(0)


; CATEGORIA 3: COMPUTACION

; Facil
computacion1 DB 13 DUP(0)
computacion2 DB 13 DUP(0)
computacion3 DB 13 DUP(0)

; Intermedio
computacion4 DB 13 DUP(0)
computacion5 DB 13 DUP(0)
computacion6 DB 13 DUP(0)

; Dificil
computacion7 DB 13 DUP(0)
computacion8 DB 13 DUP(0)
computacion9 DB 13 DUP(0)

tablaPalabras DW OFFSET animal1
              DW OFFSET animal2
              DW OFFSET animal3
              DW OFFSET animal4
              DW OFFSET animal5
              DW OFFSET animal6
              DW OFFSET animal7
              DW OFFSET animal8
              DW OFFSET animal9

              DW OFFSET pais1
              DW OFFSET pais2
              DW OFFSET pais3
              DW OFFSET pais4
              DW OFFSET pais5
              DW OFFSET pais6
              DW OFFSET pais7
              DW OFFSET pais8
              DW OFFSET pais9

              DW OFFSET computacion1
              DW OFFSET computacion2
              DW OFFSET computacion3
              DW OFFSET computacion4
              DW OFFSET computacion5
              DW OFFSET computacion6
              DW OFFSET computacion7
              DW OFFSET computacion8
              DW OFFSET computacion9

; Palabra que observa el jugador
palabraVisible DB 20 DUP('_'), '$'
; Palabra ingresada por un jugador
palabraSecreta DB 21 DUP(0)

;======================
;4. Variables del juego
;======================

encontro db 0       ;0 = no encontrado y 1 = encontrado
errores db 0 ;Cantidad de errores del jugador
letrasUsadas db 26 dup(0) ; Letras propuestas durante la ronda.
cantidadUsadas db 0 ; Cantidad de letras almacenadas.
longitudPalabra db 0 ; Longitud de la palabra actual.
palabraActual dw 0 ; Offset de la palabra que se debe adivinar.
numeroPalabra db 0 ; Indice de la palabra seleccionada.
estadoTurno db 0 ; Estado del ultimo intento o accion.

; Control de palabras utilizadas
palabrasUtilizadas DB 27 DUP(0) ; Marcas de las 27 palabras ya seleccionadas.
totalPalabrasUsadas DB 0 ; Cantidad de palabras seleccionadas durante la ejecucion.

; Control de nuevas partidas
continuarPartida DB 0

; Control del ingreso de palabra secreta
longitudSecreta DB 0
entradaSecretaInvalida DB 0

; VARIABLES DE COMODINES

comodinesDisponibles DB 2 ; Pistas restantes en la ronda.
comodinesUsados DB 0 ; Pistas utilizadas en la ronda.

; Letras distintas aun ocultas
letrasOcultas DB 26 DUP(0)
cantidadOcultas DB 0

; Letra seleccionada por el comodin
letraComodin DB 0

;============================
;5. Puntuacion y estadisticas
;============================

; Puntajes acumulados
puntajeJugador1 DW 0
puntajeJugador2 DW 0

; Puntos obtenidos en la ronda actual
puntosRonda DW 0

; Palabras adivinadas correctamente
palabrasAdivinadas1 DB 0
palabrasAdivinadas2 DB 0

; Cantidad de rondas jugadas
rondasJugadas1 DB 0
rondasJugadas2 DB 0

; Total de errores cometidos
erroresTotales1 DW 0
erroresTotales2 DW 0

; Resultado de la ronda
victoriaRonda DB 0
resultadoRegistrado DB 0 ; Evita contabilizar dos veces una ronda.
rendicionRonda DB 0 ; Indica si la ronda termino por rendicion.
ganadorRonda DB 0 ; Identifica al ganador de la ronda.

; Ultimo resultado contra la maquina, conservado entre rondas
; 0 = sin rondas, 1 = victoria, 2 = derrota, 3 = rendicion
ultimoResultadoMaquina DB 0

; Victorias por rendicion, sin palabras adivinadas ni puntos
victoriasRendicion1 DB 0
victoriasRendicion2 DB 0

; Historial de errores por ronda
historialErrores1 DB 27 DUP(0)
historialErrores2 DB 27 DUP(0)

; Controla CR/LF pendientes sin descartar otras teclas.
terminadorPendiente DB 0

; VARIABLES DE ARCHIVOS EXTERNOS

; Rutas DOS de los TXT en la unidad virtual A, terminadas en cero.
archivoAnimalesFacil DB "A:\ANIM_F.TXT", 0
archivoAnimalesIntermedio DB "A:\ANIM_I.TXT", 0
archivoAnimalesDificil DB "A:\ANIM_D.TXT", 0
archivoPaisesFacil DB "A:\PAIS_F.TXT", 0
archivoPaisesIntermedio DB "A:\PAIS_I.TXT", 0
archivoPaisesDificil DB "A:\PAIS_D.TXT", 0
archivoComputacionFacil DB "A:\COMP_F.TXT", 0
archivoComputacionIntermedio DB "A:\COMP_I.TXT", 0
archivoComputacionDificil DB "A:\COMP_D.TXT", 0

; Mismo orden que tablaPalabras: tres palabras por archivo.
tablaArchivos DW OFFSET archivoAnimalesFacil
              DW OFFSET archivoAnimalesIntermedio
              DW OFFSET archivoAnimalesDificil
              DW OFFSET archivoPaisesFacil
              DW OFFSET archivoPaisesIntermedio
              DW OFFSET archivoPaisesDificil
              DW OFFSET archivoComputacionFacil
              DW OFFSET archivoComputacionIntermedio
              DW OFFSET archivoComputacionDificil

longitudesMinimasArchivo DB 4, 6, 9, 4, 6, 9, 4, 6, 9
longitudesMaximasArchivo DB 5, 8, 12, 5, 8, 12, 5, 8, 12
longitudMinimaArchivo DB 0
longitudMaximaArchivo DB 0
nombreArchivoActual DW 0 ; Offset de la ruta del TXT actual.
indiceTablaArchivo DW 0 ; Desplazamiento de las tres entradas en tablaPalabras.
manejadorArchivo DW 0 ; Identificador DOS del archivo abierto.
archivoAbierto DB 0 ; Indica si existe un manejador pendiente de cierre.
bytesArchivo DW 0 ; Cantidad de bytes leidos.
tamanoArchivo DW 0 ; Tamano medido del TXT.
motivoErrorArchivo DW 0
codigoErrorArchivo DW 0

; El TXT admite hasta 42 bytes; se mide antes de leer.
bufferArchivo DB 43 DUP(0)

mensajeInicioCarga DB 0Dh, 0Ah, "Cargando banco de palabras: $"

mensajeErrorArchivo DB 0Dh, 0Ah, "Error en archivo: $"
mensajeArchivoFaltante DB 0Dh, 0Ah, "No existe el archivo o su ruta.$"
mensajeArchivoApertura DB 0Dh, 0Ah, "No se pudo abrir el archivo para lectura.$"
mensajeArchivoLectura DB 0Dh, 0Ah, "Lectura incompleta o cantidad de bytes incorrecta.$"
mensajeArchivoPosicion DB 0Dh, 0Ah, "No se pudo consultar o restablecer la posicion del archivo.$"
mensajeArchivoCierre DB 0Dh, 0Ah, "No se pudo cerrar el archivo.$"
mensajeArchivoVacio DB 0Dh, 0Ah, "El archivo esta vacio.$"
mensajeArchivoGrande DB 0Dh, 0Ah, "El archivo excede el limite de 42 bytes.$"
mensajeArchivoInvalido DB 0Dh, 0Ah, "Datos invalidos: se requieren tres palabras A-Z.", 0Dh, 0Ah
                       DB "Sin lineas vacias. Longitudes: F 4-5, I 6-8, D 9-12.$"
mensajeArchivoRepetido DB 0Dh, 0Ah, "El banco contiene palabras repetidas.$"
mensajeCodigoArchivo DB 0Dh, 0Ah, "Codigo DOS: $"
mensajeCargaCancelada DB 0Dh, 0Ah, "Carga cancelada. Corrija los TXT y ejecute de nuevo.", 0Dh, 0Ah, "$"

.code

; Inicializa los datos, carga el banco y controla el flujo principal.
main proc
    ;Inicializar el segmento de datos
    mov ax, @data
    mov ds, ax

    ; Cargar y validar los nueve archivos una sola vez por ejecucion.
    ; No se llega al menu con un banco vacio, parcial o invalido.
    lea dx, mensajeInicioCarga
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.
    call cargarBancoPalabras
    jnc bancoPalabrasCargado

    ; El cargador ya mostro el error y cerro el archivo si fue abierto.
    ; AH = 4Ch termina el proceso; AL = 1 indica carga fallida a DOS.
    mov ax, 4C01h
    int 21h

; Continua cuando el banco de palabras esta listo.
    bancoPalabrasCargado:


; Solicita los datos de una nueva partida.
    configurarNuevaPartida:

        call configurarJuego

        cmp modalidad, 0
        jne iniciarPartida

        jmp salirJuego

; Decide la modalidad y comienza la partida.
    iniciarPartida:

        ; Determinar modalidad de juego
        cmp modalidad, 2
        je iniciarRondaMultijugador

        ; Modalidad maquina vs jugador
        cmp totalPalabrasUsadas, 27
        jne buscarNuevaPalabra

        jmp bancoAgotado

; Busca nueva palabra.
    buscarNuevaPalabra:

        call seleccionarPalabra
        jc grupoAgotado

        call reiniciarPartida

        jmp nuevoIntento

; Solicita otra categoria o dificultad cuando no quedan palabras.
    grupoAgotado:

        call limpiarPantalla
        call mostrarTitulo

        lea dx, mensajeSinPalabras
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        call esperarTecla

        call seleccionarDificultad
        call seleccionarCategoria

        jmp iniciarPartida

; Inicia ronda multijugador.
    iniciarRondaMultijugador:

        call ingresarPalabraSecreta

        call reiniciarPartida

        call entregarTurno

        jmp nuevoIntento

; Actualiza la pantalla y solicita otra jugada.
    nuevoIntento:

        call limpiarPantalla
        call mostrarTitulo

        call mostrarJugador
        call mostrarNivel
        call mostrarCategoria
        call mostrarRonda
        call mostrarPuntaje

        call mostrarDibujo
        call mostrarPalabra
        call mostrarIntentos
        call mostrarComodines
        call mostrarHistorial

        mov si, 0
        mov encontro, 0

        jmp mostrarEstadoTurno

; Muestra estado turno.
    mostrarEstadoTurno:

        cmp estadoTurno, 1
        je estadoAcierto

        cmp estadoTurno, 2
        je estadoError

        cmp estadoTurno, 3
        je estadoRepetida

        cmp estadoTurno, 4
        je estadoInvalido

        cmp estadoTurno, 5
        je estadoComodin

        cmp estadoTurno, 6
        je estadoSinComodines

        cmp estadoTurno, 7
        je estadoComodinBloqueado

        jmp solicitarLetra

; Prepara mensaje de acierto.
    estadoAcierto:

        lea dx, mensajeAcierto
        jmp imprimirEstado

; Prepara mensaje de error.
    estadoError:

        lea dx, mensajeError
        jmp imprimirEstado

; Prepara mensaje de repetida.
    estadoRepetida:

        lea dx, mensajeRepetida
        jmp imprimirEstado

; Prepara mensaje de invalido.
    estadoInvalido:

        lea dx, mensajeInvalido
        jmp imprimirEstado

; Prepara mensaje de comodin.
    estadoComodin:

        lea dx, mensajeComodinUsado
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        mov dl, letraComodin
        mov ah, 02h
        int 21h ; DOS: imprime el caracter de DL.

        jmp solicitarLetra

; Prepara mensaje de sin comodines.
    estadoSinComodines:

        lea dx, mensajeSinComodines
        jmp imprimirEstado

; Prepara mensaje de comodin bloqueado.
    estadoComodinBloqueado:

        lea dx, mensajeComodinBloqueado

; Imprime estado.
    imprimirEstado:

        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        jmp solicitarLetra

; Solicita letra.
    solicitarLetra:

        ; Mostrar menu de acciones
        call mostrarMenuAcciones

        ; Solicitar entrada
        lea dx, mensajeIngresar
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        call leerOpcionTeclado

        ; Comprobar si solicita comodin
        cmp al, '1'
        jne comprobarRendicion

        call utilizarComodin

        jmp nuevoIntento

; Comprueba rendicion.
    comprobarRendicion:

        cmp al, '2'
        jne comprobarReinicio

        lea dx, mensajeConfirmarRendicion
        call confirmarAccion
        jc aceptarRendicion

        jmp nuevoIntento

; Acepta rendicion.
    aceptarRendicion:

        call rendirse

        jmp finPartida

; Comprueba reinicio.
    comprobarReinicio:

        cmp al, '3'
        jne comprobarSalida

        lea dx, mensajeConfirmarReinicio
        call confirmarAccion
        jc aceptarReinicio

        jmp nuevoIntento

; Acepta reinicio.
    aceptarReinicio:

        call reiniciarJuego

        jmp configurarNuevaPartida

; Comprueba salida.
    comprobarSalida:

        cmp al, '4'
        jne procesarLetraNormal

        lea dx, mensajeConfirmarSalida
        call confirmarAccion
        jc aceptarSalida

        jmp nuevoIntento

; Acepta salida.
    aceptarSalida:

        jmp salirJuego

; Procesa letra normal.
    procesarLetraNormal:

        ; Convertir minusculas a mayusculas
        cmp al, 'a'

        jb guardarCaracter

        cmp al, 'z'
        ja guardarCaracter

        sub al, 20h

; Guarda caracter.
    guardarCaracter:

        ; Validar el caracter ingresado
        cmp al, 'A'
        jb caracterInvalido

        cmp al, 'Z'
        ja caracterInvalido

        ; Guardar la letra validada
        mov letraJugador, al

        mov bx, 0

; Verifica repetida.
    verificarRepetida:
        mov al, cantidadUsadas
        mov ah, 0
        cmp bx, ax
        jae guardarLetraNueva

        mov al, letrasUsadas[bx]
        cmp al, letraJugador
        je letraRepetida

        inc bx
        jmp verificarRepetida

; Guarda letra nueva.
    guardarLetraNueva:
        mov bx, 0
        mov bl, cantidadUsadas

        mov al, letraJugador

        mov letrasUsadas[bx], al

        inc cantidadUsadas

        jmp recorrer

; Procesa letra repetida.
    letraRepetida:

        mov estadoTurno, 3

        lea dx, mensajeRepetida
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        jmp nuevoIntento

; Rechaza caracter invalido.
    caracterInvalido:

        mov estadoTurno, 4

        lea dx, mensajeInvalido
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        jmp nuevoIntento

; Recorre las letras de la palabra secreta.
    recorrer:
        ;Obtener la direccion de la palabra seleccionada
        mov bx, palabraActual

        mov al, [bx+si]

        ;Compararla con la letra del jugador
        cmp al, letraJugador
        je encontrada

        ;Si no coincide, avanzar a la siguiente
        jmp siguiente

; Revela la letra que coincide.
    encontrada:
        ;Registrar el acierto y revelar la letra
        mov encontro, 1
        mov palabraVisible[si], al

; Avanza a la siguiente posicion de la palabra.
    siguiente:
        ; Avanzar a la siguiente posicion
        add si, 1

        ; Se encarga de obtener la longitud de la palabra
        mov al, longitudPalabra
        mov ah, 0

        ; Se encarga de continuar si faltan posiciones
        cmp si, ax
        jb recorrer

        ;Primero mover el cursor al inicio
        mov ah, 02h
        mov dl, 0dh   ;0Dh es el retorno del carro
        int 21h ; DOS: imprime el caracter de DL.

        ;Despues avanzar a la siguiente linea
        mov dl, 0ah   ;0Ah es el salto de linea
        int 21h

        ;Mostrar las letras descubiertas
        lea dx, palabraVisible
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        ;Comprueba si se encontro la letra
        cmp encontro, 1
        je mostrarAcierto

        ; Registrar un intento incorrecto
        inc errores

        mov estadoTurno, 2

        ; Si no hubo coincidencias
        lea dx, mensajeError
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        jmp finalizar

; Muestra acierto.
    mostrarAcierto:
        mov estadoTurno, 1

        ;Se encarga de mostrar el mensaje de acierto
        lea dx, mensajeAcierto
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        mov si, 0

; Verifica victoria.
    verificarVictoria:
        ;Comprobar si quedan letras ocultas
        cmp palabraVisible[si], '_'
        je faltanLetras

        ; Avanzar a la siguiente posicion
        add si, 1

        ; Se encarga de obtener la longitud de la palabra
        mov al, longitudPalabra
        mov ah, 0

        ; Se encarga de comparar el indice con la longitud
        cmp si, ax
        jb verificarVictoria

        ;Si no encontro ningun guion bajo en la palabra, gana
        jmp mostrarVictoria

; Continua la ronda si quedan letras ocultas.
    faltanLetras:
        ;Se encarga de revisar si puede seguir jugando
        jmp finalizar

; Muestra victoria.
    mostrarVictoria:

        ; Registrar victoria
        mov victoriaRonda, 1
        mov al, jugadorActual
        mov ganadorRonda, al

        call registrarResultado

        ; Mostrar pantalla final
        call limpiarPantalla
        call mostrarTitulo

        call mostrarJugador
        call mostrarNivel
        call mostrarCategoria
        call mostrarRonda
        call mostrarPuntaje

        call mostrarDibujo
        call mostrarPalabra
        call mostrarIntentos
        call mostrarComodines
        call mostrarHistorial

        lea dx, mensajeVictoriaFinal
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        ; Mostrar puntos obtenidos
        call mostrarPuntosRonda

        jmp terminarPartida

; Comprueba si se agotaron los intentos.
    finalizar:
        ;Comprobar si acumulo 6 errores
        cmp errores, 6
        je finPartida

        ;Si quedan intentos, repite el juego
        jmp nuevoIntento

; Procesa el final de la ronda.
    finPartida:
        ; Registrar derrota
        mov victoriaRonda, 0

        cmp modalidad, 2
        jne registrarDerrota

        mov al, jugadorSecreto
        mov ganadorRonda, al

; Registra derrota.
    registrarDerrota:

        call registrarResultado

        ; Mostrar pantalla final
        call limpiarPantalla
        call mostrarTitulo

        call mostrarJugador
        call mostrarNivel
        call mostrarCategoria
        call mostrarRonda
        call mostrarPuntaje

        call mostrarDibujo
        call mostrarPalabra
        call mostrarIntentos
        call mostrarComodines
        call mostrarHistorial

        lea dx, mensajeDerrotaFinal
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        ; Mostrar puntos obtenidos
        call mostrarPuntosRonda

        ; Mostrar palabra correcta
        lea dx, mensajeRevelar
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        mov bx, palabraActual
        mov si, 0

; Revela palabra.
    revelarPalabra:

        mov dl, [bx+si]

        cmp dl, 0
        je finRevelarPalabra

        mov ah, 02h
        int 21h ; DOS: imprime el caracter de DL.

        inc si
        jmp revelarPalabra

; Termina revelar palabra.
    finRevelarPalabra:

        call mostrarRendicion

; Termina partida.
    terminarPartida:

        ; Determinar modalidad
        cmp modalidad, 2
        je terminarRondaMultijugador

        ; MAQUINA VS JUGADOR

        cmp totalPalabrasUsadas, 27
        je bancoAgotado

        call preguntarOtraPartida

        cmp continuarPartida, 1
        jne salirJuego

        jmp iniciarPartida

        ; JUGADOR VS JUGADOR

; Termina ronda multijugador.
    terminarRondaMultijugador:

        ; Mantener visible el resultado
        call esperarTecla

        ; Comprobar si era la ultima ronda
        mov al, rondaActual
        cmp al, cantidadRondas

        jae finalizarMultijugador

        ; Avanzar a la siguiente ronda
        inc rondaActual

        ; Intercambiar los roles
        call intercambiarJugadores

        jmp iniciarPartida

; Finaliza multijugador.
    finalizarMultijugador:

        call limpiarPantalla
        call mostrarTitulo

        lea dx, mensajeFinRondas
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        call esperarTecla

        jmp salirJuego

; Banco agotado.
    bancoAgotado:

        lea dx, mensajeBancoAgotado
        mov ah, 09h
        int 21h ; DOS: imprime la cadena DS:DX terminada en $.

        call esperarTecla

        jmp salirJuego

; Salir juego.
    salirJuego:

        ; Mostrar estadisticas una sola vez si hay jugadores registrados
        cmp modalidad, 0
        je finalizarPrograma

        cmp byte ptr nickname1[1], 0
        je finalizarPrograma

        call mostrarEstadisticasFinales
        call esperarTecla

; Finaliza programa.
    finalizarPrograma:

        mov ax, 4C00h
        int 21h

main endp

;==========================
;6. Procedimientos de menus
;==========================

; Solicita y valida la modalidad de juego.
seleccionarModalidad PROC

; Vuelve a solicitar modalidad.
repetirModalidad:

    call limpiarPantalla
    call mostrarTitulo

    lea dx, mensajeMenu
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call leerOpcionTeclado

    cmp al, '1'
    je guardarModalidad

    cmp al, '2'
    je guardarModalidad

    cmp al, '3'
    je cerrarProgramaMenu

    call mostrarErrorOpcion
    jmp repetirModalidad

; Guarda modalidad.
guardarModalidad:

    sub al, 30h
    mov modalidad, al

    ret

; Cierra programa menu.
cerrarProgramaMenu:

    lea dx, mensajeConfirmarSalida
    call confirmarAccion
    jc confirmarSalidaMenu

    jmp repetirModalidad

; Confirma salida menu.
confirmarSalidaMenu:

    ; Regresar a MAIN para centralizar la salida
    mov modalidad, 0

    ret

seleccionarModalidad ENDP

; Informa que la opcion ingresada no es valida.
mostrarErrorOpcion PROC

    lea dx, mensajeOpcionInvalida
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call esperarTecla

    ret

mostrarErrorOpcion ENDP

; Lee una tecla sin eco y descarta teclas extendidas; devuelve AL.
leerCaracterTeclado PROC

; Vuelve a solicitar caracter teclado.
repetirCaracterTeclado:

    mov ah, 08h
    int 21h ; DOS: lee una tecla sin eco.

    cmp al, 0
    jne finLeerCaracterTeclado

    mov ah, 08h
    int 21h ; DOS: lee una tecla sin eco.
    jmp repetirCaracterTeclado

; Termina leer caracter teclado.
finLeerCaracterTeclado:

    ret

leerCaracterTeclado ENDP

; Las opciones y letras son inmediatas: Enter es opcional y no
; representa una opcion. Conservar AL durante el eco de DOS.
leerOpcionTeclado PROC

; Vuelve a solicitar opcion teclado.
repetirOpcionTeclado:

    call leerCaracterTeclado

    cmp al, 0Dh
    je repetirOpcionTeclado

    cmp al, 0Ah
    je repetirOpcionTeclado

    mov terminadorPendiente, 1

    push dx
    push ax

    mov dl, al
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    pop ax
    pop dx

    ret

leerOpcionTeclado ENDP

; Retira solo CR/LF pendientes mediante BIOS, sin esperar otra tecla.
descartarEnterPendiente PROC

    push ax

    cmp terminadorPendiente, 0
    je finDescartarEnterPendiente

    cmp terminadorPendiente, 2
    mov terminadorPendiente, 0
    je consultarLFPendiente

    mov ah, 01h
    int 16h ; BIOS: consulta si hay una tecla pendiente.
    jz finDescartarEnterPendiente

    cmp al, 0Dh
    jne comprobarLFPendiente

    mov ah, 00h
    int 16h ; BIOS: consume una tecla.

; Consulta LF pendiente.
consultarLFPendiente:

    mov ah, 01h
    int 16h ; BIOS: consulta si hay una tecla pendiente.
    jz finDescartarEnterPendiente

; Comprueba LF pendiente.
comprobarLFPendiente:

    cmp al, 0Ah
    jne finDescartarEnterPendiente

    mov ah, 00h
    int 16h ; BIOS: consume una tecla.

; Termina descartar enter pendiente.
finDescartarEnterPendiente:

    pop ax
    ret

descartarEnterPendiente ENDP

; Pausa la ejecucion hasta recibir una tecla.
esperarTecla PROC

    push ax
    push dx

    call descartarEnterPendiente

    lea dx, mensajeContinuar
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call leerCaracterTeclado

    ; CR confirma la pausa y solo puede dejar un LF pendiente.
    ; Otra tecla puede llevar un Enter opcional ya en cola.
    mov terminadorPendiente, 0

    cmp al, 0Dh
    jne comprobarLFEsperarTecla

    mov terminadorPendiente, 2
    jmp finEsperarTecla

; Comprueba LF esperar tecla.
comprobarLFEsperarTecla:

    cmp al, 0Ah
    je finEsperarTecla

    mov terminadorPendiente, 1

; Termina esperar tecla.
finEsperarTecla:

    pop dx
    pop ax

    ret

esperarTecla ENDP

; Lee y valida un nombre de 3 a 10 caracteres.
leerNickname PROC

    push ax
    push bx
    push dx
    push si

    mov bx, dx

    ; Mantener la edicion de linea de DOS y preservar un nuevo
    ; Enter vacio; retirar solo el terminador anterior esperado.
; Vuelve a solicitar nickname.
repetirNickname:

    call descartarEnterPendiente
    mov byte ptr [bx+1], 0

    mov dx, bx
    mov ah, 0Ah
    int 21h ; DOS: lee una linea en el buffer DS:DX.

    ; DOS consumio el CR de la linea; retirar solo su LF opcional.
    mov terminadorPendiente, 2

    mov al, [bx+1]

    cmp al, 3
    jb nicknameInvalido

    cmp al, 10
    ja nicknameInvalido

    jmp nicknameValido

; Procesa nickname invalido.
nicknameInvalido:

    call limpiarPantalla
    call mostrarTitulo

    lea dx, mensajeErrorNickname
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov ah, 02h
    mov dl, 0Dh
    int 21h ; DOS: imprime el caracter de DL.

    mov dl, 0Ah
    int 21h

    lea dx, mensajeNickname1
    cmp bx, OFFSET nickname1
    je volverSolicitarNickname

    lea dx, mensajeNickname2

; Volver solicitar nickname.
volverSolicitarNickname:

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    jmp repetirNickname

; Procesa nickname valido.
nicknameValido:

    pop si
    pop dx
    pop bx
    pop ax

    ret

leerNickname ENDP

; Solicita los nombres segun la modalidad.
registrarJugadores PROC

    call limpiarPantalla
    call mostrarTitulo

    lea dx, mensajeNickname1
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, nickname1
    call leerNickname

    cmp modalidad, 2
    jne finRegistroJugadores

    lea dx, mensajeNickname2
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, nickname2
    call leerNickname

; Termina registro jugadores.
finRegistroJugadores:

    mov jugadorActual, 1
    mov jugadorSecreto, 1

    cmp modalidad, 2
    jne terminarRegistro

    ; En multijugador comienza adivinando
    ; el jugador 2
    mov jugadorActual, 2

; Termina registro.
terminarRegistro:

    ret

registrarJugadores ENDP

; Solicita el nivel de dificultad.
seleccionarDificultad PROC

; Vuelve a solicitar dificultad.
repetirDificultad:

    call limpiarPantalla
    call mostrarTitulo

    lea dx, mensajeDificultad
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call leerOpcionTeclado

    cmp al, '1'
    jb dificultadInvalida

    cmp al, '3'
    ja dificultadInvalida

    sub al, 30h
    mov dificultad, al

    ret

; Rechaza dificultad invalida.
dificultadInvalida:

    call mostrarErrorOpcion
    jmp repetirDificultad

seleccionarDificultad ENDP

; Solicita la categoria tematica.
seleccionarCategoria PROC

; Vuelve a solicitar categoria.
repetirCategoria:

    call limpiarPantalla
    call mostrarTitulo

    lea dx, mensajeCategorias
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call leerOpcionTeclado

    cmp al, '1'
    jb categoriaInvalida

    cmp al, '3'
    ja categoriaInvalida

    sub al, 30h
    mov categoria, al

    ret

; Selecciona categoria invalida.
categoriaInvalida:

    call mostrarErrorOpcion
    jmp repetirCategoria

seleccionarCategoria ENDP

; Configura la cantidad de rondas.
seleccionarRondas PROC

    mov cantidadRondas, 1
    mov rondaActual, 1

    cmp modalidad, 2
    jne finSeleccionRondas

; Vuelve a solicitar rondas.
repetirRondas:

    call limpiarPantalla
    call mostrarTitulo

    lea dx, mensajeRondas
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call leerOpcionTeclado

    cmp al, '2'
    je guardarRondas

    cmp al, '4'
    je guardarRondas

    call mostrarErrorOpcion
    jmp repetirRondas

; Guarda rondas.
guardarRondas:

    sub al, 30h
    mov cantidadRondas, al

; Termina seleccion rondas.
finSeleccionRondas:

    ret

seleccionarRondas ENDP

; Coordina las opciones iniciales de la partida.
configurarJuego PROC

    call seleccionarModalidad

    cmp modalidad, 0
    jne continuarConfiguracion

    ret

; Continua configuracion.
continuarConfiguracion:

    call registrarJugadores

    call seleccionarDificultad

    call seleccionarCategoria

    call seleccionarRondas

    lea dx, mensajeConfirmacion
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call esperarTecla

    ret

configurarJuego ENDP

; Consulta si se desea continuar jugando.
preguntarOtraPartida PROC

; Vuelve a solicitar otra partida.
repetirOtraPartida:

    lea dx, mensajeOtraPartida
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call leerOpcionTeclado

    cmp al, '1'
    je continuarJuego

    cmp al, '2'
    je terminarJuego

    ; Evitar acumular mensajes sobre el resultado de la ronda
    call limpiarPantalla
    call mostrarTitulo
    call mostrarErrorOpcion
    jmp repetirOtraPartida

; Continua juego.
continuarJuego:

    mov continuarPartida, 1
    ret

; Termina juego.
terminarJuego:

    mov continuarPartida, 0
    ret

preguntarOtraPartida ENDP

;===========================
;7. Procedimientos del juego
;===========================

; Restablece la pantalla de texto de 80 por 25.
limpiarPantalla PROC

    push ax

    mov ah, 00h
    mov al, 03h
    int 10h ; BIOS: establece el modo de video.

    pop ax

    ret

limpiarPantalla ENDP

; Imprime el titulo del juego.
mostrarTitulo PROC

    push ax
    push dx

    lea dx, mensajeTitulo
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop dx
    pop ax

    ret

mostrarTitulo ENDP

; Muestra la figura correspondiente a los errores.
mostrarDibujo PROC

    push ax
    push dx

    cmp errores, 0
    je grafico0

    cmp errores, 1
    je grafico1

    cmp errores, 2
    je grafico2

    cmp errores, 3
    je grafico3

    cmp errores, 4
    je grafico4

    cmp errores, 5
    je grafico5

    jmp grafico6

; Selecciona el dibujo con 0 errores.
grafico0:
    lea dx, dibujo0
    jmp imprimirGrafico

; Selecciona el dibujo con 1 errores.
grafico1:
    lea dx, dibujo1
    jmp imprimirGrafico

; Selecciona el dibujo con 2 errores.
grafico2:
    lea dx, dibujo2
    jmp imprimirGrafico

; Selecciona el dibujo con 3 errores.
grafico3:
    lea dx, dibujo3
    jmp imprimirGrafico

; Selecciona el dibujo con 4 errores.
grafico4:
    lea dx, dibujo4
    jmp imprimirGrafico

; Selecciona el dibujo con 5 errores.
grafico5:
    lea dx, dibujo5
    jmp imprimirGrafico

; Selecciona el dibujo con 6 errores.
grafico6:
    lea dx, dibujo6

; Imprime dibujo.
imprimirGrafico:

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop dx
    pop ax

    ret

mostrarDibujo ENDP

; Imprime las letras reveladas y los espacios ocultos.
mostrarPalabra PROC

    push ax
    push dx
    push si

    lea dx, mensajePalabra
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov si, 0

; Recorre mostrar palabra.
cicloMostrarPalabra:

    mov dl, palabraVisible[si]

    cmp dl, '$'
    je terminarMostrarPalabra

    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    mov dl, ' '
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    inc si
    jmp cicloMostrarPalabra

; Termina mostrar palabra.
terminarMostrarPalabra:

    pop si
    pop dx
    pop ax

    ret

mostrarPalabra ENDP

; Muestra los intentos restantes.
mostrarIntentos PROC

    push ax
    push dx

    lea dx, mensajeIntentos
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov al, 6
    sub al, errores
    add al, 30h

    mov dl, al
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    pop dx
    pop ax

    ret

mostrarIntentos ENDP

; Imprime un caracter con atributo de color y avanza el cursor.
imprimirColor PROC

    push ax
    push bx
    push cx
    push dx

    mov ah, 09h
    mov bh, 0
    mov cx, 1
    int 10h ; BIOS: escribe caracter con atributo de color.

    ; Obtener posicion del cursor
    mov ah, 03h
    mov bh, 0
    int 10h ; BIOS: consulta la posicion del cursor.

    ; Avanzar el cursor
    inc dl

    mov ah, 02h
    mov bh, 0
    int 10h ; BIOS: posiciona el cursor.

    pop dx
    pop cx
    pop bx
    pop ax

    ret

imprimirColor ENDP

; Muestra las letras usadas con colores segun su resultado.
mostrarHistorial PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    lea dx, mensajeLetrasUsadas
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp cantidadUsadas, 0
    jne iniciarHistorial

    lea dx, mensajeNinguna
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    jmp terminarHistorial

; Inicia historial.
iniciarHistorial:

    mov di, 0

; Recorre historial.
cicloHistorial:

    mov al, cantidadUsadas
    mov ah, 0

    cmp di, ax
    jae mostrarLeyenda

    mov al, letrasUsadas[di]

    mov bx, palabraActual
    mov si, 0

; Busca color.
buscarColor:

    mov dl, [bx+si]

    cmp dl, 0
    je colorIncorrecto

    cmp dl, al
    je colorCorrecto

    inc si
    jmp buscarColor

; Selecciona color correcto.
colorCorrecto:

    mov bl, 0Ah
    jmp imprimirLetraColor

; Selecciona color incorrecto.
colorIncorrecto:

    mov bl, 0Ch

; Imprime letra color.
imprimirLetraColor:

    call imprimirColor

    mov al, ' '
    mov bl, 07h
    call imprimirColor

    inc di
    jmp cicloHistorial

; Muestra leyenda.
mostrarLeyenda:

    lea dx, mensajeLeyenda
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

; Termina historial.
terminarHistorial:

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

mostrarHistorial ENDP

; Imprime el nombre almacenado en el buffer DOS.
imprimirNickname PROC

    push ax
    push bx
    push cx
    push dx
    push si

    mov bx, dx

    mov cl, [bx+1]
    mov ch, 0

    mov si, 2

; Recorre nickname.
cicloNickname:

    cmp cx, 0
    je finImprimirNickname

    mov dl, [bx+si]

    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    inc si
    dec cx

    jmp cicloNickname

; Termina imprimir nickname.
finImprimirNickname:

    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

imprimirNickname ENDP

; Muestra el nombre del jugador en turno.
mostrarJugador PROC

    push ax
    push dx

    lea dx, mensajeJugadorActual
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp jugadorActual, 1
    je mostrarJugador1

    lea dx, nickname2
    jmp imprimirJugadorActual

; Muestra jugador 1.
mostrarJugador1:

    lea dx, nickname1

; Imprime jugador actual.
imprimirJugadorActual:

    call imprimirNickname

    pop dx
    pop ax

    ret

mostrarJugador ENDP

; Muestra el nivel de dificultad seleccionado.
mostrarNivel PROC

    push ax
    push dx

    lea dx, mensajeNivelActual
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp dificultad, 1
    je nivelFacil

    cmp dificultad, 2
    je nivelIntermedio

    jmp nivelDificil

; Selecciona nivel facil.
nivelFacil:

    lea dx, textoFacil
    jmp imprimirNivel

; Selecciona nivel intermedio.
nivelIntermedio:

    lea dx, textoIntermedio
    jmp imprimirNivel

; Selecciona nivel dificil.
nivelDificil:

    lea dx, textoDificil

; Imprime nivel.
imprimirNivel:

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop dx
    pop ax

    ret

mostrarNivel ENDP

; Selecciona una palabra pseudoaleatoria no utilizada del grupo.
seleccionarPalabra PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    ; Calcular posicion inicial de la categoria
    mov al, categoria
    dec al

    mov bl, 9
    mul bl

    mov cx, ax

    ; Calcular desplazamiento de dificultad
    mov al, dificultad
    dec al

    mov bl, 3
    mul bl

    add cx, ax

    ; Guardar indice inicial del grupo
    mov si, cx

    ; Obtener hora del sistema
    mov ah, 2Ch
    int 21h ; DOS: obtiene la hora del sistema.

    mov al, dl
    add al, dh

    ; Obtener residuo entre 0 y 2
    mov ah, 0
    mov bl, 3
    div bl

    mov al, ah
    mov ah, 0

    ; Guardar desplazamiento aleatorio
    mov di, ax

    ; Maximo de tres palabras por grupo
    mov cx, 3

; Busca palabra disponible.
buscarPalabraDisponible:

    ; Calcular indice de la palabra
    mov bx, si
    add bx, di

    ; Comprobar si ya fue utilizada
    cmp palabrasUtilizadas[bx], 0
    je palabraDisponible

    ; Probar la siguiente posicion
    inc di

    cmp di, 3
    jb continuarBusqueda

    mov di, 0

; Continua busqueda.
continuarBusqueda:

    loop buscarPalabraDisponible

    ; No quedan palabras en este grupo
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    stc
    ret

; Marca y selecciona una palabra no utilizada.
palabraDisponible:

    ; Marcar palabra como utilizada
    mov palabrasUtilizadas[bx], 1

    inc totalPalabrasUsadas

    ; Guardar indice seleccionado
    mov ax, bx
    mov numeroPalabra, al

    ; Obtener direccion desde la tabla
    shl bx, 1

    mov ax, tablaPalabras[bx]
    mov palabraActual, ax

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    clc
    ret

seleccionarPalabra ENDP

; Inicializa la palabra visible y calcula su longitud.
prepararPalabra PROC

    push ax
    push bx
    push si

    ; Restaurar todos los guiones
    mov si, 0

; Restaura guiones.
restaurarGuiones:

    mov palabraVisible[si], '_'

    inc si
    cmp si, 20
    jb restaurarGuiones

    mov palabraVisible[si], '$'

    ; Obtener direccion de la palabra
    mov bx, palabraActual
    mov si, 0

; Cuenta longitud.
contarLongitud:

    mov al, [bx+si]

    cmp al, 0
    je guardarLongitud

    inc si
    jmp contarLongitud

; Guarda longitud.
guardarLongitud:

    mov ax, si
    mov longitudPalabra, al

    mov palabraVisible[si], '$'

    pop si
    pop bx
    pop ax

    ret

prepararPalabra ENDP

; Restablece las variables de una ronda.
reiniciarPartida PROC

    push si

    mov errores, 0
    mov encontro, 0
    mov cantidadUsadas, 0
    mov estadoTurno, 0
    mov letraJugador, 0

    ; Reiniciar puntuacion de la ronda
    mov puntosRonda, 0
    mov victoriaRonda, 0
    mov resultadoRegistrado, 0
    mov rendicionRonda, 0
    mov ganadorRonda, 0

    ; Reiniciar comodines de la ronda
    mov comodinesDisponibles, 2
    mov comodinesUsados, 0
    mov cantidadOcultas, 0
    mov letraComodin, 0

    ; Limpiar historial de letras
    mov si, 0

; Limpia letras usadas.
limpiarLetrasUsadas:

    mov letrasUsadas[si], 0

    inc si
    cmp si, 26
    jb limpiarLetrasUsadas

    ; Preparar los guiones de la nueva palabra
    call prepararPalabra

    pop si

    ret

reiniciarPartida ENDP

; Muestra la categoria seleccionada.
mostrarCategoria PROC

    push ax
    push dx

    lea dx, mensajeCategoriaActual
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp categoria, 1
    je categoriaAnimales

    cmp categoria, 2
    je categoriaPaises

    jmp categoriaComputacion

; Selecciona categoria animales.
categoriaAnimales:

    lea dx, textoAnimales
    jmp imprimirCategoria

; Selecciona categoria paises.
categoriaPaises:

    lea dx, textoPaises
    jmp imprimirCategoria

; Selecciona categoria computacion.
categoriaComputacion:

    lea dx, textoComputacion

; Imprime categoria.
imprimirCategoria:

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop dx
    pop ax

    ret

mostrarCategoria ENDP

; Identifica al jugador que ingresa la palabra secreta.
mostrarJugadorSecreto PROC

    push ax
    push dx

    lea dx, mensajeTurnoSecreto
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp jugadorSecreto, 1
    je secretoJugador1

    lea dx, nickname2
    jmp imprimirJugadorSecreto

; Selecciona jugador secreto jugador 1.
secretoJugador1:

    lea dx, nickname1

; Imprime jugador secreto.
imprimirJugadorSecreto:

    call imprimirNickname

    pop dx
    pop ax

    ret

mostrarJugadorSecreto ENDP

; Muestra la ronda actual en modo multijugador.
mostrarRonda PROC

    push ax
    push dx

    ; Solo mostrar rondas en multijugador
    cmp modalidad, 2
    jne finMostrarRonda

    lea dx, mensajeRondaActual
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    ; Mostrar ronda actual
    mov dl, rondaActual
    add dl, 30h
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    ; Mostrar separador
    mov dl, '/'
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    ; Mostrar cantidad total de rondas
    mov dl, cantidadRondas
    add dl, 30h
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

; Termina mostrar ronda.
finMostrarRonda:

    pop dx
    pop ax

    ret

mostrarRonda ENDP

; Informa el rango de longitud segun la dificultad.
mostrarLongitudPermitida PROC

    push ax
    push dx

    cmp dificultad, 1
    je longitudNivelFacil

    cmp dificultad, 2
    je longitudNivelIntermedio

    jmp longitudNivelDificil

; Muestra longitud nivel facil.
longitudNivelFacil:

    lea dx, mensajeLongitudFacil
    jmp imprimirLongitudPermitida

; Muestra longitud nivel intermedio.
longitudNivelIntermedio:

    lea dx, mensajeLongitudIntermedio
    jmp imprimirLongitudPermitida

; Muestra longitud nivel dificil.
longitudNivelDificil:

    lea dx, mensajeLongitudDificil

; Imprime longitud permitida.
imprimirLongitudPermitida:

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop dx
    pop ax

    ret

mostrarLongitudPermitida ENDP

; Lee sin eco y valida la palabra del jugador.
ingresarPalabraSecreta PROC

    push ax
    push bx
    push dx
    push si

; Vuelve a solicitar palabra secreta.
repetirPalabraSecreta:

    call descartarEnterPendiente
    call limpiarPantalla
    call mostrarTitulo
    call mostrarRonda
    call mostrarJugadorSecreto
    call mostrarNivel
    call mostrarCategoria
    call mostrarLongitudPermitida

    lea dx, mensajeNoMirar
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, mensajeIngresarSecreta
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov si, 0
    mov longitudSecreta, 0
    mov entradaSecretaInvalida, 0

; Lee caracter secreto.
leerCaracterSecreto:

    ; Lee una tecla sin eco y descarta teclas extendidas; devuelve AL.
    call leerCaracterTeclado

    ; Enter termina el ingreso una vez iniciada la captura.
    cmp al, 0Dh
    je validarPalabraSecreta

; Comprueba retroceso.
comprobarRetroceso:

    ; Permitir borrar la ultima letra
    cmp al, 08h
    je borrarCaracterSecreto

    ; Convertir minusculas a mayusculas
    cmp al, 'a'
    jb validarCaracterSecreto

    cmp al, 'z'
    ja validarCaracterSecreto

    sub al, 20h

; Valida caracter secreto.
validarCaracterSecreto:

    cmp al, 'A'
    jb marcarEntradaInvalida

    cmp al, 'Z'
    ja marcarEntradaInvalida

    ; Evitar desbordamiento del arreglo
    cmp si, 20
    jae marcarEntradaInvalida

    ; Guardar caracter sin imprimirlo
    mov palabraSecreta[si], al

    inc si

    jmp leerCaracterSecreto

; Borra caracter secreto.
borrarCaracterSecreto:

    cmp si, 0
    je leerCaracterSecreto

    dec si

    mov palabraSecreta[si], 0

    jmp leerCaracterSecreto

; Marca entrada invalida.
marcarEntradaInvalida:

    mov entradaSecretaInvalida, 1

    jmp leerCaracterSecreto

; Valida palabra secreta.
validarPalabraSecreta:

    ; El CR ya termino la captura; conservar otro CR para la pausa.
    mov terminadorPendiente, 2

    ; Comprobar caracteres invalidos
    cmp entradaSecretaInvalida, 1
    je rechazarPalabraSecreta

    mov ax, si
    mov longitudSecreta, al

    cmp dificultad, 1
    je validarSecretaFacil

    cmp dificultad, 2
    je validarSecretaIntermedia

    jmp validarSecretaDificil

; Valida secreta facil.
validarSecretaFacil:

    cmp si, 4
    jb rechazarPalabraSecreta

    cmp si, 5
    ja rechazarPalabraSecreta

    jmp aceptarPalabraSecreta

; Valida secreta intermedia.
validarSecretaIntermedia:

    cmp si, 6
    jb rechazarPalabraSecreta

    cmp si, 8
    ja rechazarPalabraSecreta

    jmp aceptarPalabraSecreta

; Valida secreta dificil.
validarSecretaDificil:

    cmp si, 9
    jb rechazarPalabraSecreta

    cmp si, 12
    ja rechazarPalabraSecreta

    jmp aceptarPalabraSecreta

; Rechaza palabra secreta.
rechazarPalabraSecreta:

    lea dx, mensajeSecretaInvalida
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call esperarTecla

    jmp repetirPalabraSecreta

; Acepta palabra secreta.
aceptarPalabraSecreta:

    ; Agregar terminador de cadena
    mov palabraSecreta[si], 0

    ; Guardar direccion de la palabra
    lea ax, palabraSecreta
    mov palabraActual, ax

    lea dx, mensajeSecretaGuardada
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call esperarTecla

    pop si
    pop dx
    pop bx
    pop ax

    ret

ingresarPalabraSecreta ENDP

; Indica el cambio al jugador que debe adivinar.
entregarTurno PROC

    push ax
    push dx

    call limpiarPantalla
    call mostrarTitulo
    call mostrarRonda

    lea dx, mensajeTurnoAdivinar
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp jugadorActual, 1
    je entregarJugador1

    lea dx, nickname2
    jmp imprimirEntregaTurno

; Entrega jugador 1.
entregarJugador1:

    lea dx, nickname1

; Imprime entrega turno.
imprimirEntregaTurno:

    call imprimirNickname

    call esperarTecla

    pop dx
    pop ax

    ret

entregarTurno ENDP

; Intercambia los roles de los dos jugadores.
intercambiarJugadores PROC

    push ax

    mov al, jugadorActual

    xchg al, jugadorSecreto

    mov jugadorActual, al

    pop ax

    ret

intercambiarJugadores ENDP

;=====================
;8. Comodines de pista
;=====================

; Muestra la cantidad de pistas disponibles.
mostrarComodines PROC

    push ax
    push dx

    lea dx, mensajeComodines
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    ; Convertir cantidad a ASCII
    mov dl, comodinesDisponibles
    add dl, 30h

    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    pop dx
    pop ax

    ret

mostrarComodines ENDP

; Construye la lista de letras distintas aun ocultas.
obtenerLetrasOcultas PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    ; Reiniciar cantidad de letras distintas
    mov cantidadOcultas, 0

    ; Obtener direccion de la palabra actual
    mov bx, palabraActual

    mov si, 0

; Recorrer letras ocultas.
recorrerLetrasOcultas:

    ; Comprobar fin de palabra
    mov al, longitudPalabra
    mov ah, 0

    cmp si, ax
    jae finObtenerOcultas

    ; Verificar si la posicion sigue oculta
    cmp palabraVisible[si], '_'
    jne siguienteLetraOculta

    ; Obtener letra original
    mov dl, [bx+si]

    ; Buscar si ya esta registrada
    mov di, 0

    mov cl, cantidadOcultas
    mov ch, 0

; Busca oculta repetida.
buscarOcultaRepetida:

    cmp di, cx
    jae guardarLetraOculta

    cmp letrasOcultas[di], dl
    je siguienteLetraOculta

    inc di

    jmp buscarOcultaRepetida

; Guarda letra oculta.
guardarLetraOculta:

    mov letrasOcultas[di], dl

    inc cantidadOcultas

; Avanza a letra oculta.
siguienteLetraOculta:

    inc si

    jmp recorrerLetrasOcultas

; Termina obtener ocultas.
finObtenerOcultas:

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

obtenerLetrasOcultas ENDP

; Revela una letra oculta y actualiza el contador de pistas.
utilizarComodin PROC

    push ax
    push bx
    push cx
    push dx
    push si

    ; Verificar disponibilidad
    cmp comodinesDisponibles, 0
    jne comprobarLetrasComodin

    mov estadoTurno, 6
    jmp finUtilizarComodin

; Comprueba letras comodin.
comprobarLetrasComodin:

    ; Obtener letras distintas pendientes
    call obtenerLetrasOcultas

    ; Deben faltar al menos dos letras distintas
    cmp cantidadOcultas, 2
    jae seleccionarLetraComodin

    mov estadoTurno, 7
    jmp finUtilizarComodin

; Selecciona letra comodin.
seleccionarLetraComodin:

    ; Obtener hora del sistema
    mov ah, 2Ch
    int 21h ; DOS: obtiene la hora del sistema.

    ; Combinar segundos y centesimas
    mov al, dl
    add al, dh

    ; Obtener indice pseudoaleatorio
    mov ah, 0
    mov bl, cantidadOcultas

    div bl

    ; El residuo queda en AH
    mov bl, ah
    mov bh, 0

    ; Obtener letra seleccionada
    mov al, letrasOcultas[bx]

    mov letraComodin, al

    ; Revelar todas sus apariciones
    mov bx, palabraActual
    mov si, 0

    mov cl, longitudPalabra
    mov ch, 0

; Revela letra comodin.
revelarLetraComodin:

    mov al, [bx+si]

    cmp al, letraComodin
    jne siguientePosicionComodin

    mov palabraVisible[si], al

; Avanza a posicion comodin.
siguientePosicionComodin:

    inc si

    loop revelarLetraComodin

    ; Registrar letra en el historial
    mov bx, 0
    mov bl, cantidadUsadas

    mov al, letraComodin
    mov letrasUsadas[bx], al

    inc cantidadUsadas

    ; Actualizar cantidad de comodines
    dec comodinesDisponibles
    inc comodinesUsados

    ; Indicar uso exitoso
    mov estadoTurno, 5

; Termina utilizar comodin.
finUtilizarComodin:

    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

utilizarComodin ENDP

;===============
;9. Estadisticas
;===============

; Convierte un entero sin signo a caracteres decimales.
imprimirNumero PROC

    push ax
    push bx
    push cx
    push dx

    ; Caso especial: numero cero
    cmp ax, 0
    jne convertirNumero

    mov dl, '0'
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    jmp finImprimirNumero

; Convierte numero.
convertirNumero:

    mov bx, 10
    mov cx, 0

; Extrae digitos.
extraerDigitos:

    ; Dividir DX:AX entre 10
    mov dx, 0
    div bx

    ; Guardar residuo en la pila
    push dx

    inc cx

    ; Repetir mientras exista cociente
    cmp ax, 0
    jne extraerDigitos

; Imprime digitos.
imprimirDigitos:

    ; Recuperar digito de la pila
    pop dx

    ; Convertir a ASCII
    add dl, 30h

    ; Imprimir caracter
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.

    loop imprimirDigitos

; Termina imprimir numero.
finImprimirNumero:

    pop dx
    pop cx
    pop bx
    pop ax

    ret

imprimirNumero ENDP

; Calcula 100 menos 15 por error y 10 por pista; derrota vale cero.
calcularPuntos PROC

    push ax
    push bx
    push cx

    ; Si perdio, obtiene cero puntos
    cmp victoriaRonda, 1
    jne calcularDerrota

    ; Calcular penalizacion por errores
    mov al, errores
    mov bl, 15

    mul bl

    ; Guardar penalizacion por errores
    mov cx, ax

    ; Calcular penalizacion por comodines
    mov al, comodinesUsados
    mov bl, 10

    mul bl

    ; Sumar ambas penalizaciones
    add cx, ax

    ; Puntaje base
    mov bx, 100

    ; Evitar resultados negativos
    cmp cx, bx
    jae calcularDerrota

    ; Aplicar penalizaciones
    sub bx, cx

    mov puntosRonda, bx

    jmp finCalcularPuntos

; Calcula derrota.
calcularDerrota:

    mov puntosRonda, 0

; Termina calcular puntos.
finCalcularPuntos:

    pop cx
    pop bx
    pop ax

    ret

calcularPuntos ENDP

; Registra una sola vez el resultado y las estadisticas de la ronda.
registrarResultado PROC

    push ax
    push bx

    ; Evitar registrar dos veces la misma ronda
    cmp resultadoRegistrado, 0
    je registrarRondaPendiente

    jmp finRegistrarResultado

; Registra ronda pendiente.
registrarRondaPendiente:

    mov resultadoRegistrado, 1

    ; Conservar el ultimo resultado completado contra la maquina
    cmp modalidad, 1
    jne registrarRendicionContrario

    mov ultimoResultadoMaquina, 2

    cmp rendicionRonda, 1
    je guardarRendicionMaquina

    cmp victoriaRonda, 1
    jne registrarRendicionContrario

    mov ultimoResultadoMaquina, 1
    jmp registrarRendicionContrario

; Guarda rendicion maquina.
guardarRendicionMaquina:

    mov ultimoResultadoMaquina, 3

; Registra rendicion contrario.
registrarRendicionContrario:

    ; Registrar la victoria por rendicion del jugador contrario
    cmp rendicionRonda, 1
    jne calcularResultadoRonda

    cmp modalidad, 2
    jne calcularResultadoRonda

    cmp ganadorRonda, 1
    jne comprobarGanadorRendicion2

    inc victoriasRendicion1
    jmp calcularResultadoRonda

; Comprueba ganador rendicion 2.
comprobarGanadorRendicion2:

    cmp ganadorRonda, 2
    jne calcularResultadoRonda

    inc victoriasRendicion2

; Calcula resultado ronda.
calcularResultadoRonda:

    ; Calcular puntos de la ronda
    call calcularPuntos

    ; Determinar jugador actual
    cmp jugadorActual, 1
    je registrarJugador1

    jmp registrarJugador2

; Registra jugador 1.
registrarJugador1:

    ; Acumular puntos
    mov ax, puntosRonda
    add puntajeJugador1, ax

    ; Guardar errores de la ronda
    mov bx, 0
    mov bl, rondasJugadas1

    mov al, errores

    ; Evitar escribir fuera del historial
    cmp bx, 27
    jae acumularErroresJugador1

    mov historialErrores1[bx], al

; Acumula errores jugador 1.
acumularErroresJugador1:

    ; Acumular errores
    mov ah, 0
    add erroresTotales1, ax

    ; Incrementar rondas jugadas
    inc rondasJugadas1

    ; Comprobar si gano
    cmp victoriaRonda, 1
    jne finRegistrarResultado

    inc palabrasAdivinadas1

    jmp finRegistrarResultado

; Registra jugador 2.
registrarJugador2:

    ; Acumular puntos
    mov ax, puntosRonda
    add puntajeJugador2, ax

    ; Guardar errores de la ronda
    mov bx, 0
    mov bl, rondasJugadas2

    mov al, errores

    ; Evitar escribir fuera del historial
    cmp bx, 27
    jae acumularErroresJugador2

    mov historialErrores2[bx], al

; Acumula errores jugador 2.
acumularErroresJugador2:

    ; Acumular errores
    mov ah, 0
    add erroresTotales2, ax

    ; Incrementar rondas jugadas
    inc rondasJugadas2

    ; Comprobar si gano
    cmp victoriaRonda, 1
    jne finRegistrarResultado

    inc palabrasAdivinadas2

; Termina registrar resultado.
finRegistrarResultado:

    pop bx
    pop ax

    ret

registrarResultado ENDP

; Muestra el puntaje acumulado del jugador actual.
mostrarPuntaje PROC

    push ax
    push dx

    lea dx, mensajePuntaje
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    ; Determinar jugador actual
    cmp jugadorActual, 1
    je puntajeActualJugador1

    mov ax, puntajeJugador2
    jmp imprimirPuntajeActual

; Selecciona puntaje actual jugador 1.
puntajeActualJugador1:

    mov ax, puntajeJugador1

; Imprime puntaje actual.
imprimirPuntajeActual:

    call imprimirNumero

    pop dx
    pop ax

    ret

mostrarPuntaje ENDP

; Muestra los puntos obtenidos en la ronda.
mostrarPuntosRonda PROC

    push ax
    push dx

    lea dx, mensajePuntosRonda
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov ax, puntosRonda

    call imprimirNumero

    pop dx
    pop ax

    ret

mostrarPuntosRonda ENDP

; Coordina la presentacion de las estadisticas finales.
mostrarEstadisticasFinales PROC

    push ax
    push bx

    ; BX selecciona al jugador sin modificar sus datos ni los roles
    mov bx, 1

    cmp modalidad, 2
    jne mostrarPrimerJugadorFinal

    ; Comparar puntajes de 16 bits sin signo
    mov ax, puntajeJugador1
    cmp ax, puntajeJugador2
    jae mostrarPrimerJugadorFinal

    mov bx, 2

; Muestra primer jugador final.
mostrarPrimerJugadorFinal:

    call mostrarEstadisticasJugador

    cmp modalidad, 2
    jne finMostrarEstadisticasFinales

    call esperarTecla

    ; Mostrar al otro jugador conservando el orden de los datos originales
    mov ax, 3
    sub ax, bx
    mov bx, ax

    call mostrarEstadisticasJugador

; Termina mostrar estadisticas finales.
finMostrarEstadisticasFinales:

    pop bx
    pop ax

    ret

mostrarEstadisticasFinales ENDP

; Imprime el encabezado de la pantalla de resultados.
mostrarEncabezadoEstadisticas PROC

    push ax
    push dx

    call limpiarPantalla

    lea dx, mensajeEstadisticasFinales
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, mensajeModalidadFinal
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, textoMaquinaJugador

    cmp modalidad, 2
    jne imprimirModalidadFinal

    lea dx, textoJugadorJugador

; Imprime modalidad final.
imprimirModalidadFinal:

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, mensajeJugadorActual
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, nickname1

    cmp bx, 1
    je imprimirNicknameFinal

    lea dx, nickname2

; Imprime nickname final.
imprimirNicknameFinal:

    call imprimirNickname

    pop dx
    pop ax

    ret

mostrarEncabezadoEstadisticas ENDP

; Imprime un dato numerico de las estadisticas.
imprimirDatoEstadistico PROC

    ; DX contiene el mensaje y AX el valor sin signo de 16 bits
    push ax

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop ax

    call imprimirNumero

    ret

imprimirDatoEstadistico ENDP

; Presenta los resultados individuales del jugador.
mostrarEstadisticasJugador PROC

    push ax
    push cx
    push dx

    call mostrarEncabezadoEstadisticas

    mov ax, puntajeJugador1

    cmp bx, 1
    je imprimirPuntajeFinal

    mov ax, puntajeJugador2

; Imprime puntaje final.
imprimirPuntajeFinal:

    lea dx, mensajePuntajeFinal
    call imprimirDatoEstadistico

    mov ah, 0
    mov al, palabrasAdivinadas1

    cmp bx, 1
    je imprimirPalabrasFinales

    mov al, palabrasAdivinadas2

; Imprime palabras finales.
imprimirPalabrasFinales:

    lea dx, mensajePalabrasAdivinadas
    call imprimirDatoEstadistico

    mov ah, 0
    mov al, rondasJugadas1

    cmp bx, 1
    je imprimirRondasFinales

    mov al, rondasJugadas2

; Imprime rondas finales.
imprimirRondasFinales:

    ; Conservar la cantidad para decidir si hay una pagina de historial
    mov cx, ax
    lea dx, mensajeRondasJugadas
    call imprimirDatoEstadistico

    mov ax, erroresTotales1

    cmp bx, 1
    je imprimirErroresFinales

    mov ax, erroresTotales2

; Imprime errores finales.
imprimirErroresFinales:

    lea dx, mensajeErroresTotales
    call imprimirDatoEstadistico

    cmp modalidad, 2
    jne mostrarResultadoJugadorFinal

    mov ah, 0
    mov al, victoriasRendicion1

    cmp bx, 1
    je imprimirRendicionesFinales

    mov al, victoriasRendicion2

; Imprime rendiciones finales.
imprimirRendicionesFinales:

    lea dx, mensajeVictoriasRendicion
    call imprimirDatoEstadistico

; Muestra resultado jugador final.
mostrarResultadoJugadorFinal:

    call mostrarResultadoFinal
    call mostrarRondaInconclusa

    cmp cx, 0
    je finMostrarEstadisticasJugador

    call esperarTecla
    call mostrarHistorialEstadisticas

; Termina mostrar estadisticas jugador.
finMostrarEstadisticasJugador:

    pop dx
    pop cx
    pop ax

    ret

mostrarEstadisticasJugador ENDP

; Presenta el resultado final segun la modalidad.
mostrarResultadoFinal PROC

    push ax
    push dx

    cmp modalidad, 2
    je resultadoFinalMultijugador

    lea dx, mensajeUltimaRonda
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, textoSinRondas

    cmp rondasJugadas1, 0
    je imprimirResultadoFinal

    lea dx, textoGanador

    cmp ultimoResultadoMaquina, 1
    je imprimirResultadoFinal

    lea dx, textoPerdedor
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp ultimoResultadoMaquina, 3
    jne finMostrarResultadoFinal

    lea dx, textoPorRendicion
    jmp imprimirResultadoFinal

; Prepara resultado final multijugador.
resultadoFinalMultijugador:

    lea dx, mensajeResultadoPuntaje
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov ax, puntajeJugador1
    cmp ax, puntajeJugador2
    je resultadoFinalEmpate
    ja mayorPuntajeJugador1

    cmp bx, 2
    je resultadoFinalGanador

    jmp resultadoFinalPerdedor

; Identifica mayor puntaje jugador 1.
mayorPuntajeJugador1:

    cmp bx, 1
    je resultadoFinalGanador

; Prepara resultado final perdedor.
resultadoFinalPerdedor:

    lea dx, textoPerdedor
    jmp imprimirResultadoFinal

; Prepara resultado final ganador.
resultadoFinalGanador:

    lea dx, textoGanador
    jmp imprimirResultadoFinal

; Prepara resultado final empate.
resultadoFinalEmpate:

    lea dx, textoEmpate

; Imprime resultado final.
imprimirResultadoFinal:

    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

; Termina mostrar resultado final.
finMostrarResultadoFinal:

    pop dx
    pop ax

    ret

mostrarResultadoFinal ENDP

; Informa si una ronda quedo sin completar.
mostrarRondaInconclusa PROC

    push ax
    push dx

    ; Una palabra activa sin resultado no debe sumarse a las estadisticas
    cmp palabraActual, 0
    je finMostrarRondaInconclusa

    cmp resultadoRegistrado, 0
    jne finMostrarRondaInconclusa

    mov al, jugadorActual
    mov ah, 0
    cmp bx, ax
    jne finMostrarRondaInconclusa

    lea dx, mensajeRondaInconclusa
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, nickname1

    cmp bx, 1
    je imprimirJugadorInconcluso

    lea dx, nickname2

; Imprime jugador inconcluso.
imprimirJugadorInconcluso:

    call imprimirNickname

    lea dx, mensajeNoContabilizada
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

; Termina mostrar ronda inconclusa.
finMostrarRondaInconclusa:

    pop dx
    pop ax

    ret

mostrarRondaInconclusa ENDP

; Muestra los errores registrados por ronda.
mostrarHistorialEstadisticas PROC

    push ax
    push cx
    push dx
    push si
    push di
    push bp

    ; Seleccionar el historial del jugador indicado por BX
    lea si, historialErrores1
    mov cl, rondasJugadas1
    mov ch, 0

    cmp bx, 1
    je limitarHistorialFinal

    lea si, historialErrores2
    mov cl, rondasJugadas2

; Limita historial final.
limitarHistorialFinal:

    ; Cada arreglo tiene espacio para 27 rondas como maximo
    cmp cx, 27
    jbe comprobarHistorialFinal

    mov cx, 27

; Comprueba historial final.
comprobarHistorialFinal:

    cmp cx, 0
    jne iniciarHistorialFinal

    jmp finMostrarHistorialEstadisticas

; Inicia historial final.
iniciarHistorialFinal:

    mov di, 0

; Inicia pagina historial final.
paginaHistorialFinal:

    call mostrarEncabezadoEstadisticas

    lea dx, mensajeHistorialFinal
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    ; Diez registros por pagina para mantener visible toda la informacion
    mov bp, 10

; Imprime ronda historial.
imprimirRondaHistorial:

    lea dx, mensajeRondaHistorial
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov ax, di
    inc ax
    call imprimirNumero

    lea dx, textoSeparadorErrores
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov al, [si]
    mov ah, 0
    call imprimirNumero

    inc si
    inc di
    dec cx
    je finMostrarHistorialEstadisticas

    dec bp
    jne imprimirRondaHistorial

    call esperarTecla
    jmp paginaHistorialFinal

; Termina mostrar historial estadisticas.
finMostrarHistorialEstadisticas:

    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop ax

    ret

mostrarHistorialEstadisticas ENDP

;====================
;10. Menu de acciones
;====================

; Imprime las opciones disponibles durante el juego.
mostrarMenuAcciones PROC

    push ax
    push dx

    lea dx, mensajeOpcionComodin
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop dx
    pop ax

    ret

mostrarMenuAcciones ENDP

; Solicita confirmacion antes de ejecutar una accion.
confirmarAccion PROC

    push ax
    push bx
    push dx

    ; DX contiene el mensaje de la accion
    mov bx, dx

; Vuelve a solicitar confirmacion accion.
repetirConfirmacionAccion:

    ; La confirmacion tiene su propia pantalla, tambien al reintentar
    call limpiarPantalla
    call mostrarTitulo

    mov dx, bx
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    lea dx, mensajeConfirmarAccion
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    call leerOpcionTeclado

    cmp al, '1'
    je accionConfirmada

    cmp al, '2'
    je accionCancelada

    call mostrarErrorOpcion
    jmp repetirConfirmacionAccion

; Procesa accion confirmada.
accionConfirmada:

    pop dx
    pop bx
    pop ax

    ; CF = 1 cuando se confirma
    stc
    ret

; Procesa accion cancelada.
accionCancelada:

    pop dx
    pop bx
    pop ax

    ; CF = 0 cuando se cancela
    clc
    ret

confirmarAccion ENDP

; Registra la rendicion como resultado de la ronda.
rendirse PROC

    ; El cierre de derrota conserva errores y registra la ronda una sola vez
    mov rendicionRonda, 1

    ret

rendirse ENDP

; Presenta el mensaje de rendicion.
mostrarRendicion PROC

    push ax
    push dx

    cmp rendicionRonda, 1
    jne finMostrarRendicion

    lea dx, mensajeRendicion
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp modalidad, 2
    jne finMostrarRendicion

    lea dx, mensajeGanadorRendicion
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp ganadorRonda, 1
    je ganadorRendicionJugador1

    lea dx, nickname2
    jmp imprimirGanadorRendicion

; Identifica ganador rendicion jugador 1.
ganadorRendicionJugador1:

    lea dx, nickname1

; Imprime ganador rendicion.
imprimirGanadorRendicion:

    call imprimirNickname

; Termina mostrar rendicion.
finMostrarRendicion:

    pop dx
    pop ax

    ret

mostrarRendicion ENDP

; Restablece la configuracion y estadisticas sin reutilizar palabras.
reiniciarJuego PROC

    push si

    ; Reiniciar configuracion de los jugadores
    mov modalidad, 0
    mov dificultad, 0
    mov categoria, 0
    mov jugadorActual, 1
    mov jugadorSecreto, 1
    mov cantidadRondas, 1
    mov rondaActual, 1
    mov byte ptr nickname1[1], 0
    mov byte ptr nickname2[1], 0

    mov si, 0

; Limpia nicknames.
limpiarNicknames:

    mov nickname1[si+2], 0
    mov nickname2[si+2], 0

    inc si
    cmp si, 12
    jb limpiarNicknames

    ; Descartar la ronda inconclusa sin registrar resultado
    mov letraJugador, 0
    mov encontro, 0
    mov errores, 0
    mov cantidadUsadas, 0
    mov longitudPalabra, 0
    mov palabraActual, 0
    mov numeroPalabra, 0
    mov estadoTurno, 0
    mov continuarPartida, 0
    mov longitudSecreta, 0
    mov entradaSecretaInvalida, 0

    ; Reiniciar comodines
    mov comodinesDisponibles, 2
    mov comodinesUsados, 0
    mov cantidadOcultas, 0
    mov letraComodin, 0

    mov si, 0

; Limpia letras juego.
limpiarLetrasJuego:

    mov letrasUsadas[si], 0
    mov letrasOcultas[si], 0

    inc si
    cmp si, 26
    jb limpiarLetrasJuego

    ; Limpiar la palabra anterior sin utilizar su direccion
    mov si, 0

; Limpia palabras juego.
limpiarPalabrasJuego:

    mov palabraSecreta[si], 0
    mov palabraVisible[si], '_'

    inc si
    cmp si, 20
    jb limpiarPalabrasJuego

    mov palabraSecreta[si], 0
    mov palabraVisible[si], '$'

    ; Reiniciar puntajes y estadisticas acumuladas
    mov puntajeJugador1, 0
    mov puntajeJugador2, 0
    mov puntosRonda, 0
    mov palabrasAdivinadas1, 0
    mov palabrasAdivinadas2, 0
    mov rondasJugadas1, 0
    mov rondasJugadas2, 0
    mov erroresTotales1, 0
    mov erroresTotales2, 0
    mov ultimoResultadoMaquina, 0
    mov victoriaRonda, 0
    mov resultadoRegistrado, 0
    mov rendicionRonda, 0
    mov ganadorRonda, 0
    mov victoriasRendicion1, 0
    mov victoriasRendicion2, 0

    mov si, 0

; Limpia historial juego.
limpiarHistorialJuego:

    mov historialErrores1[si], 0
    mov historialErrores2[si], 0

    inc si
    cmp si, 27
    jb limpiarHistorialJuego

    ; Conservar palabrasUtilizadas y totalPalabrasUsadas
    ; reiniciarPartida se ejecuta al seleccionar una palabra valida
    pop si

    ret

reiniciarJuego ENDP

;===============================
;11. Manejo de archivos externos
;===============================

; Los TXT separan las palabras del codigo y permiten editarlas sin recompilar.

; Carga los nueve TXT al iniciar; CF indica error y conserva el banco al reiniciar.
cargarBancoPalabras PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov si, 0

; Carga siguiente archivo.
cargarSiguienteArchivo:

    ; SI = indice de archivo (0..8); BX = indice de tabla de offsets.
    mov bx, si
    shl bx, 1
    mov ax, tablaArchivos[bx]
    mov nombreArchivoActual, ax

    mov al, longitudesMinimasArchivo[si]
    mov longitudMinimaArchivo, al
    mov al, longitudesMaximasArchivo[si]
    mov longitudMaximaArchivo, al

    ; Cada archivo ocupa tres entradas DW: indice * 3 * 2 bytes.
    ; MUL BX es una multiplicacion de 16 bits disponible en 8086.
    mov ax, si
    mov bx, 6
    mul bx
    mov indiceTablaArchivo, ax

    call cargarArchivoPalabras
    jnc comprobarPalabrasRepetidas

    jmp mostrarFalloCargaBanco

; Comprueba palabras repetidas.
comprobarPalabrasRepetidas:

    ; Las marcas existentes identifican posiciones. Rechazar textos
    ; duplicados evita repetir una palabra desde otra posicion del TXT.
    call validarPalabrasArchivo
    jnc continuarCargaArchivos

; Muestra fallo carga banco.
mostrarFalloCargaBanco:

    call mostrarErrorArchivo

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    stc
    ret

; Continua carga archivos.
continuarCargaArchivos:

    ; Un punto por archivo validado, sin alterar el indice.
    push ax
    push dx
    push si
    mov dl, '.'
    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.
    pop si
    pop dx
    pop ax
    inc si
    cmp si, 9
    jae bancoArchivosCompleto

    jmp cargarSiguienteArchivo

; Devuelve exito tras cargar los nueve archivos.
bancoArchivosCompleto:

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    clc
    ret

cargarBancoPalabras ENDP

; Abre, lee, cierra y valida un TXT; CF indica error.
cargarArchivoPalabras PROC

    push ax
    push bx
    push cx
    push dx

    mov bytesArchivo, 0
    mov tamanoArchivo, 0
    mov motivoErrorArchivo, 0
    mov codigoErrorArchivo, 0
    mov archivoAbierto, 0

    ; DOS 3Dh abre el TXT en lectura; AX devuelve el manejador o error si CF=1.
    mov dx, nombreArchivoActual
    mov ax, 3D00h
    int 21h ; DOS: abre el archivo y devuelve su manejador.
    jnc archivoListoParaLeer

    mov codigoErrorArchivo, ax
    lea dx, mensajeArchivoFaltante
    cmp ax, 2                  ; DOS 2: archivo no encontrado.
    je guardarErrorApertura
    cmp ax, 3                  ; DOS 3: ruta no encontrada.
    je guardarErrorApertura

    lea dx, mensajeArchivoApertura

; Guarda error apertura.
guardarErrorApertura:

    mov motivoErrorArchivo, dx
    jmp devolverErrorCarga

; Prepara la lectura del archivo abierto.
archivoListoParaLeer:

    mov manejadorArchivo, ax
    mov archivoAbierto, 1

    ; Mide el TXT antes de leer para evitar bytes adicionales de Emu8086.
    call medirArchivoPalabras
    jnc leerBloqueArchivo

    jmp terminarLecturaArchivo

; Lee bloque archivo.
leerBloqueArchivo:

    ; Leer exactamente el tamano medido, sin reintentos ni lectura EOF.
    mov bx, manejadorArchivo
    mov cx, tamanoArchivo
    lea dx, bufferArchivo
    mov ah, 3Fh
    int 21h ; DOS: lee CX bytes al buffer DS:DX.
    jnc comprobarBytesLeidos

    mov codigoErrorArchivo, ax
    jmp registrarErrorLectura

; Comprueba bytes leidos.
comprobarBytesLeidos:

    cmp ax, tamanoArchivo
    jne registrarErrorLectura
    mov bytesArchivo, ax
    jmp terminarLecturaArchivo

; Registra error lectura.
registrarErrorLectura:

    mov motivoErrorArchivo, OFFSET mensajeArchivoLectura

; Termina lectura archivo.
terminarLecturaArchivo:

    ; Cierra el archivo incluso si falla la lectura, antes de validar los datos.
    call cerrarArchivoPalabras
    jnc comprobarResultadoLectura

    jmp devolverErrorCarga

; Comprueba resultado lectura.
comprobarResultadoLectura:

    cmp motivoErrorArchivo, 0
    je analizarDatosArchivo

    jmp devolverErrorCarga

; Analiza datos archivo.
analizarDatosArchivo:

    call procesarArchivoPalabras
    jnc devolverCargaCorrecta

; Devuelve error carga.
devolverErrorCarga:

    pop dx
    pop cx
    pop bx
    pop ax

    stc
    ret

; Devuelve carga correcta.
devolverCargaCorrecta:

    pop dx
    pop cx
    pop bx
    pop ax

    clc
    ret

cargarArchivoPalabras ENDP

; DOS 42h mide el archivo (DX:AX) y vuelve al inicio; CF indica error.
medirArchivoPalabras PROC

    push ax
    push bx
    push cx
    push dx

    mov bx, manejadorArchivo
    mov cx, 0
    mov dx, 0
    mov ax, 4202h
    int 21h ; DOS: cambia o consulta la posicion del archivo.
    jnc validarTamanoArchivo

    jmp errorPosicionArchivo

; Valida tamano archivo.
validarTamanoArchivo:

    cmp dx, 0
    jne tamanoArchivoExcesivo

    cmp ax, 42
    ja tamanoArchivoExcesivo

    cmp ax, 0
    je tamanoArchivoVacio

    mov tamanoArchivo, ax

    ; Se recargan todos los parametros: DX acaba de contener la mitad
    ; alta del tamano y AX el resultado, no los argumentos del servicio.
    mov bx, manejadorArchivo
    mov cx, 0
    mov dx, 0
    mov ax, 4200h
    int 21h ; DOS: cambia o consulta la posicion del archivo.
    jnc comprobarInicioArchivo

; Registra error posicion archivo.
errorPosicionArchivo:

    mov codigoErrorArchivo, ax
    mov motivoErrorArchivo, OFFSET mensajeArchivoPosicion
    jmp devolverErrorMedicion

; Comprueba inicio archivo.
comprobarInicioArchivo:

    cmp dx, 0
    jne inicioArchivoIncorrecto

    cmp ax, 0
    jne inicioArchivoIncorrecto

    pop dx
    pop cx
    pop bx
    pop ax

    clc
    ret

; Detecta inicio archivo incorrecto.
inicioArchivoIncorrecto:

    ; CF estaba limpio, pero la posicion devuelta no es el inicio.
    ; No presentar AX como codigo DOS porque es una posicion.
    mov motivoErrorArchivo, OFFSET mensajeArchivoPosicion
    jmp devolverErrorMedicion

; Tamano archivo excesivo.
tamanoArchivoExcesivo:

    mov motivoErrorArchivo, OFFSET mensajeArchivoGrande
    jmp devolverErrorMedicion

; Tamano archivo vacio.
tamanoArchivoVacio:

    mov motivoErrorArchivo, OFFSET mensajeArchivoVacio

; Devuelve error medicion.
devolverErrorMedicion:

    pop dx
    pop cx
    pop bx
    pop ax

    stc
    ret

medirArchivoPalabras ENDP

; DOS 3Eh cierra el manejador BX; CF indica error.
cerrarArchivoPalabras PROC

    push ax
    push bx

    cmp archivoAbierto, 0
    je cierreArchivoCorrecto

    mov bx, manejadorArchivo
    mov ah, 3Eh
    int 21h ; DOS: cierra el manejador BX.
    jnc marcarArchivoCerrado

    mov codigoErrorArchivo, ax
    mov motivoErrorArchivo, OFFSET mensajeArchivoCierre

    pop bx
    pop ax

    stc
    ret

; Marca archivo cerrado.
marcarArchivoCerrado:

    mov archivoAbierto, 0

; Cierre archivo correcto.
cierreArchivoCorrecto:

    pop bx
    pop ax

    clc
    ret

cerrarArchivoPalabras ENDP

; Separa tres palabras: SI recorre bytes, DI guarda letras, DL cuenta letras y DH palabras.
procesarArchivoPalabras PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov si, 0
    mov bx, indiceTablaArchivo
    mov di, tablaPalabras[bx]
    mov dx, 0

; Examina byte archivo.
examinarByteArchivo:

    cmp si, bytesArchivo
    jb obtenerByteArchivo

    ; Se admite que la ultima palabra no tenga salto de linea final.
    cmp dl, 0
    jne completarPalabraArchivo

    jmp comprobarTresPalabras

; Obtiene byte archivo.
obtenerByteArchivo:

    mov al, bufferArchivo[si]
    inc si

    cmp al, 0Dh
    jne comprobarSaltoLF

    ; CR solo es valido seguido por LF, y ambos deben estar leidos.
    cmp si, bytesArchivo
    jb comprobarParejaCRLF

    jmp rechazarDatosArchivo

; Comprueba pareja CRLF.
comprobarParejaCRLF:

    cmp bufferArchivo[si], 0Ah
    je consumirParejaCRLF

    jmp rechazarDatosArchivo

; Consume pareja CRLF.
consumirParejaCRLF:

    inc si
    jmp completarPalabraArchivo

; Comprueba salto LF.
comprobarSaltoLF:

    cmp al, 0Ah
    je completarPalabraArchivo

    ; Rechazar una cuarta palabra antes de tocar otra entrada de tabla.
    cmp dh, 3
    jb comprobarLetraArchivo

    jmp rechazarDatosArchivo

; Comprueba letra archivo.
comprobarLetraArchivo:

    ; Solo ASCII A-Z: no espacios, minusculas, tildes, N con tilde,
    ; numeros, BOM UTF-8, NUL, '$' ni marcador DOS Ctrl+Z.
    cmp al, 'A'
    jae comprobarLimiteAlfabeto

    jmp rechazarDatosArchivo

; Comprueba limite alfabeto.
comprobarLimiteAlfabeto:

    cmp al, 'Z'
    jbe comprobarLongitudArchivo

    jmp rechazarDatosArchivo

; Comprueba longitud archivo.
comprobarLongitudArchivo:

    ; Validar ANTES de escribir. Los limites de la tabla son <= 12,
    ; por lo que siempre queda un byte reservado para el terminador.
    cmp dl, longitudMaximaArchivo
    jb guardarLetraArchivo

    jmp rechazarDatosArchivo

; Guarda letra archivo.
guardarLetraArchivo:

    mov [di], al
    inc di
    inc dl
    jmp examinarByteArchivo

; Completar palabra archivo.
completarPalabraArchivo:

    ; Esto tambien rechaza lineas vacias y saltos de linea sobrantes.
    cmp dl, longitudMinimaArchivo
    jae comprobarCantidadPalabras

    jmp rechazarDatosArchivo

; Comprueba cantidad palabras.
comprobarCantidadPalabras:

    cmp dh, 3
    jb terminarCadenaArchivo

    jmp rechazarDatosArchivo

; Termina cadena archivo.
terminarCadenaArchivo:

    mov byte ptr [di], 0
    inc dh
    mov dl, 0

    ; No consultar una cuarta entrada: podria pertenecer a otro grupo
    ; o quedar fuera de tablaPalabras en el noveno archivo.
    cmp dh, 3
    je continuarAnalisisArchivo

    add bx, 2
    mov di, tablaPalabras[bx]

; Continua analisis archivo.
continuarAnalisisArchivo:

    jmp examinarByteArchivo

; Comprueba tres palabras.
comprobarTresPalabras:

    cmp dh, 3
    je datosArchivoCorrectos

; Rechaza datos archivo.
rechazarDatosArchivo:

    mov motivoErrorArchivo, OFFSET mensajeArchivoInvalido

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    stc
    ret

; Devuelve una validacion exitosa.
datosArchivoCorrectos:

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    clc
    ret

procesarArchivoPalabras ENDP

; Compara las palabras nuevas con las anteriores; CF=1 si hay duplicados.
validarPalabrasArchivo PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov si, indiceTablaArchivo
    mov cx, 3

; Comprueba siguiente palabra archivo.
comprobarSiguientePalabraArchivo:

    mov di, 0

; Compara con palabras anteriores.
compararConPalabrasAnteriores:

    cmp di, si
    jae palabraArchivoUnica

    mov bx, tablaPalabras[si]
    mov dx, tablaPalabras[di]

    ; Guardar los indices mientras SI/DI recorren las dos cadenas.
    push si
    push di
    mov si, bx
    mov di, dx
    push cx
    mov cx, 13

; Compara letras archivo.
compararLetrasArchivo:

    mov al, [si]
    cmp al, [di]
    jne palabrasArchivoDistintas

    cmp al, 0
    je palabrasArchivoIguales

    inc si
    inc di
    loop compararLetrasArchivo
    ; Una cadena sin terminador en 13 bytes es invalida.
    pop cx
    pop di
    pop si
    mov motivoErrorArchivo, OFFSET mensajeArchivoInvalido
    jmp finalizarValidacionError

; Continua la comparacion con otra palabra.
palabrasArchivoDistintas:

    pop cx
    pop di
    pop si
    add di, 2
    jmp compararConPalabrasAnteriores

; Avanza a la siguiente palabra nueva.
palabraArchivoUnica:

    add si, 2
    loop comprobarSiguientePalabraArchivo

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    clc
    ret

; Marca un error por palabras duplicadas.
palabrasArchivoIguales:

    pop cx
    pop di
    pop si
    mov motivoErrorArchivo, OFFSET mensajeArchivoRepetido

; Finaliza validacion error.
finalizarValidacionError:

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    stc
    ret

validarPalabrasArchivo ENDP

; Imprime la ruta byte a byte, el motivo y el codigo DOS si corresponde.
mostrarErrorArchivo PROC

    push ax
    push dx
    push si

    lea dx, mensajeErrorArchivo
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    mov si, nombreArchivoActual

; Imprime nombre archivo.
imprimirNombreArchivo:

    mov dl, [si]
    cmp dl, 0
    je imprimirMotivoArchivo

    mov ah, 02h
    int 21h ; DOS: imprime el caracter de DL.
    inc si
    jmp imprimirNombreArchivo

; Imprime motivo archivo.
imprimirMotivoArchivo:

    mov dx, motivoErrorArchivo
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    cmp codigoErrorArchivo, 0
    je imprimirCargaCancelada

    lea dx, mensajeCodigoArchivo
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.
    mov ax, codigoErrorArchivo
    call imprimirNumero

; Imprime carga cancelada.
imprimirCargaCancelada:

    lea dx, mensajeCargaCancelada
    mov ah, 09h
    int 21h ; DOS: imprime la cadena DS:DX terminada en $.

    pop si
    pop dx
    pop ax

    ret

mostrarErrorArchivo ENDP

end main
