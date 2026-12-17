---
id: tech:domain-model/review/tool-implementation-spec-round-3-tech-architecture-standards
status: draft
owner: Technical Team (Architecture & Standards)
version: 0.1.0
---

# Round 3: Architecture & Standards answers O4

## Answer

**O4: I accept.** Bindings leave the product's authored graph. Each binding version stays an entry in the register of recommended components (my round 1 P2), and the link from a generated file to a semantic id stays in the traceability manifest (DPT-G18). The graph edges I asked for are **generated** from those two sources into a **separate named graph**, released with the revision and outside the business, data and UI layers. That is the second removal condition KEN offered (round 2, `tech-knowledge-engineering.md`, objection O1).

## Why I accept, and why no hard constraint stops me

- **What I needed was the impact query, not the node in the authored graph.** In round 2 I asked for `Binding` as a node so the ontology could answer "which capabilities does binding v2 realize" and "which operations or views does a new binding version touch" (round 2, `tech-architecture-standards.md`, KEN section). A generated named graph, released with the same revision, answers both: a query can read the product graph and the binding graph together. So my reason for the node survives KEN's condition.
- **KEN's objection rests on rules I proposed myself.** Rule 27 (a product's stack is a binding, not a rule) and EXI-G21 (no technology names in the business, data or UI layers) are mine or have my consent. A `Binding` node with Go or Angular names in the authored graph would break both. I have no source that requires bindings in the authored graph.
- **One authored source per fact (rule 25).** The register and the traceability manifest are already where a binding version, its stack and its file-to-id links are written. Generating the named graph from them keeps each fact written once. It also meets AAE's round 2 condition ("no fact in both"), and points the same way as my own O1: stack names live in the binding record, not in the tool design or the graph.

## What changes in my round 2 position

| Item | Round 2 | Now |
| --- | --- | --- |
| `Binding` | A node type in a product's graph | A register entry; a generated resource in the binding named graph only |
| `binds` (Binding to Operation or View) | An edge in a product's graph | A generated edge in the binding named graph, built from the traceability manifest |
| `supersedes` (between Binding versions) | An edge in a product's graph | A generated edge in the binding named graph, built from the register's version history |
| `Archetype` and `follows_archetype` | Node and edge | Unchanged (not objected to; an archetype names no technology) |
| P5 example id `sg:binding/go/1.0.0` | A graph node id | The register entry's id, used as the subject in the binding named graph |

## Proposals

- **The binding named graph.** One graph per product revision, for example `<revision>/bindings`, generated, never hand-edited, holding only binding versions, their `binds` and `supersedes` edges and the stack field. It builds on rule 25 (an RDF export by a published mapping) and KEN's removal condition. To adopt it, KEN decides the graph's name and mapping, and DPT decides where the generator sits in the pipeline (this ties to O3, the generator split). The technology-name check (EXI-G21) treats this graph as a binding, like AAE's template rule for the `binding` block.
- **Example in guide 5 and 8.** The SilverGraph example shows the register entry `sg:binding/go/1.0.0` on a `build` capability (AAE's round 2 fix), and one query that joins it to the product graph, instead of a node in `graph.yaml`.

## Open questions and knock-on effects

- Whether competency queries and the graph tool load the binding named graph by default or only on request is KEN's choice; this repository's own export (`scripts/export_rdf.py`, `scripts/graph_store.py`) is not affected, since SilverGraph has no bindings yet.
- No change to a journey's stages, a capability's owner or a specification's outcome. Nothing goes to the steward from this objection.
