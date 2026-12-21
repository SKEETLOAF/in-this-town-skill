#!/bin/sh
# Refresh the companion skills from their own repositories. Run from anywhere; needs git.
# Each companion is an unchanged copy (minus its evals folder): change it in its own repository, never here.
set -e
here=$(cd "$(dirname "$0")" && pwd); tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
sync() { # repo url, path inside it ("." = all), folder here
  git clone -q --depth 1 "$1" "$tmp/$3"; rev=$(git -C "$tmp/$3" rev-parse HEAD); rm -rf "$tmp/$3/.git" "$tmp/$3/$2/evals"   # test cases, not needed for planning a recap
  [ -f "$tmp/$3/$2/SKILL.md" ] || { echo "no SKILL.md in $1, nothing changed"; exit 1; }
  rm -rf "$here/$3"; cp -R "$tmp/$3/$2" "$here/$3"; echo "$1 $rev" > "$here/$3.source"; echo "$3 $rev"
}
sync https://github.com/laSenu/roblox-in-this-town . roblox-in-this-town
sync https://github.com/SKEETLOAF/ai-video-prompting-kling skills/mastercraft-video-prompts mastercraft-video-prompts
