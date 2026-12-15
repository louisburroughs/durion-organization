---
id: pt:catalog/capability/knowledge-graph-authoring
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/knowledge-graph-authoring]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/_schemas/README.md
  - guidelines/product-ontology/08-how-to-build.md
  - guidelines/product-ontology/09-capabilities-and-roles.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2)
---

# Knowledge graph authoring

The team can build and keep its product's knowledge graph from its catalog: a node for each concept, graph-only nodes for states, operations, permissions and events, and the typed edges that answer the product's competency questions (graph description, meaning unchanged).

## Where it sits

Catalog stewardship & change control subdomain, Product Ontology domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Its accountable role is the Domain modeler, whose other capabilities sit in Domain modeling & context mapping; both subdomains are in the Product Ontology domain. It spans, per the graph:

- The Technical Team's Ontology engineering methods, "source of the knowledge graph and catalog method" (context-map row "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team").
- The Technical Team's Ontology quality & validation tooling, "source of graph validation and consistency checks" (row "Catalog stewardship & change control | ontology validation tooling | Into the Product Team"; the Technical Team's cross-domain contract `tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`).
- Contracts & MCP tool catalog, "source of operations and permissions as graph-only nodes" (same domain).
- Domain modeling & context mapping, "source of domains, actors, roles and journeys as nodes" (same domain).

## Roles

- Accountable: Domain modeler (`pt:role/domain-modeler`).
- Contributing: Catalog steward (`pt:role/catalog-steward`), "consistency between graph edges and catalog links"; Contract and tool curator (`pt:role/contract-and-tool-curator`), "operation and permission nodes".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Concept nodes derive from the catalog by rule and AI drafts the typed edges; a role holder reviews graph changes before they are merged."

## Starts when

- In `pt:journey/existing-product-ontology-build`, stage 17 ("Building of the knowledge graph"), after first meaning is approved (stage 16).
- Whenever the catalog gains or changes a concept the graph should hold ("build and keep", graph description; guide 8, step 18).

## Ends when

The graph change has been checked with the validation tooling and the Domain modeler has approved it, so it is merged into the product's knowledge graph (graph mode reason; guide 8, step 18, item 5).

## Exceptions

Settled by a source:

- A graph change the Domain modeler has not approved, or has declined, does not stand (graph mode reason).
- A concept the catalog does not hold gets no concept node: each concept node's id is its catalog entry's id, "so every node resolves to a file" (guide 8, step 18, item 1).
- A graph-only node names, in its sources, the concept or asset that defines it (guide 8, step 18, item 2).
- A concept whose meaning is not approved gets no concept node: concept nodes wait for approved meaning (steward survey, Product Ontology 2, decided 7 December 2026).
- A fault the validation tooling finds is a finding the Domain modeler weighs; it stops the merge only where an approved standard, or a check the team adopted into its own pipeline, makes it blocking (steward survey, Product Development other 17 and Product Ontology 10 as amended; confirmed as settling this question on 10 December 2026).

Not settled (open questions):

- The node and edge types guide 8 proposes for product graphs (`State`, `Event`, `Operation`, `Permission` and others) are not agreed with the Technical Team or added to the schema (journey gap, stage 17); until they are, whether graph-only nodes can be added at all is open.
- Whether candidate capabilities and roles may be nodes before agreement (the decision covers concept nodes only).

## Rules it depends on

No catalog policy or invariant governs it yet. It rests on:

- Guidelines rule 11 (*Proposed*): stable identifiers, typed relationships and recorded provenance.
- Guide 8, step 18 (how-to guide): node per concept, graph-only nodes with sources, edges for competency questions, graph and links consistent, validate. Its node and edge types are *Proposed*.
- Guide 9 and rule 20 (*Proposed*): candidate capabilities and roles as `Capability` and `Actor` nodes.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 17, Building of the knowledge graph (written for this one) |
| `pt:journey/initial-ontology-establishment` | 15, Building of the knowledge graph |

## Specification

[`../specifications/knowledge-graph-authoring.feature`](../specifications/knowledge-graph-authoring.feature)

## Contract

[`../contracts/knowledge-graph-authoring.md`](../contracts/knowledge-graph-authoring.md) (draft)

## Open questions

1. The node and edge types for product graphs are not agreed with the Technical Team or in the schema (journey gap on stage 17); graph-only nodes for states, operations, permissions and events wait on that.
2. *Decided for concept nodes (Product Ontology 2):* they wait for approved meaning. Still open: whether candidate capabilities and roles may be nodes before agreement, as guide 9 places them.
3. *Decided* (Product Development other 17; Product Ontology 10 as amended; confirmed 10 December 2026): a change with a fault may be approved with the fault recorded, unless an approved standard or a check the team adopted into its own pipeline makes it blocking (as in Catalog change control).
4. Guide 8 says an edge "should" have a link between the two files and a link "should usually" have an edge; whether a mismatch stops a change or is reported only is not decided.
5. *Decided (approval rounds 3 and 4a, 15 December 2026):* the capability sits in Catalog stewardship & change control and the Domain modeler is accountable for it.
