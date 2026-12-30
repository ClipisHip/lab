# L@B · From Cha0s to NaOs

The research lab behind [andujar.design](https://andujar.design): computational design projects where geometry, mechanics and nature meet, taken from question to code to physical part.

This repo is the hub: the index of projects, how the lab works, and the templates and agents every project starts from. Each project has its own repository.

## Projects

| Code | Project | Started | Status | Code |
| :-- | :-- | :-- | :-- | :-- |
| LAB_01 | **Push-to-Grip Mechanism**: a push-driven clamp for a mop head. 16 mm of push closes 30 mm of jaw travel through a helical cam, a pinion, two racks and a ratchet | Sep 2026 | In progress | [grasshopper-toolkit · gear-generator](https://github.com/ClipisHip/grasshopper-toolkit/tree/main/01-geometry/gear-generator) |
| LAB_02 | **Screws, Nuts & Springs**: paste-in components for screws, clearance and tapped holes, captive nuts and compression springs with their load limits | Sep 2026 | Published | [grasshopper-toolkit · screws-nuts-springs](https://github.com/ClipisHip/grasshopper-toolkit/tree/main/01-geometry/screws-nuts-springs) |
| LAB_03 | **Quad Mesh from Curve Chains**: a quads-only mesh from a network of edge curves | Mar 2026 | Published | [grasshopper-toolkit · retopology](https://github.com/ClipisHip/grasshopper-toolkit/blob/main/01-geometry/retopology/MeshFromChains.cs) |
| LAB_04 | **Bone-inspired femur scaffold**: a bone-remodelling simulation of the upper femur, validated against real CT, for 3D-printed scaffolds | Dec 2026 | In progress | `lab04-femur-scaffold` (private until its first write-up) |
| LAB_05 | **Load-Driven Design**: from a shape, its loads, its supports and a manufacturing process to a printable structure whose struts follow the forces | Dec 2026 | In progress | `lab05-load-driven-design` (private until its first write-up) |

## How the lab works

- **Three places, one numbering.** Code on GitHub, big files on the Desktop (`Design/LAB`), documents on Google Drive (`L@B. From Cha0s to NaOs`). Every project uses the same folder numbers in all three. [WORKFLOW.md](WORKFLOW.md)
- **Every project is a repo.** Private while in progress, public when its first write-up is done.
- **Every run is logged.** Its own folder, a line in the run registry, a note saying what it tested.
- **Every session ends saved.** Commit and push, update the tracker, write the next step.
- **Agents help, the PI decides.** One lead agent plans and talks; subagents do focused jobs and report back. [docs/agents.md](docs/agents.md)

The full guide, with diagrams: [docs/LAB_Workflow_Guide.pdf](docs/LAB_Workflow_Guide.pdf).

## Start a new project

```bash
tools/new_project.sh 05 "short-name" "Readable Title"
```

This copies [templates/project](templates/project) into a new folder `lab05-short-name`, ready to push to a new private repo. The checklist is in [WORKFLOW.md](WORKFLOW.md#starting-a-project).

## Contents

| Path | What |
| :-- | :-- |
| [WORKFLOW.md](WORKFLOW.md) | Conventions: names, folders, git, runs, sessions, releases |
| [CLAUDE.md](CLAUDE.md) | What Claude reads first in any lab session |
| [.claude/agents](.claude/agents) | The agents: partner (discusses and plans, never calculates), scout, buyer, runner, checker, illustrator, archivist |
| [templates](templates) | Project skeleton and experiment note |
| [.github](.github) | Issue and pull-request templates |
| [docs](docs) | Agent workflow, the PDF guide |
| [tools](tools) | `new_project.sh` |

---

Daniel Andújar · computational designer and digital fabricator, Vancouver · [andujar.design](https://andujar.design)
