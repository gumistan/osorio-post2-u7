Universidad Francisco de Paula Santander

Nombre: Maria Osorio

## Paso 1: Lectura de Teclado con INT 16h
Se implementó un programa para capturar y visualizar los códigos generados por el teclado en tiempo real.

### Conceptos Técnicos:
* **Interrupción 16h:** Se utilizó el servicio `AH=00h` para leer el buffer del teclado. A diferencia de la INT 21h, esta permite obtener el **Scan Code** en el registro `AH`, lo cual es vital para identificar teclas especiales (flechas, F1-F12, etc.).
* **Diferenciación de Códigos:** Se observó que las teclas normales devuelven tanto Scan Code como ASCII, mientras que las teclas extendidas devuelven `AL = 00h`.
* **Conversión Hexadecimal:** Se incluyó una subrutina para transformar los valores binarios a caracteres ASCII legibles (0-9, A-F) para su visualización.

## Paso 2: Acceso Directo al Segmento de Video B800h
En este paso se evitó el uso de interrupciones de video, escribiendo directamente en el buffer de memoria del adaptador VGA.

### Conceptos Técnicos:
* **Segmento B800h:** Es el área de memoria donde se mapean los caracteres en modo texto 80x25. Cada celda de la pantalla usa 2 bytes: uno para el ASCII y otro para el atributo (color).
* **Cálculo de Offset:** Se aplicó la fórmula `(fila * 80 + columna) * 2` para determinar la dirección exacta de memoria de cada carácter.
* **Manipulación de Registros de Segmento:** Se utilizó el registro `ES` (Extra Segment) para direccionar el segmento `0B800h`, permitiendo el acceso a la memoria de video mediante `mov [es:di], valor`.