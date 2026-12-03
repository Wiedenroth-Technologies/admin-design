#!/usr/bin/env bash
# Synchronisiert das kanonische Admin-Kit in ein Plugin-Verzeichnis.
# Nutzung:
#   ./scripts/sync.sh <plugin-pfad> <slug> <php-klasse> <js-global> [text-domain]
#   ./scripts/sync.sh --check <plugin-pfad> <slug> <php-klasse> <js-global> [text-domain]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/src"
VERSION_FILE="$ROOT/KIT_VERSION"

CHECK=0
if [[ "${1:-}" == "--check" ]]; then
	CHECK=1
	shift
fi

usage() {
	cat <<'EOF'
Nutzung:
  scripts/sync.sh <plugin-pfad> <slug> <php-klasse> <js-global> [text-domain]
  scripts/sync.sh --check <plugin-pfad> <slug> <php-klasse> <js-global> [text-domain]

Schreibt:
  <plugin>/assets/css/wt-admin.css
  <plugin>/assets/js/wt-admin.js
  <plugin>/includes/class-<klasse>.php

Platzhalter:
  __SLUG__        CSS und PHP-Enqueue (bleibt in CSS/PHP), Fallback in JS
  __PHP_CLASS__   PHP-Klassenname
  __JS_GLOBAL__   window-Objekt in JS und wp_localize_script
  __TEXT_DOMAIN__ Gettext-Domain (optional, Standard = Slug)

Ohne text-domain wird der Slug verwendet.
EOF
}

if [[ $# -lt 4 ]]; then
	usage >&2
	exit 2
fi

if [[ ! -d "$1" ]]; then
	echo "Fehler: Plugin-Pfad existiert nicht: $1" >&2
	exit 1
fi
PLUGIN_PATH="$(cd "$1" && pwd)"
SLUG="$2"
PHP_CLASS="$3"
JS_GLOBAL="$4"
TEXT_DOMAIN="${5:-$SLUG}"

for f in wt-admin.css wt-admin.js class-admin-ui.php.tpl; do
	if [[ ! -f "$SRC/$f" ]]; then
		echo "Fehler: $SRC/$f fehlt." >&2
		exit 1
	fi
done

# Dateiname aus Klassenname: SentryGate_Admin_Ui -> class-sentrygate-admin-ui.php
PHP_BASENAME="$(printf '%s' "$PHP_CLASS" | tr '[:upper:]' '[:lower:]' | tr '_' '-')"
PHP_REL="includes/class-${PHP_BASENAME}.php"
CSS_REL="assets/css/wt-admin.css"
JS_REL="assets/js/wt-admin.js"

# Ersetzung über Python (sicher bei Sonderzeichen in Platzhalterwerten).
# CSS: __SLUG__ bleibt (Enqueue).
# JS: __JS_GLOBAL__, __SLUG__ (Fallback-Slug).
# PHP: __PHP_CLASS__, __JS_GLOBAL__, __TEXT_DOMAIN__; __SLUG__ bleibt für str_replace am CSS.
render_file() {
	local infile="$1"
	local mode="$2" # js|php
	SLUG="$SLUG" PHP_CLASS="$PHP_CLASS" JS_GLOBAL="$JS_GLOBAL" TEXT_DOMAIN="$TEXT_DOMAIN" MODE="$mode" \
	python3 - "$infile" <<'PY'
import os, sys
text = open(sys.argv[1], encoding="utf-8").read()
mode = os.environ["MODE"]
if mode == "js":
    repl = {
        "__JS_GLOBAL__": os.environ["JS_GLOBAL"],
        "__SLUG__": os.environ["SLUG"],
    }
else:
    repl = {
        "__PHP_CLASS__": os.environ["PHP_CLASS"],
        "__JS_GLOBAL__": os.environ["JS_GLOBAL"],
        "__TEXT_DOMAIN__": os.environ["TEXT_DOMAIN"],
    }
for key, val in repl.items():
    text = text.replace(key, val)
sys.stdout.write(text)
PY
}

render_js() {
	render_file "$SRC/wt-admin.js" js
}

render_php() {
	render_file "$SRC/class-admin-ui.php.tpl" php
}

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

mkdir -p "$tmpdir/assets/css" "$tmpdir/assets/js" "$tmpdir/includes"
# CSS: __SLUG__ unverändert (Enqueue ersetzt).
cp "$SRC/wt-admin.css" "$tmpdir/$CSS_REL"
render_js > "$tmpdir/$JS_REL"
render_php > "$tmpdir/$PHP_REL"

diff_one() {
	local rel="$1"
	local expected="$tmpdir/$rel"
	local actual="$PLUGIN_PATH/$rel"
	if [[ ! -f "$actual" ]]; then
		echo "FEHLT: $rel"
		return 1
	fi
	if ! diff -u "$expected" "$actual"; then
		echo "ABWEICHUNG: $rel"
		return 1
	fi
	echo "OK: $rel"
	return 0
}

VERSION="$(tr -d '[:space:]' < "$VERSION_FILE" 2>/dev/null || echo '?')"

if [[ "$CHECK" -eq 1 ]]; then
	status=0
	diff_one "$CSS_REL" || status=1
	diff_one "$JS_REL" || status=1
	diff_one "$PHP_REL" || status=1
	if [[ "$status" -eq 0 ]]; then
		echo "Check bestanden (Kit ${VERSION})."
	else
		echo "Check fehlgeschlagen: Plugin-Kopie weicht vom Kit ab." >&2
	fi
	exit "$status"
fi

mkdir -p "$PLUGIN_PATH/assets/css" "$PLUGIN_PATH/assets/js" "$PLUGIN_PATH/includes"
cp "$tmpdir/$CSS_REL" "$PLUGIN_PATH/$CSS_REL"
cp "$tmpdir/$JS_REL" "$PLUGIN_PATH/$JS_REL"
cp "$tmpdir/$PHP_REL" "$PLUGIN_PATH/$PHP_REL"

echo "Kit ${VERSION} nach ${PLUGIN_PATH} geschrieben:"
echo "  ${CSS_REL}"
echo "  ${JS_REL}"
echo "  ${PHP_REL}"
echo "  slug=${SLUG} class=${PHP_CLASS} js=${JS_GLOBAL} domain=${TEXT_DOMAIN}"
