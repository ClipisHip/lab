#!/bin/bash
# Copy the lab's agents into every project repo next to this hub, and into your own Claude folder (~/.claude/agents),
# where every session on this computer finds them. The hub's copy is the original.
#   tools/sync_agents.sh
set -e
HUB=$(cd "$(dirname "$0")/.." && pwd)
for P in "$HUB"/../lab[0-9][0-9]-*/; do
  mkdir -p "$P/.claude/agents" && cp "$HUB"/.claude/agents/*.md "$P/.claude/agents/" && echo "$(basename "$P"): $(ls "$P/.claude/agents" | wc -l | tr -d ' ') agents"
done
MINE="$HOME/.claude/agents"
mkdir -p "$MINE" && cp "$HUB"/.claude/agents/*.md "$MINE/" && echo "your Claude folder: $(ls "$MINE" | wc -l | tr -d ' ') agents"
