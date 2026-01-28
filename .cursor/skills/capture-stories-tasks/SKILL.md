---
name: capture-stories-tasks
description: Captures stories and tasks derived from PRDs, ID-linked; persists to .intent/06-stories.json. Use when the user says "capture stories", "capture tasks", "run step 6", or "add story".
---

# Capture Stories + Tasks (Layer 6)

Capture stories and tasks derived from PRDs, with stable IDs and links. Ask the user; then persist.

## Per-story questions

1. **Story ID** – Stable ID (e.g. `STORY-001`, `auth-login`).
2. **PRD link** – ID of the PRD this story belongs to (from layer 5).
3. **Title** – Short title.
4. **Tasks** – List of task IDs or task objects (id, title, done).

User can add one story or several. If `06-stories.json` exists, **merge** by story ID; do not overwrite unless asked.

## Output format

Write or merge into `.intent/06-stories.json`:

```json
{
  "stories": [
    {
      "id": "string (stable ID)",
      "prdId": "string",
      "title": "string",
      "tasks": [{ "id": "string", "title": "string", "done": false }],
      "capturedAt": "ISO 8601 date"
    }
  ],
  "updatedAt": "ISO 8601 date"
}
```

Create `.intent/` if needed. Preserve existing stories when merging.
