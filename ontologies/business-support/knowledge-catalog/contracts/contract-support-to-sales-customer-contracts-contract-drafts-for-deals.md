---
id: bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/contract-support
  to: pt:subdomain/sales-customer-contracts
  carries: contract drafts for deals
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/contract-support, pt:subdomain/sales-customer-contracts]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/contract-drafting, bss:catalog/specification/contract-drafting, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, bss:catalog/policy/legal-advice-from-third-party-expert-service]
---

# Contract support to Sales & customer contracts, contract drafts for deals: cross-domain contract

Promises a Product Team that asks for it a draft contract for its deal, on the deal facts it gave, with the deal staying its own.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Contract support | contract drafts for deals | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Sales & customer contracts | contract drafts for deals | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word it the same. Neither says what travels in each direction of "Two-way"; this contract reads it as the request and deal facts in and the draft back (*Proposed:* a reading, from the capability entry's "Starts when" and "Ends when").

## Owner

Contract support (Business Support Team, Legal) owns the meaning of the draft that is exposed. Sales & customer contracts (Product Team) is its customer and owns the deal. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved draft contract | A draft for the team's deal, not signed, drafted by the third-party expert service and approved by the Contract counsel | Open: yes where the counterparty or a named signatory is a person | Once the Contract counsel has approved the draft, after a request |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The contract request and the deal facts | What the contract is for, with whom, and the commercial terms the team wants | Open, as above | To start; no request, no draft |

## Permitted interactions

This is a **service the team requests**. It is never a routine approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Sales & customer contracts (Product Team) | Ask for a draft, or not; decide the deal and its commercial terms; ask for the draft to be changed | Treat a draft as a signed contract |
| Contract support | Draft, through the third-party expert service, and hand the approved draft back | Decide the deal or its commercial terms; sign; make a draft a condition of the team's deal beyond what the signature rule requires |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Draft contract | Business Support | |
| Deal facts | Business Support | |
| Delegated limits | Management | |
| Third-party expert service (legal) | Business Support | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The deal facts are not given | `bss.not-ready.contract-deal-facts-not-given` | Gives the deal facts, then asks again |
| A draft is asked for and none is approved | `bss.not-ready.contract-draft-not-approved` | Waits; asks the Contract counsel |
| A draft is to be treated as signed | `bss.not-permitted.signing-outside-signature-authority` | Takes the final contract to Signature routing, which checks that the team's own approval is on record and that every term is within the published standard terms (K-17; fourth open register C-01, P-41) |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | Open |

## Links

- Capability contracts on each side: [`contract-drafting.md`](contract-drafting.md); Product Team side: [`opportunity-management.md`](../../../product-team/knowledge-catalog/contracts/opportunity-management.md) (the contract request and the deal facts).
- Specifications: [`../specifications/contract-drafting.feature`](../specifications/contract-drafting.feature)
- Rules: [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Scope decisions, "Contract signature".

## Open questions

1. What each direction of "Two-way" carries is not stated in either map.
2. Whether the same link carries negotiation support and the preparation of notices, terminations and assignments, or only drafts. The row names drafts.
3. The Product Team's Purchasing & outside services has no row with Contract support, though its journeys use contract drafting for the team's own vendor contracts.
4. *Closed by Legal 1, bss-013 and R-02 (conflict 10; third open register R-02):* a customer contract on the standard terms is signed under delegated authority in Contract support by the Delegated contract signatory on Governance's list (`bss:capability/delegated-contract-signing`), and Sales & customer contracts receives the signed result.
5. Privacy requirements for a draft that names a person are not written (Privacy & data protection).
