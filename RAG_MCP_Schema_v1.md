# RAG + MCP Knowledge System — Finalized Schema (v1)

This document captures the **finalized, aligned** schema and storage strategy for your **project-scoped RAG system** wrapped behind an **MCP server** and consumable by any AI tool.

## High-level architecture

- **Vector DB:** Qdrant (open source), **one collection per project**
- **Metadata + raw content + chunks + graph + FTS:** PostgreSQL (single DB, multi-project via `project_id`)
- **Embeddings:** Self-hosted **BGE multilingual**
- **Vectors are stored per chunk** (chunk-level points)
- **Canonical ID:** `chunk.id` (UUID v4) is the **Qdrant point_id**
- **Qdrant payload:** minimal (filter-only); **full chunk text is in Postgres**
- **Artifact versions:** immutable (append-only)
- **Soft-delete:** `chunks.is_active=false` first, async cleanup deletes Qdrant points

---

## Naming & isolation rules

### Projects
- `projects.slug` is the human-friendly project key (e.g., `sikila`)
- Each project has a Qdrant collection named in `project_vector_config.qdrant_collection`

### Work items (planning graph backbone)
Work items are the *trackable* entities:
- `work_type`: `prd | story | task | bug | change_request`
- `work_key`: stable external identifiers like:
  - PRD: `PRD-<PROJ>-<YYYYMMDD>-<SEQ>`
  - Story: `S-<PRD_KEY>-<NN>`
  - Task: `T-<PRD_KEY>-<major>.<minor>`
  - Bug: `BUG-<PROJ>-<YYYYMMDD>-<SEQ>`
  - CR: `CR-<PROJ>-<YYYYMMDD>-<SEQ>`

**Task hierarchy**: task parent can be **story or PRD**.

### Artifact taxonomy (v1)
Artifacts are the *documents* that get versioned, chunked, and embedded:

1. `project_profile`
2. `intent`
3. `tech_doc`
4. `schema_doc`
5. `roadmap`
6. `prd`
7. `story`
8. `task_list`
9. `exec_event`
10. `bug_record`
11. `change_request`

### Execution types (v1)
Used for filtering and separating contexts:
- `implementation`
- `bugfix`
- `change_request`

---

## Core relational model (Postgres)

### Why separate `work_items` vs `artifacts`?
- `work_items` = status + hierarchy + stable IDs + graph links
- `artifacts` = documents (markdown/json) that can evolve in format over time
- One work item may have multiple artifacts (e.g., PRD doc + task list doc + additional notes)

### Artifact-to-work linkage rule
- Artifact links to a `work_item` when `artifact_type ∈ { prd, story, task_list, bug_record, change_request }`
- Project-level artifacts **do not** link to a work item:
  - `{ project_profile, intent, tech_doc, schema_doc, roadmap }`

### Roadmap representation (locked)
- Roadmap is an **artifact** with immutable versions
- PRD ordering is stored on the **relation edge**:
  - `src_kind='artifact_version'` (roadmap version)
  - `rel_type='includes'`
  - `dst_kind='work_item'` (PRD)
  - `metadata: { "order": 1, "phase": "foundation" }`
- PRD dependency graph is stored as **work_item → work_item** relations with `rel_type='depends_on'`

### Relations (`relations.rel_type` enum)
- `depends_on`
- `derived_from`
- `implements`
- `references`
- `includes`
- `fixes`
- `patches`
- `blocks`
- `duplicates`

### Execution events (commit-independent)
- Stored in `exec_events` (append-only)
- Embedded by generating one or more `chunks` referencing `exec_events.id` in `chunks.metadata.event_id`

---

## Chunking & retrieval strategy

### Default chunking
- Target: **700 tokens**
- Overlap: **100 tokens**
- Never split mid-list-item or mid-code-block
- Always preserve `heading_path` (array of headings)

### Atomic chunk rules (forced)
Even if smaller than target size:
- **PRD:** each Functional Requirement = one chunk
- **Story:** each story = one chunk
- **Task list:** each task/subtask = one chunk
- **Schema:** each entity/table = one chunk
- **Exec event:** each event summary = one chunk

### Chunk required fields (Postgres)
- `id` (UUID v4) — canonical and used as Qdrant point_id
- `project_id`
- `artifact_version_id`
- `chunk_index`
- `chunk_type`
- `heading_path`
- `content_text`
- `token_count`
- `is_active`
- `metadata` (jsonb)
- `created_at`

### Hybrid retrieval (locked)
- Qdrant for vector similarity
- Postgres FTS (`chunks.fts`) for keyword search
- MCP retrieval should always apply **filters first**, then rank:
  - Filters: `project_id`, `artifact_type`, optional `work_key`, optional `execution_type`, `is_active=true`
  - Ranking: vector similarity + optional keyword score

---

## Qdrant design (per-project collection)

### Point identity
- `point_id = chunk.id` (UUID)

### Minimal payload (required)
Stored on every point:
- `project_id`
- `artifact_type`
- `work_key` (nullable)
- `execution_type` (nullable except `exec_event` artifacts)
- `artifact_id`
- `artifact_version_id`
- `chunk_index`
- `created_at`
- `updated_at`

Full chunk text is fetched from Postgres using `chunk_id`.

### Distance metric
- **Cosine**

---

## Soft delete & cleanup
- Mark inactive in Postgres: `chunks.is_active=false`
- Async cleanup removes corresponding Qdrant points (by chunk_id)

---

## What’s next (FastAPI MCP)
With this schema, the MCP server can expose tools like:
- `project.create / project.get`
- `artifact.ingest / artifact.update`
- `exec.log_event`
- `rag.search` (hybrid)
- `rag.context_pack` (assemble baseline + deltas + recent events)

