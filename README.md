# admin-design

Kanonische Quelle für das Admin-Design der WordPress-Plugins von Wiedenroth Technologies (SentryGate, ConsentGate, BlockForge und weitere).

Jedes Plugin erhält eine eigene Kopie von CSS, JS und PHP-Helfer. Es gibt keine Laufzeit-Abhängigkeit zwischen den Plugins.

## Version

Aktuelle Kit-Version steht in `KIT_VERSION` (derzeit `1.1.0`). Bei sichtbaren Design- oder API-Änderungen die Version erhöhen und `CHANGELOG.md` pflegen.

## Inhalt

| Datei | Zweck |
| --- | --- |
| `src/wt-admin.css` | Stylesheet mit Klassenpräfix `__SLUG__` (Ersatz beim Enqueue) |
| `src/wt-admin.js` | Inbox, Copy-Helfer und Speichern-Leiste (`__JS_GLOBAL__`, `__SLUG__`) |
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

## Markup-Verträge

### Speichern-Leiste

Entscheidung: Eine Leiste speichert alle `form[data-wt-save]` im App-Root nacheinander (DOM-Reihenfolge). So bleibt genau ein Button pro Tab.

```php
<form method="post" action="<?php echo esc_url( $action ); ?>" <?php $ui->mark_save_form( 'mein-formular' ); ?>>
	<?php // Felder … ?>
</form>
<?php $ui->render_save_bar( 'mein-formular', __( 'Speichern', 'text-domain' ) ); ?>
```

Optional `mark_save_form( 'id', true )` setzt `data-wt-reload-on-save="1"` (gezielt neu laden, z. B. Modul-Schalter).

AJAX: `fetch` mit FormData, folgt Redirects von `admin-post.php`/`options.php`, prüft Fehlernotizen, lädt die Seite nicht neu. Ohne JS oder bei hartem Fehler: normaler Submit.

### Notice (neutral)

```php
$ui->notice(
	'info',
	__( 'Die wöchentliche Prüfung hat eine Änderung gefunden.', '…' ),
	'',
	array(
		array( 'label' => __( 'Verwerfen', '…' ), 'attrs' => array( 'data-action' => 'dismiss' ) ),
	)
);
```

Nur `error` ist dezent rötlich. Aktionen sitzen rechts als kleine Buttons.

### Promo (Scanner-CTA, getrennt von Notice)

```php
$ui->promo(
	__( 'Externe Seite auf Tracker und Skripte prüfen.', '…' ),
	'https://wiedenroth.tech/…',
	__( 'Seite prüfen', '…' ),
	array(),
	__( 'Scanner', '…' )
);
```

Kompakte Zeile (ca. 56 bis 64px) mit Icon, leichter Orange-Akzentfläche und Button rechts. Kein Farbbalken, kein Warngelb.

### Tabelle

In gepolsterter Card: Kopf klein/grau ohne Hintergrund, Hauptzelle mit `table__primary`, Beschreibung mit `table__desc`, Status über `badge`.

## Kernregeln (kurz)

1. Abstände nur über `--wt-space` und Kit-Gaps; in Cards keine Trennlinien, nur Abstand.
2. Eine Speichern-Leiste mittig unten, fixiert.
3. Notices neutral; Promo als eigene kompakte CTA.
4. Eine Tabellenvariante mit Pills und gleicher Innenabstand.
5. Clean: keine Upsell-Popups; funktionale Bestätigungen nach Klick erlaubt.
6. Header-Logo 50×50px nur im Kit.

Details: `CHECKLIST.md`.
