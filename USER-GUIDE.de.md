# Android Debloater — Anleitung

Android Debloater ist eine Windows-Desktop-App, die ein Android-Gerät über ADB
aufräumt — **ohne Root**. Sie listet die installierten Apps auf, markiert die,
die nach Bloatware aussehen, und entfernt oder deaktiviert sie auf eine Weise,
die transparent und umkehrbar ist.

Diese Anleitung erklärt die Oberfläche, das Sicherheitsmodell und den
täglichen Ablauf. Für Einrichtung und Installation siehe
[INSTALL.md](INSTALL.md).

> **Sicherheit zuerst:** Das Entfernen des falschen Pakets kann dein Gerät
> instabil machen oder am Starten hindern. Jede Änderung in dieser App ist
> umkehrbar und wird protokolliert — lies den Abschnitt „Das Sicherheitsmodell",
> bevor du anfängst.

---

## 1. Vor dem Start

1. Aktiviere auf dem Android-Gerät die **Entwickleroptionen** (tippe sieben Mal
   auf *Build-Nummer* unter *Über das Telefon*) und schalte dann das
   **USB-Debugging** ein.
2. Verbinde das Gerät per USB-Kabel mit dem PC.
3. Wenn das Gerät fragt *„USB-Debugging zulassen?"*, tippe auf **Zulassen**.
   Mit *Immer von diesem Computer zulassen* entfällt dieser Schritt künftig.
4. Starte Android Debloater und prüfe, dass die **ADB**-Karte eine Version zeigt.

