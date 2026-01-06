# Barcode Generator - Modern WPF Application

Ein professioneller Barcode Generator mit modernem Fluent Design für Windows.

## Features

### ✨ Hauptfunktionen
- **Barcode-Generierung**: Unterstützt Code 128, Code 39, Code 93, EAN-13, EAN-8, UPC-A, UPC-E, Interleaved 2of5, Codabar
- **Live-Vorschau**: Sofortige Anzeige des generierten Barcodes
- **Validierung**: Automatische Überprüfung der Eingabe auf Gültigkeit für den gewählten Barcode-Typ
- **Flexible Größenanpassung**: Breite (200-800px) und Höhe (100-400px) per Slider einstellbar
- **Speichern**: Export als PNG oder PDF
- **Drucken**: Zentrierter Druck auf DIN A5 Papier
- **Druckerauswahl**: Dropdown mit allen verfügbaren Druckern

### 🎨 Design
- Modernes **Fluent Design** (Windows 11 Style)
- Responsive Layout
- Dark/Light Theme Support
- Intuitive Benutzeroberfläche

### 🔧 Technische Features
- Input-Validierung in Echtzeit
- Fehlerbehandlung mit benutzerfreundlichen Meldungen
- MVVM-Architektur
- Async/Await für UI-Responsiveness

## Systemanforderungen

- **Betriebssystem**: Windows 10/11 (64-bit)
- **.NET**: .NET 8.0 Runtime
- **Drucker**: Optional für Druckfunktion

## Installation & Build

### Voraussetzungen
```bash
# .NET 8.0 SDK installieren
# Download: https://dotnet.microsoft.com/download/dotnet/8.0
```

### Build-Anleitung

1. **Repository klonen/herunterladen**
```bash
cd BarcodeGenerator
```

2. **NuGet-Pakete wiederherstellen**
```bash
dotnet restore
```

3. **Projekt kompilieren**
```bash
# Debug Build
dotnet build

# Release Build
dotnet build -c Release
```

4. **Anwendung ausführen**
```bash
# Direkt starten
dotnet run

# Oder kompilierte EXE ausführen
cd bin/Release/net8.0-windows
./BarcodeGenerator.exe
```

### Veröffentlichung (Single-File Executable)

```bash
# Self-contained Executable für Windows x64
dotnet publish -c Release -r win-x64 --self-contained true /p:PublishSingleFile=true

# Die fertige EXE befindet sich in:
# bin/Release/net8.0-windows/win-x64/publish/BarcodeGenerator.exe
```

## Verwendung

### Schritt-für-Schritt Anleitung

1. **Barcode-Typ auswählen**
   - Standardmäßig ist "Code 128" ausgewählt
   - Klicken Sie auf das Dropdown für weitere Optionen

2. **Daten eingeben**
   - Geben Sie den gewünschten Text/Zahlen ein
   - Die Validierung erfolgt automatisch
   - Fehlermeldungen werden in rot angezeigt

3. **Größe anpassen** (optional)
   - Nutzen Sie die Slider für Breite und Höhe
   - Standardwerte: 400x200 Pixel

4. **Barcode generieren**
   - Klicken Sie auf "🔄 Generieren & Vorschau"
   - Der Barcode wird rechts in der Vorschau angezeigt

5. **Speichern oder Drucken**
   - **Speichern**: Wählen Sie PNG oder PDF Format
   - **Drucken**: Wählen Sie einen Drucker und klicken auf "Drucken"

### Tastaturkürzel

- `Tab` - Navigation zwischen Feldern
- `Enter` im Textfeld - Fokussiert den Generieren-Button
- `Alt + G` - Generieren & Vorschau
- `Alt + S` - Speichern
- `Alt + D` - Drucken

## Unterstützte Barcode-Typen

| Typ | Beschreibung | Zeichen |
|-----|--------------|---------|
| **Code 128** | Alphanumerisch, hohe Dichte | ASCII 0-127 |
| **Code 39** | Standard, alphanumerisch | 0-9, A-Z, -.$/ +% |
| **Code 93** | Kompakter als Code 39 | 0-9, A-Z, -.$/ +% |
| **EAN-13** | Einzelhandel, 13 Ziffern | 12-13 Ziffern |
| **EAN-8** | Kompakt, 8 Ziffern | 7-8 Ziffern |
| **UPC-A** | USA Standard, 12 Ziffern | 11-12 Ziffern |
| **UPC-E** | Kompakt, 6 Ziffern | 6-8 Ziffern |
| **Interleaved 2of5** | Logistik | Gerade Anzahl Ziffern |
| **Codabar** | Bibliotheken, Blutbanken | 0-9, A-D, -$:/. + |

## Technologie-Stack

- **Framework**: .NET 8.0 WPF
- **UI-Framework**: ModernWpfUI (Fluent Design)
- **Barcode-Library**: BarcodeLib 2.4.0
- **PDF-Export**: PdfSharp 6.1.1
- **Architektur**: MVVM Pattern

## Projektstruktur

```
BarcodeGenerator/
├── Models/
│   └── BarcodeType.cs           # Barcode-Typ Definitionen
├── Services/
│   ├── BarcodeService.cs        # Barcode-Generierung
│   ├── PrintService.cs          # Druck-Funktionalität
│   └── ValidationService.cs     # Input-Validierung
├── ViewModels/
│   └── MainViewModel.cs         # MVVM ViewModel
├── MainWindow.xaml              # UI-Layout (XAML)
├── MainWindow.xaml.cs           # Code-Behind + Converter
├── App.xaml                     # Application Resources
└── BarcodeGenerator.csproj      # Projekt-Konfiguration
```

## Fehlerbehebung

### "Drucker nicht verfügbar"
- Stellen Sie sicher, dass mindestens ein Drucker installiert ist
- Überprüfen Sie die Druckerwarteschlange

### "Validierungsfehler"
- Prüfen Sie, ob die Eingabe zum gewählten Barcode-Typ passt
- Lesen Sie die Fehlermeldung für Details

### ".NET Runtime fehlt"
- Installieren Sie .NET 8.0 Runtime: https://dotnet.microsoft.com/download

## Lizenz & Credits

- **Entwickler**: Hambi
- **Version**: 1.0.0
- **Jahr**: 2025

### Verwendete Libraries
- [BarcodeLib](https://github.com/barnhill/barcodelib) - Barcode-Generierung
- [ModernWpfUI](https://github.com/Kinnara/ModernWpf) - Fluent Design
- [PdfSharp](http://www.pdfsharp.net/) - PDF-Export

## Zukünftige Erweiterungen (Roadmap)

- [ ] QR-Code Support
- [ ] Batch-Verarbeitung (CSV Import)
- [ ] Etiketten-Druck (mehrere Barcodes pro Seite)
- [ ] Konfigurationsdatei für Standardwerte
- [ ] Farbauswahl für Barcode
- [ ] Template-System mit Logo-Integration
- [ ] Barcode-Scanner Integration

## Support

Bei Fragen oder Problemen erstellen Sie bitte ein Issue im Repository oder kontaktieren Sie den Entwickler.

---

**Hinweis**: Diese Anwendung wurde für Windows 10/11 entwickelt und optimiert.
