#!/bin/sh
set -eu

init="$(CDPATH='' cd -- "$(dirname -- "$0")/../skills/hack-init/scripts" && pwd)/init.sh"
assets="$(dirname -- "$init")/../assets"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
fail=0

ok() {
  desc=$1
  shift
  if "$@"; then echo "ok    $desc"; else echo "FAIL  $desc"; fail=1; fi
}

snapshot() { (cd "$1" && find . -path ./.git -prune -o -type f -print | sort | xargs cksum); }
count() { grep -cxF -- "$1" "$2" || true; }
has_no() { ! grep -q "$1" "$2"; }

run_twice() {
  (cd "$1" && sh "$init" > "$work/out1")
  snapshot "$1" > "$work/snap1"
  (cd "$1" && sh "$init" > "$work/out2")
  snapshot "$1" > "$work/snap2"
}

second_run_is_noop() {
  cmp -s "$work/snap1" "$work/snap2" && has_no '^created\|^changed' "$work/out2"
}

empty="$work/empty"
mkdir "$empty"
run_twice "$empty"
ok "empty dir: second run is a no-op" second_run_is_noop
ok "empty dir: AGENTS.md is the template" cmp -s "$assets/AGENTS.md" "$empty/AGENTS.md"
ok "empty dir: CLAUDE.md is @AGENTS.md" cmp -s "$assets/CLAUDE.md" "$empty/CLAUDE.md"
ok "empty dir: .gitignore is the template" cmp -s "$assets/gitignore" "$empty/.gitignore"
ok "empty dir: docs/MVP.md is the template" cmp -s "$assets/MVP.md" "$empty/docs/MVP.md"

repo="$work/repo"
mkdir -p "$repo/src"
git -C "$repo" init -q
printf '# My app\n\nUser notes stay.\n' > "$repo/AGENTS.md"
printf 'Use pnpm.' > "$repo/CLAUDE.md"
printf 'node_modules/\n.env' > "$repo/.gitignore"
mkdir "$repo/docs"
printf '# Existing MVP\n' > "$repo/docs/MVP.md"
(cd "$repo/src" && sh "$init" > /dev/null)
ok "repo: run from a subdir writes to the git root" test ! -e "$repo/src/AGENTS.md"
run_twice "$repo"
ok "repo: second run is a no-op" second_run_is_noop
ok "repo: AGENTS.md user content kept" grep -qxF 'User notes stay.' "$repo/AGENTS.md"
ok "repo: AGENTS.md has one rules block" test "$(count '<!-- hackathon:start -->' "$repo/AGENTS.md")" = 1
ok "repo: CLAUDE.md user content kept" grep -qxF 'Use pnpm.' "$repo/CLAUDE.md"
ok "repo: CLAUDE.md has @AGENTS.md once" test "$(count '@AGENTS.md' "$repo/CLAUDE.md")" = 1
ok "repo: .gitignore user content kept" grep -qxF 'node_modules/' "$repo/.gitignore"
ok "repo: .gitignore has .env once" test "$(count '.env' "$repo/.gitignore")" = 1
ok "repo: .gitignore gained .env.local" grep -qxF '.env.local' "$repo/.gitignore"
ok "repo: docs/MVP.md untouched" grep -qxF '# Existing MVP' "$repo/docs/MVP.md"

refresh="$work/refresh"
mkdir "$refresh"
sed 's/^- Read `docs\/MVP.md`.*/- stale rule/' "$assets/AGENTS.md" > "$refresh/AGENTS.md"
printf 'Stack: Next.js\n' >> "$refresh/AGENTS.md"
(cd "$refresh" && sh "$init" --refresh > /dev/null)
ok "refresh: stale rule replaced" has_no 'stale rule' "$refresh/AGENTS.md"
ok "refresh: project section kept" grep -qxF 'Stack: Next.js' "$refresh/AGENTS.md"
ok "refresh: touches only AGENTS.md" test ! -e "$refresh/CLAUDE.md" -a ! -e "$refresh/docs/MVP.md"

broken="$work/broken"
mkdir "$broken"
printf '<!-- hackathon:start -->\nUser text after a lone marker.\n' > "$broken/AGENTS.md"
cp "$broken/AGENTS.md" "$work/broken-before"
ok "broken markers: init.sh fails" sh -c "cd '$broken' && ! sh '$init' >/dev/null 2>&1"
ok "broken markers: AGENTS.md untouched" cmp -s "$work/broken-before" "$broken/AGENTS.md"

exit $fail
