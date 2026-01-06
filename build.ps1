# Barcode Generator - Build Script (PowerShell)
# Verwendung: .\build.ps1

Write-Host "========================================"  -ForegroundColor Cyan
Write-Host "Barcode Generator - Build Script"         -ForegroundColor Cyan
Write-Host "========================================"  -ForegroundColor Cyan
Write-Host ""

# Prüfe .NET SDK Installation
try {
    $dotnetVersion = dotnet --version
    Write-Host "✓ .NET SDK gefunden: Version $dotnetVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ FEHLER: .NET 8 SDK ist nicht installiert!" -ForegroundColor Red
    Write-Host "  Bitte von https://dotnet.microsoft.com/download/dotnet/8.0 herunterladen" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""

# Schritt 1: NuGet Restore
Write-Host "[1/4] NuGet-Pakete wiederherstellen..." -ForegroundColor Cyan
dotnet restore
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ FEHLER: NuGet-Restore fehlgeschlagen!" -ForegroundColor Red
    pause
    exit 1
}
Write-Host "✓ NuGet-Pakete wiederhergestellt" -ForegroundColor Green

Write-Host ""

# Schritt 2: Debug Build
Write-Host "[2/4] Debug-Build erstellen..." -ForegroundColor Cyan
dotnet build -c Debug
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ FEHLER: Debug-Build fehlgeschlagen!" -ForegroundColor Red
    pause
    exit 1
}
Write-Host "✓ Debug-Build erfolgreich" -ForegroundColor Green

Write-Host ""

# Schritt 3: Release Build
Write-Host "[3/4] Release-Build erstellen..." -ForegroundColor Cyan
dotnet build -c Release
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ FEHLER: Release-Build fehlgeschlagen!" -ForegroundColor Red
    pause
    exit 1
}
Write-Host "✓ Release-Build erfolgreich" -ForegroundColor Green

Write-Host ""

# Schritt 4: Publish
Write-Host "[4/4] Single-File Executable erstellen..." -ForegroundColor Cyan
dotnet publish -c Release -r win-x64 --self-contained true /p:PublishSingleFile=true /p:IncludeNativeLibrariesForSelfExtract=true
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ FEHLER: Publish fehlgeschlagen!" -ForegroundColor Red
    pause
    exit 1
}
Write-Host "✓ Publish erfolgreich" -ForegroundColor Green

Write-Host ""
Write-Host "========================================"  -ForegroundColor Green
Write-Host "Build erfolgreich abgeschlossen! ✓"      -ForegroundColor Green
Write-Host "========================================"  -ForegroundColor Green
Write-Host ""

Write-Host "Ausgabe-Verzeichnisse:" -ForegroundColor Cyan
Write-Host "  Debug:   " -NoNewline
Write-Host "bin\Debug\net8.0-windows\" -ForegroundColor Yellow
Write-Host "  Release: " -NoNewline
Write-Host "bin\Release\net8.0-windows\" -ForegroundColor Yellow
Write-Host "  Publish: " -NoNewline
Write-Host "bin\Release\net8.0-windows\win-x64\publish\" -ForegroundColor Yellow

Write-Host ""
Write-Host "Die fertige Anwendung finden Sie hier:" -ForegroundColor Cyan
Write-Host "  bin\Release\net8.0-windows\win-x64\publish\BarcodeGenerator.exe" -ForegroundColor Green

Write-Host ""

# Optionale Ausführung
$response = Read-Host "Möchten Sie die Anwendung jetzt starten? (J/N)"
if ($response -eq "J" -or $response -eq "j") {
    Write-Host "Starte Anwendung..." -ForegroundColor Cyan
    Start-Process "bin\Release\net8.0-windows\win-x64\publish\BarcodeGenerator.exe"
}

Write-Host ""
Write-Host "Drücken Sie eine beliebige Taste zum Beenden..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
