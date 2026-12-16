---
id: pt:catalog/contract/knowledge-graph-authoring
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/knowledge-graph-authoring
graph_nodes: [pt:capability/knowledge-graph-authoring]
sources:
  - pt:catalog/capability/knowledge-graph-authoring
  - pt:catalog/specification/knowledge-graph-authoring
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development other 17)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Knowledge graph authoring: capability contract

Promises the team, and everything that reads the product's knowledge graph (impact tracing, competency testing, generated views), that every concept node resolves to its catalog entry, every graph-only node names what defines it, and no graph change is merged without the validation checks and the Domain modeler's approval. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 17. The grouping of inputs and outputs, and the name "graph change", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The catalog's entries | The concepts the graph holds a node for, with their ids | Catalog stewardship & change control (Meaning approval, `pt:capability/meaning-approval`). Only entries whose meaning is approved become concept nodes (Product Ontology 2) | no | always |
| Domains, actors, roles and journeys | The model's elements to hold as nodes | Domain modeling & context mapping (same domain) | no | always |
| *Proposed.* Operations and permissions | What the product's operations and permissions are, for graph-only nodes | Contracts & MCP tool catalog (same domain). Open: graph-only node types are not agreed (open question 1) | no | open |
| The knowledge graph and catalog method | How meaning moves into the graph | Ontology engineering methods (Technical Team; row "ontology methods, coaching") | no | always |
| The validation tooling | The checks run on the graph | Ontology quality & validation tooling (Technical Team; row "ontology validation tooling") | no | always, before a change is put for approval |
| The Domain modeler's approval or decline | That the Domain modeler approves or declines a prepared graph change | Domain modeler | no | always, before a change is merged |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The graph change, prepared | Nodes and typed edges to add or change, not yet merged, with the result of the checks | Domain modeler | no |
| The knowledge graph | The product's nodes and typed edges, merged | Catalog stewardship & change control (for impact tracing and competency testing); Contract and tool curator | no |
| That a change is declined | The Domain modeler's decision not to merge a prepared change | Domain modeler | no |

## Preconditions

1. Before a concept node is added: the concept has an entry in the product's catalog (scenarios "A concept node is drawn from the catalog entry it stands for" and "The catalog's concepts only become concept nodes"; guide 8, step 18, item 1), and its meaning has been approved (scenario "A concept whose meaning is not approved gets no concept node"; steward survey, Product Ontology 2, decided 7 December 2026).
2. Before a graph change is merged: it has been checked with the validation tooling and the Domain modeler has approved it (scenarios "The graph change is checked before it is put for approval" and "A graph change stands only once the Domain modeler has approved it"; graph mode reason).

## Guarantees

