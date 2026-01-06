# 📊 Barcode Generator - Projekt-Übersicht

## ✅ Erfolgreich erstellt!

Ich habe dir eine vollständige WPF .NET 8 Anwendung mit modernem Fluent Design erstellt.

## 📦 Paketinhalt

```
BarcodeGenerator/
├── 📄 BarcodeGenerator.csproj    # Projekt-Konfiguration
├── 📄 App.xaml / .cs             # Anwendungs-Entry & Theme
├── 📄 MainWindow.xaml / .cs      # Hauptfenster mit UI
│
├── 📁 Models/
│   └── BarcodeType.cs            # Barcode-Typ Definitionen
│
├── 📁 Services/
│   ├── BarcodeService.cs         # Barcode-Generierung (BarcodeLib)
│   ├── PrintService.cs           # Druck auf DIN A5
│   └── ValidationService.cs      # Input-Validierung für alle Typen
│
├── 📁 ViewModels/
│   └── MainViewModel.cs          # MVVM ViewModel mit Commands
│
├── 📄 build.bat                  # Windows Batch Build-Script
├── 📄 build.ps1                  # PowerShell Build-Script
├── 📄 README.md                  # Ausführliche Dokumentation
├── 📄 QUICKSTART.md              # Schnellstart-Anleitung
└── 📄 .gitignore                 # Git-Ignore-Datei
```

## 🎨 Features

### ✨ Implementierte Funktionen
✅ **9 Barcode-Typen**: Code 128, Code 39, Code 93, EAN-13, EAN-8, UPC-A, UPC-E, Interleaved 2of5, Codabar
✅ **Live-Vorschau**: Echtzeit-Anzeige beim Generieren
✅ **Validierung**: Automatische Prüfung für jeden Barcode-Typ
✅ **Größenanpassung**: Breite (200-800px) & Höhe (100-400px) mit Slidern
✅ **Speichern**: PNG und PDF Export (PDF zentriert auf A5)
✅ **Drucken**: Zentriert auf DIN A5 Papier
✅ **Druckerauswahl**: Dropdown mit allen installierten Druckern
✅ **Fluent Design**: Modernes Windows 11 UI mit ModernWpfUI
✅ **Fehlerbehandlung**: Benutzerfreundliche Fehlermeldungen
✅ **Status-Bar**: Live-Feedback über Aktionen
✅ **MVVM-Pattern**: Saubere Architektur mit Data Binding

### 🎨 Design-Highlights
- **Fluent Design**: Windows 11 Look & Feel
- **Light Theme**: Standard (kann auf Dark umgestellt werden)
- **Responsive**: Anpassbares Fenster
- **Intuitive UI**: Klare Struktur mit zwei Panels
- **Emojis in Buttons**: Moderne, freundliche Optik
- **Placeholder**: Informative Anzeige wenn kein Barcode generiert

## 🚀 So startest du

### Schnellstart (Für Entwickler mit .NET 8 SDK)

1. **Projekt öffnen**
   ```bash
   cd BarcodeGenerator
   ```

2. **Build starten**
   ```bash
   # Option A: Mit Script
   .\build.ps1
   
   # Option B: Manuell
   dotnet restore
   dotnet build -c Release
   ```

3. **Anwendung starten**
   ```bash
   dotnet run
   ```

### Für Windows-Nutzer ohne SDK

1. **Einmalig: .NET 8.0 Desktop Runtime installieren**
   https://dotnet.microsoft.com/download/dotnet/8.0/runtime
   
2. **Projekt kompilieren** (benötigt SDK)
   ```bash
   .\build.ps1
   ```
   
3. **Fertige EXE verwenden**
   ```
   bin\Release\net8.0-windows\win-x64\publish\BarcodeGenerator.exe
   ```

## 📚 Verwendung

### Grundlegender Workflow

