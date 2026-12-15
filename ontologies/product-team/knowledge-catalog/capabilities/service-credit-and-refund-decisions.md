---
id: pt:catalog/capability/service-credit-and-refund-decisions
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/service-credit-and-refund-decisions]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts; Decisions from review, credits and refunds, the team pricing limit, Business Support's advice)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-decides-service-credits-and-refunds
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges
  - mgmt:catalog/contract/refund-and-credit-issuance
  - pt:catalog/contract/budget-tracking-and-variance
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03, P-17)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-056, pt4-057)
---

# Service credit and refund decisions

Deciding whether a customer receives a service credit or refund, within the team pricing limit, and passing the decision to central billing to issue. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Customer success & accounts subdomain, Customer Experience domain, Product Team: "Also deciding service credits and refunds within the team pricing limit" (domain map). (A subdomain says where the responsibility lives; it does not act.) By decision, Revenue collection & billing operations (Management Team) issues the credit or refund through central billing, Contract support (Business Support Team) advises on what the contract obliges, and Pricing, budgeting & expense advisory (Business Support Team) advises on the financial effect ([credit and refund rule](../policies/team-decides-service-credits-and-refunds.md)).

## Roles

- Accountable: Customer success partner (`pt:role/customer-success-partner`).
- Contributing: Support specialist (`pt:role/support-specialist`): "Case facts behind a credit or refund request".
- In the journeys, the Contract counsel (`bss:role/contract-counsel`), the Service credit financial advisor (`bss:role/service-credit-financial-advisor`) and the Billing operations specialist (`mgmt:role/billing-operations-specialist`) act in the capabilities this one calls on or hands to.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can assess the case and recommend within the pricing limit, but giving up revenue needs an accountable person's approval.

## Starts when

A customer asks for a credit or refund, or a missed service level or complaint suggests one is owed (*Deciding a service credit or refund*, trigger). In *Tracking spend against the budget and acting on variances* (`pt:journey/budget-tracking-and-variance`) it is used at stage 2, "Inclusion of service credit and refund costs": the credits and refunds decided here are what that stage brings into the comparison.

## Ends when

The decision is made and communicated, and any credit or refund decided is passed to central billing to issue (*Deciding a service credit or refund*, outcome; graph description). Issuing it, and posting it against the team in the books, happen in the Management Team (*Issuing a service credit or refund*, stages 3 and 4).

## Exceptions

Settled by a recorded rule or decision:

