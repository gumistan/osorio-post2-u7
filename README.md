Universidad Francisco de Paula Santander

Nombre: Maria Osorio

## Paso 1: Lectura de Teclado con INT 16h
Se implementó un programa para capturar y visualizar los códigos generados por el teclado en tiempo real.

### Conceptos Técnicos:
* **Interrupción 16h:** Se utilizó el servicio `AH=00h` para leer el buffer del teclado. A diferencia de la INT 21h, esta permite obtener el **Scan Code** en el registro `AH`, lo cual es vital para identificar teclas especiales (flechas, F1-F12, etc.).
* **Diferenciación de Códigos:** Se observó que las teclas normales devuelven tanto Scan Code como ASCII, mientras que las teclas extendidas devuelven `AL = 00h`.
* **Conversión Hexadecimal:** Se incluyó una subrutina para transformar los valores binarios a caracteres ASCII legibles (0-9, A-F) para su visualización.