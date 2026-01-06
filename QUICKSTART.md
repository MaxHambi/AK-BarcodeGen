# 🚀 Schnellstart-Anleitung

## Für Entwickler

### Voraussetzungen installieren
1. **.NET 8.0 SDK** herunterladen und installieren:
   https://dotnet.microsoft.com/download/dotnet/8.0

### Projekt bauen

**Option A: Mit Build-Script (empfohlen)**
```bash
# Windows Batch
build.bat

# Oder PowerShell
.\build.ps1
```

**Option B: Manuell**
```bash
# NuGet-Pakete wiederherstellen
dotnet restore

# Projekt kompilieren
dotnet build -c Release

# Single-File Executable erstellen
dotnet publish -c Release -r win-x64 --self-contained true /p:PublishSingleFile=true
```

### Anwendung starten
```bash
# Direkt aus dem Source
dotnet run

# Oder die kompilierte EXE
.\bin\Release\net8.0-windows\win-x64\publish\BarcodeGenerator.exe
```

## Für Endanwender

### 1. .NET Runtime installieren
Falls noch nicht vorhanden:
https://dotnet.microsoft.com/download/dotnet/8.0/runtime

Wählen Sie: **Desktop Runtime** für Windows

### 2. Anwendung herunterladen
Laden Sie die fertige `BarcodeGenerator.exe` aus dem Release-Ordner herunter.

### 3. Starten
Doppelklick auf `BarcodeGenerator.exe`

### 4. Erste Schritte
1. Wählen Sie einen Barcode-Typ (Standard: Code 128)
2. Geben Sie Text ein (z.B. "TEST-12345")
3. Klicken Sie auf "Generieren & Vorschau"
4. Passen Sie die Größe mit den Schiebereglern an
5. Speichern Sie als PNG/PDF oder drucken Sie direkt

## Tipps

### Barcode-Beispiele zum Testen

**Code 128:**
```
HELLO-WORLD
12345678
ABC-123-XYZ
```

**EAN-13:**
```
4012345678901
978-3-16-148410-0
```

**Code 39:**
```
ABC123
TEST-2025
```

### Drucker einrichten
- Stellen Sie sicher, dass Ihr Drucker installiert ist
- Wählen Sie den Drucker aus dem Dropdown
- Die Anwendung druckt automatisch zentriert auf DIN A5

### Größenempfehlungen
- **Kleine Etiketten**: 200x100 px
- **Standard**: 400x200 px (Default)
- **Große Poster**: 800x400 px

## Fehlerbehebung

**"Anwendung startet nicht"**
→ Installieren Sie .NET 8.0 Desktop Runtime

**"Drucker nicht gefunden"**
→ Installieren Sie einen Drucker oder PDF-Drucker (z.B. Microsoft Print to PDF)

**"Validierungsfehler"**
→ Prüfen Sie, ob Ihre Eingabe zum gewählten Barcode-Typ passt

## Support
Bei Problemen kontaktieren Sie den Entwickler oder erstellen Sie ein Issue.
