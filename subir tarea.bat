@echo off
title Script para subir Tarea - Universidad de Cartagena
echo ===================================================
echo     Subiendo archivos a GitHub...
echo ===================================================

:: 1. Eliminar residuos de submodulos (.git internos) si existen
if exist "mi proyecto\.git" (
    echo [INFO] Limpiando repositorio local interno...
    rmdir /s /q "mi proyecto\.git"
    git rm --cached "mi proyecto" >nul 2>&1
)

:: 2. Vincular el repositorio remoto si no esta configurado
git remote remove origin >nul 2>&1
git remote add origin https://github.com/hitamuki16k/modulo_2-tarea-semana-4.git

:: 3. Cambiar el nombre de la rama a 'main' por si acaso
git branch -M main

:: 4. El flujo clasico de Git
echo [1/3] Agregando archivos al escenario...
git add .

echo [2/3] Creando el commit...
git commit -m "Subida automatica de la tarea - Semana 4"

echo [3/3] Subiendo cambios a GitHub...
git push -u origin main

echo ===================================================
echo     Proceso finalizado con exito.
echo ===================================================
pause