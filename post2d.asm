
ORG 100h

section .data
    fila     equ 12   ; Fila fija de edición
    col_ini  equ 0    ; Columna inicial
    atributo equ 0Fh  ; Blanco brillante sobre negro

section .text
start:
    ; --- Apuntar ES al segmento de video ---
    mov ax, 0B800h
    mov es, ax
    
    ; Columna actual en DL
    mov dl, col_ini

.leer:
    ; Leer teclado (BIOS)
    mov ah, 00h
    int 16h          ; AH = scan, AL = ASCII

    cmp al, 0Dh      ; ¿Es la tecla Enter?
    je .fin

    ; Ignorar teclas extendidas (como las flechas)
    or al, al
    jz .leer

    ; --- Calcular offset = (fila * 80 + columna) * 2 ---
    movzx bx, dl     ; BX = columna actual
    mov ax, fila
    imul ax, 80      ; Multiplicar fila por 80
    add ax, bx       ; Sumar columna
    shl ax, 1        ; Multiplicar por 2 (desplazamiento a la izquierda)
    mov di, ax

    ; Releer la tecla para recuperar AL (simplificación didáctica)
    mov ah, 00h
    int 16h 

    ; --- Escribir carácter y atributo en B800h ---
    mov byte [es:di], al         ; Guardar carácter ASCII
    mov byte [es:di+1], atributo ; Guardar color

    inc dl           ; Avanzar cursor a la derecha
    cmp dl, 80       ; ¿Llegamos al final de la línea?
    jl .leer
    
    mov dl, col_ini  ; Volver al inicio de la fila si se llena
    jmp .leer

.fin:
    mov ah, 4Ch      ; Salir al DOS
    xor al, al
    int 21h