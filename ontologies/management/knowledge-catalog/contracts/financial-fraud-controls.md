---
id: mgmt:catalog/contract/financial-fraud-controls
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/financial-fraud-controls
graph_nodes: [mgmt:capability/financial-fraud-controls]
sources:
  - mgmt:catalog/capability/financial-fraud-controls
  - mgmt:catalog/specification/financial-fraud-controls
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-040)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 16)
---

# Financial fraud controls: capability contract

Promises the corporation that transactions in payments, expenses, cards, billing and the books are checked by controls operated under Compliance's fraud-prevention strategy, that an anomaly is flagged and reviewed by the accountable role holder afterwards, and that the controls themselves make no finding about a person. Written for `mgmt:journey/period-close`, stage 5. What the controls are is not recorded anywhere, so the contract promises that controls run and are reviewed, not what any one of them tests.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The fraud-prevention strategy | The strategy the controls are operated under (context map: "Fraud-prevention strategy"). Open: its content (entry, open question 1) | Compliance (Risk & Compliance) | no | always |
| A transaction to check | A supplier payment, an expense claim, card spend, a billing item, refund or credit, a bank payment release, or an entry in the books, with the area it belongs to | Payables; Revenue collection & billing operations; Capital planning; Accounting & financial reporting (all in the same domain) | yes, flagged: it may belong to an employee, a card holder, a customer or a person at a supplier; held in the subdomain where it arises | always |
| The period to be locked | Which period is under review | Accounting & financial reporting (period close; same subdomain) | no | at the review and lock of a period (Finance & Investor Relations 9) |
| The wish to see alerts | Which area or period; an input fact, not a request that is approved | Financial fraud investigation (same subdomain); *Proposed:* Financial controller | no | when alerts are reviewed or an investigation starts |
| The control failures found by an outside fraud investigation | The control failures Accounting & financial reporting must correct at stage 6 ("Correction of controls and booking of the loss") of `mgmt:journey/suspected-financial-fraud` on the branch `controller-implicated`; only the control failures, never the findings in full (second open register, mgmt2-031) | Compliance (Risk & Compliance; `mgmt:capability/controller-fraud-outside-investigation`) | no | when an outside investigation has found control failures |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the check | That the transaction passed the controls, or that an anomaly was found and the payment or claim is held; never a rejection (Finance & Investor Relations 9) | The subdomain where the transaction arose | follows the input |
| The release of a hold | That a role other than the requester has released a held payment or claim (Finance & Investor Relations 9) | The subdomain where the transaction arose | follows the input |
| The state of the alerts for a period | That every alert is cleared or carried forward with a reason (Finance & Investor Relations 9) | Period close (same subdomain) | no |
| Findings, without names | What the controls found, with no person named (Finance & Investor Relations 9) | Compliance (Risk & Compliance) | no |
| A finding implicating someone in Accounting & financial reporting | A named hand-over, for Compliance to have an outside investigator investigate (Finance & Investor Relations 9) | Compliance (Risk & Compliance) | yes |
| A fraud alert | That a control found an anomaly, in which transaction and area | Financial fraud investigation (same subdomain); *Proposed:* Financial controller, for review afterwards. Held in Accounting & financial reporting | yes, flagged: an alert may point at a person |
| *Proposed.* Alerts and outcomes for review | The alerts raised and what became of each | Financial controller | yes, flagged |

## Preconditions

1. Compliance has set the fraud-prevention strategy and it has reached Accounting & financial reporting (context map, Compliance to Accounting & financial reporting; specification, "The controls are operated under Compliance's fraud-prevention strategy", Given).
2. The transaction arises in an area the controls cover: payments, expenses, cards, billing or the books (graph description; "A transaction in an area the controls cover is checked").
3. *Proposed.* For reading alerts: an alert exists for the area or period asked about.

## Guarantees