1. No graph change is merged without the Domain modeler's approval; a declined change leaves the graph unchanged (scenario "A graph change stands only once the Domain modeler has approved it").
2. Each concept node has the same id as its catalog entry and resolves to it; nothing the catalog does not hold becomes a concept node (scenarios "A concept node is drawn from the catalog entry it stands for" and "The catalog's concepts only become concept nodes").
3. Each graph-only node names the concept or asset that defines it (scenario "A graph-only node names what defines it").
4. The result of the validation checks is before the Domain modeler when a change is put for approval (scenario "The graph change is checked before it is put for approval").
5. It changes no catalog entry and adds no meaning; the graph is authored from the catalog (guide 8, step 18, "Author the graph from the catalog"). No scenario.
6. A fault the checks find is recorded with the change and put before the Domain modeler, who weighs it under the team's decision rights; it stops the merge only where an approved standard makes the check blocking, or the team has adopted the check into its own pipeline as blocking (scenario "A fault found by the checks is a finding the Domain modeler weighs"; steward survey, Product Development other 17 and Product Ontology 10 as amended; confirmed as settling open question 3 on 10 December 2026).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A prepared graph change is to be merged and the Domain modeler has not approved it | `pt.not-ready.graph-change-not-approved` (*new*) | The graph is unchanged (guarantee 1) | Take the change to the Domain modeler |
| The Domain modeler declines a graph change | `pt.declined.graph-change-not-accepted` (*new*) | The change is not merged | Change it and put it again |
| *Proposed.* A prepared graph change is looked for and none exists | `pt.not-found.graph-change-not-found` (*new*) | Nothing is changed | Check which change is meant |
| A concept node is to be added and the catalog holds no entry for it | `pt.not-ready.concept-not-in-catalog` (*new*) | No concept node is added (guarantee 2) | Take the concept to the catalog first (Glossary drafting or another drafting capability, then Meaning approval) |
| A graph-only node names no concept or asset that defines it | `pt.not-ready.graph-only-node-source-missing` (*new*) | The node is not added (guarantee 3) | Name its defining concept or asset |
| *Proposed.* The validation tooling cannot be run on a graph change | `pt.provider-unavailable.graph-validation-tooling-unavailable` (*new*) | No result of checks is given; the change is not put for approval as checked | Restore the tooling and check again |
| The checks find a fault that an approved standard, or a check the team has adopted into its own pipeline as blocking, makes blocking | `pt.declined.blocking-check-failed` (existing) | The change is not merged (guarantee 6) | Correct the fault and check again |
| *Proposed.* A node or edge of a type not agreed for product graphs is to be added | `pt.undecided.product-graph-types-not-agreed` (*new*) | It is not added on an assumed type | Stop and raise the open question with the Technical Team (open question 1) |
| A concept whose meaning is not approved is to become a concept node | `pt.not-ready.proposed-entry-not-approved` | No concept node is added (precondition 1) | Put the meaning for approval first |

## Rules enforced

- No catalog policy or invariant. Guarantees 2 and 3 rest on guide 8, step 18 (how-to guide); guidelines rule 11 (*Proposed*) is shown only through the open questions.
- Precondition 2 and guarantee 1 rest on the accepted entry's Exceptions and the decided scenarios "A graph change stands only once the Domain modeler has approved it" and "The graph change is checked before it is put for approval".

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build`. All three are typed edges in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/knowledge-graph-authoring` | requires | `tech:capability/ontology-consistency-checking` | Precondition 2: the checks are run with the tooling that capability provides (graph relation "source of graph validation and consistency checks") |
| `pt:capability/knowledge-graph-authoring` | requires | `pt:capability/meaning-approval` | Stage 16 before stage 17; concept nodes wait for approved meaning (Product Ontology 2) |
| `pt:capability/knowledge-graph-authoring` | precedes | `pt:capability/contract-definition` | Stage 17 before stage 18. Order only |

## Links

- Capability entry: [`../capabilities/knowledge-graph-authoring.md`](../capabilities/knowledge-graph-authoring.md)
- Specification: [`../specifications/knowledge-graph-authoring.feature`](../specifications/knowledge-graph-authoring.feature)
- Rules: guide 8, step 18 (`guidelines/product-ontology/08-how-to-build.md`); guidelines rule 11 (*Proposed*)
- Decisions: steward survey, Product Ontology 2 and 10, Product Development other 17 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: `tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling` (Technical Team, for the validation tooling). The row "ontology methods, coaching" is carried by `tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`.

## Open questions

1. Node and edge types for product graphs not agreed (entry, open question 1).
2. *Decided* (Product Ontology 2): concept nodes wait for approved meaning (precondition 1). Candidate capabilities and roles as graph nodes are not covered by the decision.
3. *Decided* (Product Development other 17; Product Ontology 10 as amended; confirmed 10 December 2026): a fault blocks only where an approved standard says so or the team has adopted the check as blocking; otherwise it is a finding the Domain modeler weighs (guarantee 6). `pt.undecided.graph-validation-fault-handling` is no longer raised.
4. Whether a mismatch between graph edges and file links stops a change (entry, open question 4).
5. *Decided (approval rounds 3 and 4a, 15 December 2026):* the capability sits in Catalog stewardship & change control and the Domain modeler is accountable for it.
