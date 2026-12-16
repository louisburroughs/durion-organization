---
id: pt:catalog/contract/sales-customer-contracts-to-contract-support-customer-contract-approval
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/sales-customer-contracts
  to: bss:subdomain/contract-support
  carries: contract drafts for deals
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [pt:subdomain/sales-customer-contracts, bss:subdomain/contract-support]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md
  - ontologies/management/domain-models/reviews/open-register-5/README.md
  - pt:catalog/capability/contract-signature-routing
  - pt:catalog/contract/contract-signature-routing
  - pt:catalog/contract/customer-terms-negotiation
  - bss:catalog/contract/signature-routing
---

# Sales & customer contracts to Contract support, the team's approval of a customer contract: cross-domain contract

Promises Business Support's Signature routing that the Product Team's own approval of a customer contract reaches it on record, with the contract it approves, so the one check can find it. Draft, written for the fifth open register (pt5-025, 11 December 2026). It is one message on an existing row, not a new row, and not an approval gate on the team: Signature routing checks only that the approval is on record, never how it was given.

## Context-map link realized

- Product Team context map, Business Support Team: "Sales & customer contracts | contract drafts for deals | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Business Support context map: "Contract support | contract drafts for deals, and advice on customer renewals | Two-way" (`ontologies/business-support/domain-models/context-map.md`).

Neither map names the approval in the row's wording. The fifth open register (pt5-025) places this message on that row; whether the row's wording should name it is the cartographer's to say (open question 1). Signature routing (`bss:capability/signature-routing`) sits in Contract support in the Business Support graph.

## Owner

Sales & customer contracts (Product Team, Go-to-Market) owns the approval and how it is given (fourth open register P-41; pt4-083), and so governs this contract as the side that exposes it. Contract support's Signature routing is its customer for the fact. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The team's approval of a customer contract, on record | That the contract was approved inside Sales & customer contracts as P-41 requires, and which contract it approves: by the Account executive alone for standard terms at published prices or within the agreed discount range; by the team's consensus (in the Team decision record) for a discount beyond that range within the team pricing limit, or a plan exception. It carries no value: no value of a customer contract is tested (C-01, fourth open register) | no | Once the approval is recorded (`pt:catalog/contract/customer-terms-negotiation`, guarantee 9; `pt:catalog/contract/contract-signature-routing`, guarantee 8) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The result of the one check | Whether the approval is on record and whether any term lies outside the published standard terms (`bss:catalog/contract/signature-routing`, guarantee 15 item 2) | no | After each check |

## Permitted interactions

An **agreed message** out of the Product Team, read by a Business Support service. It is not an approval gate on the team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Sales & customer contracts | Put the approval on record with the contract it approves; *Proposed:* withdraw it before signature | Send an approval for a contract the team has not approved as P-41 requires; state or ask for a check of the contract's value |
| Contract support (Signature routing) | Check that the approval is on record; return the check's result | Judge how the team approved, ask for more than P-41 requires, or approve the contract itself |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* The team's own approval of a customer contract | Product Team | Proposed here; not in a glossary yet |
| Published standard terms | Business Support | As Contract support publishes them; no context-map row carries them to Sales & customer contracts (routing contract, open question 5) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Routing is asked for and the approval P-41 requires is not on record (Product Team side) | `pt.not-ready.customer-contract-approval-not-recorded` | Nothing is routed; the team has the contract approved as P-41 says |
| A customer contract is put forward and the approval is not on record (Business Support side) | `bss.not-ready.required-signature-result-not-on-record` | Nothing is signed or sent on; the team puts the approval on record and asks again |

## Links

- Capability contracts on each side: [`contract-signature-routing.md`](contract-signature-routing.md), [`customer-terms-negotiation.md`](customer-terms-negotiation.md); Business Support side: [`../../../business-support/knowledge-catalog/contracts/signature-routing.md`](../../../business-support/knowledge-catalog/contracts/signature-routing.md).
- Specifications: [`../specifications/contract-signature-routing.feature`](../specifications/contract-signature-routing.feature)
- Decisions: fourth open register P-41 and C-01 (`ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md`); fifth open register pt5-025 (`ontologies/management/domain-models/reviews/open-register-5/README.md`).

## Open questions

1. Whether the row's wording in both maps should name the approval ("contract drafts for deals, and the team's approval on record"). Cartographer's to say; this contract changes no table.
2. Whether an event carries it, or Signature routing reads it from the team's record. No source says. Needs agreement from `bss-legal`, as the W row names it.
