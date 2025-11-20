@echo off
REM ========================================
REM GSEA - SCRIPT DE DEMOSTRACION
REM Gestion Segura y Eficiente de Archivos
REM ========================================

echo.
echo ========================================
echo PREPARACION
echo ========================================
echo.

REM Crear carpeta de salida
if not exist "output" mkdir output
echo [OK] Carpeta output creada

REM Compilar proyecto
echo.
echo Compilando proyecto...
mingw32-make
if errorlevel 1 (
    echo [ERROR] Fallo la compilacion
    pause
    exit /b 1
)
echo [OK] Compilacion exitosa
echo.

pause

REM ========================================
echo.
echo ========================================
echo DEMO 1: COMPRESION HUFFMAN
echo ========================================
echo.

echo Archivo original: test\test_data.txt
dir test\test_data.txt | findstr "test_data.txt"
echo.

echo Comprimiendo archivo...
bin\gsea.exe -c -i test\test_data.txt -o output\test_data.txt.huf
echo.

echo Archivo comprimido generado:
dir output\test_data.txt.huf | findstr "test_data.txt.huf"
echo.

echo Descomprimiendo archivo...
bin\gsea.exe -d -i output\test_data.txt.huf -o output\test_restaurado.txt
echo.

echo Verificando integridad:
fc test\test_data.txt output\test_restaurado.txt
if errorlevel 1 (
    echo [ERROR] Los archivos NO son identicos
) else (
    echo [OK] Archivos identicos - Compresion exitosa
)
echo.

pause

REM ========================================
echo.
echo ========================================
echo DEMO 2: CIFRADO AES-128
echo ========================================
echo.

echo Archivo original: test\test.pdf
dir test\test.pdf | findstr "test.pdf"
echo.

echo Cifrando archivo con clave "MiClave123"...
bin\gsea.exe -e -i test\test.pdf -o output\test.pdf.aes -k MiClave123
echo.

echo Archivo cifrado generado:
dir output\test.pdf.aes | findstr "test.pdf.aes"
echo.

echo Descifrando archivo...
bin\gsea.exe -u -i output\test.pdf.aes -o output\test_restaurado.pdf -k MiClave123
echo.

echo Verificando integridad:
fc /b test\test.pdf output\test_restaurado.pdf
if errorlevel 1 (
    echo [ERROR] Los archivos NO son identicos
) else (
    echo [OK] Archivos identicos - Cifrado exitoso
)
echo.

pause

REM ========================================
echo.
echo ========================================
echo DEMO 3: COMPRESION + CIFRADO COMBINADOS
echo ========================================
echo.

echo Comprimiendo Y cifrando test_data.txt...
bin\gsea.exe -ce -i test\test_data.txt -o output\test_seguro.huf.aes -k Password456
echo.

echo Archivo procesado:
dir output\test_seguro.huf.aes | findstr "test_seguro"
echo.

echo Descifrando Y descomprimiendo...
bin\gsea.exe -ud -i output\test_seguro.huf.aes -o output\test_final.txt -k Password456
echo.

echo Verificando integridad:
fc test\test_data.txt output\test_final.txt
if errorlevel 1 (
    echo [ERROR] Los archivos NO son identicos
) else (
    echo [OK] Archivos identicos - Pipeline completo exitoso
)
echo.

pause

REM ========================================
echo.
echo ========================================
echo DEMO 4: PROCESAMIENTO PARALELO CARPETA
echo ========================================
echo.

echo Archivos en carpeta test\test\:
dir test\test
echo.

echo Creando carpeta de salida...
if not exist "output\carpeta_procesada" mkdir output\carpeta_procesada
echo.

echo Procesando carpeta completa con compresion y cifrado...
bin\gsea.exe -ce -i test\test\ -o output\carpeta_procesada\ -k ClaveSegura
echo.

echo Archivos procesados:
dir output\carpeta_procesada
echo.

echo Restaurando carpeta completa...
if not exist "output\carpeta_restaurada" mkdir output\carpeta_restaurada
bin\gsea.exe -ud -i output\carpeta_procesada\ -o output\carpeta_restaurada\ -k ClaveSegura
echo.

echo Archivos restaurados:
dir output\carpeta_restaurada
echo.

pause

REM ========================================
echo.
echo ========================================
echo DEMO 5: ERRORES COMUNES
echo ========================================
echo.

echo Intentando descifrar con clave incorrecta...
bin\gsea.exe -u -i output\test.pdf.aes -o output\error.pdf -k ClaveIncorrecta
echo.

echo Intentando operaciones conflictivas...
bin\gsea.exe -cd -i test\test_data.txt -o output\error.txt
echo.

pause

REM ========================================
echo.
echo ========================================
echo LIMPIEZA
echo ========================================
echo.

echo Archivos generados en output:
dir output
echo.

echo Presiona cualquier tecla para limpiar archivos de prueba...
pause

del output\*.txt 2>nul
del output\*.huf 2>nul
del output\*.aes 2>nul
del output\*.pdf 2>nul
rmdir /s /q output\carpeta_procesada 2>nul
rmdir /s /q output\carpeta_restaurada 2>nul

echo [OK] Limpieza completada
echo.

echo ========================================
echo DEMOSTRACION FINALIZADA
echo ========================================
pause
