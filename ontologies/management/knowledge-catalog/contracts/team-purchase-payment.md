---
id: mgmt:catalog/contract/team-purchase-payment
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-purchase-payment
graph_nodes: [mgmt:capability/team-purchase-payment]
sources:
  - mgmt:catalog/capability/team-purchase-payment
  - mgmt:catalog/specification/team-purchase-payment
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/team-spend-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-029, P-31, R-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-03, mgmt4-037)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15)
---

# Team purchase payment: capability contract

Promises a Product Team that a purchase it has made within its limits and passed on is paid to the supplier in an approved and released payment run, once it has cleared the security, privacy and sanctions checks, and recorded in the team's books, so that it appears as supplier spend in the team's spend report, and that paying never weighs the team's purchase (Finance & Investor Relations 1, 4 and 18). A purchase above the team's limit is paid the same way only when the Management Team's recorded decision on it comes with it (Product Team Finance 11; second confirmation cycle, Q-024 and C-15, 10 December 2026). At a product's end, the final invoices of the vendors the team ends reach it from the Product Team's product retirement execution (Finance & Investor Relations 8). Written for `bss:journey/operating-budget-cycle`, stage 3; it holds for the Business Support Team's own purchases, which that team confirms against its own budget as a Product Team does (Business Support decision Team Management 12); it holds for the Management Team's own team purchases (fifth open register, mgmt5-005 and X13); whether it holds for the Technical Team's is open (open question 1). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The purchase for payment | That a team has made a purchase within its limits: from which supplier, for what amount, for which team. An input fact, not a request that is approved. *Proposed:* Open: what else it carries (entry, open question 3) | Purchasing & outside services (Product Team); the Business Support Team's own budget subdomain for its purchases (Team Management 12); Team budget & profit-share allocation for the Management Team's own team purchases, recorded in `mgmt:capability/team-spending-decisions` (fifth open register, mgmt5-005 and X13, 11 December 2026). *Proposed:* Open: the Technical Team's purchases (entry, open question 1) | no by kind; yes where the supplier is an individual (held in Payables) | always |
| The Management Team's recorded decision on an above-limit purchase | That the Management Team has decided the team's purchase above the outside-buying limit as a recorded exception (`mgmt:capability/above-limit-purchase-decision`, in Governance); it changes no limit | Purchasing & outside services (Product Team), with the purchase for payment; the decision itself is recorded in Governance and returned to the team | no | when the purchase is above the team's limit |
| The supplier's invoice | The invoice for the purchase (context map: "Invoices, payments") | Suppliers (external party, through an anti-corruption layer) | as above | *Proposed:* Open: whether a purchase is paid without one (entry, open question 3) |
| The team's limit | The delegated limit for outside buying (Management glossary, "Delegated limits") | Governance; published by Business Support in the service catalog. *Proposed:* Open: its value | no | always, for the check |
| The approved payment run | A payment run to execute (payment run planning contract, guarantee 1) | Capital planning (same domain) | as the payments due | always, before a supplier is paid |
| The team's accounts in the books | That the team has its own accounts | Accounting & financial reporting (same domain) | no | always |
| The released payment run | That Treasury controls administration has released the run (Finance & Investor Relations 4) | Capital planning (same domain) | as the payments due | always, before a supplier is paid |
| That the purchase has cleared its checks | That the security, privacy and sanctions checks the purchase waited on are cleared (Finance & Investor Relations other 18). *Proposed:* Open: how the fact reaches Payables with a team's purchase | *Proposed:* Open (the team's purchasing, or Procurement for a shared vendor) | no | always, before a supplier is paid |
| The confirmation of receipt | That the team that made the purchase has confirmed that what was bought was received (Shared Operations 9) | Purchasing & outside services (Product Team), with the purchase for payment under `pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment` | no | always, before a supplier is paid |
| The final invoices at a product's end | The last invoices of the vendors a Product Team ends when its product ends (Finance & Investor Relations 8) | Product succession & continuity (Product Team: product retirement execution) | as the purchase | when a product ends |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The payment due | The purchase as a payment due for a run (payment run planning contract, Inputs) | Capital planning (same domain) | as the purchase |
| The payment | The payment made to the supplier (context map: "Payments") | Suppliers (external party); Banks & lenders (external party), which carry it out | yes where the supplier is an individual |
| The payment, for recording | That the supplier was paid, and for which team (context map, Payables to Accounting & financial reporting: "Payments") | Accounting & financial reporting (same domain) | as above |
| Payment records, for the spend overview | The team's paid purchases as Payables records them; no new duty falls on the team (Shared Operations 8) | Procurement (Shared Operations; sourcing strategy and spend overview). No context-map row yet | yes where the supplier is an individual |
| *Proposed.* What became of the purchase | Whether it is waiting, paid or stopped on an open question. *Proposed:* shape only (entry, open question 6) | Purchasing & outside services (Product Team). Open: no context-map row carries it back | no |

