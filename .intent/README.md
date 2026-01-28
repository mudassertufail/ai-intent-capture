# Project Knowledge (.intent)

Structured project knowledge captured via command-driven flows. Source-of-truth order:

| Layer                      | File(s)                                          | Command to capture          |
| -------------------------- | ------------------------------------------------ | --------------------------- |
| 1. Project Identity        | `01-project-identity.json`                       | "capture project identity"  |
| 2. Intent                  | `02-intent.json`, `02-intent.md`                 | "capture intent"            |
| 3. Technical Documentation | `03-technical-docs.json`, `03-technical-docs.md` | "capture technical docs"    |
| 4. Schema                  | `04-schema.json`, `04-schema.md`                 | "capture schema"            |
| 5. PRDs                    | `05-prds.json`                                   | "capture PRDs"              |
| 6. Stories + Tasks         | `06-stories.json`                                | "capture stories and tasks" |
| 7. Execution Memory        | `07-execution-memory.json`                       | "record execution event"    |

See `.cursor/skills/` for the skills that drive each step. Commit this folder so all users and the AI can reuse the knowledge.
