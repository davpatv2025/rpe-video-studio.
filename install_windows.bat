@echo off
setlocal
title RPE Video Studio - Instalador Windows

echo ==========================================
echo       RPE VIDEO STUDIO - INSTALADOR
echo ==========================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo ERROR: Git no esta instalado.
  echo Instala Git desde https://git-scm.com/download/win
  pause
  exit /b 1
)

where py >nul 2>nul
if errorlevel 1 (
  echo ERROR: No se encontro el lanzador de Python (py).
  echo Instala Python 3.12 desde https://www.python.org/downloads/
  echo Marca "Add Python to PATH" durante la instalacion.
  pause
  exit /b 1
)

py -3.12 --version >nul 2>nul
if errorlevel 1 (
  echo ERROR: No se encontro Python 3.12.
  echo Instala Python 3.12. Python 3.11+ tambien puede servir con ajustes manuales.
  pause
  exit /b 1
)

echo [1/3] Instalando uv...
py -3.12 -m pip install --user --upgrade uv
if errorlevel 1 (
  echo ERROR: No se pudo instalar uv.
  pause
  exit /b 1
)

echo.
echo [2/3] Instalando la CLI oficial de NVLabs...
py -3.12 -m uv tool install --python 3.12 git+https://github.com/NVlabs/nanolize.git
if errorlevel 1 (
  echo ERROR: Fallo la instalacion de nanolize.
  pause
  exit /b 1
)

echo.
echo [3/3] Verificando...
py -3.12 -m uv tool run --from git+https://github.com/NVlabs/nanolize.git nanolize --help
if errorlevel 1 (
  echo La instalacion termino, pero la verificacion no pudo ejecutarse.
  echo Revisa la salida anterior y la documentacion oficial.
  pause
  exit /b 1
)

echo.
echo INSTALACION COMPLETADA.
echo Si el comando nanolize no se reconoce, cierra y vuelve a abrir la terminal.
echo Consulta README.md para los siguientes pasos.
pause
endlocal
