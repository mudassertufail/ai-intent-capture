---
name: capture-technical-docs
description: Captures technical documentation (architecture, patterns, integration choices) and persists to .intent/03-technical-docs. Use when the user says "capture technical docs", "run step 3", or "document architecture".
---

# Capture Technical Documentation (Layer 3)

Capture architecture decisions, patterns, and integration choices. Ask the user; then persist.

## Questions (in order)

1. **Architecture decisions** – High-level structure, modules, deployment. ADRs or bullet points.
2. **Patterns** – Coding/design patterns used (e.g. repository, CQRS, feature flags).
3. **Integration choices** – External systems, APIs, auth, messaging, databases.

Accept short bullets or longer prose. If the user references files or ADRs, read and incorporate.

## Output

1. Write to `.intent/03-technical-docs.json`:

```json
{
  "architectureDecisions": "string or array",
  "patterns": "string or array",
  "integrationChoices": "string or array",
  "capturedAt": "ISO 8601 date"
}
```

2. Write a readable `.intent/03-technical-docs.md` (markdown) with sections for Architecture, Patterns, Integrations. Create `.intent/` if needed.