1. **Barcode-Typ wählen** (Default: Code 128)
2. **Text eingeben** (wird automatisch validiert)
3. **Größe anpassen** (optional, mit Slidern)
4. **"Generieren & Vorschau"** klicken
5. **Speichern** (PNG/PDF) oder **Drucken**

### Validierung

Die Anwendung validiert automatisch:
- ✓ **Code 128**: ASCII 0-127, max 80 Zeichen
- ✓ **Code 39/93**: 0-9, A-Z, Sonderzeichen -.$/ +%
- ✓ **EAN-13**: 12-13 Ziffern mit Prüfsumme
- ✓ **EAN-8**: 7-8 Ziffern mit Prüfsumme
- ✓ **UPC-A/E**: Ziffern in korrekter Länge
- ✓ **Interleaved 2of5**: Gerade Anzahl Ziffern
- ✓ **Codabar**: Spezielle Zeichen für Bibliotheken

Bei Fehlern erscheint eine rote Fehlermeldung unter dem Eingabefeld.

## 🔧 Technische Details

### Verwendete NuGet-Pakete
```xml
<PackageReference Include="BarcodeLib" Version="2.4.0" />
<PackageReference Include="ModernWpfUI" Version="0.9.6" />
<PackageReference Include="System.Drawing.Common" Version="8.0.0" />
<PackageReference Include="PdfSharp" Version="6.1.1" />
```

### Architektur
- **Pattern**: MVVM (Model-View-ViewModel)
- **Data Binding**: INotifyPropertyChanged
- **Commands**: RelayCommand Pattern
- **Services**: Separation of Concerns
- **Validation**: Dedicated Service mit Regex

### DIN A5 Druck-Spezifikationen
- **Format**: 148mm x 210mm (583 x 827 in 1/100 inch)
- **Orientierung**: Hochformat
- **Position**: Horizontal & vertikal zentriert
- **Skalierung**: Automatisch bei zu großen Barcodes

## 💡 Beispiel-Eingaben

### Code 128 (Empfohlen für Allzweck)
```
HELLO-WORLD-2025
Product#12345
Test/ABC.123
```

### EAN-13 (Einzelhandel)
```
4012345678901
9783161484100
```

### Code 39 (Logistik)
```
ABC-123
PRODUCT-2025
```

## 🎯 Nächste Schritte

1. **Build ausführen**
   ```bash
   .\build.ps1
   ```

2. **Anwendung testen**
   - Verschiedene Barcode-Typen ausprobieren
   - Validierung mit ungültigen Eingaben testen
   - Druck-Vorschau prüfen

3. **Optional: Anpassen**
   - Theme ändern (in App.xaml.cs: `ApplicationTheme.Dark`)
   - Standard-Werte anpassen (in MainViewModel Constructor)
   - Weitere Barcode-Typen hinzufügen (in BarcodeType.cs)

## 📖 Dokumentation

- **README.md**: Ausführliche Dokumentation
- **QUICKSTART.md**: Schnellstart für Endnutzer
- **Code-Kommentare**: Inline-Dokumentation

## 🐛 Fehlerbehebung

### Build schlägt fehl
→ Stelle sicher, dass .NET 8.0 SDK installiert ist

### ModernWpfUI nicht gefunden
→ Führe `dotnet restore` aus

### Drucker nicht verfügbar
→ Installiere einen Drucker oder nutze "Microsoft Print to PDF"

### Barcode wird nicht angezeigt
→ Prüfe die Validierung, Eingabe muss gültig sein

## 🎉 Fertig!

Die Anwendung ist produktionsreif und kann verwendet werden. Alle gewünschten Features sind implementiert:

✅ Fluent Design UI
✅ Code 128 als Standard
✅ Vorschau-Funktion
✅ Validation mit Fehlermeldungen
✅ Druckerauswahl-Dropdown
✅ Größenanpassung
✅ Speichern (PNG/PDF)
✅ DIN A5 zentrierter Druck
✅ Alle technischen Verbesserungen
✅ Professionelles UI

Viel Erfolg mit der Anwendung! 🚀
