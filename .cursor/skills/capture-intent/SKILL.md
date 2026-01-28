---
name: capture-intent
description: Captures intent (intent doc + clarifications) and persists to .intent/02-intent.json and 02-intent.md. Use when the user says "capture intent", "run step 2", or "document intent".
---

# Capture Intent (Layer 2)

Capture the project intent document and any clarifications. Ask the user; then persist.

## Questions (in order)

1. **Intent document** – Main intent or purpose of the project (goals, scope, success criteria). Accept a short summary or a longer doc; if long, offer to paste or attach.
2. **Clarifications** – Any open questions, assumptions, or decisions that need clarification. List or freeform.

If the user provides a file or link, read it and summarize into the structured output. Do not invent content.

## Output

1. Write **structured** data to `.intent/02-intent.json`:

```json
{
  "intentDoc": "string (summary or full text)",
  "clarifications": "string or array of strings",
  "capturedAt": "ISO 8601 date"
}
```

2. Write **readable** content to `.intent/02-intent.md` (markdown): title, intent doc body, then a "Clarifications" section. Create `.intent/` if needed.
