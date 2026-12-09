# Prüfliste Admin-Design

Vor Release oder nach Sync gegen diese Liste prüfen.

## Abstände

- [ ] Zwischen Sektionen und Cards gilt `--wt-space: 20px` (Content-Gap).
- [ ] Card-Padding bleibt `22px 24px`.
- [ ] Stack-Gap bleibt `10px`, Grid-Gap bleibt `16px`.
- [ ] Extra-CSS setzt kein zusätzliches `margin-top` zwischen Kit-Cards oder Notice und Card.

## Linien

- [ ] Kein `hr` unter einer Card-Sektion.
- [ ] Kein `border-top` am Footer direkt unter Cards.
- [ ] Keine `border-top`/`border-bottom`-Trenner an Card-Sektionen am Ende.
- [ ] In Cards keine Trennlinien über Buttons, Aktionsbereichen, Tipps oder Abschnitten; nur Abstand (`20px` bzw. Stack `10px`).
- [ ] Keine Flush-Tabellenrahmen, die unten wie eine Linie wirken.
- [ ] Ausnahme: dezente Zeilentrennlinien in Tabellen (ohne Linie nach der letzten Zeile).

## Speichern

- [ ] Genau eine fixierte Speichern-Leiste mittig unten (`wt-savebar`), nicht in Cards oder zwischen Sektionen.
- [ ] Nur auf Tabs mit speicherbaren Einstellungen; Dashboard, Audit-Log und Integrity ohne Leiste.
- [ ] Formulare mit `data-wt-save` markiert; mehrere Formulare teilen eine Leiste (nacheinander speichern).
- [ ] AJAX-Speichern mit Loader und Status; Fallback ohne JS ist normaler Submit.
- [ ] `data-wt-reload-on-save="1"` nur wo Navigation/Module nach dem Speichern neu aufgebaut werden müssen.

## Hinweise und Promo

- [ ] Normale Notices sind neutral (heller Hintergrund, 1px grauer Rahmen), ohne Farbbalken und ohne Warngelb.
- [ ] Nur echte Fehler dürfen dezent rötlich sein.
- [ ] Aktionen (Verwerfen, Prüfen) sind kleine Kit-Buttons rechts am Hinweis, keine Textlinks mitten im Satz.
- [ ] Scanner-Promo ist neutrale Karte, nur Icon und Button orange; getrennt von Notice.
- [ ] Promo-Button normale Kit-Höhe (36px); Notice-Aktionen bleiben kompakt (32px).

## Toolbar und Suche

- [ ] Suchfelder und Filterzeilen immer `wt-toolbar`/`wt-search`, ein Feldformat (36px, 8px Radius).
- [ ] Label der Suche nur für Screenreader (`sr-only`); sichtbarer Placeholder.
- [ ] Toolbar-Insets links/rechts wie Tabelle (16px); keine HR zwischen Toolbar und Tabelle.
- [ ] Aktionen rechts als Kit-Buttons (nicht als Textlinks); mobil darunter volle Breite.
- [ ] Selects und Text-/Number-/Date-/Email-Inputs im selben Feldformat.

## Tabellen

- [ ] Flush in der Card (`card--flush`): Titel mit Card-Padding, Tabelle stößt links/rechts/unten an den Kartenrand.
- [ ] Kein zweiter Rahmen um die Tabelle.
- [ ] Kopfzeile hellgrau, kleine graue Labels, feine Linie darunter.
- [ ] Zellen-Padding symmetrisch `12px 16px` (erste und letzte Spalte links/rechts gleich 16px).
- [ ] Kompakte Zeilen (min. ca. 38px), `vertical-align: middle` für Text, Pills und Aktionen.
- [ ] Feine hellgraue Zeilentrennlinien; keine Linie nach der letzten Zeile.
- [ ] Hauptspalte fett inkl. optionaler `table__desc`; Datum/Zahl mit `table__date`/`table__num`.
- [ ] Status als kleine Pill mit Punkt; Aktionen rechts, Desktop erst bei Hover sichtbar.
- [ ] Leerzustand über `empty_state` in `table-wrap`.
- [ ] Pagination nutzt die Kit-Klassen.

## Clean / WP.org

- [ ] Keine Popups, Modals oder Upsell-Banner im Admin.
- [ ] Keine Dashboard-Widgets aus dem Kit.
- [ ] Funktionale Bestätigungsdialoge nach Klick sind erlaubt.
- [ ] Assets und Inbox nur auf eigenen Plugin-Screens (`register_page_hook`).
- [ ] Core-Update-Nags und Error-Notices bleiben sichtbar (nicht verstecken, nicht in Inbox).
- [ ] Kein dangling `ob_start`; Notice-Inbox ist JS-only.
- [ ] CSS unter `{slug}-wt-*` / `body.{slug}-wt-screen` gescoped.

## Kennzahlen-Kacheln

- [ ] Stats sind einzelne weiße Karten (`var(--wt-surface)`, 1px `var(--wt-border)`, Radius 16px), kein gemeinsamer Rahmen und keine Trennlinien.
- [ ] Symbolfläche 42×42px, Radius 10px; Beschriftung steht über der Zahl.
- [ ] Ergebnis-Kacheln ohne farbige Flächen; Farbe nur an Icon/Wert, nicht am Kachel-Hintergrund.
- [ ] Spaltenzahl bleibt plugin-eigen (Kit-Default darf überschrieben werden).

## Rundungen

- [ ] Verschachtelte Rundungen konzentrisch (außen = innen + Abstand + Border).
- [ ] Speichern-Leiste: Panel-Radius über `--wt-btn-radius` + `--wt-savebar-pad` + Border; Button bleibt `--wt-btn-radius`.

## Marke und Assets

- [ ] Orange `#FE9A5C` als Secondary.
- [ ] Keine Schrift Kallisto.
- [ ] Header-Logo 50×50px nur im Kit, nicht erneut in Extra-CSS.

## Sync

- [ ] `KIT_VERSION` und Changelog stimmen.
- [ ] Sync mit Prefix: `./scripts/sync.sh <plugin> <slug> <Prefix> [text-domain]`.
- [ ] `./scripts/sync.sh --check …` ist grün für das Plugin.
- [ ] Klasse `{Prefix}_Admin_Ui`, JS-Global `{Prefix}AdminUi`, kein Legacy `Wt_Admin_Ui` / `class-wt-admin-ui.php`.
- [ ] Plugin-Requires und Instantiierungen auf den neuen Klassennamen umgestellt.
