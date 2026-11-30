[English](README.md) | **Deutsch**

![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg) ![Platform: Windows 10/11](https://img.shields.io/badge/Platform-Windows%2010%2F11-0078D6?logo=windows&logoColor=white) ![Latest release](https://img.shields.io/github/v/release/xLiviax-Dev/android-debloater) ![Downloads](https://img.shields.io/github/downloads/xLiviax-Dev/android-debloater/total)

<img width="1000" alt="Android Debloater Hauptfenster" src="assets/screenshot.png" />

*Das Hauptfenster: oben die ADB- und Gerät-Karten, darunter die Paketliste.*



# Android Debloater

Eine Windows-Desktop-App, die ein Android-Gerät über ADB aufräumt — **ohne
Root**. Sie listet die installierten Apps auf und hilft, unerwünschte
vorinstallierte Software (Bloatware) transparent und umkehrbar zu entfernen
oder zu deaktivieren.

> **Voraussetzungen:** Windows 10 / 11 (64 Bit) · ein Android-Gerät mit aktiviertem USB-Debugging · ADB (wird beim ersten Start automatisch heruntergeladen)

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
- Mehrere Apps einer Kategorie markieren und eine Sammelaktion (deaktivieren, deinstallieren, aktivieren, entfernen) auf alle auf einmal anwenden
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

## Unterstützung

Wenn dir dieses Tool Zeit gespart hat oder gefällt, freue ich mich über einen kleinen Kaffee!

[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20me-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white)](https://ko-fi.com/xliviax)
