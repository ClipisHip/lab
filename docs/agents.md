# Agents and subagents

How Claude works in the lab: one **lead agent** that you talk to, and **subagents** it sends off for focused jobs.

## The idea

A lab has a PI (you), a lab manager who keeps everything moving, and specialists. With Claude:

| Role | Who | Does |
| :-- | :-- | :-- |
| **PI** | Daniel | Asks the questions, decides what's next, judges results |
| **Lead agent** | the Claude conversation, with the `lab` skill | Plans, runs the session, talks with you, keeps tracker and repo up to date, sends work to subagents and checks what comes back |
| **Subagents** | fresh Claude workers, started by the lead | One focused job each, in their own clean context; they report back and end |

A subagent starts **cold**: it knows only what the lead tells it. That's its strength (it isn't biased by the conversation, it can work in parallel, it keeps the lead's context clean) and its cost (it re-reads files, takes time and usage). Use subagents when a job is **independent**, **parallel**, or needs **fresh eyes**. Do everything else in the lead conversation.

## The seven agents

Defined in [`../.claude/agents`](../.claude/agents) and copied into every project repo, because Claude Code only finds the agents of the folder it is opened in. `tools/new_project.sh` makes the copy. After changing an agent here, run `tools/sync_agents.sh`: it renews the copies in the projects and in your own Claude folder, where every session on this computer finds them. The `lab` skill describes the same roles for the Claude app.

| Agent | Job | Typical request |
| :-- | :-- | :-- |
| **scout** | Literature and data: finds sources, checks citations, notes licences | "Find measured hip forces during stumbling and their directions" |
| **buyer** | Parts, materials and budget: turns a plan into a bill of materials with CAD prices and shop links; never buys anything | "Make the BOM for step 1 of the leaf" |
| **runner** | Sets up, runs and logs simulations; never changes the method silently | "Run the final settings at 1.0 mm on the left femur, seeds 1 and 2" |
| **checker** | Independent review: recomputes numbers, compares with ceilings and noise, hunts for mistakes | "Check the held-out claim against the run folders" |
| **illustrator** | Figures and diagrams from real data, consistent style | "Draw the loads diagram from loads_activities.json" |
| **partner** | Discusses ideas and works out plans with you before anything is calculated; can read and search, cannot run or change anything | "Could the density stand for something other than plastic?" |
| **archivist** | Git commits, run registry, tracker, file map, folder hygiene | "Close the session: commit, push, update the tracker" |

## How a session uses them

```
You: "lab 04: does 1.0 mm fix the thick struts?"
 Lead  ── reads CLAUDE.md, tracker, last commits; proposes the plan
 Lead  ── runner: two 1.0 mm runs (seeds 1, 2)        ┐ in parallel
 Lead  ── scout: what strut sizes do CT studies report? ┘
 Lead  ── checker: scores vs ceilings and seed noise (fresh eyes)
 Lead  ── illustrator: before/after figure
 Lead  ── archivist: registry, tracker, commit, push
You get: the answer, the figure, what changed, the next step.
```

## How to ask for it

- **Claude app:** start with *lab* ("lab 04: …"). For parallel work say "use subagents for …"; for a check say "have a fresh agent verify …".
- **Claude Code on the laptop:** open the project folder (`~/Desktop/GitHub/lab04-femur-scaffold`) and run `claude`. It reads `CLAUDE.md`; ask "use the runner agent to …", or let Claude pick an agent from its description.

## Discussing without calculating

The **partner** is different from the others: you talk to it yourself, in a conversation of its own, and it stops at an *idea card* or an agreed *plan*. It has no tools to run or write anything, so a discussion can't turn into a night of calculations. To carry out a plan, paste it into another session. It also suggests which of the other agents would help next, with a request ready to paste.

- **Terminal:** in a lab folder, `claude --agent partner`.
- **Claude desktop app, Code tab:** start a new local session, type `@` before the first message and pick *partner*. The app only offers agents that are in your own folder `~/.claude/agents`; `tools/sync_agents.sh` copies all seven there.

## Chat titles

A chat that belongs to an agent gets its name in front: `Partner-Lab-Website template ideas`. It counts when you pick the agent with `@` (or `claude --agent partner`), or when the first message is addressed to one: "Scout: …", "Use the archivist agent …". The name appears at your second message, or when an agent working in the background reports back. Rename a chat after that and your title stays.

[`../tools/title_hook.py`](../tools/title_hook.py) does this; `tools/sync_agents.sh` installs it in `~/.claude/settings.json`. To stop it, delete the `UserPromptSubmit` entry there and the last block of `sync_agents.sh`.

## Ground rules for every agent

1. Plain files and git are the shared memory: the tracker, the run registry and the repo. Not the chat.
2. A number in a report must come from a file someone can open.
3. Ask before anything that can't be undone: deleting, overwriting runs, making a repo public, spending money.
4. Report what was done, what was found, and what is still unsure.
