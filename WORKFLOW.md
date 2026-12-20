# Workflow

How every L@B project is named, stored, versioned and run. Short on purpose: if a rule isn't here, use judgement and add it here.

## Names

| Thing | Pattern | Example |
| :-- | :-- | :-- |
| Project code | `LAB_NN` | `LAB_04` |
| Repository | `labNN-short-name` | `lab04-femur-scaffold` |
| Drive and Desktop folder | `Lab NN. Name` | `Lab 04. Femur` |
| Run folder | `rm3d_<change>`, `rm2d_<change>`, `<method>_<change>` | `rm3d_budget` |
| Figure | `LABNN_<what>.png` | `LAB04_heldout_right_3d.png` |
| Report | `LABNN_<Kind>_<YYYY-MM-DD>.pdf` | `LAB04_Status_Report_2026-12-19.pdf` |

## Three places, one numbering

| | GitHub | Desktop `Design/LAB/Lab NN. Name` | Drive `L@B. From Cha0s to NaOs/Lab NN. Name` |
| :-- | :-- | :-- | :-- |
| Holds | code, docs, run registry, small results | big files | documents, trackers, figures, literature |
| `00_Admin` | README, CLAUDE.md | README (points to Drive) | tracker sheet, file map |
| `01_Inputs` | `configs/` (small inputs) | meshes, scans, datasets, models | literature PDFs, data notes |
| `02_Methods` | `docs/methods.md` | | diagrams, method notes |
| `03_Runs` | `runs/registry.csv` | every run folder | |
| `04_Results` | `results/` (figures, metrics) | | figures |
| `05_Reports` | | | status reports, bundles |
| `06_Design` | `grasshopper/` scripts | Rhino and Grasshopper files | renders |
| `07_Fabrication` | | slicer files, print files | print log, photos |
| `08_Testing` | | raw test data | test sheets, results |
| `99_Archive` | | old runs | old documents |

**Rules of thumb:** anything over ~5 MB or regenerable goes to the Desktop; anything you read, share or fill in goes to Drive; anything you run or that explains how goes to GitHub. Never put datasets, meshes or run outputs in git.

## Git

- **Visibility:** a new project repo starts **private**. It goes public when its first write-up is done (see *Releasing*).
- **Branch:** work on `main` for day-to-day steps. Use a branch `exp/<name>` only for an experiment that might be thrown away, and merge it with a pull request (the template asks what was tested and what was learned).
- **Commits:** one per finished step, in the imperative, with *why* in the body when it isn't obvious.
  `Add hip capsule ligaments to the activity loads` + "Neither changed the reach map: …"
- **Every session ends with a push.** Nothing that matters lives only on one computer.
- **Versions:** tag milestones `v0.N` (v0.4 = held-out test passed). `v1.0` = first public release.
- **Issues:** one per experiment idea or bug, using the templates. Close it with the result.

## Runs

1. Every run gets its own folder in `03_Runs` on the Desktop and never overwrites another.
2. Decide what the run tests **before** running it, and write it in `runs/notes.json` as one line.
3. After a batch: `python runs/build_registry.py $WORK > runs/registry.csv`, then commit.
4. A change counts only if it beats seed noise (run two seeds when in doubt).
5. Keep a held-out case that nothing is tuned on.

## Sessions with Claude

**Start:** say *lab* and the project (e.g. "lab 04: try 1.0 mm cubes"). Claude reads the project's CLAUDE.md, tracker and last commits, then says where things stand and what it will do.

**During:** one question at a time. Claude logs runs, keeps the tracker, and asks before anything that can't be undone.

**End:** Claude commits and pushes, updates the tracker (Runs, Roadmap, Sources), and writes the next step at the top of the Roadmap tab. Long sessions get a fresh conversation, which starts from the repo and tracker, not from memory.

## Starting a project

1. Pick the next number and a short name.
2. Run `tools/new_project.sh NN short-name "Title"`, then create a **private** repo `labNN-short-name` on GitHub and push.
3. Add the repo to the Claude GitHub app (Settings → Applications → Claude → Configure → Select repositories).
4. Create `Lab NN. Name` with the numbered subfolders in Drive and on the Desktop (Claude can do both).
5. Copy the tracker template into `00_Admin`.
6. Add the project to the table in this hub's README.

## Releasing a project

1. README states what it is, the main result and its limits, with one strong figure.
2. Licences checked for every input (e.g. NIH 3D meshes are often CC BY-NC-SA).
3. No private data, keys or personal paths in the history.
4. Tag `v1.0`, switch the repo to public, add the link on andujar.design and in this hub.
