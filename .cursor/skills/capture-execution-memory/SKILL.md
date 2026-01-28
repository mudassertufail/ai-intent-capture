---
name: capture-execution-memory
description: Records execution events (implementation, bugfix, change request) independent of git/PR; appends to .intent/07-execution-memory.json. Use when the user says "record execution event", "run step 7", "log event", or "capture execution memory".
---

# Capture Execution Memory (Layer 7)

Record events that happened during implementation (bugfixes, change requests, decisions). Each run **appends** one or more events; do not replace the file.

## Per-event questions

1. **Type** – One of: `implementation`, `bugfix`, `change-request`, `decision`, `other`.
2. **Summary** – Short description of what happened.
3. **Details** – Optional longer notes, link to PR/issue, or file references.
4. **Timestamp** – Use current time in ISO 8601 if not provided.

User can record one event or several. Always **append** to the existing `events` array; create the file with `{ "events": [] }` if missing.

## Output format

Read `.intent/07-execution-memory.json` if it exists. Append new events to `events`. Write back:

```json
{
  "events": [
    {
      "type": "implementation | bugfix | change-request | decision | other",
      "summary": "string",
      "details": "string or null",
      "timestamp": "ISO 8601 date"
    }
  ]
}
```

Create `.intent/` if needed. Never drop existing events.
