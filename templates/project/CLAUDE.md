# LAB___NN__ · __TITLE__: instructions for Claude

Read the lab-wide rules first: https://github.com/ClipisHip/lab/blob/main/CLAUDE.md

## This project

- **Question:** <!-- one sentence -->
- **Current best:** <!-- run, number, compared against what -->
- **Held-out case:** <!-- what nothing is tuned on -->
- **Work folder:** `~/Desktop/Design/LAB/Lab __NN__. __SHORT__/03_Runs` (env `LAB__NN___WORK`)
- **Tracker:** Drive `L@B. From Cha0s to NaOs/Lab __NN__. __SHORT__/00_Admin`
- **Agents:** partner (discusses ideas and works out plans, never calculates), scout, buyer, runner, checker, illustrator, archivist, in `.claude/agents`. They load when Claude Code is opened in this folder; on Daniel's Mac every session finds them, from `~/.claude/agents`; name one to use it ("use the checker agent to ..."). They are copies: change them in the hub, then run its `tools/sync_agents.sh`.

## How to run

```bash
pip install -r requirements.txt
```

## Don't

- Commit data, meshes or run outputs.
- Tune on the held-out case.
