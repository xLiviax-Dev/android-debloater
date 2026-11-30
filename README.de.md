[English](README.md) | **Deutsch**

<img width="1495" height="1324" alt="Unbenannt" src="https://github.com/user-attachments/assets/09294857-e030-4798-8666-6e1ab78429a0" />



# Android Debloater

Eine Windows-Desktop-App, die ein Android-Gerät über ADB aufräumt — **ohne
Root**. Sie listet die installierten Apps auf und hilft, unerwünschte
vorinstallierte Software (Bloatware) transparent und umkehrbar zu entfernen
oder zu deaktivieren.

## Download

Windows 10 / 11 (64 Bit), keine .NET-Installation nötig. Auf der Release-Seite
werden zwei Varianten angeboten; wähle eine:

- **Portables ZIP** — entpacken und `AndroidDebloater.exe` starten, nichts wird installiert.
- **Installer** — `AndroidDebloater-Setup-<Version>.exe` mit Startmenü-Eintrag
  und normaler Deinstallation.

ADB ist nicht enthalten: beim ersten Start bietet die App an, es mit einem Klick
von Google herunterzuladen. Details stehen in [INSTALL.md](INSTALL.md), die
Bedienung in [USER-GUIDE.de.md](USER-GUIDE.de.md). Die Downloads sind nicht
code-signiert, daher kann Windows beim ersten Start eine Warnung anzeigen.

## Funktionen

- Installierte Apps (System und Benutzer) mit Größe und Status auflisten
- Pakete anhand echter Signale als sicher / vorsichtig / kritisch einstufen (kein Raten)
- Apps umkehrbar entfernen oder deaktivieren
- Entfernte Apps wiederherstellen oder alle Änderungen einer Sitzung rückgängig machen
- Die Liste exportieren (HTML / CSV / Markdown)
- ADB automatisch erkennen; bei Fehlen mit einem Klick herunterladen
- Englische und deutsche Oberfläche (folgt standardmäßig der Windows-Sprache)
- Heller und dunkler Modus

## Voraussetzungen

- Windows 10 / 11 (64 Bit)
- Ein Android-Gerät mit aktiviertem USB-Debugging
- ADB (die App lädt es für dich herunter)

## Haftungsausschluss

Nicht mit Google LLC verbunden, von ihr unterstützt oder ein Produkt von ihr.
„Android" ist eine Marke von Google LLC.
Benutzung auf eigene Gefahr: das Entfernen des falschen Pakets kann dein Gerät
beschädigen (bis hin zum Zurücksetzen auf den Werkszustand).

## Lizenz

MIT — siehe [LICENSE](LICENSE).
