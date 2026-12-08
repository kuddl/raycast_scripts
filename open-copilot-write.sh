#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title CP Write
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📝
# @raycast.packageName MS Copilot
# @raycast.description Improve writing

#!/bin/bash

SELECTED_TEXT="$1"

PROMPT="Nutze die selbe Sprache, wie der Original Text. Verbessere den Text. Nutze klare Sprache. Nutze Aufzählungen, wenn sinnvoll. Bleibe immer höflich. Versuche den "Ton" der Nachricht zu wahren: --- $SELECTED_TEXT"

# PROMPT="${PROMPT//%0D/ }"
# PROMPT="${PROMPT//%0d/ }"
# PROMPT="${PROMPT//%0A/ }"
# PROMPT="${PROMPT//%0a/ }"
# PROMPT="${PROMPT//$'\r'/ }"
# PROMPT="${PROMPT//$'\n'/ }"
# echo "$PROMPT" | pbcopy

# ENCODED_PROMPT="$(printf '%s' "$PROMPT" | python3 -c 'import sys; from urllib.parse import quote; print(quote(sys.stdin.read(), safe=""))')" || {
#   echo "Could not encode prompt for the Copilot URL." >&2
#   exit 1
# }

open "ms-copilot://chat?window=quickview&q=$PROMPT"