- No separate limit applies to credits and refunds: they fall under the team pricing limit ([credit and refund rule](../policies/team-decides-service-credits-and-refunds.md), point 2).
- The team issues nothing itself: the decided credit or refund is issued through central billing in Revenue collection & billing operations (same rule, point 3). There it arrives as a fact and is not weighed again ([Refund and credit issuance contract](../../../management/knowledge-catalog/contracts/refund-and-credit-issuance.md), guarantee 4).
- Business Support's advice, on what the contract obliges and on the financial effect, is advice: the team decides, with or without it (same rule, point 4; [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md); the [cross-domain contract for the contract advice](../../../business-support/knowledge-catalog/contracts/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges.md), Permitted interactions).
- The team does not set, change or waive the team pricing limit: it is set in Governance ([pricing rule](../policies/prices-and-plans-within-the-team-pricing-limit.md), point 2).
- What the signed contract and its promised service levels oblige is read from the customer contract register ([register rule](../policies/team-keeps-its-customer-contract-register.md)).
- There is no customer credit in the sense of paying later: fees are paid by card on file or prepayment (domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?"). A service credit is not that.
- **The limit is checked once.** A credit or refund is checked by the one limit check against the value published in the service catalog; above the limit the team may plan it, but the Management Team decides it, as for signature (steward survey, Finance 11): the team sends a request to Governance, where that one credit or refund is approved as a recorded exception, or declined, in Above-limit price decision (`mgmt:capability/above-limit-price-decision`), without changing the limit (open register pt-022; Strategy & Governance 5; open register 2, Q-093, confirmed by The Board on 10 December 2026). The request goes by its own command, the answer comes back from Governance as one event, approved or declined, and the recorded exception travels with the credit or refund to central billing on the existing contract; the CEO decides and the Corporate secretary records the exception (open register 3, pt3-025, mgmt3-047, R-31).
- **How it is measured and the value** (draft, The Board, 10 December 2026; open register 3, P-64 and P-31): the amount plus every other discretionary credit or refund to the same customer in the last 12 months, contractual credits excluded; within the limit up to one month's fees, with an upper dollar cap the Management Team sets (K-18) ([credit and refund rule](../policies/team-decides-service-credits-and-refunds.md), points 5 and 6).
- **What "one month's fees" means** (draft, The Board, 11 December 2026; open register 4, P-17): the customer's current recurring fee for one month on the day of the request, after any agreed discount and before sales taxes; for a yearly plan, one twelfth of the yearly fee for the current plan year; only the product the credit concerns; one-off fees left out ([credit and refund rule](../policies/team-decides-service-credits-and-refunds.md), point 9).
- **The dollar cap** (draft, The Board, 11 December 2026; open register 4, P-03): the same figure that caps a team's single purchase caps one customer's credits and refunds over 12 months: the lower of 10% of the team's yearly budget and 2.5% of the company's annual operating budget, reviewed by the Management Team with each yearly budget. Its dollar amount is not known until those budgets are approved ([credit and refund rule](../policies/team-decides-service-credits-and-refunds.md), point 10).
- **A credit that concerns several products** (draft, The Board, 11 December 2026; open register 5, P-18): A credit or refund that concerns several products is split by product, as the team states in its request, and each part is tested against that product's current monthly fee (P-17); the dollar cap (P-03) applies to the whole credit ([policy](../policies/team-decides-service-credits-and-refunds.md), point 11).
- **Above the limit, the journey branches** (open register 4, pt4-057): at stage 4 of *Deciding a service credit or refund*, the branch `above-limit-credit-or-refund` uses Above-limit price decision, as D-13 did for price.
- **Effect on profit participation** (draft, P-20): a credit or refund is booked as a cost (Finance 10; K-23), and so lowers profit and profit participation in the period the books record it; a closed period is never reopened.
- **An issued credit or refund is a cost from the books.** It reaches the team from the books as a cost that reduces net subscription profit; nothing commits spend until the agreed budget holds it (steward survey, Finance 7 and 10).
- **A service credit after a breach** (including a credit in a settlement) is decided here within the team pricing limit, and above the limit by the Management Team; no new capability decides it. Telling customers of the breach is a separate capability, `pt:capability/customer-breach-notice-delivery` (open register, pt-056).
- **At a product's wind-down**, unused prepayments are refunded by rule under the retirement decision and are not decided here; discretionary credits are still decided here until the team is gone, and by Product portfolio management after that (steward survey, Finance & Investor Relations 7).

Not settled; each is an open question:

- The check against the limit until the draft value and measure are published in the service catalog and the dollar cap is set.
- Whether a decision is one role's or the team's by consensus.
- A credit or refund due when a single subscription ends or a product is sold or spun off (a wind-down is settled, above).
- A refund that central billing cannot issue, or that fails or is returned.
- A customer who disputes the decision.

## Rules it depends on

- [The team decides its customers' service credits and refunds, within the team pricing limit; central billing issues them](../policies/team-decides-service-credits-and-refunds.md) (draft; written with this entry).
- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (draft), point 4.
- [The team keeps its own customer contract register, with the service levels promised to each customer](../policies/team-keeps-its-customer-contract-register.md) (draft).
- [Delegated limits are set by the Management Team and published in the service catalog](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (Business Support Team, draft).
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (Business Support Team, draft).
- That a person approves each decision before it is passed on rests on the graph's candidate mode only; no rule in a catalog states it.

## Used by

- `pt:journey/budget-tracking-and-variance` (*Tracking spend against the budget and acting on variances*), stage 2, "Inclusion of service credit and refund costs".
- `pt:journey/service-credit-or-refund` (*Deciding a service credit or refund*), stages 1, 4 and 6 (as the graph numbers them; the journey map shows the decision at "Decision within the team pricing limit").
- `pt:journey/customer-complaint-resolution`, stage 3; `pt:journey/incident-customer-communication`, stage 6; `pt:journey/wrong-answer-correction`, stage 5; `pt:journey/pricing-limit-change`, stage 3; `pt:journey/reliability-review`, stage 4.
- `mgmt:journey/service-credit-or-refund-issuance` (*Issuing a service credit or refund*), stage 1; `mgmt:journey/customer-dispute-claim`, stage 5.
- `bss:journey/credit-refund-financial-effect` (*Advising on the financial effect of a service credit or refund*), stages 1 and 4; `bss:journey/contract-obligation-question`, stage 5.

## Specification

[`../specifications/service-credit-and-refund-decisions.feature`](../specifications/service-credit-and-refund-decisions.feature)

## Contract

[`../contracts/service-credit-and-refund-decisions.md`](../contracts/service-credit-and-refund-decisions.md) (draft). The hand-over to central billing has its own cross-domain contract: [`../contracts/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md`](../contracts/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md) (draft). So does the above-limit request to Governance and its answer: [`../contracts/customer-success-accounts-to-governance-above-limit-credit-or-refund.md`](../contracts/customer-success-accounts-to-governance-above-limit-credit-or-refund.md) (draft, open register 4, pt4-023).

## Open questions

1. The team pricing limit has a draft value, measure, meaning of "one month's fees" and rule for the dollar cap (open register 3, P-31 and P-64; open register 4, P-17 and P-03), none yet published in the service catalog, and the cap's dollar amount is not known until the first operating budget and the team's budget are approved. Whether a given credit or refund is within it cannot be checked today; `pt.undecided.credit-or-refund-against-pricing-limit` retires once the Management Team sets the dollar cap (K-18; P-31) (open register 4, pt4-056). What happens to one above it is settled (Finance 11): the Management Team decides it.
2. Whether a decision is the Customer success partner's alone or a collective matter the team decides by consensus, for all cases or for some. The graph's candidate owner and mode are the only source.
3. No context-map row brings the promised service levels and the contract's terms from Sales & customer contracts to Customer success & accounts (the register rows go to SRE and to Pricing & subscriptions), and none brings the published team pricing limit there (the service catalog row lands in Purchasing & outside services, the Management row on limits in Consensus decisions & escalation). The graph edges are the only source.
4. No context-map row carries the cost of decided credits and refunds from Customer success & accounts to Team budget & P&L, though the graph says they are tracked against the budget there and this journey's stage 2 includes them ([Budget tracking and variance contract](../contracts/budget-tracking-and-variance.md), open question 3). Settled (Finance 10): the cost reaches the team from the books once issued, not from this decision.
5. Whether anything comes back from central billing: that the credit or refund was issued, or that it failed. The Management contract proposes such an output as shape only; the context-map row is one-way.
6. What a decision carries when it is passed on (which customer, a credit or a refund, how much, why), and what a "service credit" and a "refund" consist of. Neither term is in a glossary.
7. How the decision is communicated to the customer and where that sits (the journey's outcome says "communicated"; the external-party row for Customer success & accounts carries "renewals, reviews" only).
8. Who decides a credit or refund due when a single subscription ends, or when a product is sold or spun off (Customer off-boarding entry, open question 9; Refund and credit issuance contract, open question 2). At a wind-down it is settled (Finance & Investor Relations 7): see Exceptions.
9. Whether Business Support's two pieces of advice arrive as one answer or two, and how the team's question and the signed contract reach Business Support (the rows are one-way).
10. Any law that bears on refunds, on credits against fees or on what a customer is owed for a missed service level (US federal and the customers' states, which are not listed; then Canada, federal and provincial) is not in the RAG, and no legal point is stated here.
