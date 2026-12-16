---
id: pt:catalog/contract/sales-customer-contracts-to-customer-success-accounts-new-accounts
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/sales-customer-contracts
  to: pt:subdomain/customer-success-accounts
  carries: new accounts
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/sales-customer-contracts, pt:subdomain/customer-success-accounts]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/new-account-handover
  - pt:catalog/specification/new-account-handover
  - pt:catalog/contract/new-account-handover
  - pt:catalog/policy/team-keeps-its-customer-contract-register
---

# Sales & customer contracts to Customer success & accounts, new accounts: cross-domain contract

Promises Customer success & accounts (Product Team, Customer Experience) that each customer the team wins reaches it as a new account with its agreed terms. The link is inside one team but between two of its domains (Go-to-Market and Customer Experience), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Sales & customer contracts | Customer success & accounts | new accounts | A sale starts a customer relationship" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the capability's relation to Customer success & accounts: "destination of the new account".

## Owner

Sales & customer contracts (Product Team, Go-to-Market) owns the meaning of "new account" as it is handed over, and so governs this contract. Customer success & accounts is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The new account and its agreed terms | That a customer relationship starts, and the terms the confirmed register entry holds | *Proposed:* Open: no where the customer is an organization and no contact person is named; yes otherwise | Once the customer is won and its register entry is confirmed (`pt:catalog/contract/new-account-handover`, preconditions 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The map shows nothing flowing back. Whether Customer success & accounts confirms receipt, or returns a handover it finds incomplete, is Open (question 1) | no | Open |

## Permitted interactions

An **agreed message** between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Sales & customer contracts | Hand over each new account with the agreed terms the register holds | Hand over a customer that is not won, or terms from a proposed register entry; change a term by the handover |
| Customer success & accounts | Receive the new account and start the relationship; *Proposed:* review the handover afterwards | Change the agreed terms on receipt; a renewal, expansion or change of terms goes back to be agreed and signed |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| New account | Product Team | In the glossary |
| Agreed commercial terms | Product Team | In the glossary |
| Customer contract register | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A new account is looked for and no handover is recorded | `pt.not-found.new-account-handover-not-found` | Checks with the Account executive whether the customer was won |
| The customer is not won | `pt.not-ready.customer-not-won` | Waits; nothing is handed over |
| Only a proposed register entry exists | `pt.not-ready.register-entry-not-confirmed` | Waits; terms are not handed over from a proposed entry |
| A term is to be changed by the handover or on receipt | `pt.not-permitted.handover-changes-no-terms` | Takes the change to Customer terms negotiation |

## Links

- Capability contracts on each side: [`new-account-handover.md`](new-account-handover.md); Customer success & accounts side: none written yet.
- Specifications: [`../specifications/new-account-handover.feature`](../specifications/new-account-handover.feature)
- Rules: [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md)
- Decisions: Product Team `decisions-steward-survey.md` (Go-to-Market 3); second open register Q-134 (`ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md`)

## Open questions

1. Whether anything flows back: a confirmation of receipt, or a handover returned as incomplete. The map shows one direction only. Needs agreement from `pt-customer-experience`.
2. Settled in part: a customer is won when its signed contract is recorded in the register (second open register, Q-134), and an active subscription is not a condition (Go-to-Market 3). Still open: the fixed trigger that starts the handover (capability entry, open question 1).
3. Whether the same message also goes to Customer onboarding & education: no context-map row carries it.
4. How a self-service customer reaches Customer success & accounts.
