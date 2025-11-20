# GSEA - Gestión Segura y Eficiente de Archivos

## Descripción

GSEA es una utilidad de línea de comandos desarrollada en C++ que permite comprimir/descomprimir y encriptar/desencriptar archivos o directorios completos de manera eficiente mediante procesamiento concurrente.

## Características

- **Compresión sin pérdida** usando el algoritmo de Huffman
- **Encriptación simétrica** usando AES-128 en modo CBC
- **Procesamiento concurrente** para múltiples archivos
- **Llamadas directas al sistema** para manipulación de archivos
- **Multiplataforma**: Compatible con Windows y sistemas POSIX (Linux, macOS)

## Requisitos

### Windows
- MinGW-w64 o Microsoft Visual C++
- Make (si usa MinGW)

### Linux/macOS
- GCC o Clang con soporte C++17
- Make
- pthread

## Compilación

### Windows (MinGW)

```bash
mingw32-make
```

### Windows (MSVC)

Abrir "Developer Command Prompt for VS" y ejecutar:

```bash
nmake
```

### Linux/macOS

```bash
make
```

El ejecutable se generará en `bin/gsea` (o `bin/gsea.exe` en Windows).

## Uso

### Sintaxis General

```bash
gsea [OPCIONES]
```

### Opciones

- `-c` : Comprimir
- `-d` : Descomprimir
- `-e` : Encriptar
- `-u` : Desencriptar (unencrypt)
- `-ce` : Comprimir y encriptar (las operaciones se pueden combinar)
- `-ud` : Desencriptar y descomprimir
- `--comp-alg ALG` : Algoritmo de compresión (huffman)
- `--enc-alg ALG` : Algoritmo de encriptación (aes128)
- `-i PATH` : Archivo o directorio de entrada
- `-o PATH` : Archivo o directorio de salida
- `-k KEY` : Clave de encriptación/desencriptación (requerida para -e/-u)
- `-h, --help` : Mostrar ayuda

### Ejemplos

#### Comprimir un archivo

```bash
bin/gsea -c -i input.txt -o output.huf
```

#### Descomprimir un archivo

```bash
bin/gsea -d -i output.huf -o restored.txt
```

#### Encriptar un archivo

```bash
bin/gsea -e -i data.txt -o data.enc -k mypassword
```

#### Comprimir y encriptar un archivo

```bash
bin/gsea -ce -i document.pdf -o document.secure -k secret123
```

#### Desencriptar y descomprimir

```bash
bin/gsea -ud -i document.secure -o document_restored.pdf -k secret123
```

#### Procesar un directorio completo

```bash
bin/gsea -ce --comp-alg huffman --enc-alg aes128 -i ./datos/ -o ./archivados/ -k clave_segura
```

## Arquitectura del Proyecto

```
GSEA/
├── src/
│   ├── main.cpp           # Programa principal
│   ├── common.h           # Definiciones comunes
│   ├── arg_parser.h/cpp   # Parser de argumentos
│   ├── file_manager.h/cpp # Gestor de archivos (syscalls)
│   ├── huffman.h/cpp      # Algoritmo de compresión Huffman
│   ├── aes.h/cpp          # Algoritmo AES-128
│   └── worker.h/cpp       # Procesamiento concurrente
├── obj/                   # Archivos objeto (generado)
├── bin/                   # Ejecutable (generado)
├── Makefile              # Script de compilación
└── README.md             # Este archivo
```

## Algoritmos Implementados

### Compresión: Huffman Coding

El algoritmo de Huffman es un método de compresión sin pérdida que asigna códigos de longitud variable a los caracteres según su frecuencia de aparición. Los caracteres más frecuentes reciben códigos más cortos.

**Ventajas:**
- Compresión sin pérdida
- Excelente para datos con patrones repetitivos
- Implementación relativamente simple
- Óptimo para compresión basada en frecuencia de símbolos

**Desventajas:**
- Requiere dos pasadas sobre los datos (frecuencias y codificación)
- Necesita almacenar el árbol o tabla de frecuencias en el archivo comprimido
- No tan eficiente como LZ77/LZ78 para ciertos tipos de datos

### Encriptación: AES-128 (CBC Mode)

AES (Advanced Encryption Standard) es un algoritmo de cifrado simétrico robusto. Esta implementación usa claves de 128 bits y 10 rondas de transformación, operando en modo CBC (Cipher Block Chaining) para mayor seguridad.

**Ventajas:**
- Estándar de encriptación ampliamente aceptado y probado
- Excelente seguridad con claves de 128 bits
- Resistente a ataques conocidos
- Eficiente en términos de rendimiento

**Desventajas:**
- Cifrado simétrico (requiere clave compartida)
- La seguridad depende completamente de la clave secreta
- Más complejo de implementar que algoritmos más simples

## Concurrencia

Cuando se procesa un directorio, la aplicación lanza un **hilo independiente para cada archivo**, permitiendo el procesamiento paralelo en sistemas multinúcleo. Esto mejora significativamente el rendimiento cuando se procesan múltiples archivos.

- **Windows**: Usa la API de Windows (`CreateThread`, `WaitForMultipleObjects`)
- **POSIX**: Usa pthreads (`pthread_create`, `pthread_join`)

## Llamadas al Sistema

El gestor de archivos utiliza llamadas directas al sistema operativo en lugar de abstracciones de alto nivel:

- **Windows**: `CreateFile`, `ReadFile`, `WriteFile`, `CloseHandle`, `FindFirstFile`, `FindNextFile`
- **POSIX**: `open`, `read`, `write`, `close`, `opendir`, `readdir`, `closedir`

Esto proporciona control de bajo nivel sobre las operaciones de I/O y demuestra la interacción directa con el sistema operativo.

## Limpieza

Para eliminar los archivos generados durante la compilación:

```bash
make clean        # Linux/macOS
mingw32-make clean # Windows MinGW
```

## Autores

Juan José Restrepo Higuita, Fredy Cadavid Franco y Juan Pablo Rúa Cartagena.

## Licencia

Este proyecto es de código abierto para fines educativos.

