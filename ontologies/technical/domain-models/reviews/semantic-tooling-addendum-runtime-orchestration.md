---
id: tech:domain-model/review/semantic-tooling-addendum-runtime-orchestration
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Addendum: a runtime orchestration architecture compared with the semantic-tooling migration

An addendum to [the semantic-tooling proposal and migration plan](semantic-tooling.md). It records how one outside architecture document compares with the plan and with the decisions already recorded for it. **It changes no decision and no wave.** The suggested next steps at the end are not decisions.

## The document compared

*Ontology-Driven AI Orchestration with Jev and Semantic Web Technologies*, version 2.0, a proposed architecture given to the main session by The Board on 12 December 2026. The document belongs to The Board, and at its request it is stored in the Technical Team's RAG as [`tech:rag/ontology-driven-ai-orchestration-v2`](../../rag/sources/architecture-proposals/ontology-driven-ai-orchestration-v2.md). Like everything in the RAG, it is evidence, not policy.

In short, it proposes a **runtime** system that answers user requests. An ontology is at its centre. A semantic decision model (Jev) makes bounded choices, such as which intent, capability or tool fits a request. An LLM is used only where reasoning is needed, and application code decides what may run. Around this it places Pydantic, SHACL, SPARQL, SWRL (an if-then rule language for OWL), an RDF store and a local Neo4j database. A publication pipeline, with versioned revisions, feeds the RDF store and Neo4j.

## Finding: it does not fit the plan we are executing

The two cover different things.

- **The migration plan** is build-time quality tooling for **this repository's organisation ontology**: Pydantic models for the files, an RDF export, SHACL shapes that take over the Python graph checks, and SPARQL competency queries. The ontology holds no instance data (no actual hires, no actual decisions), and nothing it describes is implemented (CLAUDE.md, Known gaps). On 12 December 2026, wave 8 has finished groups A to D, and group F may start.
- **The document** is a runtime architecture: request routing, LLM bypass, tool execution, tenant isolation, revision fencing. Nothing in this repository runs, and the plan builds no runtime.

Its aims (fewer LLM calls, choices bounded by the ontology, governed and testable decisions) fit Durion's aim of AI-native products, each built on a product ontology. But its place is a product's runtime, not this repository's build. Most of its examples (scheduled tasks, tasks at risk) are instance data, which only a product's own ontology would hold. Under the plan's scope (The Board, 11 December 2026), a Product Team decides for itself whether its product ontology uses this structure.

## Where it contradicts recorded decisions

| The document says | What is recorded | Where |
| --- | --- | --- |
| SWRL is a required capability, with a dedicated reasoner (its §1.1 and §3.6) | **SWRL is left out.** It needs OWL and a reasoner, and nothing we need is missing without it. Revisit only if a needed inference cannot be written as a SPARQL query or a SHACL rule | [semantic-tooling.md](semantic-tooling.md), "Answer" and "Order of work", item 7; accepted by The Board, 11 December 2026 |
| Local Neo4j is the main retrieval layer, filled from the RDF publication pipeline (§3.2) | **Neo4j is local only and never a gate.** It loads straight from `graph.yaml`, not from the RDF export. Whether its GPL licence is acceptable for local use is parked. *Since 12 December 2026:* Neo4j was named only for reference; an open-source tool with simpler licensing may replace it | "Neo4j's place"; Technical domain map, Decisions from review, 11 December 2026 (libraries) |
| Governed RDF/OWL files in version control are the source (§3.2) | **`graph.yaml` is the only authored source.** The RDF is generated and never committed | "What does not migrate, and why"; waves 5 and 6 |
| Capabilities link to operations and tools in the queryable layer and in Neo4j (§4.2, and its example shape) | **Tool-design facts stay private to the checks.** The competency queries and the Neo4j loader do not read them, they use no interface vocabulary (no MCP or OpenAPI terms), and no operation becomes a node in any `graph.yaml` | Technical domain map, Decisions from review, 12 December 2026 (the group F conditions) |
| Stable absolute IRIs (web-style identifiers) are needed now (§3.2.1) | **The base IRI stays a placeholder** until the export is shared outside this repository | Decision 4, 11 December 2026 |
| neosemantics (n10s, a Neo4j plugin for RDF) is an optional SHACL adapter (§3.2) | The plan advises against n10s SHACL: two SHACL engines over two shapes of the same data would give two reports to reconcile | "Neo4j's place". Close to the document, which also hedges; not a hard conflict |

Adopting the document's SWRL choice, or giving a graph database the role the document gives Neo4j, would mean The Board reopening the decisions of 11 and 12 December 2026. Which product fills the local graph tool's role is a separate question: The Board decided on 12 December 2026 that it need not be Neo4j (Technical domain map, Decisions from review).

## Where it agrees

These parts of the document match what the plan already does or decided:

- Pydantic checks single records at the boundary, and does not stand in for graph checks.
- SHACL starts as warnings, and a clean report is not proof that a rule is right.
- SPARQL runs from approved templates, never from free-form text (wave 7's templates per kind).
- Derived facts go into a separate named graph and never back into the source (`<BASE>/inferred`, "Derived edges").
- Open-world caution: a missing fact is not a negative fact, and a query with no answer does not prove that something is absent.
- Candidate finding is tested separately from choosing among candidates.

## Two points the comparison raises for our scripts

Facts from the scripts, for Knowledge Engineering to look at. Nothing was changed.

1. **A crash looks like a failing report.** `scripts/validate_shapes.py` exits 1 when a shape finds a violation. An uncaught error, such as a shapes file that does not parse, also exits 1. CI runs the step with `continue-on-error: true` (`.github/workflows/checks.yml`). So a broken run and a run with findings show the same result, and Governance's rule of "five clean runs in a row on `main`" depends on telling them apart. The document makes the same point (its §3.4): a validator failure or timeout is a different outcome from a nonconforming report, and neither is a success. There is no timeout either.
2. **The shapes run on the asserted graph only.** `validate_shapes.py` calls pySHACL with `inference="none"`, so no shape relies on derived facts. That matches the document's advice to say, for each shape, whether it runs before or after inference. It is not written down next to the shapes, and it is worth stating in `ontologies/_schemas/shapes/` before any shape reads `<BASE>/inferred`.

## What neither repository settles

Nothing in this repository describes Jev's interface, what its scores mean, its data handling or how it is deployed. The document itself asks for these to be verified before any adapter is built (its §11, item 5). They are open questions, not findings.

## Suggested next steps (not decisions)

- Keep the migration plan as it is. Do not fold this document into it.
- If the document is to be pursued, treat it as input to a product's runtime architecture, outside this repository, and decide there whether it needs SWRL, Neo4j or Jev.
- Ask `tech-knowledge-engineering` two things: whether a product runtime could later read our RDF export once the base IRI is fixed, and how to handle the two script points above.
