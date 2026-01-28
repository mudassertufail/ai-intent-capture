---
name: capture-prds
description: Captures feature PRDs with stable IDs and dependencies, persists to .intent/05-prds.json. Use when the user says "capture PRDs", "run step 5", or "add PRD".
---

# Capture PRDs (Layer 5)

Capture modular feature PRDs with stable IDs and dependencies. Ask for one or more PRDs; then persist.

## Per-PRD questions

For each feature PRD:

1. **Stable ID** – Unique identifier (e.g. `PRD-001`, `auth-flow`).
2. **Title** – Short title.
3. **Summary** – What the feature is and why.
4. **Dependencies** – IDs of other PRDs or layers this depends on (optional).
5. **Acceptance criteria / scope** – Key requirements or bullets.

User can add multiple PRDs in one run or add one at a time. If `05-prds.json` already exists, **merge** new PRDs (by ID); do not overwrite the whole file unless the user asks to replace.

## Output format

Write or merge into `.intent/05-prds.json`:

```json
{
  "prds": [
    {
      "id": "string (stable ID)",
      "title": "string",
      "summary": "string",
      "dependencies": ["id1", "id2"],
      "acceptanceCriteria": "string or array",
      "capturedAt": "ISO 8601 date"
    }
  ],
  "updatedAt": "ISO 8601 date"
}
```

Create `.intent/` if needed. Preserve existing PRDs when merging.
