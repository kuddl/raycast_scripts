#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title CP Translate
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🔄
# @raycast.packageName MS Copilot
# @raycast.description Translate text

#!/bin/bash

SELECTED_TEXT="$1"

PROMPT="Übersetze den Text ins Englische oder Deutsche. Benutze den gleichen Ton wie im Original, behalte auch die Struktur des Dokuments. Stelle den Text als Kopierlage zur Verfügung, dass ich mit einem Klick den Text kopieren kann, ohne zusätzliche Informationen: "

open "ms-copilot://chat?window=quickview&q=$PROMPT"
