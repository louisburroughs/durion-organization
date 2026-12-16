---
id: pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work
status: accepted
steward: pt:role/onboarding-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/customer-onboarding-education
  to: pt:subdomain/product-engineering
  carries: "Integration work for a new customer's setup"
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/customer-onboarding-education, pt:subdomain/product-engineering, pt:capability/customer-onboarding, pt:capability/customer-integration-building]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education
  - pt:catalog/contract/customer-onboarding
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 10)
---

# Customer onboarding & education to Product engineering, integration work: cross-domain contract

Promises Product engineering (Product Team, Product Development domain) that an integration request it receives from Customer onboarding & education (Customer Experience domain) states the integrations a customer's setup calls for, recorded by the Onboarding specialist, and that Customer onboarding & education keeps leading the setup and its acceptance. The link is inside one team but between two of its domains, so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Customer onboarding & education | Product engineering | Integration work for a new customer's setup | Customer onboarding & education leads customer-specific setup; Product engineering does the integrations" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the capability's relation to Product engineering: "the integrations of a customer-specific setup" (`pt:capability/customer-onboarding` relates_to `pt:subdomain/product-engineering`). The work is done in Customer integration building (`pt:capability/customer-integration-building`: "Building the integrations that a new customer's customer-specific setup calls for"), whose contract is [`customer-integration-building.md`](customer-integration-building.md).

## Owner

Customer onboarding & education (Product Team, Customer Experience) owns the meaning of the integration request: which integrations the customer's setup calls for, on its agreed terms. It is the row's "From" side and leads customer-specific setup ([policy](../policies/customer-specific-setup-led-in-customer-onboarding-education.md)). Product engineering is its customer and owns the integrations and how they are built. The providing ("From") side stewards this contract, and a change needs the consent of Product engineering's agent (The Board, approval round 6, 16 December 2026). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The integration request | The integrations a customer's setup calls for, and with what the customer uses | *Proposed:* no, as *Proposed*; Open where a customer's technical contact is named | Once the Onboarding specialist has recorded the onboarding plan and setup requirements (`pt:catalog/contract/customer-onboarding`, precondition 2 and guarantee 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The integrations built | That the integrations asked for are in place for the customer | no | Before the setup is put to the customer for acceptance (`pt:catalog/contract/customer-onboarding`, precondition 3). An integration is handed back only after the Product engineer role has approved it and DevOps has deployed it through Release deployment (steward survey, Product Development 9) |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team. It is not an approval gate: Customer onboarding & education does not approve how an integration is built.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer onboarding & education (Onboarding specialist) | State the integration request; lead and arrange contact with the customer's people; receive the integrations built; put the setup to the customer for acceptance | Build an integration itself; put the setup to the customer before the integrations asked for are handed back |
| Product engineering (Product engineer) | Build the integrations asked for, connect to the customer's systems on its own external-party row through an anti-corruption layer, and hand the integrations back once approved by the Product engineer role and deployed by DevOps through Release deployment (steward survey, Product Development 9 and 10) | Lead the setup or record the customer's acceptance (policy); reach the customer's people other than through Customer onboarding & education. *Proposed:* Open: whether it may build an integration no request states |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Integration request | pt | In the Product Team glossary (proposed name) |
| Customer-specific setup | pt | In the Product Team glossary (domain-map wording) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* An integration is to be built and no integration request has been stated | `pt.not-ready.integration-request-not-stated` | Has the Onboarding specialist state the request |
| The setup is to be put for acceptance and an integration asked for has not been handed back | `pt.not-ready.setup-not-handed-back` | Customer onboarding & education waits for the hand-back |
| Customer onboarding & education is asked to build an integration itself | `pt.not-permitted.setup-part-done-in-devops-or-product-engineering` | Asks it of Product engineering over this contract |

## Links

- Capability contracts on each side: Customer onboarding & education: [`customer-onboarding.md`](customer-onboarding.md). Product engineering: [`customer-integration-building.md`](customer-integration-building.md).
- Specifications: [`../specifications/customer-onboarding.feature`](../specifications/customer-onboarding.feature)
- Rules: [`../policies/customer-specific-setup-led-in-customer-onboarding-education.md`](../policies/customer-specific-setup-led-in-customer-onboarding-education.md)
- Decisions: Product Team domain map, Decisions from review, "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)?"

## Open questions

1. *Settled (The Board, 16 December 2026, approval round 6):* the providing side stewards it; a change still needs Product engineering's consent.
2. Settled (steward survey, Product Development 9): an integration is approved by the Product engineer role and deployed by DevOps through Release deployment before it is handed back.
3. What the integration request must hold. How Product engineering reaches the customer is settled in part (Product Development 10): contact with the customer's people is led and arranged by Customer onboarding & education, and Product engineering connects to the customer's systems on its own external-party row (the row itself is for the context map to carry; not checked here).
4. The row speaks of "a new customer's setup"; whether it also carries the additional setup of an expanded account (`pt:journey/account-expansion`, stage 4) is not recorded. An expansion goes through setup only when it needs it (steward survey, Customer Experience 2 and Go-to-Market 15).
