# admin-design

Kanonische Quelle für das Admin-Design der WordPress-Plugins von Wiedenroth Technologies (SentryGate, ConsentGate, BlockForge und weitere).

Jedes Plugin erhält eine eigene Kopie von CSS, JS und PHP-Helfer. Es gibt keine Laufzeit-Abhängigkeit zwischen den Plugins.

## Version

Aktuelle Kit-Version steht in `KIT_VERSION` (derzeit `1.3.1`). Bei sichtbaren Design- oder API-Änderungen die Version erhöhen und `CHANGELOG.md` pflegen.

## Inhalt

| Datei | Zweck |
| --- | --- |
| `src/wt-admin.css` | Stylesheet mit Klassenpräfix `__SLUG__` (Ersatz beim Enqueue) |
| `src/wt-admin.js` | Inbox, Copy-Helfer und Speichern-Leiste (`__JS_GLOBAL__`, `__SLUG__`) |
| `src/class-admin-ui.php.tpl` | PHP-Helfer-Vorlage |
| `scripts/sync.sh` | Kopie ins Plugin bzw. Abweichungscheck |
| `CHECKLIST.md` | Design- und Clean-Regeln |
| `docs/demo.html` | Visuelle Demo (Toolbar/Suche, Tabelle, Notice, Promo, Savebar) |
| `docs/demo-wt-admin.css` | Gerenderte Demo-CSS (`__SLUG__` = `demo`) |

## Platzhalter und Prefix

Jedes Plugin liefert beim Sync einen eigenen **Prefix** (mindestens 4 Zeichen, z. B. `BlockForge`). Daraus entstehen Klassen-, Global- und Dateinamen:

| Eingabe / Platzhalter | Bedeutung | Beispiel (BlockForge) |
| --- | --- | --- |
| `<slug>` / `__SLUG__` | CSS-Präfix, Handles, Storage-Keys | `blockforge` |
| `<Prefix>` / `__PREFIX__` | Produkt-Prefix (Konstante `PREFIX`) | `BlockForge` |
| `__PHP_CLASS__` | abgeleitet: `{Prefix}_Admin_Ui` | `BlockForge_Admin_Ui` |
| `__JS_GLOBAL__` | abgeleitet: `{Prefix}AdminUi` | `BlockForgeAdminUi` |
| `__TEXT_DOMAIN__` | Text domain (optional, Standard = Slug) | `wiedenroth-technologies-blockforge` |

Weitere abgeleitete Identifier:

- Script-/Style-Handle: `{slug}-wt-admin`
- Optionen/Transients: `{slug}_wt_{suffix}` (Legacy-Keys `wt_admin_*` / `wt_*` werden gelesen und migriert)
- Menü-Separator: `separator-wiedenroth` (erkennt noch Legacy `separator-wt`)

## Sync

```bash
# Kit in ein Plugin schreiben
./scripts/sync.sh <plugin-pfad> <slug> <Prefix> [text-domain]

# Abweichungen prüfen (Exit 0 = identisch)
./scripts/sync.sh --check <plugin-pfad> <slug> <Prefix> [text-domain]
```

Beispiele:

```bash
./scripts/sync.sh ../blockforge blockforge BlockForge wiedenroth-technologies-blockforge
./scripts/sync.sh ../sentrygate sentrygate SentryGate wiedenroth-technologies-sentrygate
./scripts/sync.sh ../consentgate consentgate ConsentGate wiedenroth-technologies-consentgate
```

Geschrieben werden:

- `assets/css/wt-admin.css`
- `assets/js/wt-admin.js`
- `includes/class-<prefix>-admin-ui.php` (z. B. `class-blockforge-admin-ui.php`)

Legacy `includes/class-wt-admin-ui.php` (`Wt_Admin_Ui`) wird beim Sync entfernt.

### Was Plugins nach dem Sync anpassen müssen

1. `require`/`include` auf den neuen Dateinamen umstellen.
2. Alle Referenzen `Wt_Admin_Ui` → `{Prefix}_Admin_Ui` (z. B. `BlockForge_Admin_Ui`).
3. Sync-Aufrufe auf die neue Signatur `<slug> <Prefix> [text-domain]` umstellen (nicht mehr Klasse/JS-Global einzeln übergeben).
4. JS liest automatisch `window.{Prefix}AdminUi` (via `wp_localize_script`); kein manueller Global-Name nötig.

