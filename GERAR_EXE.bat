@echo off
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0"
title AutoScan - Gerador de Executavel
echo ==========================================
echo   Gerando AutoScan.exe (Tkinter + SQLite)
echo ==========================================
echo.
if not exist "main.py" (
    echo [ERRO] Extraia o arquivo ZIP antes de clicar em GERAR_EXE.bat!
    pause
    exit /b 1
)
set PYTHON_CMD=
where python >nul 2>&1 && set PYTHON_CMD=python
if not defined PYTHON_CMD (
    where py >nul 2>&1 && set PYTHON_CMD=py
)
if not defined PYTHON_CMD (
    echo [ERRO] Python nao encontrado no Windows.
    pause
    exit /b 1
)
if not exist "venv\Scripts\python.exe" (
    echo [1/3] Criando ambiente virtual para build...
    %PYTHON_CMD% -m venv venv
    if errorlevel 1 (
        echo [ERRO] Falha ao criar venv.
        pause
        exit /b 1
    )
)
echo [2/3] Instalando apenas o PyInstaller (app nao tem dependencias externas)...
"venv\Scripts\python.exe" -m pip install --upgrade pip
"venv\Scripts\python.exe" -m pip install pyinstaller
if errorlevel 1 (
    echo [ERRO] Falha ao instalar PyInstaller.
    pause
    exit /b 1
)
echo [3/3] Compilando dist\AutoScan\AutoScan.exe...
"venv\Scripts\pyinstaller.exe" --noconfirm --onedir --windowed --name AutoScan main.py
if errorlevel 1 (
    echo [ERRO] Falha ao gerar o executavel.
    pause
    exit /b 1
)
echo.
echo ==========================================
echo   PRONTO! Executavel criado em:
echo   %~dp0dist\AutoScan\AutoScan.exe
echo ==========================================
start "" "%~dp0dist\AutoScan\AutoScan.exe"
explorer "%~dp0dist\AutoScan"
pause
