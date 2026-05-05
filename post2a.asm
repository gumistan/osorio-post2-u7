ORG 100h

section .data
    prompt   db "Pulse una tecla (ESC para salir): $"
    msgScan  db " Scan: $"
    msgAscii db " ASCII: $"
    crlf     db 0Dh, 0Ah, "$"

section .text
start:
    ; Mostrar mensaje inicial
    mov ah, 09h
    mov dx, prompt
    int 21h

.leer:
    ; Leer teclado usando BIOS
    mov ah, 00h    ; Función 00h: Leer tecla (espera a que se pulse)
    int 16h        ; Retorna: AH = scan code, AL = ASCII

    mov bl, ah     ; Guardar scan code en BL
    mov bh, al     ; Guardar ASCII en BH

    ; Verificar si se pulsó ESC (Scan Code 01h)
    cmp bl, 01h
    je .fin

    ; Mostrar "Scan: "
    mov ah, 09h
    mov dx, msgScan
    int 21h
    mov al, bl     ; Cargar scan code para imprimir
    call impHex

    ; Mostrar " ASCII: "
    mov ah, 09h
    mov dx, msgAscii
    int 21h
    mov al, bh     ; Cargar código ASCII para imprimir
    call impHex

    ; Salto de línea
    mov ah, 09h
    mov dx, crlf
    int 21h
    jmp .leer

.fin:
    mov ah, 4Ch
    xor al, al
    int 21h

; --- Subrutina: imprime AL como 2 dígitos hexadecimales ---
impHex:
    push ax
    mov ah, al
    shr al, 4      ; Obtener nibble alto
    call nibbleToChar
    mov dl, al
    mov ah, 02h    ; Imprimir un solo carácter
    int 21h
    pop ax
    and al, 0Fh    ; Obtener nibble bajo
    call nibbleToChar
    mov dl, al
    mov ah, 02h
    int 21h
    ret

nibbleToChar:
    cmp al, 9
    jle .digit
    add al, 37h    ; Convertir a letras A-F
    ret
.digit:
    add al, 30h    ; Convertir a números 0-9
    ret