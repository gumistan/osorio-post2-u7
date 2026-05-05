ORG 100h

section .text
start:
    ; --- Apuntar ES al segmento de video ---
    mov ax, 0B800h
    mov es, ax

    ; --- Escribir "H" (Fila 10, Col 35) ---
    ; Offset = (10 * 80 + 35) * 2 = 1670
    mov di, 1670 
    mov byte [es:di], 48h    ; Carácter ASCII "H"
    mov byte [es:di+1], 0Fh  ; Atributo: Blanco brillante / Negro

    ; --- Escribir "O" (Fila 11, Col 35) ---
    ; Offset = (11 * 80 + 35) * 2 = 1830
    mov di, 1830
    mov byte [es:di], 4Fh    ; Carácter ASCII "O"
    mov byte [es:di+1], 0Eh  ; Atributo: Amarillo / Negro

    ; --- Escribir "L" (Fila 12, Col 35) ---
    ; Offset = (12 * 80 + 35) * 2 = 1990
    mov di, 1990
    mov byte [es:di], 4Ch    ; Carácter ASCII "L"
    mov byte [es:di+1], 0Ah  ; Atributo: Verde claro / Negro

    ; --- Escribir "A" (Fila 13, Col 35) ---
    ; Offset = (13 * 80 + 35) * 2 = 2150
    mov di, 2150
    mov byte [es:di], 41h    ; Carácter ASCII "A"
    mov byte [es:di+1], 0Ch  ; Atributo: Rojo claro / Negro

    ; --- Esperar tecla (INT 21h / AH=07h) y salir ---
    mov ah, 07h
    int 21h
    mov ah, 4Ch
    xor al, al
    int 21h