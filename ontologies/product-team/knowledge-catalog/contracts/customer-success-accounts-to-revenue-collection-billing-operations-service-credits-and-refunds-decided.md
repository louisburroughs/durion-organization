---
id: pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/customer-success-accounts
  to: mgmt:subdomain/revenue-collection-billing-operations
  carries: Service credits and refunds the team has decided, to be issued through central billing
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/customer-success-accounts, mgmt:subdomain/revenue-collection-billing-operations]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/service-credit-and-refund-decisions
  - pt:catalog/specification/service-credit-and-refund-decisions
  - pt:catalog/contract/service-credit-and-refund-decisions
  - pt:catalog/policy/team-decides-service-credits-and-refunds
  - mgmt:catalog/contract/refund-and-credit-issuance
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-093)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-025, mgmt3-047, mgmt3-075, P-31, P-64)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
---

# Customer success & accounts to Revenue collection & billing operations, service credits and refunds decided: cross-domain contract

Promises Revenue collection & billing operations (Management Team) that each service credit or refund a Product Team passes on is one the team has decided, so that it can be issued through central billing as decided.

## Context-map link realized

- Product Team context map, section 4, Management Team: "Customer success & accounts | Service credits and refunds the team has decided, to be issued through central billing | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map: "Product Teams | Revenue collection & billing operations | Service credits and refunds the team has decided, to be issued through central billing | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same. The Management map names the other side as "Product Teams", the Product Team map as Customer success & accounts. Both give one direction only.

## Owner

Customer success & accounts (Product Team, Customer Experience) owns the meaning of the decided credit or refund, and so governs this contract. Revenue collection & billing operations is the other side and owns the issuing. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The decided credit or refund | That the team has decided a service credit or refund for a customer, and what it is; for a credit or refund above the team pricing limit, Governance's recorded exception travels with it (open register 3, mgmt3-047 (b)). *Proposed:* Open: what else it carries (open question 1) | *Proposed:* Open: yes where the customer is a person or a contact person is named | Once the Customer success partner has approved the decision (`pt:catalog/contract/service-credit-and-refund-decisions`, precondition 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The maps show nothing flowing back. Whether Revenue collection & billing operations tells the team that the credit or refund was issued, or that it failed, is Open (open question 2) | no | Open |

## Permitted interactions

An **agreed message** from a Product Team to the Management Team. It is not a request that is approved: the decision arrives as a fact (`mgmt:catalog/contract/refund-and-credit-issuance`, input "The decided credit or refund" and guarantee 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer success & accounts (Product Team) | Pass on each credit or refund it has decided | Pass on a recommendation no person has approved; issue a credit or refund itself; set, change or waive the team pricing limit |
| Revenue collection & billing operations (Management Team) | Issue the decided credit or refund through central billing and pass it on to the books | Approve, change or refuse the team's decision; issue a credit or refund no team has decided; apply a separate limit to credits and refunds |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Decided credit or refund | Management | In the glossary |
| Team pricing limit | Management; Product Team ("Team pricing limit (as the team uses it)") | *Proposed:* Draft value and measure for credits and refunds (open register 3, P-31, P-64); not yet published |
| Standard billing service | Management | Central billing runs through it |
| Service credit; Refund | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A credit or refund is to be issued and no team has decided it or passed it on | `mgmt.not-ready.credit-or-refund-not-decided` | Waits; the team decides it in Customer success & accounts and passes it on |
| A credit or refund is to be passed on and the decision is not approved | `pt.not-ready.credit-or-refund-decision-not-approved` | Nothing arrives; nothing is issued |
| Revenue collection & billing operations is asked to decide, change or refuse a credit or refund | `mgmt.not-permitted.credit-or-refund-decision-sits-in-product-team` | Takes it to the team's Customer success & accounts |
| The team is asked to issue the credit or refund itself | `pt.not-permitted.credit-or-refund-issued-through-central-billing` | Receives the decision and issues it |
| *Proposed.* It must be said whether the credit or refund is within the team pricing limit and the limit has no value or measure | `pt.undecided.credit-or-refund-against-pricing-limit` | Stops and raises the open question (open question 3) |
| The credit or refund is above the team pricing limit and Governance has recorded no exception for it | `pt.not-ready.above-limit-item-not-decided`, raised on both sides (open register 3, mgmt3-047 (b)); the Management code `mgmt.undecided.credit-or-refund-above-pricing-limit` is narrowed to "the limit has no value" until mgmt3-075's values are in force | Nothing is passed on or issued on the team's decision; the team sends a request to Governance (Above-limit price decision), and the credit or refund is passed on, with Governance's recorded exception, once the exception exists |

## Links

- Capability contracts on each side: [`service-credit-and-refund-decisions.md`](service-credit-and-refund-decisions.md); Management Team side: [`refund-and-credit-issuance.md`](../../../management/knowledge-catalog/contracts/refund-and-credit-issuance.md).
- Specifications: [`../specifications/service-credit-and-refund-decisions.feature`](../specifications/service-credit-and-refund-decisions.feature)
- Rules: [`../policies/team-decides-service-credits-and-refunds.md`](../policies/team-decides-service-credits-and-refunds.md)
- Decisions: Product Team domain map, Decisions from review, "Who owns what the team owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)?", "Which Product Team subdomain decides a service credit or refund for a customer?" and "Is there a separate delegated limit for service credits and refunds?" The Management domain map records the same decisions.

## Open questions

1. What the decided credit or refund carries (which customer, a credit or a refund, how much, the reason). Needs agreement from `mgmt-finance-investor-relations`.
2. Whether anything flows back: that the credit or refund was issued, failed or was returned. The Management contract proposes "That the credit or refund was issued" as shape only; no row carries it.
3. Whether the team pricing limit is checked on either side (*Issuing a service credit or refund*, stage 2, gap). The Management contract says the decision is not weighed again; a check against a published limit might still be wanted and no source says. What happens above it is settled (open register pt-022; Strategy & Governance 5; open register 2, Q-093, confirmed by The Board on 10 December 2026): a request to Governance, decided in Above-limit price decision as a recorded exception that does not change the limit; Revenue collection & billing operations applies the credit or refund once the recorded exception exists. Settled (open register 3, pt3-025 clarification B4, mgmt3-047 (b)): Governance's decision event is consumed by `approve-credit-or-refund-decision`, and the recorded exception reaches Revenue collection & billing operations together with the decided credit or refund, on this contract; no event goes straight from Governance to Refund and credit issuance. The team pricing limit now has a draft value and measure (open register 3, P-31 and P-64), not yet published.
4. *Settled* (Finance & Investor Relations 7): at a wind-down, unused prepayments are refunded by rule under the retirement decision; a discretionary credit is decided in Customer success & accounts and passed on on this message, or by Product portfolio management once the team is gone (not on this message).
5. Privacy requirements for a message that names a customer who is a person are not written (Privacy & data protection, Business Support Team).
