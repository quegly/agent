#!/bin/bash
# Builds the ZIP that is uploaded to ChatGPT's plugin directory
# (platform.openai.com/plugins): openai/dist/quegly-chatgpt-<version>.zip
#
# The ZIP's root holds: plugin.json, mcp.json, skills/quegly/SKILL.md and
# assets/icon.png. The two JSON files and the skill text here are ChatGPT's
# own copies: its package takes no API key header and its skill names no
# other assistant, so they differ from the files at the repository root.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
repo="$(dirname "$here")"
version="$(python3 -c "import json,sys; print(json.load(open(sys.argv[1]))['version'])" "$here/plugin.json")"
stage="$(mktemp -d)"
out="$here/dist/quegly-chatgpt-$version.zip"

mkdir -p "$stage/skills/quegly" "$stage/assets" "$here/dist"
cp "$here/plugin.json" "$stage/plugin.json"
cp "$here/mcp.json" "$stage/mcp.json"
cp "$here/SKILL.openai.md" "$stage/skills/quegly/SKILL.md"
cp "$repo/assets/icon.png" "$stage/assets/icon.png"

if [ -f "$out" ]; then mv "$out" "$out.old"; fi
(cd "$stage" && zip -X -q -r "$out" plugin.json mcp.json skills assets)
echo "$out"
unzip -l "$out"
