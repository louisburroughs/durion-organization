---
id: pt:catalog/contract/purchase-submission-for-payment
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/purchase-submission-for-payment
graph_nodes: [pt:capability/purchase-submission-for-payment]
sources:
  - pt:catalog/capability/purchase-submission-for-payment
  - pt:catalog/specification/purchase-submission-for-payment
  - pt:catalog/contract/product-purchasing
  - pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment
  - mgmt:catalog/contract/team-purchase-payment
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024)
  - mgmt:catalog/contract/period-close
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-049)
---

# Purchase submission for payment: capability contract

Promises a Product Team, and Payables, that a purchase is passed for payment only once the team has confirmed receipt, that what is passed names the supplier, the amount and the team, and that the team pays nothing itself. Written for `bss:journey/recruiting-partner-engagement`, stage 6 ("Purchase and payment set-up"); the capability's other journeys were read for triggers only. The capability sits in **Purchasing & outside services** (`pt:subdomain/purchasing-outside-services`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The record of the order | That the team placed an order within its limits: the supplier, the amount, the team | Purchasing & outside services (`pt:catalog/contract/product-purchasing`, guarantee 1) | *Proposed:* Open: yes where the supplier is an individual; held in Purchasing & outside services (question 5) | always |
| The confirmation of receipt | That what was ordered was received (received / not received) | *Proposed:* Team purchasing coordinator. Open: who else may confirm, and when a person must (question 4) | no | always. Open: payment due before receipt (question 1) |
| *Proposed.* The supplier's invoice | The invoice for the purchase | Open: the Management context map has it arrive in Payables; the graph's mode reason has the team match it (question 2) | Open, as the order | Open |
| *Proposed.* The budget line | Which line of the team budget the purchase belongs to | Team budget & P&L; Team finance steward (graph, contributing role). Open: no source defines budget lines (question 6) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The purchase for payment | That the team made a purchase within its limits and received it: from which supplier, for what amount, for which team | Payables (Management Team), over the row "purchases for payment"; defined by [`purchasing-outside-services-to-payables-purchases-for-payment`](purchasing-outside-services-to-payables-purchases-for-payment.md) | Open, as the order |
| *Proposed.* The record of the submission | That the purchase was passed for payment, or that it was not and why | Purchasing & outside services; Team purchasing coordinator | no |
| *Proposed.* The purchase spend | The submitted purchase, for the comparison with the budget | Team budget & P&L; Team finance steward (same domain; `pt:catalog/contract/budget-tracking-and-variance`, input "Reports of purchase spend") | no |

## Preconditions

1. The team has placed an order within its limits and the order is recorded (scenario "A purchase whose receipt is confirmed is passed to Payables", first Given; made true by `pt:capability/product-purchasing`, guarantee 1).
2. Before a purchase is passed on: receipt of what was ordered has been confirmed (same scenario, second Given; graph description).

## Guarantees

1. A purchase whose receipt is confirmed is passed to Payables for payment, *Proposed:* naming the supplier, the amount and the team (scenario "A purchase whose receipt is confirmed is passed to Payables"; `mgmt:catalog/contract/team-purchase-payment`, input "The purchase for payment").
2. Nothing is passed to Payables for a purchase whose receipt is not confirmed (scenario "A purchase whose receipt is not confirmed is not passed on").
3. The team pays no supplier itself: Payables pays (scenario "The team passes its purchase on and pays nothing itself"; domain map).
4. Passing a purchase on is a fact handed over, not a request for approval: the choice of supplier and of what was bought remains the team's (scenario "Passing a purchase on asks for no approval of the team's choice"; `mgmt:catalog/contract/team-purchase-payment`, guarantee 2).
5. *Proposed.* The submitted purchase is made known to Team budget & P&L (graph, contributing role; no scenario: what matching to a budget line requires is open, question 6).
6. After a product's end, a supplier invoice or receipt for it that reaches central accounting within the window that P-37 of the third open register sets is still passed to Payables and booked to the product's closing accounts; one that arrives later is passed to Payables and booked as Period close decides (P-37 does not say where). The team's profit participation is final only after that window (third open register, P-37, draft, "needs evidence"; applied in Period close, Management Team, `mgmt:catalog/contract/period-close`). The window's length is stated only there and is not restated here (fourth open register, pt4-049, consent, 11 December 2026). Scenario "A supplier invoice for an ended product is still passed to Payables".

It promises nothing about when the supplier is paid or whether the team is told: nothing comes back on the row (question 3).

