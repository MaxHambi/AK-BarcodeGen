@echo off
echo ========================================
echo Barcode Generator - Build Script
echo ========================================
echo.

REM Prüfe ob .NET 8 SDK installiert ist
dotnet --version >nul 2>&1
if %errorlevel% neq 0 (
    echo FEHLER: .NET 8 SDK ist nicht installiert!
    echo Bitte von https://dotnet.microsoft.com/download/dotnet/8.0 herunterladen
    pause
    exit /b 1
)

echo [1/4] NuGet-Pakete wiederherstellen...
dotnet restore
if %errorlevel% neq 0 (
    echo FEHLER: NuGet-Restore fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo [2/4] Debug-Build erstellen...
dotnet build -c Debug
if %errorlevel% neq 0 (
    echo FEHLER: Debug-Build fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo [3/4] Release-Build erstellen...
dotnet build -c Release
if %errorlevel% neq 0 (
    echo FEHLER: Release-Build fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo [4/4] Single-File Executable erstellen...
dotnet publish -c Release -r win-x64 --self-contained true /p:PublishSingleFile=true /p:IncludeNativeLibrariesForSelfExtract=true
if %errorlevel% neq 0 (
    echo FEHLER: Publish fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build erfolgreich abgeschlossen!
echo ========================================
echo.
echo Ausgabe-Verzeichnisse:
echo   Debug:   bin\Debug\net8.0-windows\
echo   Release: bin\Release\net8.0-windows\
echo   Publish: bin\Release\net8.0-windows\win-x64\publish\
echo.
echo Die fertige Anwendung finden Sie hier:
echo   bin\Release\net8.0-windows\win-x64\publish\BarcodeGenerator.exe
echo.
pause
