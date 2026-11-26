@echo off
title Sincronizar Landing_Sorteos_BV_v2 con GitHub
echo ================================================================
echo   Sincronizando rama main con GitHub:
echo   https://github.com/josemage16/Landing_Sorteos_BV_v2
echo ================================================================
echo.

set GIT_EXE="C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\CommonExtensions\Microsoft\TeamFoundation\Team Explorer\Git\cmd\git.exe"

%GIT_EXE% status -s
echo.
set /p COMMIT_MSG="Mensaje del commit (Enter para 'Update landing sorteos'): "
if "%COMMIT_MSG%"=="" set COMMIT_MSG=Update landing sorteos

%GIT_EXE% add -A
%GIT_EXE% commit -m "%COMMIT_MSG%"
%GIT_EXE% push -u origin main

echo.
if %errorlevel% equ 0 (
    echo [EXITO] Cambios sincronizados correctamente en GitHub.
) else (
    echo [AVISO] Verifica tu conexion o inicia sesion con tu cuenta josemage16.
)
echo.
pause

