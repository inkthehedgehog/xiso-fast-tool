@echo off
title XISO Tool
echo ESP
echo Asegurate de que xiso-extract.exe
echo tu archivo .iso
echo y el archivo .bat esten en la misma carpeta!
echo primero arrastra tu iso al .bat
echo luego arrastra la carpeta al .bat y listo!
echo --------------------------------------------
echo --------------------------------------------
echo ENG
echo make sure xiso-extract.exe
echo your .iso file
echo and this .bat file are in the same folder
echo drag and drop your iso file in the .bat file
echo then drag and drop the created folder to the batch and done!


if "%~1"=="" (
    echo Arrastra ISO o carpeta aqui.
    pause
    exit
)

set input=%~1

if exist "%input%\*" (
    echo Detectada carpeta.
    extract-xiso.exe -c "%input%"
) else (
    echo Detectado ISO.
    extract-xiso.exe -x "%input%"
)

echo.
echo Listo!
pause