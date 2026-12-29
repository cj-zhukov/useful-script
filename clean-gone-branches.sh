#!/usr/bin/env bash
set -euo pipefail

# ----------------------------------------
# Usage / Help
# ----------------------------------------
usage() {
    echo "Usage: $(basename "$0") [--delete] [REPO_DIR]"
    echo
    echo "Lists local git branches whose remote branch no longer exists"
    echo "(typically because the pull request was merged or closed)."
    echo
    echo "  --delete   delete the listed branches (default: only list them)"
    echo
    echo "Defaults to: current directory"
}

# ----------------------------------------
# Config
# ----------------------------------------
DELETE=false
REPO_DIR="."

for arg in "$@"; do
    case "$arg" in
        -h|--help) usage; exit 0 ;;
        --delete)  DELETE=true ;;
        -*)        echo "ERROR: Unknown option: $arg" >&2; exit 1 ;;
        *)         REPO_DIR="$arg" ;;
    esac
done

# ----------------------------------------
# Validation
# ----------------------------------------
if ! git -C "$REPO_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "ERROR: Not a git repository: $REPO_DIR" >&2
    exit 1
fi

# ----------------------------------------
# Execution
# ----------------------------------------
echo "Checking branches in:"
echo "  $(git -C "$REPO_DIR" rev-parse --show-toplevel)"
echo

git -C "$REPO_DIR" fetch --prune --quiet --no-recurse-submodules

current="$(git -C "$REPO_DIR" branch --show-current)"
branches=()
while read -r name track; do
    if [ "$track" = "[gone]" ] && [ "$name" != "$current" ]; then
        branches+=("$name")
    fi
done < <(git -C "$REPO_DIR" for-each-ref --format='%(refname:short) %(upstream:track)' refs/heads)

if [ "${#branches[@]}" -eq 0 ]; then
    echo "✅ Nothing to clean up."
    exit 0
fi

for branch in "${branches[@]}"; do
    if [ "$DELETE" = true ]; then
        echo ">> deleting  $branch"
        git -C "$REPO_DIR" branch -D --quiet "$branch"
    else
        echo ".. gone      $branch"
    fi
done

echo
if [ "$DELETE" = true ]; then
    echo "✅ Deleted ${#branches[@]} branch(es)."
else
    echo "${#branches[@]} branch(es) can be deleted. Re-run with --delete to remove them."
fi
