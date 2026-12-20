#!/usr/bin/env bash
# Run OpenCode sandboxed, one identity per context (work = Copilot, personal = hobby vendor).
set -u
WORK_ROOT="$HOME/w/work"
HOME_ROOT="$HOME/w/personal"

dir=$(realpath -- "$PWD") || exit 1

case "$dir/" in
  "$WORK_ROOT/"*) ctx=work ;;
  "$HOME_ROOT/"*) ctx=personal ;;
  *) echo "opencode: $dir is under neither $WORK_ROOT nor $HOME_ROOT" >&2; exit 1 ;;
esac

mkdir -p "$HOME/.local/share/opencode-$ctx" "$HOME/.local/state/opencode-$ctx"
printf '\e]2;opencode [%s]\a' "$ctx"
exec nono run --profile "opencode-$ctx" --allow-cwd -- opencode --standalone "$@"
