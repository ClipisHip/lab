#!/bin/bash
# Copy the lab's agents into every project repo next to this hub, and into your own Claude folder (~/.claude/agents),
# where every session on this computer finds them. The hub's copy is the original. Also installs the chat title hook.
#   tools/sync_agents.sh
set -e
HUB=$(cd "$(dirname "$0")/.." && pwd)
for P in "$HUB"/../lab[0-9][0-9]-*/; do
  mkdir -p "$P/.claude/agents" && cp "$HUB"/.claude/agents/*.md "$P/.claude/agents/" && echo "$(basename "$P"): $(ls "$P/.claude/agents" | wc -l | tr -d ' ') agents"
done
MINE="$HOME/.claude/agents"
mkdir -p "$MINE" && cp "$HUB"/.claude/agents/*.md "$MINE/" && echo "your Claude folder: $(ls "$MINE" | wc -l | tr -d ' ') agents"

# Chat titles: have Claude Code run tools/title_hook.py on every message ("Partner-Lab-<title>"). Added once; other settings stay.
python3 - "$HUB/tools/title_hook.py" "$HOME/.claude/settings.json" <<'PY'
import json, os, shlex, sys
hook, path = sys.argv[1:]
path = os.path.realpath(path)
settings = json.load(open(path, encoding="utf-8")) if os.path.exists(path) else {}
file = shlex.quote(hook)
command = f"[ ! -f {file} ] || python3 {file}"
groups = settings.setdefault("hooks", {}).setdefault("UserPromptSubmit", [])
if any(h.get("command") == command for g in groups for h in g.get("hooks", [])):
    print("chat titles: hook already installed")
else:
    for g in groups:
        g["hooks"] = [h for h in g.get("hooks", []) if "title_hook.py" not in h.get("command", "")]
    groups[:] = [g for g in groups if g["hooks"]] + [{"hooks": [{"type": "command", "command": command, "timeout": 10}]}]
    with open(path + ".tmp", "w", encoding="utf-8") as f:
        f.write(json.dumps(settings, indent=2, ensure_ascii=False) + "\n")
    os.chmod(path + ".tmp", os.stat(path).st_mode & 0o777 if os.path.exists(path) else 0o600)
    os.replace(path + ".tmp", path)
    print("chat titles: hook installed")
PY
