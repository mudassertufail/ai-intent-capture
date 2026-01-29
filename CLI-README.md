# Intent Capture CLI

CLI tool to set up project knowledge capture in any project.

## Installation

### Option A: Direct download

```bash
curl -o intent-capture https://raw.githubusercontent.com/mudassertufail/ai-intent-capture/main/intent-capture
chmod +x intent-capture
sudo mv intent-capture /usr/local/bin/
```

### Option B: npm (if published)

```bash
npm install -g intent-capture-cli
```

### Option C: Clone and use locally

```bash
git clone https://github.com/mudassertufail/ai-intent-capture.git
cd ai-intent-capture
chmod +x intent-capture
# Use ./intent-capture or add to PATH
```

## Usage

### Initialize in a new project

```bash
cd my-project
intent-capture init
```

This will:

- Download `.cursor/` (rules + skills) from GitHub
- Set up `.intent/` structure (manifest, README)
- Ready for you to start capturing knowledge

### Update skills/rules (preserves your captured data)

```bash
intent-capture update
```

This will:

- Pull latest skills and rules from GitHub
- Backup your existing captured data
- Preserve all your `.intent/*.json` files

### Check status

```bash
intent-capture status
```

Shows which knowledge layers have been captured (✅) and which are pending (⏳).

### Custom GitHub repo

```bash
INTENT_CAPTURE_REPO=https://github.com/mudassertufail/ai-intent-capture intent-capture init
```

## What it does

The CLI sets up a **7-layer project knowledge capture system**:

1. **Project Identity** – name, repo root, stack, libraries, rules
2. **Intent** – intent doc + clarifications
3. **Technical Documentation** – architecture, patterns, integrations
4. **Schema** – ERD, entities, migrations, API contracts
5. **PRDs** – feature PRDs with stable IDs + dependencies
6. **Stories + Tasks** – derived, ID-linked
7. **Execution Memory** – events independent of git/PR

## Next steps

After `init`, open the project in Cursor and say:

- `"capture project identity"` (Layer 1)
- `"capture intent"` (Layer 2)
- `"capture technical docs"` (Layer 3)
- `"capture schema"` (Layer 4)
- `"capture PRDs"` (Layer 5)
- `"capture stories and tasks"` (Layer 6)
- `"record execution event"` (Layer 7)

Or use the master command:

- `"capture project knowledge"` (walks through all 7 steps)

## How it works

1. **CLI sets up** → Downloads `.cursor/` (skills) and `.intent/` (structure) from GitHub
2. **You capture** → Use Cursor chat to run skills, which ask questions and save to `.intent/`
3. **AI uses it** → Cursor reads `.intent/` when helping you, using it as source-of-truth
4. **Team shares** → Commit `.intent/` to git, everyone gets the same knowledge

## Troubleshooting

**"Failed to clone repository"**

- Check your network connection
- Verify the GitHub repo URL is correct
- Set `INTENT_CAPTURE_REPO` to a custom URL if needed

**".cursor or .intent already exists"**

- Use `intent-capture update` to refresh
- Or manually remove `.cursor/` and `.intent/` first

**"Not initialized"**

- Run `intent-capture init` first

## Contributing

To update the template that all projects use:

1. Make changes to `.cursor/` or `.intent/` structure in this repo
2. Push to GitHub
3. Projects can run `intent-capture update` to get latest
