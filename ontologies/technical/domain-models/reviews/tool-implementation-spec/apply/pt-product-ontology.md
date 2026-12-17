---
id: tech:domain-model/review/tool-implementation-spec-apply-pt-product-ontology
status: draft
owner: Product Team (Product Ontology)
version: 0.1.0
---

# Apply notes: pt-product-ontology

Source: The Board, 17 December 2026 (Technical domain map, Decisions from review, "What do the guidelines take from the backend and frontend ontology specifications?", point 4), Experimentation & Innovation's round 1 answer (EXI-G16 to G18, guide 8 items 8 to 10, K1 option A), and the round 2 consents (DMS: masking and the hosted-provider entry come before any reading of the old product; DPT-G20 merged into EXI-G17: a parity difference is a question for the steward).

## What I changed

All in `ontologies/product-team/knowledge-graph/graph.yaml`, edited as text, layout kept.

1. **`pt:journey/existing-product-ontology-build`, stage 19.** Renamed from "Alignment of existing API documentation and permissions" to "Generation of API documentation and permissions from the ontology". Added a `note` citing the Board's point 4 (the old code's documentation and permissions are evidence; a difference is a question for the steward) and a `gap`: generating from the ontology is *Proposed* until Standards approves guide 5 rule 8's replacement and EP-OPS-06 and EP-SEC-06 version 2. Stage 19's `uses` edges are unchanged. The journey stays `accepted`; the stage note records the later decision.
2. **Same journey, `hands_to`:** added "Rewriting a product on a new technology from its ontology (this domain), when the team decides to rebuild", since the Board says the new journey follows it.
3. **New journey `pt:journey/product-rewrite-from-ontology`**, *Rewriting a product on a new technology from its ontology*: `status: draft`, `basis: proposal`, `kind: lifecycle`, home domain Product Ontology (as the journey it follows), 13 stages and 36 `uses` edges, existing capabilities only:
   1. Team decision to rebuild (consensus decision-making, team decision record)
   2. Planning of the rewrite (work planning, commitment and capacity matching)
   3. Support in the technology transfer method (`tech:` technology transfer support)
   4. Choice and recording of the target architecture (architecture and framework selection, `tech:` reference architecture publication)
   5. Masking and data-handling check before the old implementation is read (sandbox environment provisioning, `bss:` data protection impact checks); gap
   6. Disposition of each recovered behaviour (`tech:` reverse-engineer existing product, model decision record, meaning approval); gap
   7. Publication of the ontology revision (catalog change control, catalog version history)
   8. Generation of contracts, permissions and agent tools (the same six capabilities as stages 19 and 20 of the build journey); gap
   9. Building and measuring of pilot slices (feature implementation, automated testing, sandbox provisioning, technology transfer support); gap
   10. Generation and building of the whole product (feature implementation, automated testing, delivery pipeline operation, `tech:` pipeline ontology checks); gap
   11. Running old and new side by side (release planning and rollback, production infrastructure operation, reliability monitoring); gap
   12. Switch (consensus decision-making, release planning and rollback, release deployment); gap
   13. Retirement of the old implementation (production infrastructure operation, shipped component inventory); gap

   Every stage lists the accountable role of each capability it uses. No technology is named in the journey (business layer).

## Not run

I have no shell, so I could not run `python3 scripts/validate_graphs.py` or `python3 scripts/generate_capability_maps.py`. **The main session must run both**, then `generate_diagrams.py --check`, because the journey map changes.

## Left out, and why

- **Portability pattern capture as a last stage** (EXI's P-EI-3): a proposal, not shown as agreed. Left out.
- **Who asks for the reverse engineering** (the founders until the new product's team exists, Board point 3): specific to the unnamed Durion rewrite of Positivity, not to the generic journey.
- **No new capability.** Masking, the hosted-provider data-handling approval, the parity check, the pilot record, the Go and Angular templates and platform foundation, moving the product's own data, and retiring a replaced implementation are stage gaps.
- **Home domain:** set to Product Ontology to follow the build journey. Most stages are Product Development's work; `pt-product-development` may want the journey homed there.

## For other editors

- **tech-delivery-practices-tooling (Technical graph):** `tech:capability/openapi-specification-generation` still says "generates a product's API description from its code". Its description conflicts with contract-first. It is an accepted capability, so it needs a recorded rewording once Standards approves EP-OPS-06 version 2.
- **tech-knowledge-engineering (guide 8):** guide 8's step for the existing-product build should name stage 19 by its new name wherever it quotes it.
- **context-map-cartographer:** the new journey hands over to the Technical Team (technology transfer support, reference architecture, pipeline checks) and to Business Support (data protection impact checks). Check that the Product Team and the Technical and Business Support context maps have rows for these, in both maps.
- **pt-product-development:** please consent to the stages 9 to 13 and to the home domain.
