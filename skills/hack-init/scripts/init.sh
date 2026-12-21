#!/bin/sh
set -eu

refresh=false
case "${1:-}" in
  "") ;;
  --refresh) refresh=true ;;
  *) echo "usage: init.sh [--refresh]" >&2; exit 2 ;;
esac

assets=$(CDPATH='' cd -- "$(dirname -- "$0")/../assets" && pwd)
root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
cd "$root"

start='<!-- hackathon:start -->'
end='<!-- hackathon:end -->'
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

say() { printf '%-8s %s\n' "$1" "$2"; }

ends_without_newline() { [ -s "$1" ] && [ -n "$(tail -c 1 "$1")" ]; }

append_line() {
  if ends_without_newline "$1"; then echo >> "$1"; fi
  printf '%s\n' "$2" >> "$1"
}

write_if_changed() {
  if cmp -s "$1" "$2"; then
    say skipped "$1"
  else
    cat "$2" > "$1"
    say changed "$1"
  fi
}

line_of() { grep -nxF -- "$1" "$2" | cut -d: -f1; }

sync_rules() {
  if [ ! -e AGENTS.md ]; then
    cp "$assets/AGENTS.md" AGENTS.md
    say created AGENTS.md
    return
  fi
  awk -v s="$start" -v e="$end" '$0 == s { p = 1 } p { print } $0 == e { p = 0 }' \
    "$assets/AGENTS.md" > "$tmp/block"
  starts=$(grep -cxF -- "$start" AGENTS.md || true)
  ends=$(grep -cxF -- "$end" AGENTS.md || true)
  if [ "$starts" = 0 ] && [ "$ends" = 0 ]; then
    { cat "$tmp/block"; echo; cat AGENTS.md; } > "$tmp/agents"
  elif [ "$starts" = 1 ] && [ "$ends" = 1 ] && [ "$(line_of "$start" AGENTS.md)" -lt "$(line_of "$end" AGENTS.md)" ]; then
    awk -v s="$start" -v e="$end" -v block="$tmp/block" '
      $0 == s { while ((getline line < block) > 0) print line; skip = 1; next }
      $0 == e { skip = 0; next }
      !skip { print }
    ' AGENTS.md > "$tmp/agents"
  else
    echo "init.sh: AGENTS.md has missing, duplicate or out-of-order hackathon markers. Fix them by hand and re-run." >&2
    exit 1
  fi
  write_if_changed AGENTS.md "$tmp/agents"
}

sync_claude() {
  if [ ! -e CLAUDE.md ]; then
    cp "$assets/CLAUDE.md" CLAUDE.md
    say created CLAUDE.md
  elif grep -qxF '@AGENTS.md' CLAUDE.md; then
    say skipped CLAUDE.md
  else
    append_line CLAUDE.md '@AGENTS.md'
    say changed CLAUDE.md
  fi
}

sync_gitignore() {
  if [ ! -e .gitignore ]; then
    cp "$assets/gitignore" .gitignore
    say created .gitignore
    return
  fi
  added=false
  while IFS= read -r line; do
    case $line in ''|'#'*) continue ;; esac
    if ! grep -qxF -- "$line" .gitignore; then
      append_line .gitignore "$line"
      added=true
    fi
  done < "$assets/gitignore"
  if $added; then say changed .gitignore; else say skipped .gitignore; fi
}

sync_mvp() {
  if [ -e docs/MVP.md ]; then
    say skipped docs/MVP.md
  else
    mkdir -p docs
    cp "$assets/MVP.md" docs/MVP.md
    say created docs/MVP.md
  fi
}

echo "hack-init in $root"
sync_rules
if ! $refresh; then
  sync_claude
  sync_gitignore
  sync_mvp
fi
