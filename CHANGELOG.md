# Changelog

## 1.3.1

- Kennzahlen-Kacheln als Standard: einzelne weiße Karten (`var(--wt-surface)`, 1px `var(--wt-border)`, Radius 16px), Flex-Zeile mit 42px-Symbol, Beschriftung über der Zahl
- Stats-Raster ohne gemeinsamen Rahmen und ohne Trennlinien; Spaltenzahl bleibt überschreibbar (Default 3)
- Ergebnis-Kacheln (z. B. Integrität) ohne farbige Flächen; Wertfarbe `var(--wt-primary)`

## 1.3.0

- Plugin-spezifische Prefixes beim Sync: `Prefix` → `{Prefix}_Admin_Ui` / `{Prefix}AdminUi` (WP.org Unique-Prefix)
- Handles `{slug}-wt-admin`, Storage-Keys `{slug}_wt_*` mit Legacy-Fallback; Menü-Separator `separator-wiedenroth` (liest noch `separator-wt`)
- Notice-Inbox ohne `ob_start()` (JS-only); Core-Update-Nags und Error-Notices bleiben sichtbar
- Assets nur auf eigenen Admin-Screens; CSS-Selektoren unter `{slug}-wt-screen` / `{slug}-wt-*` gescoped
- `scripts/sync.sh` nimmt `<slug> <Prefix> [text-domain]`; Docs und CHECKLIST angepasst

## 1.2.2

- UI-Chrome-Strings in PHP/JS auf Englisch als Quellsprache (Save, Search, Tip:, Legal, Pagination, …)
- `empty_state()`: Default-Icon leer; Icon-Kachel nur bei gesetztem Icon

## 1.2.1

- `wt-promo` als neutrale Karte (Variante A): Oberfläche/Border wie Cards, Orange nur Icon und Button
- Promo-Button normale Kit-Höhe 36px; mobil Icon|Text, Button unter der Textkante
- Gradient-, Orange-Rahmen- und 56–64px-Sonderregeln entfernt

## 1.2.0

- Muster `wt-toolbar` / `wt-search`: Filterzeile unter Card-Kopf, Suche mit Lupe und Placeholder
- Aktionen (Filtern, CSV) als Kit-Buttons rechts; mobil darunter volle Breite
- Einheitliches Feldformat: Inputs/Selects 36px Höhe, Radius `--wt-btn-radius` (8px)
- PHP-Helfer `search_field()`; README und CHECKLIST ergänzt

## 1.1.3

- Speichern-Leiste: konzentrische Rundungen (`--wt-btn-radius` + `--wt-savebar-pad` + Border = 17px)
- Mobile ohne Sonder-Radius; Status-Chip bleibt eigenständig rund
- CHECKLIST: Punkt zu verschachtelten Rundungen

## 1.1.2

- Speichern-Leiste: Panel-Padding symmetrisch (8px), gap 0, Button mittig
- Statusmeldung bei Text absolut über der Pille; `:empty` ausgeblendet
- Mobil: Panel zentriert, kein `space-between`

## 1.1.1

- Flush-Tabelle: `scrollbar-gutter` an `table-wrap` entfernt (kein weißer Steg links/rechts)
- `table__desc` ohne `max-width`; `margin-top` nur unter `table__primary`

## 1.1.0

- Fixierte Speichern-Leiste (`wt-savebar`) mittig unten, AJAX-Submit ohne Neuladen
- Helper `mark_save_form()` und `render_save_bar()`
- Notices neutral (weiß/grau), Aktionen als kleine Buttons rechts; nur error dezent rötlich
- `wt-promo` als eigene kompakte Tool-CTA (Scanner) mit leichter Orange-Akzentfläche, getrennt von Notice
- Kompakte Flush-Tabelle nach SentryGate-Referenz (hellgrauer Kopf, feine Zeilenlinien, mittige Zellen, Pills)
- Keine Trennlinien in Cards (nur Abstände; Ausnahme Tabellenzeilen)

## 1.0.0

Erstes kanonisches Admin-Kit für die WordPress-Plugins von Wiedenroth Technologies.

- Einheitliche Abstände über `--wt-space: 20px`, Card-Padding 22px 24px, Stack 10px, Grid 16px
- Tabellen nach ConsentGate-Referenz (in gepolsterter Card, ohne zweiten Rahmen, Kopf ohne Grauton)
- Pagination aus SentryGate/BlockForge übernommen
- Hinweise ohne linken Farbbalken, dezente Rahmen und Hintergründe
- WordPress-`.notice` im Plugin-Bereich ebenfalls ohne Farbbalken
- Keine Trennlinie unter Card-Sektionen am Footer
- Header-Logo 50×50px im Kit
- Komponente `wt-promo` als ruhiger Tool-Hinweis statt CTA-Banner
- Markenorange `#FE9A5C`
- Sync-Skript mit Platzhaltern und `--check`
