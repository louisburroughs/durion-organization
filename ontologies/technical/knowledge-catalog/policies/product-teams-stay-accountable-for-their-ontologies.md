---
id: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [tech:domain/knowledge-engineering, tech:subdomain/ontology-quality-validation-tooling, tech:capability/ontology-coverage-measurement, tech:capability/pipeline-ontology-checks]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
---

# Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling

Draft. Not agreed until a steward approves it.

The Technical Team's Knowledge Engineering domain supplies methods and tooling for building and checking product ontologies. Each Product Team remains accountable for its own ontology. What Knowledge Engineering supplies is a service a team takes up by its own choice, not an approval gate.

## Statement

1. **Accountability stays with the Product Team.** Each Product Team remains accountable for its own ontology. Methods, tooling, measurements and coaching from Knowledge Engineering do not move that accountability.
2. **Methods and tooling, not execution.** Knowledge Engineering supplies methods and tooling. It does not change a product's ontology, and it runs nothing in production.
3. **Demonstrate, don't police.** Teams adopt what Knowledge Engineering supplies because it has shown its value. A measurement or check from Knowledge Engineering binds a team only where a standard approved in the Management Team's Standards subdomain says so.

## Where it comes from

- Technical Team domain map, Knowledge Engineering: "Methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology." (`ontologies/technical/domain-models/domain-map.md`).
- Technical Team domain map, purpose: "Practices and tooling, not execution. The Technical Team runs nothing in production." and "Demonstrate, don't police. ... Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding."
- Technical Team context map, domain coupling: "Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology." (`ontologies/technical/domain-models/context-map.md`).
- Product Team domain map: "each product's own ontology ... lives with the product and follows the product ontology guidelines" (`ontologies/product-team/domain-models/domain-map.md`).

## Standing of this entry

Draft. A policy, not an invariant: a recorded choice about how Durion divides the work between the Technical Team and the Product Teams, which a later decision could change. The domain maps it cites are themselves `status: draft`. It states no law.

The product-ontology guidelines (guide 6, "Quality and safeguards") say "The Technical Team provides tooling for these measures (ontology quality and validation tooling); the Product Team runs it." That rule is tagged *Proposed* there and is not restated here as settled.

## Not settled by this rule

- Whether, and with whose consent, the results a Product Team gets from running the tooling are shared back with the Technical Team (Technical journey map, *Assessing the ontology practice across products*, stage 1, gap: "sharing would be by consent, not a gate").
- How a failed ontology check bears on a Product Team's release decision (Product Team journey map, *Checking the ontology before a release*, stage 6, gap).
- Which quality measures, if any, are proposed as standards through Technical standards and approved in Standards.

## Governs

- [`../capabilities/ontology-coverage-measurement.md`](../capabilities/ontology-coverage-measurement.md)
- [`../capabilities/pipeline-ontology-checks.md`](../capabilities/pipeline-ontology-checks.md)