## Preconditions

1. A team has made the purchase within its limits and passed it on for payment (context map, Product Teams and Payables; "A purchase a Product Team made within its limits is paid to the supplier", first Given).
2. For paying: a payment run that includes the purchase has been approved (`mgmt:capability/payment-run-planning`, guarantees 1 and 2; same scenario, second Given).
3. The team has its accounts in the books (domain map, Accounting & financial reporting; made true by `mgmt:capability/team-and-consolidated-bookkeeping`).
4. For paying: Treasury controls administration has released the run, and the person paying neither scheduled nor released it (Finance & Investor Relations 4; "A team's purchase is paid only from a released run").
5. For paying: the purchase has cleared the security, privacy and sanctions checks (Finance & Investor Relations other 18; "A team's purchase that has not cleared its checks is not paid").
6. For a purchase above the team's limit: the Management Team's recorded decision on it comes with the purchase (Product Team Finance 11; Q-024; "A purchase above the team's limit is paid only with the Management Team's recorded decision").

## Guarantees

1. A purchase a Product Team made within its limits and passed on is paid to the supplier in an approved payment run ("A purchase a Product Team made within its limits is paid to the supplier").
2. Paying never weighs the purchase: the choice of supplier and of what to buy remains the team's, and nothing is approved or refused on any ground other than the team's limits and the checks the purchase waits on ("Paying a purchase does not reopen the team's decision"; Finance & Investor Relations other 18).
3. No supplier is paid outside a payment run a role holder has approved ("No supplier is paid outside an approved payment run").
4. The payment is passed on for recording and is in the books of the team the purchase belongs to ("The payment is recorded in the books of the team the purchase belongs to").
5. Nothing here places or changes an order: buying is the team's (entry, Where it sits; no scenario).
6. No supplier is paid from a run that is not released, or for a purchase that has not cleared its checks ("A team's purchase is paid only from a released run"; "A team's purchase that has not cleared its checks is not paid").
7. The payment, as recorded, is supplier spend in the team's spend report (Finance & Investor Relations 1; "A team's paid purchase is reported as supplier spend").
8. At a product's end, the final invoices handed over by the Product Team's product retirement execution are paid like any other purchase the team made within its limits ("Final invoices at a product's end are paid as the team's purchases").
9. A purchase above the team's limit is recorded for payment only when the Management Team's recorded decision comes with it; Payables never weighs the purchase itself and never decides or grants the exception (guarantee 2; Q-024; "A purchase above the team's limit is paid only with the Management Team's recorded decision"; "A purchase above the team's limit with the Management Team's recorded decision is paid").

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An invoice arrives, or a payment is asked for, and no team has passed the purchase on | `mgmt.not-found.team-purchase-not-passed-for-payment` (*new*) | Nothing is paid | Payables asks the team whether it made the purchase; nothing is matched meanwhile |
| *Proposed.* The purchase comes from the Technical Team (the Business Support Team's is paid as a Product Team's: Team Management 12; the Management Team's own: mgmt5-005) | `mgmt.undecided.team-purchase-from-a-team-other-than-a-product-team` (*new*) | Nothing is paid on an unrecorded link | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The limit to check the purchase against has no value | `mgmt.undecided.outside-buying-limit-not-defined` | Nothing is treated as above or within a limit by assumption | Stops and raises the open question with Governance |
| The purchase is above the team's limit and no recorded decision of the Management Team comes with it | `mgmt.not-ready.above-limit-purchase-not-decided` (*new*; replaces `mgmt.undecided.team-purchase-above-limit`, retired, Q-024) | Nothing is paid and nothing is recorded as a payment due; the purchase is not weighed here (guarantees 2 and 9) | The team asks the Management Team for a decision (Product Team Finance 11), then passes the purchase on again with it |
| *Proposed.* The supplier's invoice differs from the purchase the team passed on | `mgmt.undecided.invoice-differs-from-team-purchase` (*new*) | Nothing beyond what the team passed on is paid by assumption | Stops and raises the open question (entry, open question 3) |
| The supplier is to be paid and the team that made the purchase has not confirmed receipt (Shared Operations 9: the requester confirms receipt before payment) | `mgmt.not-ready.receipt-not-confirmed` | The supplier is not paid | The team confirms receipt (open question 8) |
| The supplier is to be paid and no approved payment run includes the purchase | `mgmt.not-ready.payment-run-not-approved` | The supplier is not paid (guarantee 3) | Waits for an approved run; the payment due stays supplied |
| The supplier is to be paid and the run has not been released | `mgmt.not-ready.payment-run-not-released` | The supplier is not paid (guarantee 6) | Waits for Treasury controls administration to release the run |
| The supplier is to be paid and the purchase has not cleared its checks | `mgmt.not-ready.purchase-checks-not-cleared` | The supplier is not paid (guarantee 6) | The team clears the checks, then passes the purchase on again |
| The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | The payment is not recorded to a guessed team | Has the accounts opened, then starts again |
| *Proposed.* The bank has not confirmed the payment | `mgmt.provider-unavailable.bank-payment-not-confirmed` (*new*) | The supplier is not treated as paid | Asks the bank again; Open |

## Rules enforced

- Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?" ("Product Teams place their own orders ... and Payables pays"; no catalog entry): precondition 1, guarantees 1, 2 and 5.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: a team's own purchase does not travel through Procurement.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: precondition 3, guarantee 4 (point 3) and guarantee 2 (point 5).
- Management context map, Capital planning to Payables, "Payments are made within the cash plan" (no catalog entry): precondition 2 and guarantee 3.

## Related capabilities

Edges to other capabilities of the journey *Setting and managing the team's operating budget* (`bss:journey/operating-budget-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team purchase payment | parallel_with | Employee expense reimbursement (`mgmt:capability/employee-expense-reimbursement`) | Both are in stage 3; no source makes one wait for the other |
| Team purchase payment | parallel_with | Company card administration (`mgmt:capability/company-card-administration`) | Same stage; no source makes one wait for the other |
| Team purchase payment | triggers | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | The payment is passed on for recording (context map: "Every payment is recorded"); stage 3 to stage 4 |
| Team spend reporting (`mgmt:capability/team-spend-reporting`) | requires | Team purchase payment | Supplier spend is in the spend report (Finance & Investor Relations 1). Replaces the earlier `precedes`; now in the graph |
| Team purchase payment | requires | Treasury controls administration (`mgmt:capability/treasury-controls-administration`) | Precondition 4 (Finance & Investor Relations 4). Now in the graph |
| Team purchase payment | requires | Product retirement execution (`pt:capability/product-retirement-execution`) | At a product's end only: the final invoices come from it (Finance & Investor Relations 8). Now in the graph |
| Team purchase payment | requires | Above-limit purchase decision (`mgmt:capability/above-limit-purchase-decision`) | Conditional: only above the outside-buying limit (`props.condition`); the recorded decision comes with the purchase from Purchasing & outside services, not straight from Governance (note). Precondition 6 (Q-024, C-15). Settled in the third open register (mgmt3-029, 10 December 2026). Now in the graph |

No edge is reported to Operating budget management (`bss:capability/operating-budget-management`, stage 3): the Business Support Team confirms its purchases against its budget and Payables pays (Team Management 12), but which capability passes the confirmed purchase on is for `bss-team-management` to name.

## Links

- Capability entry: [`../capabilities/team-purchase-payment.md`](../capabilities/team-purchase-payment.md)
- Specification: [`../specifications/team-purchase-payment.feature`](../specifications/team-purchase-payment.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"; Business Support domain map, Decisions from review, "Who buys, and who advises?"
- Cross-domain contracts it relies on: `pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment` (the Product Team's, as the owner of what is exposed), on the row "Product Teams, Payables: Purchases the team has made within its limits, or above them with the Management Team's recorded decision, for payment".

## Open questions

1. *Settled for the Business Support Team* (Team Management 12): its purchases are paid as a Product Team's. *Settled for the Management Team's own team purchases* (fifth open register, mgmt5-005 and X13, 11 December 2026): recorded in `mgmt:capability/team-spending-decisions` and paid here, as every team's own purchase; `corporate-purchasing` does not record them; above the P-31 limit they go to `above-limit-purchase-decision` (P-05). They arrive on the row Team budget & profit-share allocation to Payables; no event is written for it (Team spending decisions' tool design). Still open for the Technical Team (entry, open question 1). The Business Support Team's purchases arrive on the row "Orders, claims and card spend the team has confirmed against its budget, for payment" (Management context map, section 3); whether that row also carries the confirmation of receipt is open.
2. *Settled above the limit* (Q-024, C-15, 10 December 2026): a purchase above the team's limit is paid only with the Management Team's recorded decision (`mgmt:capability/above-limit-purchase-decision`); `mgmt.undecided.team-purchase-above-limit` is retired and `mgmt.not-ready.above-limit-purchase-not-decided` takes its place. *Settled* (third open register, mgmt3-029): a conditional `requires` to the new capability (Related capabilities). Who decides above the limit is the CEO, the Corporate secretary recording the exception and returning it to the team (R-31; Governance's side). The Board set the limit's value in P-31 (draft: one purchase up to 10% of the team's approved yearly budget, with an upper dollar cap whose figure follows the first operating budget). The cap's rule is now set (The Board, fourth open register, P-03, 11 December 2026, draft): one purchase a team makes alone may not exceed the lower of P-31's 10% of the team's yearly budget and half of P-39's board line (2.5% of the company's annual operating budget); the Management Team reviews it with each yearly budget, and the dollar figure is set at the first operating budget (K-18: the Management Team sets it); Governance then records the figure the rule gives (The Board, P-02, fifth open register, 11 December 2026). Under mgmt4-037 (fourth open register, consent), P-31 does not bind the corporation's own purchases, which P-39 governs; how the Management Team's purchases as a team are worded beside that is being reconciled by `mgmt-shared-operations` (corporate purchasing, precondition 4 note). *Settled* (fifth open register, mgmt5-005 option A and X13, by consent, draft): the Management Team's own team purchase is recorded in `mgmt:capability/team-spending-decisions` and paid here, as every team's own purchase; `corporate-purchasing` does not record it; above the P-31 limit it goes to `above-limit-purchase-decision`. Until Governance writes the limit, a check still stops on `mgmt.undecided.outside-buying-limit-not-defined`.
3. What the purchase carries and how the invoice is matched (entry, open question 3).
4. The output "What became of the purchase" is *Proposed* shape with no row behind it.
5. Precondition 2 rests on payment run planning; the release is in Treasury controls administration (Finance & Investor Relations 4).
6. How the clearance of a team purchase's checks reaches Payables is not recorded (precondition 5). Decision 18 names Procurement for anything used across teams; for a team's own vendor the route is open.
7. *Settled:* final invoices of ended vendors reach Payables on their own row (Management context map, section 3, "Final invoices of ended vendors, and the cards that pay them").
8. *Settled in principle* (Shared Operations 9; open register 2, Confirmation 16): the requester confirms receipt before payment and Payables pays only after; for a team's own purchase the requester is the team that made it. `mgmt.undecided.receipt-confirmation-before-payment` is retired and replaced here by `mgmt.not-ready.receipt-not-confirmed`. For a Product Team the confirmation comes with the purchase for payment: the Product Team's cross-domain contract `pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment` passes on only a purchase confirmed as received, and its event `pt:event/purchase-submission-for-payment/purchase-for-payment` is consumed by `record-team-purchase-for-payment` (open register 2, Confirmation 23). Payment due before anything is received stays open on the Product Team's side (`pt.undecided.payment-before-receipt`). The Business Support Team's own purchases arrive on the row "Orders, claims and card spend the team has confirmed against its budget, for payment" (Management context map, section 3); whether that row also carries the confirmation of receipt is open.
