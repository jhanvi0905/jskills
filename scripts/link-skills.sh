#!/usr/bin/env bash
# Symlink each skill in skills/ into ~/.claude/skills and ~/.cursor/skills.
#
#   scripts/link-skills.sh              dry run: print what would change
#   scripts/link-skills.sh --apply      make the links
#   scripts/link-skills.sh --uninstall  dry run of removing this repo's links
#   scripts/link-skills.sh --uninstall --apply
#
# Never replaces or deletes anything it did not make. A real folder, or a
# link that points somewhere else, is reported as a conflict and left alone.
set -euo pipefail

apply=0
uninstall=0
for arg in "$@"; do
  case "$arg" in
    --apply) apply=1 ;;
    --uninstall) uninstall=1 ;;
    -h|--help) sed -n '2,10p' "$0"; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

repo="$(cd "$(dirname "$0")/.." && pwd -P)"
src="$repo/skills"
targets=("$HOME/.claude/skills" "$HOME/.cursor/skills")
conflicts=0

run() {
  if [ "$apply" = 1 ]; then "$@"; fi
}

if [ "$apply" = 1 ]; then mode="apply"; else mode="dry run"; fi
echo "jskills: $src ($mode)"

for target in "${targets[@]}"; do
  echo
  echo "$target"
  if [ "$uninstall" = 1 ]; then
    [ -d "$target" ] || { echo "  missing, nothing to remove"; continue; }
    for dest in "$target"/*; do
      [ -L "$dest" ] || continue
      case "$(readlink "$dest")" in
        "$src"/*) echo "  remove  $(basename "$dest")"; run rm "$dest" ;;
      esac
    done
    continue
  fi

  if [ ! -d "$target" ]; then
    echo "  create  $target"
    run mkdir -p "$target"
  fi
  for skill in "$src"/*/; do
    skill="${skill%/}"
    name="$(basename "$skill")"
    [ -f "$skill/SKILL.md" ] || continue
    dest="$target/$name"
    if [ -L "$dest" ]; then
      if [ "$(readlink "$dest")" = "$skill" ]; then
        echo "  ok      $name"
      else
        echo "  CONFLICT $name: link to $(readlink "$dest"), left alone"
        conflicts=$((conflicts + 1))
      fi
    elif [ -e "$dest" ]; then
      echo "  CONFLICT $name: real folder or file, left alone"
      conflicts=$((conflicts + 1))
    else
      echo "  link    $name"
      run ln -s "$skill" "$dest"
    fi
  done
done

echo
if [ "$conflicts" -gt 0 ]; then
  echo "$conflicts conflict(s). Rename or move them by hand, then run again."
  exit 1
fi
[ "$apply" = 1 ] || echo "Nothing changed. Add --apply to do it."
