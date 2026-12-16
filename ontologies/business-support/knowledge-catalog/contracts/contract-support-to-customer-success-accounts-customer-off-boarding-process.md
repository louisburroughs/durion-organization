---
id: bss:catalog/contract/contract-support-to-customer-success-accounts-customer-off-boarding-process
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/contract-support
  to: pt:subdomain/customer-success-accounts
  carries: The customer off-boarding process the team carries out
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/contract-support, pt:subdomain/customer-success-accounts]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/off-boarding-process-development, bss:catalog/specification/off-boarding-process-development, pt:catalog/policy/team-carries-out-customer-off-boarding, pt:catalog/contract/customer-off-boarding, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 13)"]
---

# Contract support to Customer success & accounts, the customer off-boarding process: cross-domain contract

Promises a Product Team the current customer off-boarding process to carry out when a customer's subscription ends. The team carries the off-boarding out; Contract support develops the process and carries out and approves nothing.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Contract support | The customer off-boarding process the team carries out | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Customer success & accounts | The customer off-boarding process the team carries out | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word it the same. Both give one direction only (out of Business Support); neither carries feedback from a team that carried the process out back to Contract support (open question 1).

## Owner

Contract support (Business Support Team, Legal) owns the meaning of the off-boarding process that is exposed. Customer success & accounts (Product Team) is its customer and carries out the off-boarding (Decisions from review, "Which subdomains hold customer off-boarding in each team?"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published off-boarding process | The current process a Product Team carries out when a customer's subscription ends | no | Once a person holding the Contract counsel role has published it. None is written yet |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Feedback from teams that carried the process out | How the process works in use | Open: yes where it names a customer or a person | When a revision rests on it. Open: the row is one-way and does not carry it (open question 1) |

## Permitted interactions

Both kinds, by part (decided 7 December 2026, Legal 13): the data rules, legal holds and contract obligations inside the process are **published constraints with help to meet them**, which bind the team; the rest of the process is a **service** the team may depart from with a recorded reason. At each ending the team reads the published process; it is not developed again. It is never a routine approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer success & accounts (Product Team) | Read the current process; ask for help with it; carry out the off-boarding of its customer; depart from a part that is not a data rule, a legal hold or a contract obligation, recording its reason | Treat the process as an approval or a refusal of an off-boarding; depart from a data rule, a legal hold or a contract obligation |
| Contract support | Publish the process and its revisions, and explain them | End a subscription, close an environment or handle customer data; approve or refuse an off-boarding; set a data rule; make its sign-off a step of the team's off-boarding |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Off-boarding process | Product Team | Business Support's glossary holds it with the same meaning |
| Customer off-boarding | Product Team | |
| Data rules (for customer off-boarding) | Business Support | The Product Team glossary holds "Data rules (for off-boarding)" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The process is asked for and none is published | `bss.not-found.no-off-boarding-process-published` | Asks Contract support; prepares no case on an assumed process |
| The team asks for its off-boarding to be carried out, approved or refused | `bss.declined.off-boarding-carried-out-by-the-product-team` | Carries it out and decides itself |
| The team departs from a binding part of the process (a data rule, a legal hold or a contract obligation) | `bss.not-permitted.departure-from-binding-off-boarding-part` (replaces `bss.undecided.departure-from-off-boarding-process`) | Follows the binding part; departs only from the rest, recording its reason |
| *Proposed.* Feedback is to come back | `bss.undecided.contract-support-handover-message` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`off-boarding-process-development.md`](off-boarding-process-development.md); Product Team side: `pt:catalog/contract/customer-off-boarding` (precondition 2 and guarantee 1).
- Specifications: [`../specifications/off-boarding-process-development.feature`](../specifications/off-boarding-process-development.feature)
- Rules: [`../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md`](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md)
- Decisions: Business Support domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?" and "Which subdomains hold customer off-boarding in each team?"

## Open questions

1. The row is one-way. The graph names "feedback on how the process works in use" from Customer success & accounts, and `bss:journey/customer-off-boarding-process-development`, stage 6, collects it; no row carries it back.
2. *Closed by Legal 13:* the data rules, legal holds and contract obligations inside it bind; the rest is a service. The Product Team's contract follows it (`pt:catalog/contract/customer-off-boarding`, guarantee 1). Where the team records its reason is open.
3. The row ends in Customer success & accounts. The decision names DevOps and Pricing & subscriptions for steps of the process; no row carries the process to either. Needs agreement from `pt-product-development` and `pt-go-to-market`.
4. Where the process is published: the journey uses service catalog publication, and no row links Contract support to Service catalog & service levels.
