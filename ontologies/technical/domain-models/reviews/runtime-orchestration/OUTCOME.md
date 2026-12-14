---
id: tech:domain-model/review/runtime-orchestration-outcome
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Outcome of the Technical agents' consensus on the runtime orchestration proposal

**The Technical agents reached consensus in round 2 (13 December 2026), with no objection left.** Members: Knowledge Engineering, AI & Agent Engineering, Architecture & Standards, Delivery Practices & Tooling; Data Management & Security (Business Support) gave cross-team input, and every member says its four conditions are met. No facilitation or escalation was needed. Everything here is a **Proposal** until The Board confirms it and Standards approves the guideline wording. The members' own words are in `round-1/` and `round-2/`; the [ledger](LEDGER.md) records each position.

## Position changes in round 2 (each with new evidence)

| Member | Previous | Updated | New evidence |
| --- | --- | --- | --- |
| Delivery Practices | Exit codes 1 findings, 2 crash, 3 timeout | 0 passed, 1 findings, 2 could not run (timeouts and unsupported features under 2) | pySHACL already uses 3 for "feature not implemented" (research note, finding 23); `sh:conforms` is false on any warning (finding 3) |
| Knowledge Engineering | Operation and permission nodes in the product's graph | In their own generated named graph, which the product may publish or hold back | Data Management & Security's condition (permissions only, never holders); AI & Agent Engineering's separate-graph proposal |
| AI & Agent Engineering | Its own ten-item guide 5 section | One merged section of 12 items with Architecture & Standards' two items; accepts rule 26 with its clause | Constraints not seen in round 1: tooling optional for a product, no reliance on Jev (Architecture & Standards); point to Business Support's policies, not restate them (Data Management & Security) |

Architecture & Standards made no change; the merge is joint wording of its round-1 position.

## What the team proposes

### The six conflicts, for products (unanimous)

| Conflict | Team answer |
| --- | --- |
| (a) SWRL | Optional, only where a SPARQL CONSTRUCT or SHACL rule cannot express the inference; recorded in a decision record with its limits; results in a separate inferred graph. This repository's plan, which leaves SWRL out (semantic-tooling proposal, "SWRL: none", accepted by The Board on 11 December 2026), is unchanged. |
| (b) Graph store fed from the export | Allowed: read-only, rebuilt by the pipeline from the published export, pinned to a revision, never the source. Queries run with the caller's authorization and tenant scope; no personal data leaves the Product Team's environment. |
| (c) Authored source | Exactly one authored source; `graph.yaml` is the default. Where it is not RDF, the RDF is generated and never committed. |
| (d) Operation and permission nodes | Generated from OpenAPI and `permissions.yaml`, never hand-authored, into their own named graph released in the same revision. They name permissions only, never who holds them. This repository's tool-design facts stay private as decided. |
| (e) Stable IRIs | Required once anything outside the build reads the export; a changed IRI is a versioned breaking change. An IRI never contains personal data. |
| (f) n10s SHACL | One reference validator gives the result of record and the gate; the guidelines name the pattern, not a product. A second validator may run only as an extra report with parity tests on seeded faults, never as a gate. |

### Guideline wording (all *Proposed*)

1. **Guide 5:** one new section, *Runtime decisions over the ontology*, a reference pattern a Product Team may adopt, with 12 items (merged wording in `round-2/tech-ai-agent-engineering.md`, section 3.2, with Architecture & Standards' additions in `round-2/tech-architecture-standards.md`, item 2). It ends by pointing to Business Support's security, privacy and retention policies, which bind as they are.
2. **Guide 5 or 8:** a section *Publish the ontology as a revision* (Delivery Practices, `round-1/tech-delivery-practices-tooling.md`): generate, validate, switch one pointer, keep the last good revision on failure, roll back by switching back.
3. **Guide 8 step 16:** a catalog concept *Decision Definition* (`plk:decision-definition/<slug>` in the example), not a DDR and not an ADR; it cites its ADR; its thresholds are `configurable-policy` rules with no figure until evaluation supplies one (Knowledge Engineering, `round-1/tech-knowledge-engineering.md`).
4. **Guide 8 steps 10, 14, 18, 20, 21 and 22, and guides 3, 6 and 1:** the smaller additions in the members' round-1 files (mode limits in step 14; named graphs for derived and generated facts in step 18; evaluation sets in step 20; the feedback loop proposes, never changes, in step 21; the publication pipeline and ADRs in step 22).
5. **Check results:** the guidelines name three outcomes, *passed*, *findings*, *could not run*, not numbers.
6. **Rule 26 (*Proposed*):** all four members accept a one-line rule. Its wording differs slightly between members (see the choices for The Board).

### For this repository (Governance, not a guideline)

- The check scripts exit with 0 (passed), 1 (findings), 2 (could not run); CI sets a time limit and writes the result to the job summary; "five clean runs" counts only exit 0. Knowledge Engineering also accepts 3 for a time-out as a kind of "could not run", and asks that a findings run break the clean-run streak while a could-not-run neither counts nor breaks it.
- `ontologies/_schemas/shapes/README.md` and a header in each shapes file say the shapes run on the asserted graph only, with no inference.

## What is still open

- **Not written yet by Business Support:** the access policy, a data-handling policy for hosted AI providers (including where data may be processed), and how long agent logs are kept. The guidelines point to them; they do not invent them.
- **Evidence still missing** (research note, open points): Jev's licence and its vendor privacy terms read first-hand; pySHACL's SHACL-SPARQL coverage; a source defining "DL-safe" rules; six hosts not on the research allow-list.
- **The proposal's 15 open decisions** (its section 12): the members' sorting is in their round-1 files; most are "decide per product".
- **Step 4** (consistency review against the Established rules) runs on this wording before any guide changes.
