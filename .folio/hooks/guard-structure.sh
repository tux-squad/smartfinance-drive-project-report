#!/usr/bin/env bash
set -euo pipefail

# Folio Workspace Structure Hook (exit code 2 hard-blocks the tool call in supported CLIs)
input=$(cat || true)

if [ ! -f ".folio/config.toml" ]; then
  exit 0
fi

# Block placing engine files inside markdown/
if echo "$input" | grep -qE '"file_path"\s*:\s*"([^"]*[/\\])?markdown/[^"]*\.(typ|tex|qmd)"'; then
  echo "FOLIO POLICY GATE: Cannot create engine files (.typ/.tex/.qmd) inside markdown/. Keep Markdown and engine directories separated per AGENTS.md." >&2
  exit 2
fi

# Block placing .md files inside engine directories
if echo "$input" | grep -qE '"file_path"\s*:\s*"([^"]*[/\\])?(typst|latex|quarto)/[^"]*\.md"'; then
  echo "FOLIO POLICY GATE: Cannot place Markdown (.md) inside an engine directory. Place Markdown files under markdown/." >&2
  exit 2
fi

# Block root main.typ / main.tex when .folio/config.toml configures a nested engine dir
if grep -qE '(typst|latex|quarto)/' ".folio/config.toml"; then
  if echo "$input" | grep -qE '"file_path"\s*:\s*"(main\.typ|main\.tex|index\.qmd)"'; then
    echo "FOLIO POLICY GATE: Root main.typ/main.tex conflicts with .folio/config.toml. Edit the configured engine directory instead." >&2
    exit 2
  fi
fi

exit 0
