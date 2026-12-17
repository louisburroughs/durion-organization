---
id: tech:domain-model/review/tool-implementation-spec-apply-tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling)
version: 0.1.0
---

# Apply notes: Delivery Practices & Tooling

Every line added is tagged *Proposed* with its source. No *Established* line was changed in place.

## What I changed

**`guidelines/product-ontology/05-contracts-and-tools.md`**
- New opening paragraph: contracts come first, everywhere; the *Established* sections stand until Standards approves EP-OPS-06 and EP-SEC-06 version 2.
- "Backend contracts": KEN's "say what applies, or why not" and "every business event is a data record".
- "Document at the point of definition" beside the *Established* "point of implementation", with the code-first transition and EXI's disposition of parity differences (A2).
- "Generate the interfaces from the published revision" beside the *Established* "Generate the human and machine interfaces": outputs, event contracts, traceability manifest, and the generator split confirmed by The Board (point 10).
- "Generated and written code are kept apart": AAE's paragraph, my hand-edit sentence, AST's item 3 merged (round 2).
- "Generate MCP tools from the same revision": AAE items 1 to 6, item 2 with the identity rule (AAE round 2), plus AAE's round 3 point that the MCP generator reads my OpenAPI and permissions outputs.
- "Security and privacy in generated code": DMS's two items, AST C3-A with DMS condition C-c, DMS C3 and C5 wording, the SilverGraph single-tenant example (Board point 7).
- "Runtime decisions" item 12: AST's sentence (no default graph store).
- "Language independence" rewritten (it was *Proposed*): dialect pinned in the binding ADR from a Technical reference profile (Board point 2), reproducible generation, CI controls.
- "Reference bindings": AST's section with Board point 2, AAE's realization item, EXI's *trial* mark, AAE's and AST's binding record (round 3 O1), the generated binding named graph (round 3 O4). The example uses `sg:capability/mentor-capacity-monitoring` (realization `build`), as AAE asked.
- "Contract compatibility between revisions", with AAE's agent-widening item and the `deprecated` status (Board point 5).
- "Publish the ontology as a revision": KEN's items 0, 2a and 6 taken in and the list renumbered 1 to 8 (KEN's 2a placed before validation, since it runs before the shapes).

**`guidelines/product-ontology/06-quality.md`**
- "Record keeping": KEN's two rows; a line for the `deprecated` status.
- "Checks to run": KEN's five rows and strict-models paragraph, EXI's technology-name check, AAE's readiness row, my reproducibility, hand-edit, compatibility, manifest, supply-chain and measurable-requirement rows; DMS's condition C-f.
- "Check results": missing input is *could not run*; a blocking question or `undecided` code is *findings*.
- New "Gates": the team's own checks; what blocks from the start (Board point 9); DMS condition C-e; exceptions per EP-ARC-04 and Board point 9; the gates table.

**New `EP-V2-PROPOSAL.md`**: version 2 wording of EP-OPS-06 and EP-SEC-06, only the source moved, `status: proposed`.

## Left out, and why

- Guide 8 items (step 10 item 7, step 19, step 22 items 1, 8 and 9, the readiness item): KEN's file.
- README rule 8's replacement: AST's file.
- The Technical domain map row, the `tech:policy/ep-ops-06` and `ep-sec-06` labels and the two accepted capability and journey descriptions: they wait for Standards (listed in the proposal).
- DMS's UI-layer line (field class in views, URLs, analytics, telemetry) and AST C4 (EP-UX-12 for browser storage): they belong to the UI layer, not guide 5.

## Points to confirm

- The transition paragraphs in the EP version 2 texts keep the code as the source while a product is code-first. The Board's answer says "not the code". Standards chooses.
- EP-SEC-06 version 2 keeps "each part of a product"; DMS's condition says "one file per product".
- Whether an operation with retention *not set* blocks generation or only warns (my round 3) is still unsettled. Park it in the Technical domain map's open questions.

## For other editors

- **tech-knowledge-engineering (guide 8):** guide 5's publication items are now numbered 1 to 8 (your 0, 2a and 6 are 1, 3 and 8). Please carry my step 22 items 8 (measurable requirements, with retention as a retention-schedule entry id or *not set*, round 3) and 9 (telemetry), step 10 item 7 (add the reproducibility and hand-edit checks with the first generator) and the step 19 sentence. Step 22 item 1: KEN round 2 chose my shorter text. The step 10 promotion rule should say "five clean runs" for gates (Board point 9). Link "status table" from guide 5 and guide 6 to your `deprecated` row.
- **tech-architecture-standards (README):** rule 8's *Proposed* replacement is my round 1 text. Guide 5 now holds the "Reference bindings" section, so rule 27 can link to `05-contracts-and-tools.md#reference-bindings-proposed`.
- **tech-ai-agent-engineering (template):** guide 5 names `operation_id`, `extension_seam`, `reveal`, `ai_agent` and `outcomes`, and "the binding record keyed by `operation_id`"; please keep those spellings.
