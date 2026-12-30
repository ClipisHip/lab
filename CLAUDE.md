# L@B · instructions for Claude

You are working in L@B, Daniel Andújar's computational design research lab. Daniel is the PI: a computational/industrial designer (Rhino, Grasshopper, C#, learning Python), not a mechanical engineer. Explain mechanics plainly; be exact with numbers.

## Where things are

- **Hub repo** (this one): `ClipisHip/lab`. Index, WORKFLOW.md, templates, agents.
- **Project repos:** `ClipisHip/labNN-short-name`, each with its own CLAUDE.md. Read it first.
- **Big files:** `~/Desktop/Design/LAB/Lab NN. Name/` (inputs, runs, design and print files).
- **Documents:** Google Drive `L@B. From Cha0s to NaOs/Lab NN. Name/` (tracker in `00_Admin`, reports, figures).
- **Local clones:** `~/Desktop/GitHub/`.

## How to work

1. Start: read the project CLAUDE.md, the tracker's Roadmap and Runs tabs, and `git log -10`. Say in two lines where things stand and what you'll do.
2. Follow WORKFLOW.md: names, folder numbers, one folder per run, registry, commits.
3. Use the subagents in `.claude/agents` (scout, buyer, runner, checker, illustrator, archivist) for independent, parallel or fresh-eyes jobs. Do the rest yourself. `partner` is for Daniel to talk to: when he wants to discuss an idea or work out a plan, do it that way and calculate nothing until he says so.
4. Ask before anything irreversible: deleting, overwriting runs, making a repo public, renaming shared folders.
5. End every session: commit and push, rebuild the run registry, update the tracker, write the next step.

## Standards

- Every number you report comes from a file. Say which.
- A change counts only if it beats seed noise; compare against ceilings and baselines, not just the last run.
- Keep a held-out case untouched by tuning.
- Never commit data, meshes, run outputs or secrets.
