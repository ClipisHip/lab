#!/bin/bash
# Start a new L@B project from the template.
#   tools/new_project.sh 05 short-name "Readable Title"
# Creates ../labNN-short-name next to this hub, with git initialised on main.
set -e
NN=$1; SHORT=$2; TITLE=$3
if [ -z "$NN" ] || [ -z "$SHORT" ] || [ -z "$TITLE" ]; then
  echo 'usage: tools/new_project.sh NN short-name "Readable Title"'; exit 1
fi
HUB=$(cd "$(dirname "$0")/.." && pwd)
DEST="$HUB/../lab${NN}-${SHORT}"
[ -e "$DEST" ] && { echo "$DEST already exists"; exit 1; }
cp -R "$HUB/templates/project" "$DEST"
mkdir -p "$DEST/.claude/agents" && cp "$HUB"/.claude/agents/*.md "$DEST/.claude/agents/"      # Claude Code only finds agents in the folder it is opened in
cd "$DEST"
for f in $(grep -rl "__NN__\|__TITLE__\|__SHORT__" .); do
  sed -i.bak -e "s/__NN__/${NN}/g" -e "s/__TITLE__/${TITLE}/g" -e "s/__SHORT__/${SHORT}/g" "$f" && rm "$f.bak"
done
git init -q -b main
git add -A && git commit -q -m "Start LAB_${NN}: ${TITLE}"
echo "Created $DEST"
echo "Next: create a PRIVATE repo ClipisHip/lab${NN}-${SHORT} on GitHub, then:"
echo "  git -C \"$DEST\" remote add origin https://github.com/ClipisHip/lab${NN}-${SHORT}.git"
echo "  git -C \"$DEST\" push -u origin main"
echo "and add the repo to the Claude GitHub app, the hub README, Drive and the Desktop (WORKFLOW.md)."