Wird ADB nicht gefunden, nutze **ADB herunterladen...** in der ADB-Karte (siehe
[INSTALL.md](INSTALL.md), „Erster Start").

---

## 2. Das Hauptfenster

Das Fenster ist in drei Teile gegliedert: die **ADB**-Karte und die
**Gerät**-Karte oben (nebeneinander) und darunter die **Pakete**-Karte, die den
Rest des Fensters füllt.

### Kopfleiste

Die Kopfleiste zeigt den App-Namen und zwei Arten von Status-Chips: **ADB bereit**
oder **ADB fehlt**, und das Modell des verbundenen Geräts oder **Kein Gerät**.
Rechts stehen drei Knöpfe: der **Hell/Dunkel-Umschalter** (Mond-Symbol), der
**Info**-Knopf (diese Anleitung und Info) und **Einstellungen**. Das gewählte
Aussehen wird gemerkt; bis du den Umschalter benutzt, folgt die App der
Windows-Einstellung.

### ADB-Karte

- Zeigt die erkannte ADB-**Version**, ihren **Pfad** und wo sie gefunden wurde
  (**Quelle**, z. B. System-PATH oder „von Android Debloater heruntergeladen").
- **Erneut prüfen** — sucht ADB erneut.
- **ADB herunterladen...** — erscheint nur, wenn kein ADB gefunden wurde, und
  startet den geführten Download von Google.

### Gerät-Karte

- Das Aufklappmenü listet das/die verbundene(n) Gerät(e). Die Auswahl lädt die
  Details und startet den Paket-Scan automatisch.
- **Aktualisieren** — liest die Geräteliste neu.
- Unter dem Menü zeigt die App **Modell**, **Android-Version (SDK)**,
  **Seriennummer** und **Build** des gewählten Geräts.
- Ist nichts verbunden, erklärt die Karte, was zu tun ist. Nicht autorisierte und
  offline-Geräte werden mit einem Hinweis gemeldet, wie der Zustand zu beheben ist.

### Pakete-Karte

Die Kopfzeile enthält:

- die Anzahl der aktuell gezeigten Pakete,
- **Exportieren** — schreibt die sichtbare Liste als CSV, Markdown oder HTML (siehe Abschnitt 7),
- **Protokoll anzeigen** — zeigt das Aktionsprotokoll (siehe Abschnitt 6),
- **Ordner öffnen** — öffnet den Ordner mit Protokoll und Rettungsdateien,
- **Neu laden** — liest die Pakete des gewählten Geräts neu ein.

Darunter liegen das **Suchfeld** (filtert nach App-Name oder Paketname), eine
Reihe **Filter-Knöpfe** (*Alle*, *Apps*, *Spiele*, *Bloatware*, *Privilegiert*)
und die **Kategorie-Tabs**, jeweils mit der Anzahl der enthaltenen Pakete. Die
Zahlen ändern sich nicht durch Suche oder Filter:

| Tab | Was er zeigt |
| --- | --- |
| **Alle** | Jedes Paket, System und Benutzer |
| **Nutzer-Apps & Spiele** | Vom Benutzer installierte Apps (Play Store und andere) |
| **System-Apps & Spiele** | Vorinstallierte System-Apps mit einem Starter-Symbol |
| **Systemdienste** | Systemkomponenten ohne Starter-Symbol |
| **Deaktiviert** | Pakete, die installiert, aber abgeschaltet sind |
| **Entfernt** | Pakete, deren App entfernt, deren Daten aber behalten wurden |

Die Filter *Apps* und *Spiele* nutzen das Spiel-Flag, das das Gerät selbst führt
(`dumpsys game`), deshalb bleibt ein Spiel ein Spiel, auch wenn sein Paketname
das nicht verrät. So gefundene Spiele werden lokal gemerkt, damit ein von dir
*entferntes* Spiel ein Spiel bleibt. Im Tab **Entfernt** bietet der Filter nur
*Alle* — dort werden Apps und Spiele gemeinsam gelistet, weil das Gerät bei
entfernten Paketen nicht mehr meldet, ob es ein Spiel war. Jeder Tab zeigt
dieselbe Tabelle mit den für diese Kategorie vorgefilterten Zeilen.

Nach einem Scan lädt die App im Hintergrund **Symbole und Anzeigenamen**. Das
liest nur Daten vom Gerät, ist abbrechbar, und die Ergebnisse werden lokal
zwischengespeichert. Du kannst auch die **Symbol-Zelle** einer einzelnen Zeile
anklicken, um sie bei Bedarf zu laden.

### Tabellen-Spalten

| Spalte | Bedeutung |
| --- | --- |
| **Symbol** | App-Symbol; als Ersatz wird ein farbiger Buchstabe gezeigt |
| **Paket** | Anzeigename (aus der APK verifiziert), darunter der Paketname |
| **Typ** | System oder Benutzer |
| **Status** | Aktiv, Deaktiviert, Ausgeblendet, Angehalten oder Entfernt |
| **Sicherheit** | Sicher, Vorsicht oder Kritisch (siehe Abschnitt 3) |
| **Bloat** | Bloatware-Wert (0–100) als Balken mit Zahl, gezeigt bei Bloatware-Kandidaten; für die Gründe darüberfahren |
| **Größe** | Größe auf dem Datenträger |
| **Version** | Installierte Version |
| **Installiert am** | Installationpfad / Datumsangaben |
| **Aktion** | Das **Aktion ▾**-Menü dieser Zeile: jede gerade passende Aktion (Abschnitt 4) |
| **Installer** | Welcher Installer die App platziert hat, falls bekannt |

---

## 3. Das Sicherheitsmodell

Jedes Paket wird anhand echter Signale vom Gerät eingestuft (nie allein aus dem
Paketnamen geraten):

- **Sicher** — eine normale, entfernbare App (z. B. eine OEM-Werbe-App). Ein
  einzelner Klick auf **Aktion ausführen** genügt — auch, wenn ihre Daten
  endgültig gelöscht werden.
- **Vorsicht** — möglicherweise wichtig. Es verlangt eine Extra-Bestätigung: du
  musst den Paketnamen von Hand eintippen.
- **Kritisch** — Teil des Systemkerns (z. B. die System-UI, die Telefon-App, der
  Paketinstaller). Im Normalbetrieb **gesperrt**. Siehe Abschnitt 8 zum
  Expertenmodus.

Zwei zusätzliche Schutzschichten greifen:

- Die **Whitelist** schützt Pakete, die nie verändert werden sollen (standardmäßig
  der Google Play Store, die Google-Play-Dienste und der Family-Link-Agent). Du
  kannst diese Liste in den Einstellungen bearbeiten (Abschnitt 8).
- Der **Bloat**-Wert (0–100) ist ein Hinweis, keine Regel: ein hoher Wert heißt,
  die App zeigt typische Bloatware-Signale. Fahre über den Wert, um zu sehen,
  welche Signale passten.

Ist ein Paket geschützt, kritisch, oder ist nichts zu tun, bleibt das
**Aktion ▾**-Menü leer.

---

## 4. Eine App ändern

Jede Zeile hat ein **Aktion ▾**-Menü, das *jede* gerade passende Aktion auflistet.
Was erscheint, hängt von der Herkunft der App (System oder Benutzer) und ihrem
aktuellen Zustand ab:

| Aktion | Erscheint, wenn | Befehl | Rückgängig |
| --- | --- | --- | --- |
| **Deaktivieren** | installiert und aktiv | `pm disable-user --user 0` | `pm enable --user 0` |
| **Aktivieren** | installiert und deaktiviert | `pm enable --user 0` | `pm disable-user --user 0` |
| **Entfernen** | installierte *System*-App | `pm uninstall --user 0 -k` (für den Benutzer deinstallieren, Daten behalten) | `cmd package install-existing --user 0` |
| **Deinstallieren (endgültig)** | installierte *Nutzer*-App | `pm uninstall --user 0` (App und Daten gelöscht) | keine — über den Play Store neu installieren |
| **Deinstallieren (Daten behalten)** | installierte *Nutzer*-App | `pm uninstall --user 0 -k` (App gelöscht, Daten behalten) | keine — über den Play Store neu installieren |
| **Wiederherstellen** | *System*-App, die entfernt wurde | `cmd package install-existing --user 0` | `pm uninstall --user 0 -k` |
| **Daten löschen** | *Nutzer*-App, die entfernt wurde (Tab Entfernt) | `pm uninstall PACKAGE` (löscht die behaltenen Daten endgültig) | keine (Abschnitt 3, S-21) |

So änderst du eine App:

1. Finde die Zeile, öffne ihr **Aktion ▾**-Menü und wähle die gewünschte Aktion.
2. Ein **Bestätigungsdialog** öffnet sich. Er ist ein Probelauf: er zeigt
   - das **Zielgerät** (Modell, Seriennummer, Android/SDK) — damit du immer weißt,
     welches Gerät du änderst,
   - den **genauen Befehl**, der gesendet wird,
   - den **Rückgängig-Befehl** (oder den Hinweis, dass es keinen gibt),
   - Warnungen (z. B. dass das Entfernen einer System-App kaum Speicher freigibt,
     weil die APK in der Systempartition bleibt).
3. Bei **Vorsicht**- (und im Expertenmodus bei **Kritisch**-)Paketen musst du den
   Paketnamen eintippen, um den Knopf **Aktion ausführen** freizuschalten. Bei
   **Sicher**-Paketen genügt ein Klick — auch bei einer endgültigen Aktion wie
   **Daten löschen**.
4. Bestätige. Die App führt den Befehl aus, liest den neuen Zustand neu ein und
   hält die Änderung fest.

**Wie es zurückkommt.** **Entfernen** deinstalliert eine *System*-App nur für den
Benutzer: die APK wird nicht gelöscht — sie ist für dein Konto ausgeblendet, und
die Daten der App bleiben erhalten (das Flag `-k`). Sie kann jederzeit mit
**Wiederherstellen** zurückgeholt werden. **Deaktivieren** ist mit **Aktivieren**
voll umkehrbar. **Deinstallieren (endgültig)**, **Deinstallieren (Daten behalten)**
und **Daten löschen** können nicht über ADB rückgängig gemacht werden — der
Dialog sagt das, und der einzige Weg zurück ist eine frische Installation aus dem
Play Store.

---

## 5. Eine App wiederherstellen

Beide Wege zurück liegen im selben **Aktion ▾**-Menü:

- Bei einer entfernten *System*-App wähle **Wiederherstellen** — es führt
  `cmd package install-existing --user 0` aus.
- Bei einer deaktivierten App wähle **Aktivieren** — es führt
  `pm enable --user 0` aus.

Derselbe Bestätigungsdialog erscheint, bevor der Befehl läuft.

---

## 6. Alle Änderungen rückgängig machen (Rollback) und das Protokoll

Solange ein Scan offen ist, wird jede Änderung dieser Sitzung in einem
**Wiederherstellungsprofil** (mit dem genauen Rückgängig-Befehl) festgehalten,
*bevor* sie ausgeführt wird.

- Sobald mindestens eine Änderung erfasst ist, erscheint eine Leiste: *„N
  Änderungen in dieser Sitzung"* mit zwei Knöpfen:
  - **Alle Änderungen rückgängig machen** — nimmt jede erfasste Änderung **in
    umgekehrter Reihenfolge** zurück, liest den Zustand neu ein und entfernt die
    erfolgreich wiederhergestellten Einträge. Ein erneuter Klick wiederholt also
    nichts.
  - **Rettungsdatei speichern** — schreibt eine reine Textdatei mit allen
    Rückgängig-Befehlen, damit du sie bei Bedarf manuell kopieren kannst.
- **Protokoll anzeigen** — zeigt das Aktionsprotokoll (jede Änderung und jedes
  Rückgängigmachen, mit Zustand davor/danach). **Ordner öffnen** öffnet den
  Ordner mit Protokoll, Wiederherstellungsprofilen und Rettungsdateien.

Das Protokoll (`actions.log`) und die Wiederherstellungsdateien liegen unter
`%LOCALAPPDATA%\Android Debloater` (siehe [INSTALL.md](INSTALL.md)).

---

## 7. Die Liste exportieren

Klicke auf **Exportieren** und wähle ein Format:

- **CSV** — für Tabellenkalkulationen.
- **Markdown** — für Dokumente und Pull Requests.
- **HTML** — eine eigenständige Seite mit hervorgehobenen Bloatware-Zeilen.

Der Export enthält genau die aktuell **sichtbaren** Zeilen (nach Suche, Filter
und Tab), mit einer Kopfzeile (Gerät, Android-Version, Erstellungszeit). Die
Dateien werden unter `%LOCALAPPDATA%\Android Debloater\export` abgelegt und der
Pfad wird in der Statusleiste angezeigt.

---

## 8. Einstellungen

Öffne die Einstellungen mit dem Knopf **Einstellungen** oben rechts.

- **Sprache** — *Automatisch (Windows)*, *English* oder *Deutsch*. Bei
  *Automatisch* folgt die App der Windows-Sprache (Deutsch, sonst Englisch). Die
  neue Sprache gilt **nach einem Neustart der App**.
- **Whitelist** — die Liste der geschützten Pakete. Füge Einträge hinzu, entferne
  sie oder stelle die Standardeinträge wieder her. Pakete auf dieser Liste werden
  nie verändert.
- **ADB-Pfad** — gib den vollständigen Pfad zu `adb` oder zu dessen
  `platform-tools`-Ordner ein, um ein bestimmtes ADB zu nutzen. Lass das Feld leer
  (oder klicke auf *Automatisch erkennen*), damit die App ADB selbst findet.
- **Symbol-Cache** — zeigt, wie viel zwischengespeichert ist, und erlaubt das
  Leeren.
- **Spieleliste** — die Pakete, die das Gerät als Spiele gemeldet hat, lokal
  gemerkt, damit ein entferntes Spiel seinen Spiel-Status behält. Ein eigener
  Knopf setzt diese Liste zurück (der Symbol-Cache wird davon *nicht* berührt).
- **Expertenmodus** — siehe unten.

### Expertenmodus

Standardmäßig sind **Kritisch**-Pakete gesperrt (Abschnitt 3). Der Expertenmodus
ist der einzige Weg, sie freizuschalten, und ihn einzuschalten ist bewusst schwer:

1. Klicke auf **Expertenmodus aktivieren...**.
2. Eine Warnung erklärt, dass das Ändern kritischer Pakete das Gerät instabil
   machen oder am Starten hindern kann. Bestätige, um fortzufahren.
3. Eine **zweite, getrennte Bestätigung** verlangt, dass du ein Häkchen setzt, mit
   dem du das Risiko anerkennst.

Erst dann schaltet der Expertenmodus ein. Solange er an ist, bleibt oben im
Hauptfenster ein **Banner** als Erinnerung sichtbar, und kritische Pakete werden
änderbar (sie verlangen weiterhin das Eintippen des Paketnamens zur Bestätigung).
Die Whitelist bleibt auch im Expertenmodus geschützt. Das **Ausschalten** des
Expertenmodus stellt die harte Sperre für kritische Pakete sofort wieder her.

---

## 9. Eine sichere Arbeitsweise

1. Stecke das Gerät an und lass es von der App scannen.
2. Beginne mit dem Filter **Bloatware** und überfliege die Liste. Prüfe eine App,
   bevor du sie anfasst — ein bekannter Name oder der Anzeigename ist ein guter
   Hinweis, aber ein Paketname allein kann irreführen.
3. Ändere **eine App nach der anderen**. Lies nach jeder Änderung den Status der
   Zeile neu.
4. Behalte die **Rollback-Leiste** im Auge. Wenn etwas schiefgeht, klicke auf
   **Alle Änderungen rückgängig machen**.
5. Speichere vor größeren Aufräumaktionen eine **Rettungsdatei**, damit du die
   Rückgängig-Befehle stets zur Hand hast.
6. Lass Kritisch-Pakete in Ruhe, außer du bist sicher. Wenn du den Expertenmodus
   doch nutzt, schalte ihn danach wieder aus.

---

## 10. Fehlersuche

- **Keine Pakete erscheinen.** — Kein Gerät ist gewählt, oder das Gerät ist nicht
  autorisiert/offline. Prüfe die Gerät-Karte und die ADB-Karte.
- **Das Gerät wird nicht erkannt.** — Siehe [INSTALL.md](INSTALL.md),
  „Fehlersuche".
- **Eine App kann nicht geändert werden.** — Sie ist geschützt (auf der
  Whitelist), kritisch, oder bereits im gewünschten Zustand. Die Statusleiste
  erklärt, was zutrifft.
- **Eine Änderung wurde abgelehnt.** — Wird das Entfernen einer System-App vom
  Gerät abgelehnt, weicht die App darauf aus, sie für den Benutzer zu deaktivieren
  (ihr Rückgängig-Befehl wird zu `pm enable`). Das siehst du im Dialog und im
  Protokoll.
- **Der Zustand konnte nicht bestätigt werden.** — Der Befehl lief, aber die App
  konnte den neuen Zustand nicht zurücklesen. Führe **Neu laden** erneut aus und
  prüfe das Protokoll, bevor du weitere Änderungen machst.
