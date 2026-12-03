# admin-design

Kanonische Quelle für das Admin-Design der WordPress-Plugins von Wiedenroth Technologies (SentryGate, ConsentGate, BlockForge und weitere).

Jedes Plugin erhält eine eigene Kopie von CSS, JS und PHP-Helfer. Es gibt keine Laufzeit-Abhängigkeit zwischen den Plugins.

## Version

Aktuelle Kit-Version steht in `KIT_VERSION` (derzeit `1.0.0`). Bei sichtbaren Design- oder API-Änderungen die Version erhöhen und `CHANGELOG.md` pflegen.

## Inhalt

| Datei | Zweck |
| --- | --- |
| `src/wt-admin.css` | Stylesheet mit Klassenpräfix `__SLUG__` (Ersatz beim Enqueue) |
| `src/wt-admin.js` | Inbox und Copy-Helfer (`__JS_GLOBAL__`, `__SLUG__`) |
| `src/class-admin-ui.php.tpl` | PHP-Helfer-Vorlage |
| `scripts/sync.sh` | Kopie ins Plugin bzw. Abweichungscheck |
| `CHECKLIST.md` | Design- und Clean-Regeln |

## Platzhalter

| Platzhalter | Bedeutung | Beispiel |
| --- | --- | --- |
| `__SLUG__` | CSS-Präfix (bleibt in CSS/PHP, Ersatz beim Enqueue); Fallback-Slug in JS | `consentgate` |
| `__PHP_CLASS__` | Klassenname des PHP-Helfers | `ConsentGate_Admin_Ui` |
| `__JS_GLOBAL__` | `window`-Objekt für `wp_localize_script` | `consentgateAdminUi` |
| `__TEXT_DOMAIN__` | Text domain (optional, Standard = Slug) | `wiedenroth-technologies-consentgate` |

## Sync

```bash
# Kit in ein Plugin schreiben
./scripts/sync.sh /pfad/zum/plugin <slug> <PhpKlasse> <JsGlobal> [text-domain]

# Abweichungen prüfen (Exit 0 = identisch)
./scripts/sync.sh --check /pfad/zum/plugin <slug> <PhpKlasse> <JsGlobal> [text-domain]
```

Beispiel ConsentGate:

```bash
./scripts/sync.sh ../consentgate consentgate ConsentGate_Admin_Ui consentgateAdminUi wiedenroth-technologies-consentgate
```

Geschrieben werden:

- `assets/css/wt-admin.css`
- `assets/js/wt-admin.js`
- `includes/class-<kleingeschriebene-klasse>.php`

Plugin-eigene Extra-CSS (Abstände, Fach-UI) bleiben außerhalb des Kits. Keine doppelten Logo-Größen und kein Zusatz-Margin zwischen Kit-Sektionen.

## Kernregeln (kurz)

1. Abstände nur über `--wt-space` und Kit-Gaps, kein Extra-Margin in Extra-CSS zwischen Cards.
2. Keine Linie unter Card-Sektionen (kein `hr`, kein Footer-`border-top` unter Cards).
3. Hinweise und WP-`.notice` ohne linken Farbbalken.
4. Eine Tabellenvariante: gepolsterte Card, ConsentGate-Look, Pagination aus dem Kit.
5. Clean: keine Upsell-Popups oder auffälligen Banner; Tool-Hinweise über `wt-promo`.
6. Header-Logo 50×50px nur im Kit.

Details: `CHECKLIST.md`.
