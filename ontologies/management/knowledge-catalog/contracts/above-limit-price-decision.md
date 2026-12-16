---
id: mgmt:catalog/contract/above-limit-price-decision
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/above-limit-price-decision
graph_nodes: [mgmt:capability/above-limit-price-decision]
sources:
  - mgmt:catalog/capability/above-limit-price-decision
  - mgmt:catalog/specification/above-limit-price-decision
  - mgmt:catalog/contract/delegated-limit-setting
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-025, mgmt3-047, P-31, P-63, P-64, R-31)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-010)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-058)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-028)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-093)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 24)
---

# Above-limit price decision: capability contract

Promises a team that a price, credit or refund above its team pricing limit is decided one case at a time, answered with an approval as a recorded exception or with reasons; and promises that deciding it never changes the limit. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A request for a price, credit or refund above the limit | The price, credit or refund and the reason; never customer identity beyond what the request needs | A Product Team: Pricing & subscriptions, sent by `pt:capability/price-setting` on the existing two-way row "Requests for a price outside the team pricing limit; the answer back" (Product Team context map; Management context map, Product Teams to Governance; open register 2, pt2-028); or, for a service credit or refund, Customer success & accounts, sent by `pt:operation/service-credit-and-refund-decisions/request-above-limit-credit-or-refund` on the row "Above-limit credit or refund: the team's request; Governance's recorded exception or decline back" (Go-to-Market 7; Q-093, confirmed by The Board in the second confirmation cycle; open register 3, pt3-025). A credit or refund is measured as the 12-month total of discretionary credits and refunds to the same customer, contractual credits excluded (The Board, P-64); a negotiated discount counts as price (P-63) | may be | always |
| The team pricing limit in force | The limit as Governance's record holds it. Draft value (The Board, P-31): a discount up to 20% off the published price; a credit or refund up to one month's fees, measured as P-17 says (the customer's current monthly recurring fee after agreed discount, before sales taxes; one twelfth of a yearly plan's fee; one-off fees left out); an upper dollar cap the Management Team sets (K-18, not the board) by P-03's rule, the figure at the first operating budget (open register 4) | Governance (Delegated limit setting) | no | always |
| The decision of the accountable person | Approve or decline | Chief executive officer (The Board, R-31) | no | before an answer |

## Outputs

| Output | Kind of fact | To | Personal data |
| --- | --- | --- | --- |
| The answer to the request | Approved as a recorded exception, or declined with reasons; recorded and returned to the team by the Corporate secretary (The Board, R-31) | The team that asked: Pricing & subscriptions, or Customer success & accounts for a credit or refund (Q-093), where one event, `mgmt:event/above-limit-price-decision/price-exception-decided` (approved or declined), is consumed by `pt:operation/service-credit-and-refund-decisions/approve-credit-or-refund-decision` (pt3-025). The recorded exception goes to Revenue collection & billing operations with the credit or refund on the existing contract; nothing goes from here straight to refund and credit issuance (mgmt3-047). For a credit or refund the event travels on `pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund` (mgmt4-011) | *Proposed:* no for a price; for a credit or refund, yes where the customer is a person (mgmt5-075, fifth open register: event and outputs agree; Data Management & Security's review still to come) |
| The recorded exception | The one price, credit or refund approved | Governance (record); read at stage 1 of `mgmt:journey/delegated-limit-setting` as evidence that a limit may no longer fit (open register 2, mgmt2-058) | no |

## Preconditions

1. For a decision: the request is above the team pricing limit in force.
2. For an exception to be recorded: a person has approved it.

## Guarantees

1. An approved price is a recorded exception for that one price and the limit is unchanged ("An approved price is a recorded exception for that one price").
2. A service credit or refund above the limit is decided here, with no separate limit ("A service credit or refund above the limit comes here").
3. A declined request returns to the team with reasons and records no exception ("A declined request is returned with reasons").
4. A price within the limit is not decided here ("A price within the limit is not decided here").
5. The limit changes only through Delegated limit setting ("Changing the limit is a separate act").
6. No separate count of exceptions is kept: each recorded exception is the record, and Delegated limit setting reads the number of exceptions from these records when it collects evidence on the current limits; the team records no count and owes no report ("The exceptions recorded are the evidence for reviewing the limit"; open register 2, mgmt2-058, *Proposal* carried in the final answer).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A price within the limit is sent here | `mgmt.declined.price-within-team-limit` | Nothing is recorded (guarantee 4) | The team decides it |
| The accountable person declines the request | `mgmt.declined.above-limit-price-not-approved` | No exception is recorded (guarantee 3) | *Proposed:* The team revises and may ask again |
| An exception is to be recorded and nobody has approved it | `mgmt.not-ready.above-limit-price-not-approved` | Nothing is recorded (guarantee 1) | Takes the request to the accountable person |

## Rules enforced

- Management domain map, Decisions from review, Strategy & Governance 5.
- No external constraint is enforced.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Above-limit price decision | relates_to | Delegated limit setting (`mgmt:capability/delegated-limit-setting`) | The limit it works within; changed only there |
| Above-limit price decision | relates_to | Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | The counterpart for a contract |
| Price setting (`pt:capability/price-setting`) | precedes | Above-limit price decision | Only for a price, credit or refund outside the team pricing limit; not `requires`, as most prices never leave the team (open register 2, mgmt2-010; basis FINAL-SET pt-022) |
| Service credit and refund decisions (`pt:capability/service-credit-and-refund-decisions`) | precedes | Above-limit price decision | Only for a credit or refund above the team pricing limit (Q-093; `pt-customer-experience`'s edge, now in the graph) |

## Links

- Capability entry: [`../capabilities/above-limit-price-decision.md`](../capabilities/above-limit-price-decision.md)
- Specification: [`../specifications/above-limit-price-decision.feature`](../specifications/above-limit-price-decision.feature)

## Open questions

1. *Settled* (CONFIRMATIONS point 24; The Board, R-31): the CEO decides; the Corporate secretary records the exception and returns it to the team.
2. *Draft value set* (The Board, P-31; measures P-63 and P-64). The upper dollar cap is set at the first operating budget, and the limit is not yet published in the service catalog.
3. Settled (open register 4, mgmt4-011 and pt4-023, 11 December 2026): the Customer success & accounts row is carried by [`customer-success-accounts-to-governance-above-limit-credit-or-refund`](../../../product-team/knowledge-catalog/contracts/customer-success-accounts-to-governance-above-limit-credit-or-refund.md), written on the Product Team side and agreed by `mgmt-strategy-governance`; the tool design consumes the request event `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` (id accepted, pt5-053 A, fifth open register) and emits `mgmt:event/above-limit-price-decision/price-exception-decided` from both answering operations. In `pt:journey/service-credit-or-refund` this is the branch `above-limit-credit-or-refund` at stage 4 (pt4-057). The Pricing & subscriptions row for a price still has no cross-domain contract.
