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
- [ ] Keine Flush-Tabellenrahmen, die unten wie eine Linie wirken.

## Hinweise

- [ ] Kit-Notices haben 1px Rahmen und leichten Hintergrund je Typ (info, success, warning, error).
- [ ] Kein `border-left-width: 3px` und kein farbiger Balken links.
- [ ] WordPress-`.notice` im Plugin-Bereich ebenfalls mit 1px Rahmen (Balken überschrieben).

## Tabellen

- [ ] Tabelle liegt in einer gepolsterten Card (Padding 24px seitlich).
- [ ] Zellen-Padding `14px 20px` (insgesamt 44px bis zum Text).
- [ ] Kein zweiter Rahmen um die Tabelle.
- [ ] Kopfzeile ohne grauen Hintergrund.
- [ ] `border-collapse: collapse`, dezente Zeilentrennlinien.
- [ ] Eine Tabellenvariante, keine Flush-Variante.
- [ ] Pagination nutzt die Kit-Klassen (wie SentryGate/BlockForge).

## Clean

- [ ] Keine Popups, Modals oder Upsell-Banner im Admin.
- [ ] Keine Dashboard-Widgets aus dem Kit.
- [ ] Funktionale Bestätigungsdialoge nach Klick sind erlaubt.
- [ ] Tool-Hinweise (z. B. Scanner) nutzen `wt-promo`: klein, grau, einfacher Textlink, ohne Farbbalken und ohne Akzentfarbe.

## Marke und Assets

- [ ] Orange `#FE9A5C` als Secondary.
- [ ] Keine Schrift Kallisto.
- [ ] Header-Logo 50×50px nur im Kit, nicht erneut in Extra-CSS.

## Sync

- [ ] `KIT_VERSION` und Changelog stimmen.
- [ ] `./scripts/sync.sh --check …` ist grün für das Plugin.
- [ ] PHP-Helfer, JS-Global und Slug passen zum Plugin.
