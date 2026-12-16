---
id: pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/product-roadmap-improvement
  to: pt:subdomain/domain-modeling-context-mapping
  carries: scope changes
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/product-roadmap-improvement, pt:subdomain/domain-modeling-context-mapping]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/scope-change-initiation
  - pt:catalog/specification/scope-change-initiation
  - pt:catalog/contract/scope-change-initiation
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
---

# Product roadmap & improvement to Domain modeling & context mapping, scope changes: cross-domain contract

Promises Domain modeling & context mapping (Product Team, Product Ontology) that a scope change it receives from Product roadmap & improvement (Product Team, Product Evolution) has been confirmed by the Roadmap steward, and that it is a change to model, not a team decision or a decision on the product mandate. The link is inside one team but between two of its domains, so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Product roadmap & improvement | Domain modeling & context mapping | scope changes | A change of scope starts with the model" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, section 2, Between domains: "Product Evolution → Product Ontology | Customer–supplier | Scope changes and new proposals start with the model."

The graph gives the same link as Scope change initiation's relation to Domain modeling & context mapping, "destination of scope changes to model", and Scope change modeling's relation to Product roadmap & improvement, "source of scope changes".

## Owner

The meaning of "scope change" sits in Product roadmap & improvement (Product Team, Product Evolution), which is the providing side of this contract. Domain modeling & context mapping is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The confirmed scope change | A change found to alter what the product covers, with the comparison behind it, confirmed by the Roadmap steward | *Proposed:* no (*Proposed*: stated by kind; whether a stated need behind it can identify a customer or a person is not recorded) | Once the Roadmap steward has confirmed it (`pt:catalog/contract/scope-change-initiation`, guarantees 1 and 2) |

What a scope change must hold is Open (question 1).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Open | The row shows nothing flowing back. Scope change initiation compares the candidate with the domain model and the graph names the Domain modeler as a contributor; no row carries the model to Product roadmap & improvement (question 2) | no | Open |

## Permitted interactions

An **agreed message** between two domains of one team (Customer–supplier).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product roadmap & improvement (Roadmap steward) | Hand on scope changes the Roadmap steward has confirmed | Hand on a flag that has not been confirmed; present a scope change as the team's decision or as a decision on the product mandate (capability contract, guarantees 2 and 5) |
| Domain modeling & context mapping | Start the modelling of the change (Scope change modeling) | Treat the scope change as an agreed model or approved meaning (agreed models are recorded only through Catalog stewardship & change control, context map "agreed model"); change the roadmap through modelling |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Scope change | Product Team | In the glossary (candidate term); where the line falls is not defined |
| Existing product scope | Product Team | In the glossary; how the scope is stated is not recorded |
| Improvement (to the product) | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A flagged scope change is offered before the Roadmap steward has confirmed it | `pt.not-ready.scope-change-not-confirmed` | Does not model from it |
| *Proposed.* A scope change is looked for and none has been handed on | `pt.not-found.scope-change-not-found` | Waits, or asks the Roadmap steward |
| *Proposed.* It cannot be said whether the change is inside or outside the existing scope | `pt.undecided.new-product-scope-boundary` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`scope-change-initiation.md`](scope-change-initiation.md); [`scope-change-modeling.md`](scope-change-modeling.md).
- Specifications: [`../specifications/scope-change-initiation.feature`](../specifications/scope-change-initiation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: decisions from the steward survey, Product Evolution 1 and 16; Product Ontology 13 (through the capability contract)

## Open questions

1. What a scope change must hold before it is handed on (for example the comparison with the model, the candidate's origin).
2. Whether anything flows back: the domain model and the Domain modeler's input to the comparison, and the modelled change for the check against the product mandate (journey stage 3). The map shows one direction only. Needs agreement from `pt-product-ontology`.
3. Whether a handed-on scope change can be withdrawn, and what becomes of modelling already started.
4. Whether scope changes are pushed when confirmed or read when modelling starts.
