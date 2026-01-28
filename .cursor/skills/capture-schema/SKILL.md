---
name: capture-schema
description: Captures schema (ERD, entities, migrations, API contracts) and persists to .intent/04-schema. Use when the user says "capture schema", "run step 4", or "document schema".
---

# Capture Schema (Layer 4)

Capture ERD, entities, migrations, and API contracts. Ask the user; then persist.

## Questions (in order)

1. **ERD / data model** – Main entities and relationships. Diagram description, Mermaid, or list.
2. **Entities** – Key entities with main attributes (table or list).
3. **Migrations / constraints** – How schema changes are managed; key constraints.
4. **API contracts** – Key endpoints, request/response shapes, or link to OpenAPI/Swagger.

Accept text, Mermaid snippets, or references to files. Do not invent entities or endpoints.

## Output

1. Write to `.intent/04-schema.json`:

```json
{
  "erdOrDataModel": "string",
  "entities": "string or array of { name, attributes }",
  "migrationsAndConstraints": "string",
  "apiContracts": "string or object",
  "capturedAt": "ISO 8601 date"
}
```

2. Write `.intent/04-schema.md` (markdown) with sections for ERD, Entities, Migrations, API Contracts. Create `.intent/` if needed.
