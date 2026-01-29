# Project Knowledge Capture

A Cursor-style, command-driven flow for capturing and reusing project knowledge across 7 layers.

## What is this?

This system lets you:

1. **Capture** project knowledge step-by-step via Cursor chat commands
2. **Persist** everything as structured JSON/markdown in `.intent/`
3. **Reuse** that knowledge so any user or AI can reference it later

## The 7 Knowledge Layers

In order of "source-of-truth":

1. **Project Identity** – name, repo root, stack, libraries, rules
2. **Intent** – intent capture doc + clarifications
3. **Technical Documentation** – architecture decisions, patterns, integration choices
4. **Schema** – ERD, entities, migrations, constraints, API contracts
5. **PRDs** – feature PRDs with stable IDs + dependencies
6. **Stories + Tasks** – derived, also ID-linked
7. **Execution Memory** – events (implementation/bugfix/change request) independent of git/PR

## Quick Start

### For this project (already set up)

Open Cursor and say:

- `"capture project identity"` to start with Layer 1
- `"capture project knowledge"` to walk through all 7 steps

### For other projects

Use the CLI tool:

```bash
# Option 1: Direct download
curl -o intent-capture https://raw.githubusercontent.com/mudassertufail/ai-intent-capture/main/intent-capture
chmod +x intent-capture
./intent-capture init

# Option 2: Clone this repo
git clone https://github.com/mudassertufail/ai-intent-capture.git
cd ai-intent-capture
./intent-capture init
```

See [CLI-README.md](./CLI-README.md) for full CLI documentation.

## How it works

1. **Skills** (`.cursor/skills/`) – Define the prompts/questions for each layer
2. **Rule** (`.cursor/rules/project-knowledge.mdc`) – Tells AI to use `.intent/` as source-of-truth
3. **Persistence** (`.intent/`) – Stores captured knowledge as JSON/markdown
4. **CLI** (`intent-capture`) – Sets up this structure in any project

## Project Structure

```
.cursor/
├── rules/
│   └── project-knowledge.mdc    # Rule: use .intent/ as source-of-truth
└── skills/
    ├── capture-project-identity/
    ├── capture-intent/
    ├── capture-technical-docs/
    ├── capture-schema/
    ├── capture-prds/
    ├── capture-stories-tasks/
    ├── capture-execution-memory/
    └── project-knowledge-capture/  # Master skill

.intent/
├── manifest.json              # Index of all layers
├── README.md                  # Documentation
├── 01-project-identity.json  # Layer 1 (captured)
├── 02-intent.json             # Layer 2 (captured)
├── 03-technical-docs.json    # Layer 3 (captured)
└── ...                        # Other layers

intent-capture                 # CLI tool
package.json                   # npm package config
```

## Commands in Cursor

| Command                       | Layer | What it does                                      |
| ----------------------------- | ----- | ------------------------------------------------- |
| `"capture project identity"`  | 1     | Asks for name, repo root, stack, libraries, rules |
| `"capture intent"`            | 2     | Asks for intent doc + clarifications              |
| `"capture technical docs"`    | 3     | Asks for architecture, patterns, integrations     |
| `"capture schema"`            | 4     | Asks for ERD, entities, migrations, API contracts |
| `"capture PRDs"`              | 5     | Asks for feature PRDs with IDs + dependencies     |
| `"capture stories and tasks"` | 6     | Asks for stories/tasks, ID-linked                 |
| `"record execution event"`    | 7     | Records implementation/bugfix/change events       |
| `"capture project knowledge"` | All   | Walks through all 7 steps                         |

Or use step numbers: `"run step 1"`, `"run step 2"`, etc.

## Sharing with your team

Commit `.intent/` to git. When anyone opens the project in Cursor:

- The AI automatically reads `.intent/` for context
- Everyone uses the same captured knowledge
- Updates are version-controlled

## Updating the template

If you improve the skills/rules:

1. Push changes to GitHub
2. In any project: `intent-capture update`
3. Your captured data is preserved; only skills/rules update

## License

MIT
