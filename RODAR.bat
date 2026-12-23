@echo off
chcp 65001 >nul
cd /d "%~dp0"
title AutoScan - Consulta de Carros
if not exist "main.py" (
    echo [ERRO] Extraia o arquivo ZIP antes de clicar em RODAR.bat!
    pause
    exit /b 1
)
where python >nul 2>&1 && (python main.py & goto fim)
where py >nul 2>&1 && (py main.py & goto fim)
echo [ERRO] Python nao encontrado no Windows.
pause
:fim
if errorlevel 1 pause
