# HarzMap

HarzMap wird eine App für Sehenswürdigkeiten in der Harzregion: zunächst für
Android, später auch für iOS. Dieses Grundgerüst enthält eine deutsche
Startansicht und einen bedienbaren Info-Dialog. Die Startansicht funktioniert
offline. Karten, Standortzugriff und externe Dienste folgen in späteren Schritten.

## Voraussetzungen

Entwickelt und geprüft mit Flutter 3.47.7, Dart 3.13.5, Java 21 und Android SDK 36.
Die Android-Plattformdateien sind vorhanden. Für iOS werden später die
iOS-Plattformdateien sowie ein Mac mit Xcode benötigt.

In der vorbereiteten Codex-Cloud-Umgebung zuerst die Werkzeuge aktivieren:

```bash
source /workspace/.harzmap-environment/env.sh
cd /workspace/HarzMap
```

Auf dem eigenen Rechner Flutter und das Android SDK einrichten und im
Projektverzeichnis arbeiten. Der Cloud-spezifische `source`-Befehl entfällt dort.

## Installieren und starten

```bash
flutter pub get --enforce-lockfile
flutter devices
flutter run -d <geraete-id>
```

Die Geräte-ID durch die eines angeschlossenen Android-Geräts oder laufenden
Android-Emulators ersetzen. In der Cloud ist kein Android-Gerät oder Emulator
eingerichtet. UI-Tests und APK-Builds benötigen kein angeschlossenes Gerät.

## Prüfen und bauen

```bash
flutter analyze --no-pub
flutter test --no-pub --reporter expanded
flutter build apk --debug --no-pub
```

Die Debug-APK liegt danach unter `build/app/outputs/flutter-apk/app-debug.apk`.
Sie dient zum Ausprobieren; ein signierter Store-Release ist ein eigener Schritt.
Zur Installation auf einem angeschlossenen Gerät: `flutter install --debug -d <geraete-id>`.

Die UI-Tests prüfen die deutsche Startansicht, das Öffnen und Schließen des
Info-Dialogs sowie die Bedienbarkeit auf einem kleinen Display mit großer Schrift.

## Die wichtigsten Dateien

| Datei | Aufgabe |
| --- | --- |
| `lib/main.dart` | Startet die App. |
| `lib/app.dart` | Legt Sprache, Farben und Startansicht fest. |
| `lib/home_screen.dart` | Enthält die sichtbare Startansicht und den Info-Dialog. |
| `test/widget_test.dart` | Prüft die Oberfläche und ihre Bedienung automatisch. |
| `pubspec.yaml` | Beschreibt Version, SDK-Voraussetzungen und Abhängigkeiten. |
| `pubspec.lock` | Hält die aufgelösten Paketversionen für reproduzierbare Installationen fest. |
| `android/` | Enthält die Android-Einbindung und die Build-Konfiguration. |

## Der nächste Entwicklungsschritt

Eine erste Kartenansicht mit wenigen geprüften Sehenswürdigkeiten einer Stadt
ergänzen. Danach kann die Stadtauswahl folgen. Jede Aufgabe bekommt klare
Abnahmekriterien, einen überschaubaren Änderungssatz und passende Prüfungen.
