---
id: tech:domain-model/review/tool-implementation-spec-apply-tech-knowledge-engineering
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Apply notes: Knowledge Engineering

Every new line is tagged *Proposed* with The Board, 17 December 2026 (Technical domain map) as its source, and the member it came from. No *Established* line was changed in place.

## What I changed

**`guidelines/product-ontology/08-how-to-build.md`**

- Intro: one paragraph on the data layer, the UI layer, bindings, contracts first and where technology names may appear, with the shared source line for every "17 December 2026" tag below.
- Layout: `value-types/`, `events/`, `specifications/quality-requirements/`, `ui/` (personas, user goals, UI journeys, views, UI actions, `design-system.md`), `tools/operations/`, `tools/bindings/`, `domain-models/reviews/` (disposition register, pilots).
- Id table: kinds `value-type`, `event`, `quality-requirement`, the five UI kinds. A sentence on entities, archetypes and scenario ids. A business event has a record (graph-only list).
- Front matter: `x-durion-class`, `x-durion-retired`, `x-durion-disposition`. Dependencies are graph edges, never front matter (K3).
- Status table: `deprecated` row. The remap of `retired` sits beside the old row and takes effect when Standards approves. Also the specifications' *needs-review* and *approved* mapped to `proposed` and `accepted`.
- "How the ontology grows": one sentence on which phase adds what.
- Step 3: Disposition row. EXI's rebuild paragraph, with A3 (hosted provider), my disposition fields and register, and DPT-G20 with A2 (a parity difference goes to the steward).
- Step 9: AAE's agent kinds.
- Step 10: item 7. This is DPT's reproducibility and hand-edit item plus Board point 9 (gates).
- Step 13: item 6, the UI layer. AST's links, my ids, and DMS's view line, narrowed as in DMS round 2 (EP-UX-12, URLs, analytics, telemetry). It ends with a SilverGraph example.
- Step 15: stable scenario ids (P6). Open questions with `blocks` (P7). AST's design-system records.
- Step 16: formal rules (P5, Board point 6) and closed state models (P2). Both are added beside the existing items 1 and 4.
- New step 16a, the data layer: P1, P8 events, P11 shared types, DMS class and personal-data flag, disposal (C-b), the retention entry id, the tenant (Board point 7), and Board point 8. Added to the contents list and the checklist.
- Step 18: the item 2 replacement, generated from the tool designs (P3, AAE condition). A table of the new types. Attributes are rows (Board point 8). The bindings named graph (O4, AST round 3).
- Step 19: DPT's OpenAPI sentence. "Not applicable", the `conflict` class and `undecided` blocking.
- Step 20: item 7, the checks for the new layers, including EXI-G21.
- Step 21: item 3, `deprecated` against `retired`.
- Step 22: the item 1 replacement (AAE's wording) and AST's item 7 extension. New items 8 to 16: binding ADR (AST, DPT dialect, EXI A1 "trial"); realization (AAE corrected, with O1); readiness (AAE and KEN merged); measurable requirements (DPT, with O2 retention); audit (DMS); telemetry (DPT); pilots, sandboxes and side by side (EXI). Also the reference-box sentence (AAE).

**`guidelines/product-ontology/01-structure.md`**: one paragraph on the data layer, the UI layer and bindings (round 2: Board points 4, 6 and 7 go in guide 1). One identifier bullet on `deprecated` and `retired`.

**`guidelines/product-ontology/03-knowledge-authority.md`**: one paragraph on formal rules (Board point 6).

**`ontologies/_schemas/README.md`**:
- The *Proposed* node types and edge types.
- A "Status `deprecated`" paragraph.
- A "Data and UI layers" section: the node table; attributes as rows; closed state models; formal rules; `refers_to`; generated operations and their edges; bindings in a generated named graph.
- Property-key rows.

**`scripts/models.py`**:
- `deprecated` added to `Status`.
- Node types `ValueType`, `State`, `Event`, `AuditRequirement`, `Persona`, `UserGoal`, `View`, `UIAction`, `Archetype`.
- `EntityProps` (`kind`).
- `Document.kind` may also be `threat-model`.
- Edges `transitions_to` (`trigger`, `guards`), `refers_to` (`cardinality`, `on_delete`), `serves`, `follows_archetype`, `supersedes`.
- Generated types (`Operation`, `Permission`, `reads`, `writes`, `emits`, `consumes`, `requires_permission`, `audited_by`, `invokes`, `realized_by`, `binds`) are left out, because `graph.yaml` never holds them.

**I could not run any script** (Bash is not among my tools). The main session must run:
- `python3 scripts/generate_schema.py` (the JSON Schema is now stale);
- `python3 scripts/models.py`;
- `python3 scripts/validate_graphs.py`;
- `python3 scripts/export_rdf.py`, because the vocabulary gains classes and properties;
- `python3 scripts/graph_store.py --memory` and `python3 scripts/run_competency_queries.py --check-files`, to confirm that counts and queries are unaffected.

## Choices I made in carrying the wording (for confirmation)

- **Folders.** P1 said `knowledge-catalog/data/`. I kept guide 8's existing `entities/` folder and added `value-types/` and `events/` beside it, because guide 8's path-is-id rule already fixes `entity` to `knowledge-catalog/entities/`.
- **Ids.** `tools/bindings/` (AAE's binding record) and `<prefix>:audit-requirement/<slug>` are placements no member spelled out. `props.initial` and `props.terminal` on `State` carry P2's initial and terminal states.
- **UI journey.** Record kind `ui-journey` (AST step 13 text). Its graph form was never agreed, so it is not a node type. It stays open.
- **Example.** AST's `sg:ui-action/send-offer-of-employment` became `sg:ui-action/approve-offer`, because no real operation sends an offer (`mgmt:operation/offer-of-employment/approve-offer` exists). The Go binding example uses `sg:capability/mentor-capacity-monitoring` (`realization: build`), as AAE asked.
- **`realized_by`.** Guide 8 step 18's existing row (contract → operation or event) is left as it is. The new table gives capability → operation, generated. Reconciling the two is open.

## Left out, and why

- Guide 5 text: KEN P7 "not applicable", P8 events and P9 pipeline steps 0, 2a and 6. Guide 6 text: KEN P4 record-keeping rows, the P9 and P10 check rows and the strict-compiler paragraph. Both files are DPT's (see below).
- KEN-G22 (timers, compensation): parked, as agreed.
- Whether a retention entry recorded as *not set* blocks generation (DPT round 3): not settled in the rounds. Park it in the Technical domain map's open questions.
- Persona overlap: step 13 item 1 still lists personas as actors in `domain-models/actors/`, and the UI layer now has persona records. Which one holds a persona is open.

## For other editors

- **tech-delivery-practices-tooling (guides 5 and 6):**
  - Carry KEN P7 (each contract states for idempotency, events, the state model, concurrency and UI what applies, or *not applicable* with a reason).
  - Carry P8 (events as data records), unless guide 8 step 16a item 5 is enough for you.
  - Carry P9's publication steps 0, 2a and 6. Item 6 is the one revision and traceability manifest.
  - In guide 6, carry P4's two record-keeping rows (Acceptance, Data class), P9's five check rows and P10's strict-compiler paragraph. Guide 8 step 20 item 7 points to them.
- **tech-ai-agent-engineering (templates):**
  - `tool-operations.yaml` ids should read `<prefix>:entity/<slug>` (with `kind: aggregate`, not `<prefix>:aggregate/`) and `<prefix>:ui-action/<slug>`. Guide 8 step 18 and the schema use these forms.
- **tech-architecture-standards (guide 9, README):**
  - Guide 8 step 13 item 6 now carries DMS's view line (class from the data layer, EP-UX-12, URLs, analytics and telemetry, route guards). Guide 9 can point to it rather than repeat it.
  - The UI action example is `sg:ui-action/approve-offer`.
- **Main session (unassigned files):**
  - `ontologies/_templates/catalog-entry.md` and `contract.md`: P7's structured open questions (`blocks`, who decides, the operations blocked).
  - The status sets in `scripts/catalog_models.py`, `scripts/tool_models.py`, `scripts/validate_catalog.py` and `scripts/validate_tools.py` lack `deprecated`. Leave them until a catalog or tool design uses it (APPLY bars changing `tool_models.py`).
  - CLAUDE.md "Statuses" line and the Known gaps.
  - `guidelines/product-ontology/README.md` (AST): the one-page summary may name `deprecated`.
