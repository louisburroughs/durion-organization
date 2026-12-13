---
id: tech:domain-model/review/runtime-orchestration-brief
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Brief: round 1 on the runtime orchestration proposal and the product-ontology guidelines

The Board asked (13 December 2026) for the [runtime orchestration proposal](../../../rag/sources/architecture-proposals/ontology-driven-ai-orchestration-v2.md) and its [addendum](../semantic-tooling-addendum-runtime-orchestration.md) to be used to update the product-ontology guidelines (`guidelines/product-ontology/`), starting with guide 5 (contracts and tools) and guide 8 (how to build). Nothing changes until the [validation steps](../runtime-orchestration-guidelines-validation.md) are done. This round runs steps 1 (evidence, research librarian) and 3 (the Technical Team's proposal, with Data Management & Security as cross-team input). Step 4 (the consistency review) follows on the agreed wording.

## Ground rules

- **The proposal is evidence, not policy.** Guideline wording comes from the operating model or a recorded decision. Everything you write is a *Proposal*; each guideline item is tagged *Proposed*, never *Established*.
- **This repository's own tooling decisions stand** (Technical domain map, Decisions from review, 11 to 13 December 2026: no SWRL; graph store optional, Oxigraph, may run in CI, never the source; `graph.yaml` the only authored source, RDF generated and never committed; tool-design facts private to the checks; base IRI a placeholder; Pydantic, rdflib, pySHACL adopted). The question is only what the guidelines recommend **for product ontologies**. A Product Team chooses whether its product ontology uses the semantic tooling at all (Product Team domain map, 11 December 2026).
- **`durion` (Positivity's ontology repository) is evidence only** (The Board, 13 December 2026). You may weigh what ADR-0068 there found (`/home/user/durion/docs/adr/0068-mcp-pre-llm-question-tagging-decision-model.adr.md`), but never copy its design, cite it as the example or name it in guideline text. Positivity is to be improved by applying the guidelines. Examples in the guidelines use the invented product *Plotkeeper* (prefix `plk`; see guide 8).
- **Stay in your own domain.** Answer the parts below that fall in it; say "outside my domain" for the rest. Invent only to answer, and label it Proposal.
- **Plain writing** (`write-plainly` skill). Point first, short sentences.

## Read only what you need

- The proposal: sections 2, 4 to 6, 8 to 12 (its section 12 lists 15 open architecture decisions).
- The addendum (66 lines).
- The guides your parts touch: `05-contracts-and-tools.md`; `08-how-to-build.md` steps 10, 14, 18, 20, 21, 22; `06-quality.md` "Checks to run"; `03-knowledge-authority.md` "Derived edges"; `01-structure.md` layout and identifiers; `09-capabilities-and-roles.md` degree of automation; `README.md` rules list and "Status".

## Questions

1. **Guideline wording.** For each guide and step your domain covers, what should the guidelines say (as *Proposed*), and what source does each item rest on? Give the exact text you would add or change, short.
2. **The six conflicts, for products.** For each one in your domain, your recommended answer, with lettered options: (a) SWRL optional for a product that needs inference SPARQL or SHACL cannot express? (b) may a product's runtime use a graph store fed from the RDF export? (c) the authored source stays one file format with RDF generated? (d) operation and permission nodes in a product's graph (guide 8 step 18 already proposes them)? (e) stable IRIs required once a product's runtime reads the export? (f) n10s SHACL advised against?
3. **The 15 open decisions in proposal section 12.** For each in your domain: the guidelines give a rule, or say "decide per product" and name what to weigh, or leave it out.
4. **Knowledge Engineering and Delivery Practices only:** the addendum's two script points (a validator crash and a run with findings both exit 1; the shapes run with no inference and nothing says so next to them). What should change, in the guidelines and in this repository's scripts?

For your answer as a whole, set out: your **position**; the **interest** it protects; your **hard constraints**, each with the source that makes it one (a law, recorded decision, approved standard, security or privacy policy); and **what would change your mind**.

## Output

Write your full answer to `ontologies/technical/domain-models/reviews/runtime-orchestration/round-1/<your-agent-name>.md` with front matter (`id: tech:domain-model/review/runtime-orchestration-round-1-<your-agent-name>`, `status: draft`, `owner: <your domain>`, `version: 0.1.0`). Reply with at most 250 words: your position, interest, hard constraints, and your answers to the six conflicts in one line each.
