---
id: bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/contract-support
  to: pt:subdomain/customer-success-accounts
  carries: Advice on what a contract obliges when a service credit or refund is considered
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/contract-support, pt:subdomain/customer-success-accounts]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/contract-obligation-advice, bss:catalog/specification/contract-obligation-advice, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog]
---

# Contract support to Customer success & accounts, advice on what a contract obliges: cross-domain contract

Promises a Product Team that considers a service credit or refund, and asks, written advice on what the customer contract obliges, with the decision staying the team's own.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Contract support | Advice on what a contract obliges when a service credit or refund is considered | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Customer success & accounts | Advice on what a contract obliges when a service credit or refund is considered | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word it the same. Both give one direction only (out of Business Support); neither says how the team's question and the signed contract reach Contract support (open question 1).

## Owner

Contract support (Business Support Team, Legal) owns the meaning of the advice that is exposed. Customer success & accounts (Product Team) is its customer and owns the decision on the credit or refund. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved written advice | What the signed customer contract obliges Durion and the customer to do on the point asked, read by the third-party expert service and approved by the Contract counsel | Open: yes where the customer is a person or a contact is named | Once the Contract counsel has approved the advice, after a question |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's question | That a service credit or refund is considered, and what the team asks about the contract | Open, as above | To start; no question, no advice |
| The signed customer contract | The contract the question is about | Open, as above | To start. Open: it is held in Sales & customer contracts, and no row carries it to Contract support (open question 1) |

## Permitted interactions

This is a **service the team requests**. It is never a routine approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer success & accounts (Product Team) | Ask for advice, or not; decide the service credit or refund within the team pricing limit, with or without the advice | Treat the advice as a decision, an approval or a refusal |
| Contract support | Have the contract read by the third-party expert service and give the approved advice | Decide, approve or refuse a credit or refund; advise on its financial effect (that sits in Pricing, budgeting & expense advisory); make its advice a condition of the team's decision |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team pricing limit | Business Support | Credits and refunds fall under it |
| Third-party expert service (legal) | Business Support | |
| Contract obligation advice | Business Support | |
| Signed contract | Business Support | Business Support's and the Management Team's glossaries hold it |
| Service credit; Refund (to a customer) | Product Team | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The question is not stated | `bss.not-ready.contract-question-not-stated` | States it, then asks again |
| The signed contract is not provided | `bss.not-ready.signed-contract-not-provided` | Has it provided from the contract register, then asks again |
| Advice is asked for and none is approved | `bss.not-ready.obligation-advice-not-approved` | Waits; asks the Contract counsel |
| The team asks for the credit or refund to be decided | `bss.declined.obligation-advice-decides-nothing` | Decides itself |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | Open |

## Links

- Capability contracts on each side: [`contract-obligation-advice.md`](contract-obligation-advice.md); Product Team side: [`service-credit-and-refund-decisions.md`](../../../product-team/knowledge-catalog/contracts/service-credit-and-refund-decisions.md).
- Specifications: [`../specifications/contract-obligation-advice.feature`](../specifications/contract-obligation-advice.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)
- Decisions: Business Support domain map, Decisions from review, "Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Is there a separate delegated limit for service credits and refunds?"

## Open questions

1. The row is one-way. How the question reaches Contract support (the service catalog's request intake is the journey's stage 1) and how the signed contract reaches it from Sales & customer contracts are not carried by a row.
2. The row covers a service credit or refund only. Advice on the same contract for any other reason (a renewal, an ending, a dispute) and advice on vendor contracts have no row.
3. Whether this advice and the advice on the financial effect (Pricing, budgeting & expense advisory, its own row) reach the team as one joint answer (`bss:journey/contract-obligation-question`, stage 4, "Joint advice") or as two.
4. Privacy requirements for advice that names a person are not written (Privacy & data protection).
