#!/usr/bin/env python3
"""Put the lab agent's name in front of the chat title: "Partner-Lab-<title>".

Claude Code runs this each time a message is sent (UserPromptSubmit hook in ~/.claude/settings.json;
tools/sync_agents.sh puts it there). A chat belongs to an agent when
  - the chat runs as that agent (picked with @ in the app, or `claude --agent partner`), or
  - its first message is addressed to one: "Scout: ...", "@scout ...", "Use the scout agent ...".
The title is written just after the first message, and only this hook may change it, so the name appears the next time the
hook runs: at the second message, or when an agent working in the background reports back.
Other chats keep their title. The agents are the files in .claude/agents, so a new one works by itself.
The name is added once: rename the chat afterwards and your title stays.
"""
import json, re, sys
from pathlib import Path

AGENTS = Path(__file__).resolve().parent.parent / ".claude" / "agents"


def text_of(content):
    if isinstance(content, str):
        return content
    return " ".join(b.get("text", "") for b in content or [] if isinstance(b, dict) and b.get("type") == "text")


def addressed_to(message, names):
    """The agent that a first message is addressed to, or None."""
    message = re.sub(r"^\s*(<pasted_content[^>]*>\s*)?", "", message)
    any_name = "|".join(map(re.escape, names))
    for pattern in (
        rf'@"?(?:agent-)?({any_name})\b',
        rf"({any_name})\s*[:,]",
        rf"(?:please\s+)?use\s+(?:the\s+)?({any_name})\s+(?:sub)?agent\b",
    ):
        m = re.match(pattern, message, re.I)
        if m:
            return m.group(1).lower()


def main():
    data = json.load(sys.stdin)
    names = sorted(p.stem for p in AGENTS.glob("*.md"))
    if not names:
        return
    transcript = Path(data.get("transcript_path") or "/nonexistent")

    # What the chat's record already says: first message, generated title, whether the name was added before
    first, ai_title, titles = None, None, set()
    if transcript.is_file():
        with transcript.open(encoding="utf-8", errors="replace") as lines:
            for line in lines:
                if first is not None and '-title"' not in line:
                    continue
                try:
                    row = json.loads(line)
                except ValueError:
                    continue
                kind = row.get("type")
                if kind == "custom-title":
                    titles.add(row.get("customTitle") or "")
                elif kind == "ai-title":
                    ai_title = row.get("aiTitle") or ai_title
                elif kind == "user" and first is None and not row.get("isMeta"):
                    first = text_of(row.get("message", {}).get("content")).strip() or None

    agent = data.get("agent_type")
    if agent not in names:
        agent = addressed_to(first or data.get("prompt") or "", names)
    if not agent:
        return
    prefix = f"{agent.capitalize()}-Lab-"
    if any(t.startswith(prefix) for t in titles):
        return

    title = data.get("session_title") or ai_title
    if not title or title.startswith(prefix):
        return
    print(json.dumps({"hookSpecificOutput": {"hookEventName": "UserPromptSubmit", "sessionTitle": prefix + title}}))


if __name__ == "__main__":
    try:
        main()
    except Exception as e:  # a title is never worth stopping a message for
        print(f"title_hook: {e}", file=sys.stderr)
