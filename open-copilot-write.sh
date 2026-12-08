#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title CP Write
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📝
# @raycast.packageName MS Copilot
# @raycast.description Improve selected text with Microsoft Copilot
# @raycast.argument1 { "type": "text", "placeholder": "Text eingeben oder markieren" }

set -euo pipefail

SELECTED_TEXT="$(printf '%s' "${RAYCAST_SELECTED_TEXT:-}" | sed '/^[[:space:]]*$/d')"

if [[ -z "$SELECTED_TEXT" ]]; then
  osascript -e 'display notification "Kein Text ausgewählt." with title "CP Write"'
  exit 1
fi

PROMPT=$(cat <<EOF
Nutze dieselbe Sprache wie der Originaltext.

Verbessere den Text:
- Verwende klare und präzise Sprache.
- Nutze Aufzählungen, wenn sie die Lesbarkeit verbessern.
- Bleibe höflich und professionell.
- Bewahre den ursprünglichen Ton der Nachricht.
- Korrigiere Grammatik, Rechtschreibung und Stil.

WICHTIG:
- Gib ausschließlich den überarbeiteten Text zurück.
- Keine Einleitung.
- Keine Erklärung.
- Kein Markdown-Codeblock.

Text:

$SELECTED_TEXT
EOF
)

ENCODED_PROMPT=$(printf '%s' "$PROMPT" | jq -sRr @uri)

open "ms-copilot://chat?window=quickview&q=$ENCODED_PROMPT"