## WP.org / Admin-Verhalten

- Assets und Notice-Inbox nur auf registrierten Plugin-Screens (`register_page_hook` + `is_own_screen`).
- Kein PHP-`ob_start` für Notices; Inbox sammelt Drittanbieter-Hinweise per JS.
- Core-Update-Nags und Error-Notices werden weder versteckt noch in die Inbox verschoben.
- CSS ist unter `{slug}-wt-*` bzw. `body.{slug}-wt-screen` gescoped.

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

Neutrale Karte (`var(--wt-surface)`, 1px Border): Orange nur in Icon-Kachel und Secondary-Button (36px). Mobil: Icon | Text, Button darunter an der Textkante.

### Toolbar und Suche (`wt-toolbar` / `wt-search`)

Filterzeile direkt unter dem Card-Kopf (Flush: Insets 16px wie Tabelle). Ein Feldformat für Text, Select und Number/Date: Höhe 36px, Radius `--wt-btn-radius` (8px), 1px Rand, Fokus `--wt-focus`.

```php
<div class="<?php echo esc_attr( $ui->cls( 'toolbar' ) ); ?>">
	<div class="<?php echo esc_attr( $ui->cls( 'toolbar__fields' ) ); ?>">
		<?php $ui->search_field( 's', $search, __( 'Suchen…', '…' ), __( 'Suche', '…' ) ); ?>
		<select class="<?php echo esc_attr( $ui->cls( 'select' ) ); ?>" name="category">…</select>
	</div>
	<div class="<?php echo esc_attr( $ui->cls( 'toolbar__actions' ) ); ?>">
		<?php $ui->button( __( 'Filtern', '…' ), 'primary', 'submit' ); ?>
		<?php $ui->button( __( 'CSV exportieren', '…' ), 'secondary', 'submit' ); ?>
	</div>
</div>
```

Keine HR zwischen Toolbar und Tabelle; nur die normale Tabellen-Kopflinie.

### Tabelle (`wt-table`)

Referenz: SentryGate „Sicherheitsstatus“. Flush in `card--flush`, kompakt.

```html
<div class="{slug}-wt-card {slug}-wt-card--flush">
  <div class="{slug}-wt-card__head">…</div>
  <div class="{slug}-wt-table-wrap">
    <table class="{slug}-wt-table">
      <thead><tr><th scope="col">Prüfung</th><th scope="col">Status</th></tr></thead>
      <tbody>
        <tr>
          <th scope="row">
            <span class="{slug}-wt-table__primary">Login-Schutz</span>
            <span class="{slug}-wt-table__desc">Brute-Force aktiv</span>
          </th>
          <td><?php $ui->badge( 'ok', 'Aktiv' ); ?></td>
        </tr>
      </tbody>
    </table>
  </div>
</div>
```

Werte: Zellen-Padding `12px 16px`, Kopf gleiche Padding-Werte, `vertical-align: middle`, Zeilentrennlinien 1px, letzte Zeile ohne Linie. Demo: `docs/demo.html`.

### Kennzahlen (`wt-stats`)

Einzelne weiße Kacheln (kein gemeinsamer Rahmen, keine Trennlinien): Symbol links (42×42px), Beschriftung über der Zahl. Spaltenzahl setzt das Plugin; Kit-Default ist 3. Ergebnis-Kacheln bleiben weiß (`var(--wt-surface)`), ohne farbige Flächen.

## Kernregeln (kurz)

1. Abstände nur über `--wt-space` und Kit-Gaps; in Cards keine Trennlinien, nur Abstand.
2. Eine Speichern-Leiste mittig unten, fixiert.
3. Notices neutral; Scanner-Promo ist neutrale Karte, nur Icon und Button orange.
4. Eine Tabellenvariante mit Pills und gleicher Innenabstand.
5. Suchfelder und Filterzeilen immer `wt-toolbar`/`wt-search`, ein Feldformat (36px, 8px Radius).
6. Kennzahlen als einzelne weiße Kacheln; Spaltenzahl plugin-eigen; keine farbigen Ergebnisflächen.
7. Clean: keine Upsell-Popups; funktionale Bestätigungen nach Klick erlaubt.
8. Header-Logo 50×50px nur im Kit.
9. Prefix pro Plugin; Assets und Notice-Inbox nur auf eigenen Screens.

Details: `CHECKLIST.md`.