1. The controls operated are those the strategy calls for, and operating them never sets or changes the strategy ("The controls are operated under Compliance's fraud-prevention strategy"; policy, points 1 and 2).
2. A transaction in an area the controls cover is checked by the controls for its area ("A transaction in an area the controls cover is checked").
3. An anomaly a control finds is raised as an alert ("An anomaly is flagged and reviewed by the accountable role holder afterwards").
4. *Proposed.* The Financial controller reviews each alert and its outcome afterwards (same scenario; rests on the capability's candidate mode).
5. An alert is available to financial fraud investigation as what was detected ("A flagged anomaly is available to start an investigation"; trigger of `mgmt:journey/suspected-financial-fraud`).
6. The controls make no finding about a person; establishing the facts and the loss is left to financial fraud investigation ("Operating the controls establishes no facts about a person").
7. *Proposed.* No control is invented where none is recorded: where it is not stated what a control requires, the check stops on the open question and does not pass or block by guess (entry, open question 2; no scenario).
8. A control may hold a payment or claim but never rejects it; a held item is released only by a role other than the one that requested it ("A control holds but never rejects, and another role releases"; Finance & Investor Relations 9).
9. For each period, every alert is cleared or carried forward with a reason before the period may lock ("A period locks only with every fraud alert cleared or carried forward"; Finance & Investor Relations 9).
10. Findings reach Compliance without names, except a finding that implicates someone in Accounting & financial reporting, which passes to Compliance by named hand-over so that Compliance has it investigated by an outside investigator ("Findings reach Compliance without names"; Finance & Investor Relations 9).

## Error behaviour

All codes are *new*, proposed in this run's notes. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The controls are to be operated and no fraud-prevention strategy has reached Accounting & financial reporting | `mgmt.not-ready.fraud-prevention-strategy-not-received` | No control is operated as if the strategy called for it | Asks Compliance for the strategy |
| *Proposed.* A transaction is to be checked and what the controls for its area require is not recorded | `mgmt.undecided.fraud-controls-not-defined` | The transaction is neither passed nor blocked by guess (guarantee 7) | Stops and raises the open question (entry, open question 2) |
| A held payment or claim is to be released by the role that requested it, or a control is to reject a transaction | `mgmt.not-permitted.release-by-requester` | The item stays held and is not rejected (guarantee 8) | Has a role other than the requester release it |
| A period is to be locked and an alert for it is neither cleared nor carried forward with a reason | `mgmt.not-ready.fraud-alerts-not-cleared` | The period does not lock (guarantee 9) | Clears the alert or carries it forward with a reason |
| A finding about a person is asked of the controls | `mgmt.not-permitted.finding-about-a-person-by-fraud-controls` | No finding is made (guarantee 6); the alert stands as what was detected | Takes the matter to financial fraud investigation |
| An alert concerns the accountable role holder or someone else in Accounting & financial reporting | None: the alert passes to Compliance by named hand-over (guarantee 10) | It is not reviewed by the person it concerns; Compliance has an outside investigator investigate | Hands it to Compliance |
| *Proposed.* A control is to be changed | `mgmt.undecided.fraud-control-change-authority` | The control stays as it was | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A transaction arises in an area the description does not name (payroll) | `mgmt.undecided.fraud-controls-outside-named-areas` | Nothing is assumed about the area | Stops and raises the open question (entry, open question 8) |
| *Proposed.* Alerts are asked for and none exists for the area or period | `mgmt.not-found.fraud-alert-not-found` | Nothing is returned as an alert | Checks the area and the period |

## Rules enforced

- `mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy`: precondition 1 and guarantee 1.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: the books are among the areas of precondition 2; nothing added here.
- *Proposed.* The capability's candidate mode (graph: "a role holder reviews alerts and outcomes afterwards"): guarantee 4. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Closing the books for a period* (`mgmt:journey/period-close`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Period close (`mgmt:capability/period-close`) | requires | Financial fraud controls | Replaces the earlier `parallel_with` (Finance & Investor Relations 9); in the graph: the period locks only with every alert cleared or carried forward |
| Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | precedes | Financial fraud controls | Order only: stages 2 and 4 come before stage 5. The books are an area the controls cover; no precondition here rests on a bookkeeping guarantee |

## Links

- Capability entry: [`../capabilities/financial-fraud-controls.md`](../capabilities/financial-fraud-controls.md)
- Specification: [`../specifications/financial-fraud-controls.feature`](../specifications/financial-fraud-controls.feature)
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md), [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"
- Cross-domain contracts it relies on: none written. The context-map row Compliance to Accounting & financial reporting ("Fraud-prevention strategy") has no contract yet; it belongs to Compliance, which owns what is exposed.

## Open questions

1. The content of the strategy and of the controls (entry, open questions 1 and 2): guarantees 1 and 2 promise that controls run, not what they test.
2. Settled: hold, never reject, and release by another role (Finance & Investor Relations 9). No operation yet holds or releases a transaction; one is needed (knock-on notes).
3. Settled: the period locks only with every alert cleared or carried forward with a reason (Finance & Investor Relations 9).
4. *Settled* (Finance & Investor Relations 9; open register 2 Confirmation 16, 10 December 2026): a control, the AI included, may hold a payment or claim but never reject it, and a role other than the requester releases it (guarantee 8); `mgmt.undecided.fraud-control-ai-limits-not-set` is no longer raised here. What else the AI may do within an area (entry, open question 5) is not recorded.
5. Settled: an alert about someone in Accounting & financial reporting goes to Compliance by named hand-over (Finance & Investor Relations 9).
6. Who changes a control (entry, open question 7): no guarantee covers a change.
7. The control status for Compliance's testing and fraud risk for Enterprise risk cross a domain boundary with no context-map row (entry, open question 9).
8. Which security, privacy and retention rules bind the alerts (entry, Personal data).
