---
id: tech:domain-model/review/tool-implementation-spec-apply
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Apply: carry the agreed wording into the guides, templates and schema

The Board confirmed the team's consensus and answered every question (Technical domain map, Decisions from review, "What do the guidelines take from the backend and frontend ontology specifications?", 17 December 2026). Read that row and the row before it first. They settle everything below.

## Rules for the apply

- **Carry only what was agreed.** Your source is your round 1 answer as amended by rounds 2 and 3 (yours and the others'), the conditions you consented to, and The Board's answers. Where a round 2 or 3 condition changed a proposal, the condition wins. Add nothing new.
- **Every new or changed line is tagged *Proposed*,** with its source: "The Board, 17 December 2026 (Technical domain map)" and, where it applies, the approved standard or policy it rests on. Never change an *Established* line's text in place; where the Board's decision replaces one (guide 5 rule 8 and the sections around it), keep the old line and add the *Proposed* replacement beside it, saying it takes effect when Standards approves.
- **One editor per file.** Edit only the files assigned to you below. Where another member's agreed wording belongs in your file, carry it in, crediting the member. Need a change in someone else's file? Write it under "For other editors" in your notes.
- **Examples are SilverGraph's** (prefix `sg`, guide 8), built on real content such as `sg:capability/offer-of-employment`. Never Positivity's or `durion`'s.
- **Technology names are allowed** (The Board, point 3), but the business, data and UI layers and the tool-design template name none (the binding record does).
- **Plain writing.** Keep each guide's existing voice and layout. Short.
- **Never edit an accepted policy or a generated file.** The EP-OPS-06 and EP-SEC-06 version 2 texts go in a proposal file, not the policies.
- Write your notes to `apply/<your-agent-name>.md`: what you changed (file and section), what you left out and why, and "For other editors".

## Assignments

| Editor | Files |
| --- | --- |
| tech-delivery-practices-tooling | `guidelines/product-ontology/05-contracts-and-tools.md` (all of it: rule 8 replacement, "Document at the point of definition", "Generate the human and machine interfaces", "Language independence", contract compatibility, AST's "Reference bindings" section and item 12 sentence, AAE's guide 5 items, the DMS points agreed for guide 5); `guidelines/product-ontology/06-quality.md` (checks to run, gates, three results); new file `ontologies/technical/domain-models/reviews/tool-implementation-spec/EP-V2-PROPOSAL.md` (version 2 wording of EP-OPS-06 and EP-SEC-06 for Standards: only the source moves; front matter `status: proposed`, owner Delivery Practices & Tooling; EP-SEC-06's part agreed with Data Management & Security as in round 2) |
| tech-knowledge-engineering | `guidelines/product-ontology/08-how-to-build.md` (all steps, carrying every member's agreed guide 8 items: step 3 reverse engineering with A3, steps 13, 15, 16, 18, 19, 20, 22 with its new items, the status table with `deprecated`); `guidelines/product-ontology/01-structure.md` and `03-knowledge-authority.md` only where your agreed wording touches them; `ontologies/_schemas/README.md` (the data layer, formal rules, state machines, UI and design-system records, the bindings' generated named graph, `deprecated`); `scripts/models.py` only to add a node or edge type or status the agreed schema needs, then run `python3 scripts/generate_schema.py` and `python3 scripts/validate_graphs.py` |
| tech-ai-agent-engineering | `ontologies/_templates/tool-operations.yaml` (operation class, consistency and idempotency, outcomes with retry, `operation_id` on the operation, the stack-free `binding` block, the reveal flag, system and event-consumer callers, `on_behalf_of` carrying the role and exception ids); `ontologies/_templates/errors.md` (the conflict class); `ontologies/_templates/tools-README.md` if needed. Do not change `scripts/tool_models.py` or any existing tool design: the 695 accepted designs stay as they are until a product is rebuilt |
| tech-architecture-standards | `guidelines/product-ontology/README.md` (rule 8's *Proposed* replacement beside the *Established* text, rule 27 and its source paragraph, any other rule the round agreed); `guidelines/product-ontology/09-capabilities-and-roles.md` (business journeys versus UI journeys, and any other agreed guide 9 lines, including AAE's and EXI's) |
| pt-product-ontology | `ontologies/product-team/knowledge-graph/graph.yaml`: (a) reword stage 19 of `pt:journey/existing-product-ontology-build` (its name, and its gap text if any) so it no longer assumes the old code's contracts; (b) add the journey `pt:journey/product-rewrite-from-ontology`, *Rewriting a product on a new technology from its ontology* (Board point 4; Experimentation & Innovation's round 1 answer, EXI-G16 to G18, describes it), `props.status: draft`, following the existing-product journey, with old and new running side by side until the switch, using existing capabilities only (any missing one is a stage `gap`, never a new capability). Edit `graph.yaml` as text, keeping its layout, then run `python3 scripts/validate_graphs.py` and `python3 scripts/generate_capability_maps.py`. Ask `tech-experimentation-innovation`'s file for the stage shape |

When you are done, reply in at most 150 words: files changed, anything left out, and items for other editors.
