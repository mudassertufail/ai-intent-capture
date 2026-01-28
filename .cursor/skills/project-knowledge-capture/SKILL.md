---
name: project-knowledge-capture
description: Orchestrates the full project knowledge capture flow (7 layers). Use when the user says "capture project knowledge", "run project setup", "run step N", or "set up intent capture".
---

# Project Knowledge Capture (All Layers)

Orchestrate the 7-layer project knowledge capture. User can run the full flow or a single step.

## Layer order (source-of-truth)

| Step | Layer                   | Skill                    | Command / trigger                           |
| ---- | ----------------------- | ------------------------ | ------------------------------------------- |
| 1    | Project Identity        | capture-project-identity | "capture project identity" or "run step 1"  |
| 2    | Intent                  | capture-intent           | "capture intent" or "run step 2"            |
| 3    | Technical Documentation | capture-technical-docs   | "capture technical docs" or "run step 3"    |
| 4    | Schema                  | capture-schema           | "capture schema" or "run step 4"            |
| 5    | PRDs                    | capture-prds             | "capture PRDs" or "run step 5"              |
| 6    | Stories + Tasks         | capture-stories-tasks    | "capture stories and tasks" or "run step 6" |
| 7    | Execution Memory        | capture-execution-memory | "record execution event" or "run step 7"    |

## Behavior

- **"Run step N"** – Execute only the skill for layer N (follow that skill’s SKILL.md).
- **"Capture project knowledge" / "Run project setup"** – Offer to run from step 1; after each step, ask if the user wants the next. Do not run all 7 in one go without confirmation; let the user pace.
- **Single-layer commands** – If the user names a layer (e.g. "capture intent"), run only that skill.

All persisted files live under `.intent/`. See `.intent/manifest.json` and `.cursor/rules/project-knowledge.mdc` for how the AI uses this knowledge later.
