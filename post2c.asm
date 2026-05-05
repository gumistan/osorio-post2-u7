ORG 100h

section .text
start:
    ; --- Apuntar ES al segmento de video ---
    mov ax, 0B800h
    mov es, ax

    ; --- Preparar AX con Atributo y Carácter ---
    ; AH = 17h (Fondo azul, texto blanco)
    ; AL = 20h (Carácter espacio para "limpiar")
    mov ax, 1720h 

    xor di, di     ; Empezar en el offset 0 (inicio de pantalla)
    mov cx, 2000   ; 80 columnas * 25 filas = 2000 celdas
    cld            ; DF=0: procesar hacia adelante
    
    ; REP STOSW copia AX en ES:DI repetidamente CX veces
    rep stosw 

    ; --- Escribir mensaje en el centro (Fila 12, Col 30) ---
    ; Offset = (12 * 80 + 30) * 2 = 1980
    mov di, 1980
    mov si, titulo

.bucle:
    lodsb          ; Cargar siguiente carácter de [DS:SI] en AL
    or al, al      ; ¿Es el fin de cadena (0)?
    jz .fin
    mov ah, 0Fh    ; Atributo: blanco brillante sobre el azul de fondo
    stosw          ; Guardar AX (carácter + atributo) en video
    jmp .bucle

.fin:
    ; Pausa y salida
    mov ah, 07h
    int 21h
    mov ah, 4Ch
    xor al, al
    int 21h


titulo: db "HOLA DESDE B800h", 0