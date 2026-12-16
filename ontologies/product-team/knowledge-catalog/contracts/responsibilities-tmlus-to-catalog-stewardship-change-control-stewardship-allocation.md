---
id: pt:catalog/contract/responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/responsibilities-tmlus
  to: pt:subdomain/catalog-stewardship-change-control
  carries: Stewardship of each domain allocated as a responsibility, by role
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/responsibilities-tmlus, pt:subdomain/catalog-stewardship-change-control]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/ontology-bundle-setup
  - pt:catalog/specification/ontology-bundle-setup
  - pt:catalog/contract/responsibility-allocation
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-045, A4)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-035)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-15)
---

# Responsibilities & TMLUs to Catalog stewardship & change control, stewardship allocation: cross-domain contract

Promises Catalog stewardship & change control (Product Team, Product Ontology domain) the stewardship of each of the product's domains as the team allocated it, as a responsibility held by a role, so that the ontology bundle records each domain's steward as a role id and never as a named member. The link is between two domains of one team (Management and Product Ontology), so only an agreed message crosses. Written in the fourth open register (pt4-035) for a row drawn in the third (pt3-045, open question 4). The grouping of what crosses is *Proposed*.

## Context-map link realized

- Product Team context map, section 1, rows added by decisions: "Responsibilities & TMLUs | Catalog stewardship & change control | Stewardship of each domain allocated as a responsibility, by role | Open register 3, pt3-045 (ontology bundle setup, open question 4; 10 December 2026)" (`ontologies/product-team/domain-models/context-map.md`).
- The graph relates Ontology bundle setup to Responsibilities & TMLUs (`pt:catalog/contract/ontology-bundle-setup`, precondition 2).

## Owner

Responsibilities & TMLUs (Product Team, Management domain) owns the meaning of the allocation: which role holds the stewardship of each domain. Catalog stewardship & change control is its customer and records it. Who holds each role stays in the team's own records and does not cross (`pt:catalog/policy/team-keeps-its-own-tmlu-records`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The stewardship allocation | For each of the product's domains, the role that holds its stewardship, as a role id (`<prefix>:role/<slug>`) | no: a role id names no person; who holds the role stays in the team's own records | Once the team has allocated the stewardship (`pt:catalog/contract/ontology-bundle-setup`, precondition 2 and guarantee 9) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Open | The row runs one way; nothing is required back | no | Open |

## Permitted interactions

A **customer and supplier** link between two domains of the same team: an agreed message crosses, not a shared model. It is not an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Responsibilities & TMLUs | Allocate each domain's stewardship as a responsibility held by a role, and pass the allocation on by role | Pass on who holds a role, or any part of a member's TMLU |
| Catalog stewardship & change control | Record each domain's steward as a role id in the ontology bundle | Record a named member as a steward (`pt:catalog/contract/ontology-bundle-setup`, guarantee 9); allocate a stewardship itself; approve the bundle setup alone (it is the team's consensus decision, R-15) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Responsibility | Product Team | In the glossary |
| Ontology bundle | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A domain has no steward allocated | `pt.not-ready.domain-stewards-not-allocated` | Allocates the stewardship in Responsibility allocation; the bundle is not recorded as set up until then |
| A steward is offered as a named member rather than a role id | `pt.declined.steward-named-as-person` | Sends the role that holds the stewardship; keeps who holds it in the team's own records |

## Links

- Capability contracts on each side: [`responsibility-allocation.md`](responsibility-allocation.md) (allocating side, output "The stewardship allocation"); [`ontology-bundle-setup.md`](ontology-bundle-setup.md) (receiving side, input "The stewardship allocation").
- Specification: [`../specifications/ontology-bundle-setup.feature`](../specifications/ontology-bundle-setup.feature) (scenario "Each steward is recorded as a role").
- Rules: [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: third open register, pt3-045 open questions 2 and 4, conflict A4; fourth open register, pt4-035 and R-15.

## Open questions

1. Settled (approval round 6): `pt:catalog/contract/responsibility-allocation` lists the stewardship allocation among its outputs.
2. No event id is named, and no tool design emits or consumes one for this link.
3. Guide 8, step 2 (*Proposed*) still names a steward as a person (`human:<id>`); its rewording to a role id waits for Standards' approval with the CTO's agreement (fourth open register, tech4-065), and guide 8 is not edited until then.
