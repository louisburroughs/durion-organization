---
id: mgmt:catalog/contract/financial-fraud-controls
status: draft
steward: TBD
version: 0.1.0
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
---

# Financial fraud controls: capability contract

Promises the corporation that transactions in payments, expenses, cards, billing and the books are checked by controls operated under Compliance's fraud-prevention strategy, that an anomaly is flagged and reviewed by the accountable role holder afterwards, and that the controls themselves make no finding about a person. Written for `mgmt:journey/period-close`, stage 5. What the controls are is not recorded anywhere, so the contract promises that controls run and are reviewed, not what any one of them tests.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The fraud-prevention strategy | The strategy the controls are operated under (context map: "Fraud-prevention strategy"). Open: its content (entry, open question 1) | Compliance (Risk & Compliance) | no | always |
| A transaction to check | A supplier payment, an expense claim, card spend, a billing item, refund or credit, a bank payment release, or an entry in the books, with the area it belongs to | Payables; Revenue collection & billing operations; Capital planning; Accounting & financial reporting (all in the same domain) | yes, flagged: it may belong to an employee, a card holder, a customer or a person at a supplier; held in the subdomain where it arises | always |
| The period to be locked | Which period is under review | Accounting & financial reporting (period close; same subdomain) | no | at the review and lock of a period. Open: what the controls then do (entry, open question 4) |
| The wish to see alerts | Which area or period; an input fact, not a request that is approved | Financial controller; financial fraud investigation (same subdomain) | no | when alerts are reviewed or an investigation starts |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the check | That the transaction passed the controls, or that an anomaly was found. Open: whether and when a transaction is blocked or held (entry, open question 3) | The subdomain where the transaction arose | follows the input |
| A fraud alert | That a control found an anomaly, in which transaction and area | Financial controller, for review afterwards; financial fraud investigation (same subdomain). Held in Accounting & financial reporting | yes, flagged: an alert may point at a person |
| Alerts and outcomes for review | The alerts raised and what became of each | Financial controller | yes, flagged |

## Preconditions

1. Compliance has set the fraud-prevention strategy and it has reached Accounting & financial reporting (context map, Compliance to Accounting & financial reporting; specification, "The controls are operated under Compliance's fraud-prevention strategy", Given).
2. The transaction arises in an area the controls cover: payments, expenses, cards, billing or the books (graph description; "A transaction in an area the controls cover is checked").
3. For reading alerts: an alert exists for the area or period asked about.

## Guarantees

1. The controls operated are those the strategy calls for, and operating them never sets or changes the strategy ("The controls are operated under Compliance's fraud-prevention strategy"; policy, points 1 and 2).
2. A transaction in an area the controls cover is checked by the controls for its area ("A transaction in an area the controls cover is checked").
3. An anomaly a control finds is raised as an alert ("An anomaly is flagged and reviewed by the accountable role holder afterwards").
4. The Financial controller reviews each alert and its outcome afterwards (same scenario; rests on the capability's candidate mode).
5. An alert is available to financial fraud investigation as what was detected ("A flagged anomaly is available to start an investigation"; trigger of `mgmt:journey/suspected-financial-fraud`).
6. The controls make no finding about a person; establishing the facts and the loss is left to financial fraud investigation ("Operating the controls establishes no facts about a person").
7. No control is invented where none is recorded: where it is not stated what a control requires, the check stops on the open question and does not pass or block by guess (entry, open question 2; no scenario).

## Error behaviour

All codes are *new*, proposed in this run's notes. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The controls are to be operated and no fraud-prevention strategy has reached Accounting & financial reporting | `mgmt.not-ready.fraud-prevention-strategy-not-received` | No control is operated as if the strategy called for it | Asks Compliance for the strategy |
| A transaction is to be checked and what the controls for its area require is not recorded | `mgmt.undecided.fraud-controls-not-defined` | The transaction is neither passed nor blocked by guess (guarantee 7) | Stops and raises the open question (entry, open question 2) |
| A control would block or hold a transaction | `mgmt.undecided.transaction-held-by-fraud-control` | Open: no rule says who releases it or what the team or person is told | Stops and raises the open question (entry, open question 3) |
| It is asked what the AI may block by itself | `mgmt.undecided.fraud-control-ai-limits-not-set` | Open | Stops and raises the open question (entry, open question 5) |
| A period is to be locked and it is asked what the controls must show first | `mgmt.undecided.fraud-controls-at-period-lock` | Nothing is added as a condition of the lock by this contract | Stops and raises the open question (entry, open question 4) |
| A finding about a person is asked of the controls | `mgmt.not-permitted.finding-about-a-person-by-fraud-controls` | No finding is made (guarantee 6); the alert stands as what was detected | Takes the matter to financial fraud investigation |
| An alert concerns the accountable role holder or someone who applies the controls | `mgmt.undecided.fraud-alert-about-controls-operator` | The alert is kept; it is not reviewed by the person it concerns by assumption | Stops and raises the open question (entry, open question 6) |
| A control is to be changed | `mgmt.undecided.fraud-control-change-authority` | The control stays as it was | Stops and raises the open question (entry, open question 7) |
| A transaction arises in an area the description does not name (payroll) | `mgmt.undecided.fraud-controls-outside-named-areas` | Nothing is assumed about the area | Stops and raises the open question (entry, open question 8) |
| Alerts are asked for and none exists for the area or period | `mgmt.not-found.fraud-alert-not-found` | Nothing is returned as an alert | Checks the area and the period |

## Rules enforced

- `mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy`: precondition 1 and guarantee 1.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: the books are among the areas of precondition 2; nothing added here.
- The capability's candidate mode (graph: "a role holder reviews alerts and outcomes afterwards"): guarantees 3 and 4. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Closing the books for a period* (`mgmt:journey/period-close`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Financial fraud controls | parallel_with | Period close (`mgmt:capability/period-close`) | Both are used in stage 5, "Review and lock of the period". Whether the lock waits on the controls is open (entry, open question 4), so no `requires` is claimed |
| Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | precedes | Financial fraud controls | Order only: stages 2 and 4 come before stage 5. The books are an area the controls cover; no precondition here rests on a bookkeeping guarantee |

## Links

- Capability entry: [`../capabilities/financial-fraud-controls.md`](../capabilities/financial-fraud-controls.md)
- Specification: [`../specifications/financial-fraud-controls.feature`](../specifications/financial-fraud-controls.feature)
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md), [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"
- Cross-domain contracts it relies on: none written. The context-map row Compliance to Accounting & financial reporting ("Fraud-prevention strategy") has no contract yet; it belongs to Compliance, which owns what is exposed.

## Open questions

1. The content of the strategy and of the controls (entry, open questions 1 and 2): guarantees 1 and 2 promise that controls run, not what they test.
2. Blocking and holding (entry, open question 3): the Outputs table leaves it open, and no operation holds or releases a transaction.
3. What the controls do at the lock of a period (entry, open question 4): the only thing `mgmt:journey/period-close` asks of this capability, and it is not recorded.
4. The limits the AI works within (entry, open question 5).
5. Review of an alert about someone who operates the controls (entry, open question 6).
6. Who changes a control (entry, open question 7): no guarantee covers a change.
7. The control status for Compliance's testing and fraud risk for Enterprise risk cross a domain boundary with no context-map row (entry, open question 9).
8. Which security, privacy and retention rules bind the alerts (entry, Personal data).
