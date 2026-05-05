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

## Paso 3: Rellenar una Región de Pantalla con REP STOSW
Se implementó una técnica de escritura masiva en memoria de video para mejorar la eficiencia del renderizado.

### Detalles Técnicos:
* **Instrucción STOSW:** Almacena el contenido del registro `AX` en la dirección `ES:DI` e incrementa automáticamente `DI` en 2 bytes.
* **Prefijo REP:** Utilizado junto con el contador `CX` para repetir la operación 2000 veces, permitiendo limpiar o pintar la pantalla completa (80x25) en un solo ciclo lógico.
* **Instrucciones de Cadena:** Se integró `LODSB` para leer la cadena de texto y `STOSW` para escribirla, demostrando un manejo avanzado de punteros y memoria.

## Paso 4: Mini Editor (Integración INT 16h + B800h)
Se desarrolló un editor de texto de una sola línea que interactúa directamente con el hardware sin utilizar servicios de salida del BIOS.

### Aspectos Destacados:
* **Interacción en Tiempo Real:** El programa utiliza un bucle de lectura con la `INT 16h` para capturar la entrada del usuario de forma inmediata.
* **Cálculo Dinámico de Memoria:** Se implementó la lógica matemática para convertir coordenadas (fila 12, columna variable) en un offset de memoria real dentro del segmento `B800h` mediante instrucciones `IMUL` y `SHL`.
* **Control de Flujo:** El editor incluye una validación para finalizar la ejecución al presionar la tecla **Enter** (`0Dh`) y gestiona el retorno del cursor al inicio de la línea al alcanzar el límite de 80 columnas.