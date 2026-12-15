# Leos Strata-Anpassungen

Ein Windows-Skript, das die Desktop-App [Strata](https://github.com/Niko1221/Strata) (lokale KI-Modelle) einrichtet und
an einigen Stellen anpasst: lesende Befehle ohne Rückfrage, Monitor neben dem Chat, Rückfragen mit Optionen zum
Anklicken, feste Antwortstil-Regeln und Modell-Voreinstellungen. Auf Wunsch installiert es auch das neueste Strata und
richtet ein passendes Modell ein.

> Inoffiziell: kein Teil von Strata und nicht mit den Strata-Entwicklern abgestimmt. Das Skript ändert installierte
> Dateien von Strata. Alles lässt sich mit „Entfernen“ wieder auf Stratas Original zurückstellen.

## Schnellstart

1. Oben auf **Code → Download ZIP** klicken und das ZIP entpacken.
2. **Strata schließen.**
3. Doppelklick auf `Leos-Strata-Anpassungen.cmd`.
4. Im Menü mit **Enter** die Empfehlung übernehmen oder eine Zahl wählen.

Voraussetzungen: Windows 10/11 (PowerShell 5.1 und `curl.exe` sind dabei). Für die Einrichtung von Strata und von
Modellen braucht es Internet und je nach Modell 25 bis 90 GB freien Speicher.

## Menü

| Nr. | Punkt | Was passiert |
|---|---|---|
| 1 | Alles einrichten | neuestes Strata installieren bzw. aktualisieren, Anpassungen einbauen, ein Modell einrichten |
| 2 | Anpassungen | Anpassungen einbauen oder nach einem Strata-Update erneuern (Vorauswahl, wenn Strata schon da ist) |
| 3 | Einstellungen | alles unten Genannte einstellen; wird gespeichert und gilt bei jedem weiteren Lauf |
| 4 | Modell einrichten | ein (weiteres) Modell herunterladen und in Strata einbinden |
| 5 | Diagnose | prüft alles und ändert nichts |
| 6 | Entfernen | baut alle Anpassungen aus (Strata und Modelle bleiben) |

Am Ende steht deutlich **ERFOLGREICH** oder **NICHT ERFOLGREICH**, mit dem Ergebnis jedes Teils. Ein Protokoll liegt in
`%USERPROFILE%\.strata\leos-strata-anpassungen\installation.log`.

## Die Anpassungen

1. **Lesefreigabe:** Im Modus „Zunächst fragen“ laufen lesende PowerShell-Befehle ohne Rückfrage. PowerShell's eigener
   Parser prüft jeden Bestandteil. Alles, was schreibt, löscht, startet oder einstellt, fragt weiter nach, dann mit einer
   Zusammenfassung in Klartext.
2. **Monitor-Seitenpanel:** Der Monitor kann rechts neben dem Chat laufen (Breite ziehbar) oder in einem eigenen Fenster.
3. **Rückfragen mit Optionen:** Das Modell bietet bei Entscheidungen 2 bis 4 erklärte Optionen zum Anklicken an. Wie oft
   es fragt, ist einstellbar.
4. **Antwortstil:** feste Regeln unter „Your rules“ in Strata für Sprache, Länge, Anrede, Erklärniveau und Arbeitsweise.
5. **Modell-Voreinstellungen:** Denkaufwand der eingerichteten Qwen4-Modelle; Kontextlänge und Bilder für neue Modelle.

Ein abgewählter Teil wird ausgebaut, dort gilt wieder Stratas Original.

## Einstellungen

| Einstellung | Werte | Standard |
|---|---|---|
| Lesefreigabe | an, aus | an |
| Monitor-Seitenpanel | an, aus | an |
| Rückfragen mit Optionen | aus, selten, an echten Weichen, oft | an echten Weichen |
| Antwortsprache | wie ich schreibe, immer Deutsch, immer Englisch | wie ich schreibe |
| Antwortlänge | Modell entscheidet, kurz, ausführlich | Modell entscheidet |
| Anrede | Modell entscheidet, du, Sie | Modell entscheidet |
| Erklärniveau | Modell entscheidet, einfach, fachlich | Modell entscheidet |
| Arbeitsweise | Modell entscheidet, erst Plan zeigen, selbstständig | Modell entscheidet |
| Denkaufwand (Qwen4) | nicht ändern, aus, niedrig, hoch, sehr hoch | nicht ändern |
| Kontextlänge (neue Modelle) | Strata-Empfehlung, 32K, 64K, 128K, 256K | Strata-Empfehlung |
| Bilder lesen (neue Modelle) | Strata-Empfehlung, an, aus | Strata-Empfehlung |

Gespeichert in `%USERPROFILE%\.strata\leos-strata-anpassungen\einstellungen.json`.

## Modellwahl

Das Skript fragt Strata nach der Hardware und den passenden Modellen und bietet an:

1. **Stratas Empfehlung** für diesen PC (steht immer zuerst).
2. **Heretic** von [OS-Software](https://huggingface.co/OS-Software): eine unzensierte Fassung von Qwen4-35B-A3B. Das Skript
   sucht die neueste Version und empfiehlt die Größe, die Strata für diesen PC als passend einschätzt.
3. Heretic in einer anderen Größe.
4. Ein beliebiges Modell aus Stratas Katalog.

Vor jedem Download stehen Größe, Speicherbedarf und Dauer da, und das Skript fragt nach. Downloads werden per SHA-256
geprüft und setzen nach einem Abbruch fort. Heretic wird nach `<Strata-Daten>\models\custom\` geladen und als eigenes
Modell in Strata eingebunden.

## Ohne Menü

```bat
Leos-Strata-Anpassungen.cmd anpassen                       :: Anpassungen mit den gespeicherten Einstellungen
Leos-Strata-Anpassungen.cmd einrichten -Automatisch        :: alles ohne Fragen, Modell: Stratas Empfehlung
Leos-Strata-Anpassungen.cmd einrichten -Automatisch -Modell heretic   :: ... mit Heretic
Leos-Strata-Anpassungen.cmd einrichten -Automatisch -Modell keins     :: ... ohne Modell
Leos-Strata-Anpassungen.cmd einstellungen                  :: nur das Einstellungsmenü, danach anpassen
Leos-Strata-Anpassungen.cmd modell                         :: nur die Modellwahl
Leos-Strata-Anpassungen.cmd diagnose                       :: nur prüfen, ändert nichts
Leos-Strata-Anpassungen.cmd entfernen                      :: alles ausbauen
```

## Nach einem Strata-Update

Strata ersetzt bei Updates seine Dateien, die Anpassungen 1 bis 3 sind dann weg. Einfach das Skript erneut ausführen. Es
legt sich selbst unter `%USERPROFILE%\.strata\leos-strata-anpassungen\` ab, damit es auch ohne den Download-Ordner
greifbar ist.

Das Skript findet die zu ändernden Stellen über Texte, die Updates normalerweise überdauern. Ändert Strata dort etwas
Grundlegendes, meldet es genau, welche Stelle nicht mehr passt, und lässt diesen Teil unverändert. `diagnose` zeigt das,
ohne etwas zu ändern. Getestet mit Strata 0.2.30 und 0.2.31.

## Was wo geändert wird

| Teil | Dateien |
|---|---|
| Lesefreigabe | `%LOCALAPPDATA%\Programs\Strata\host\…` (Freigabe-Gate, Dialog, Darstellung); Prüfskripte in `%USERPROFILE%\.strata\lesefreigabe\` |
| Monitor-Seitenpanel | Oberflächen-Dateien in `%LOCALAPPDATA%\Programs\Strata\host\dist\assets\` |
| Rückfragen | Werkzeugbeschreibung im Harness, Grundanweisung in `host\server\agent\preset.mjs`, ein Abschnitt in „Your rules“ |
| Antwortstil | ein Abschnitt in „Your rules“ (`%USERPROFILE%\.strata\data\agent\home\AGENTS.md`) |
| Modell-Voreinstellungen | `effort`/`thinking` in den Laufkonfigurationen `strata-*.json` von Strata |

Jede Änderung steht zwischen eindeutigen Markierungen. Der Ausbau stellt die Originale exakt wieder her, und
eigene Einträge in „Your rules“ außerhalb der Markierungen bleiben unberührt.

## Grenzen

- Den Chat-Modus (Manuell, Plan, Bypass) wählt man in Strata pro Chat. „Arbeitsweise“ ist deshalb eine Regel für das
  Modell, kein fester Schalter.
- Den Denkaufwand kann man im Chat jederzeit überstimmen. Ein neuer Wert wirkt, sobald das Modell neu geladen wird.
- Rückfragen und Antwortstil wirken in neuen Chats.
- Läuft Strata, bittet das Skript, es zu beenden (oder mit „w“ trotzdem weiterzumachen). Die Anpassungen wirken dann ab
  dem nächsten Start von Strata. Nur das Aktualisieren von Strata selbst setzt ein beendetes Strata voraus.

## Hinweise zu Drittanbietern

- **Strata**, © 2026 Niko1221 and the Strata contributors, MIT-Lizenz. Das Skript enthält kurze Ausschnitte aus Stratas
  Code (Ankerstellen zum Wiederfinden und Originale zum Wiederherstellen).
- **deepseek-harness** (`@deepseek-ai/dsh-tool-ask-user`), MIT-Lizenz. Das Skript enthält den Originaltext der
  Werkzeugbeschreibung zum Wiederherstellen.
- **Heretic-Modelle** von OS-Software und alle anderen Modelle haben eigene Lizenzen. Siehe jeweilige Modellseite. Für den
  Einsatz eines unzensierten Modells ist man selbst verantwortlich.

## Lizenz

MIT, siehe [LICENSE](LICENSE). Die Copyright-Hinweise für die enthaltenen Ausschnitte aus Strata und deepseek-harness
stehen in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
