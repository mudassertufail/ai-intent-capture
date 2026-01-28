---
name: capture-project-identity
description: Captures project identity (name, repo root, stack, libraries, rules) step-by-step and persists to .intent/01-project-identity.json. Use when the user says "capture project identity", "run step 1", or "set up project identity".
---

# Capture Project Identity (Layer 1)

Capture project identity as the first source-of-truth layer. Ask the user for each field; then write once at the end.

## Questions (in order)

1. **Project name** – Full name of the project.
2. **Repo root** – Path or URL of the repository root (e.g. `./` or `https://github.com/org/repo`).
3. **Stack** – Primary technologies (e.g. Angular 18, Node 20, PostgreSQL).
4. **Libraries** – Key libraries and versions (e.g. RxJS 7, Jest).
5. **Rules** – Link or summary of project rules (e.g. `.cursor/rules`, coding standards).

If the user skips a field, store `null` or omit it. Do not invent values.

## Output format

After collecting answers, write to `.intent/01-project-identity.json`:

```json
{
  "projectName": "string",
  "repoRoot": "string",
  "stack": "string or array",
  "libraries": "string or array",
  "rules": "string or null",
  "capturedAt": "ISO 8601 date",
  "updatedAt": "ISO 8601 date"
}
```

Use the current date for `capturedAt`. Create `.intent/` if it does not exist.
