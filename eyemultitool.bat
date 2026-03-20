@echo off
chcp 65001 >nul
title ULTRA MULTITOOL
color 0A

:menu
color 0A
cls
echo ==========================
echo       ULTRA MULTITOOL
echo ==========================
echo 1. Диспетчер задач
echo 2. Запуск программы по пути
echo 3. Перезапуск Explorer 
echo 0. Выход
echo ==========================
set /p choice=Выберите команду: 

if "%choice%"=="1" goto taskmgr_custom
if "%choice%"=="2" goto run_program
if "%choice%"=="3" goto restart_explorer
if "%choice%"=="ZXZ" goto secret
if "%choice%"=="0" exit

goto menu

:: ==========================
:: TASK MANAGER
:: ==========================
:taskmgr_custom
cls
color 0B
echo ==========================
echo     TASK MANAGER
echo ==========================
echo.

tasklist

echo.
echo 1. Убить процесс (имя)
echo 2. Убить процесс (PID)
echo 3. Назад
echo ==========================
set /p tmchoice=Выбор: 

if "%tmchoice%"=="1" (
    set /p proc=Имя процесса: 
    taskkill /f /im %proc%
    echo Процесс убит!
    pause
    goto taskmgr_custom
)

if "%tmchoice%"=="2" (
    set /p pid=PID: 
    taskkill /f /pid %pid%
    echo Процесс убит по PID!
    pause
    goto taskmgr_custom
)

if "%tmchoice%"=="3" goto menu

goto taskmgr_custom

:: ==========================
:: RUN PROGRAM
:: ==========================
:run_program
cls
echo ==========================
echo     RUN PROGRAM
echo ==========================
set /p path=Введите путь к программе: 

if exist "%path%" (
    start "" "%path%"
    echo Программа запущена!
) else (
    echo Файл не найден!
)
pause
goto menu

:: ==========================
:: RESTART EXPLORER
:: ==========================
:restart_explorer
cls
echo Перезапуск Explorer...
taskkill /f /im explorer.exe
timeout /t 1 >nul
start explorer.exe
echo Explorer перезапущен!
pause
goto menu

:secret
cls
color 4

:: ==========================
:: Создаем бесконечную матрицу
:: ==========================
echo @echo off > matrix.bat
echo color 0A >> matrix.bat
echo :loop >> matrix.bat
echo set /a num=%%random%% >> matrix.bat
echo echo %%num%% >> matrix.bat
echo timeout /t 2 ^>nul >> matrix.bat
echo cls >> matrix.bat
echo goto loop >> matrix.bat

:: ==========================
:: Создаем VBS для бесконечного звука
:: ==========================
echo Set WshShell = CreateObject("WScript.Shell") > sound.vbs
echo Do >> sound.vbs
echo WshShell.Run "powershell -c ""[System.Media.SystemSounds]::Exclamation.Play(); Start-Sleep -Milliseconds 500; [System.Media.SystemSounds]::Hand.Play()""", 0, True >> sound.vbs
echo Loop >> sound.vbs

:: ==========================
:: Запуск матрицы и звука
:: ==========================
start "" wscript.exe sound.vbs
:matrixmatrix
start "" matrix.bat
timeout /t 2 >nul
cls
goto matrixmatrix
 
 