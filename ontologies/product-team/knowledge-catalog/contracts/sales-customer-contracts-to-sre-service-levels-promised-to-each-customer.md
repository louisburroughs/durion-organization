---
id: pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/sales-customer-contracts
  to: pt:subdomain/sre
  carries: Service levels promised to each customer
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/sales-customer-contracts, pt:subdomain/sre]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/customer-contract-register
  - pt:catalog/specification/customer-contract-register
  - pt:catalog/contract/customer-contract-register
  - pt:catalog/policy/team-keeps-its-customer-contract-register
---

# Sales & customer contracts to SRE, service levels promised to each customer: cross-domain contract

Promises SRE (Product Team, Product Development) that the service levels it monitors against are the ones promised to each customer in a confirmed entry of the contract register. The link is inside one team but between two of its domains (Go-to-Market and Product Development), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Sales & customer contracts | SRE | Service levels promised to each customer | SRE monitors against the promised levels kept in the contract register" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the capability's relation to SRE: "reading of the promised service levels to track reliability against them". The row of the same name to Pricing & subscriptions stays inside the Go-to-Market domain and has no contract of its own.

## Owner

Sales & customer contracts (Product Team, Go-to-Market) owns the meaning of "service levels promised to each customer", by decision (Product Team domain map, Decisions from review, "Which Product Team subdomain keeps the record of service levels promised to customers?"). SRE is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The service levels promised to each customer | The promised service levels in the confirmed entries of the contract register, by customer | *Proposed:* Open: no where the customer is an organization; yes where a customer is a person | Once the Account executive has confirmed the entry (`pt:catalog/contract/customer-contract-register`, guarantees 1, 2 and 4) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The map shows nothing flowing back. Whether SRE reports reliability against the promised levels to Sales & customer contracts, or says whether a level can be met before it is promised, is Open (question 1) | no | Open |

## Permitted interactions

An **agreed message** between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Sales & customer contracts | Make the promised service levels of confirmed entries available, and the changed levels when a contract is amended or ends | Give levels from a proposed entry that is not confirmed, or from a contract that is not signed |
| SRE | Read the promised service levels and monitor the product's reliability against them | Change an entry or a promised level; keep its own record of what was promised |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Promised service level | Product Team | In the glossary. What it consists of is not defined |
| Customer contract register | Product Team | In the glossary |
| Service level | Business Support | A different thing: what a team can expect of a Business Support service. The two must not be read as one |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The register holds no entry for the customer | `pt.not-found.customer-contract-not-in-register` | Checks with the Account executive whether a contract was signed and entered |
| Only a proposed entry exists that is not confirmed | `pt.not-ready.register-entry-not-confirmed` | Waits; a proposed entry is not what was promised |
| *Proposed.* It must be known what a promised service level holds | `pt.undecided.register-entry-content` | Stops and raises the open question (question 2) |

## Links

- Capability contracts on each side: [`customer-contract-register.md`](customer-contract-register.md); SRE side: [`reliability-monitoring.md`](reliability-monitoring.md).
- Specifications: [`../specifications/customer-contract-register.feature`](../specifications/customer-contract-register.feature)
- Rules: [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md)
- Decisions: Product Team domain map, Decisions from review, "Which Product Team subdomain keeps the record of service levels promised to customers?"

## Open questions

1. Whether anything flows back from SRE: measured reliability against the promised levels (needed for service credits, which Customer success & accounts decides), or a view on whether a level can be met before it is promised. The map shows one direction only. Needs agreement from `pt-product-development` and `pt-customer-experience`.
2. What a promised service level consists of is not defined anywhere.
3. Whether SRE is told when a promised level changes or reads on its own schedule.