## Error behaviour

Codes marked *new* are proposed in this run's notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A purchase is to be submitted and no order is recorded for it (precondition 1) | `pt.not-found.order-not-found` (*new*, shared with `pt:catalog/contract/product-purchasing`) | Nothing is passed to Payables | Check whether the order was placed |
| A purchase is to be passed on and receipt is not confirmed (precondition 2) | `pt.not-ready.receipt-not-confirmed` (*new*) | Nothing is passed to Payables (guarantee 2) | Confirm receipt, then submit again |
| The team is asked to pay a supplier itself | `pt.not-permitted.team-does-not-pay-suppliers` (*new*) | Nothing is paid by the team (guarantee 3) | Submit the purchase for payment |
| *Proposed.* Payment is due before anything is received | `pt.undecided.payment-before-receipt` (*new*) | Nothing is passed on an assumed rule | Stop and raise the open question (question 1) |
| *Proposed.* What was received falls short of the order, or the delivery is disputed | `pt.undecided.partial-or-disputed-delivery` (*new*) | Open | Stop and raise the open question (entry, open question 3) |
| *Proposed.* It must be known whether the supplier's invoice is matched in the team before the purchase is passed on | `pt.undecided.invoice-matching-place` (*new*) | Nothing is matched on an assumption | Stop and raise the open question (question 2) |
| *Proposed.* A submission is looked for and none is recorded | `pt.not-found.purchase-submission-not-found` (*new*) | Nothing is returned | Check whether the purchase was submitted |
| The purchase passed on was above the outside-buying limit and no recorded decision of the Management Team comes with it | `mgmt.not-ready.above-limit-purchase-not-decided` (raised by Payables; replaces the retired `mgmt.undecided.team-purchase-above-limit`, open register 2, Q-024, 10 December 2026) | Payables does not pay it; Payables never weighs the purchase itself (`mgmt:catalog/contract/team-purchase-payment`, guarantee 2) | Pass it on again with Governance's recorded decision from `mgmt:capability/above-limit-purchase-decision` (C-15) |

Failures of payment are defined by `mgmt:catalog/contract/team-purchase-payment`, not here.

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2: the team's purchase reaches Payables from the team, not through Procurement (guarantee 1).
- Product Team domain map, "The Management Team's Payables pays" (no catalog entry): guarantee 3.
- Preconditions 1 and 2 and guarantee 2 rest on the graph description of this candidate capability.

## Related capabilities

Edges within `bss:journey/recruiting-partner-engagement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/purchase-submission-for-payment` | requires | `pt:capability/product-purchasing` | Precondition 1: the recorded order exists only because Product purchasing placed it |
| `mgmt:capability/team-purchase-payment` | requires | `pt:capability/purchase-submission-for-payment` | Its precondition 1 ("passed it on for payment") holds only because this capability passed the purchase on; row "purchases for payment" |
| `pt:capability/purchase-submission-for-payment` | precedes | `bss:capability/application-intake` | Stage 6 before stage 7. Mere order |

## Links

- Capability entry: [`../capabilities/purchase-submission-for-payment.md`](../capabilities/purchase-submission-for-payment.md)
- Specification: [`../specifications/purchase-submission-for-payment.feature`](../specifications/purchase-submission-for-payment.feature)
- Rules: [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who places a team's orders and manages its vendors?".
- Cross-domain contracts it relies on: [`purchasing-outside-services-to-payables-purchases-for-payment`](purchasing-outside-services-to-payables-purchases-for-payment.md) (this team's; written in the same run). Other side: [`team-purchase-payment`](../../../management/knowledge-catalog/contracts/team-purchase-payment.md).

## Open questions

For the steward:

1. **Whether a purchase may be passed for payment before anything is received** (a deposit, a subscription paid in advance, a fee due on signature), and what "payment set-up" means in the recruiting-partner journey. The answer would change precondition 2, guarantee 2 and the second scenario.

Parked:

2. **Where the supplier's invoice is matched** to the order and the receipt. Needs agreement from `mgmt-finance-investor-relations`.
3. **Nothing comes back from Payables** on what became of a single purchase; supplier spend reaches Team budget & P&L on the spend report (row "Expense, company-card and supplier spend reported against the team's budget").
4. **Who may confirm receipt**, and when a person's confirmation is needed.
5. **Personal data** where the supplier is an individual; Data Management & Security has not reviewed the flags.
6. **Budget lines** are not defined.
