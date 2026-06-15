@echo off
title Network Diagnostic Tool
color 07
setlocal enabledelayedexpansion

:: ===================================================================
:: CONFIG - Edita SOLO esta seccion para agregar o quitar campanias
::
::   CAMPAIGN_COUNT  = numero total de campanias (actualiza al agregar/quitar).
::   CAMP_<n>_NAME   = nombre visible en el menu principal.
::   CAMP_<n>_LINKS  = URLs de destino separadas por UN espacio.
::
::   Para agregar una campania:
::     1. Copia un bloque CAMP y ponle el siguiente numero.
::     2. Sube CAMPAIGN_COUNT en 1.
::   Para quitar una campania:
::     1. Borra su bloque.
::     2. Baja CAMPAIGN_COUNT en 1.
::     3. Renumera los bloques restantes si quedan huecos.
:: ===================================================================

set "CAMPAIGN_COUNT=7"

set "CAMP_1_NAME=Campaign 1"
set "CAMP_1_LINKS=google.com cloudflare.com facebook.com amazon.com"

set "CAMP_2_NAME=Campaign 2"
set "CAMP_2_LINKS=microsoft.com apple.com"

set "CAMP_3_NAME=Campaign 3"
set "CAMP_3_LINKS=netflix.com youtube.com"

set "CAMP_4_NAME=Campaign 4"
set "CAMP_4_LINKS=openai.com"

set "CAMP_5_NAME=Campaign 5"
set "CAMP_5_LINKS=reddit.com yahoo.com"

set "CAMP_6_NAME=Campaign 6"
set "CAMP_6_LINKS=bing.com"

set "CAMP_7_NAME=Campaign 7"
set "CAMP_7_LINKS=google.com wikipedia.org"

:: ===================================================================
:: FIN CONFIG
:: ===================================================================

:: Obtener fecha para el nombre del log
call :get_logdate


:: -------------------------------------------------------------------
:: Menu principal (autogenerado a partir del bloque CONFIG)
:: -------------------------------------------------------------------
:menu
cls
echo =====================================================
echo                 NETWORK DIAGNOSTIC TOOL
echo =====================================================
echo.
echo   Select the campaign you want to check:
echo.
for /L %%i in (1,1,%CAMPAIGN_COUNT%) do echo   [%%i] !CAMP_%%i_NAME!
set /a EXIT_OPT=CAMPAIGN_COUNT+1
echo   [%EXIT_OPT%] Exit
echo.
echo =====================================================
set /p "campaign=  Type campaign number: "

if "%campaign%"=="%EXIT_OPT%" exit

set "selectedLinks="
for /L %%i in (1,1,%CAMPAIGN_COUNT%) do (
    if "%campaign%"=="%%i" set "selectedLinks=!CAMP_%%i_LINKS!"
)

if not defined selectedLinks (
    echo.
    echo   Invalid selection! Try again...
    timeout /t 2 >nul
    goto menu
)


:: -------------------------------------------------------------------
:: Submenu de destinos (muestra las URLs reales de la campania)
:: -------------------------------------------------------------------
:tools
cls
echo =====================================================
echo               SELECT DESTINATION TOOL
echo =====================================================
echo.
set count=0
for %%a in (%selectedLinks%) do (
    set /a count+=1
    set "tool!count!=%%a"
    echo   [!count!] %%a
)
echo   [0] Back to Main Menu
echo.
echo =====================================================
set /p "sel=  Type tool number: "

if "%sel%"=="0" goto menu

set "url="
for /L %%i in (1,1,%count%) do (
    if "!sel!"=="%%i" set "url=!tool%%i!"
)

if not defined url (
    echo.
    echo   Invalid selection! Try again...
    timeout /t 2 >nul
    goto tools
)


:: -------------------------------------------------------------------
:: Preparar ruta del log (URL saneada + fecha)
:: -------------------------------------------------------------------
call :get_logdate
set "safeName=%url%"
set "safeName=%safeName:.=_%"
set "safeName=%safeName:/=_%"
set "safeName=%safeName::=_%"
set "logPath=%USERPROFILE%\Desktop\logs_%safeName%_%logdate%.txt"


:: -------------------------------------------------------------------
:: Ejecutar pruebas de red
:: -------------------------------------------------------------------
cls
echo =========================================================================
echo                          RUNNING NETWORK DIAGNOSTICS
echo =========================================================================
echo.
echo   Target:  %url%
echo   Log:     %logPath%
echo.
echo =========================================================================
echo Running network tests...
echo.

:: Encabezado del log
echo ========================================================================= >> "%logPath%"
echo          NETWORK DIAGNOSTIC TOOL - DIAGNOSTIC REPORT >> "%logPath%"
echo ========================================================================= >> "%logPath%"
echo   Target : %url% >> "%logPath%"
echo   Date   : %logdate% >> "%logPath%"
echo ========================================================================= >> "%logPath%"
echo. >> "%logPath%"

echo Collecting IP configuration...
echo. >> "%logPath%"
echo ========================================================================= >> "%logPath%"
echo                            IPCONFIG /ALL >> "%logPath%"
echo ========================================================================= >> "%logPath%"
ipconfig /all >> "%logPath%"
echo Done!

echo Pinging %url%...
echo. >> "%logPath%"
echo ========================================================================= >> "%logPath%"
echo                               PING >> "%logPath%"
echo ========================================================================= >> "%logPath%"
ping %url% >> "%logPath%"
echo Done!

echo Tracing route to %url%...
echo. >> "%logPath%"
echo ========================================================================= >> "%logPath%"
echo                              TRACERT >> "%logPath%"
echo ========================================================================= >> "%logPath%"
tracert -h 15 %url% >> "%logPath%"
echo Done!

echo Performing NSLookup for %url%...
echo. >> "%logPath%"
echo ========================================================================= >> "%logPath%"
echo                             NSLOOKUP >> "%logPath%"
echo ========================================================================= >> "%logPath%"
nslookup %url% >> "%logPath%"
echo Done!

echo.
echo =====================================================
echo   Logs saved successfully!
echo   Logs stored at:
echo.
echo   %logPath%
echo.
echo   Press any key to open log file...
pause >nul
notepad "%logPath%"

echo.
echo   Press any key to return to main menu...
pause >nul
goto menu


:: -------------------------------------------------------------------
:: :get_logdate - Obtiene la fecha del sistema saneada para nombres
::               de archivo, sin depender de WMIC ni PowerShell.
::               Compatible con Windows 10 / 11 (incluye 24H2/25H2).
::
::               El texto exacto del resultado depende del formato
::               regional del equipo, pero el nombre siempre es valido.
::
::               Alternativa para equipos en locale dd/mm/yyyy que
::               deseen nombres ordenables (yyyy-mm-dd):
::                 set "logdate=%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%"
:: -------------------------------------------------------------------
:get_logdate
set "logdate=%DATE%"
set "logdate=%logdate:/=-%"
set "logdate=%logdate:.=-%"
set "logdate=%logdate::=-%"
set "logdate=%logdate: =_%"
goto :eof
