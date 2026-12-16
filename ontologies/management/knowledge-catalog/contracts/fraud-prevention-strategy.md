---
id: mgmt:catalog/contract/fraud-prevention-strategy
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/fraud-prevention-strategy
graph_nodes: [mgmt:capability/fraud-prevention-strategy]
sources:
  - mgmt:catalog/capability/fraud-prevention-strategy
  - mgmt:catalog/specification/fraud-prevention-strategy
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/financial-fraud-controls
  - mgmt:catalog/contract/compliance-to-accounting-financial-reporting-fraud-prevention-strategy
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16, 20)
---

# Fraud-prevention strategy: capability contract

Promises the corporation that its strategy against financial fraud is set in Compliance by a person, reaches Accounting & financial reporting so that Finance operates the fraud controls under it, is revised when a fraud case shows a weakness, and passes the fraud risk it addresses to Enterprise risk; and that setting it never operates or changes a control and never establishes facts about a person. Written for `mgmt:journey/suspected-financial-fraud`, stage 6. What the strategy contains is not recorded, so the contract promises how it is set and where it goes, not what it says.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The findings of a fraud investigation | The established facts and loss, and the weakness they show in the strategy or the controls, without names (steward survey Finance & Investor Relations 9). Only what bears on the strategy; never findings about a named person | Accounting & financial reporting (financial fraud investigation), over the Management context-map row Accounting & financial reporting to Compliance ("Fraud findings without names; a named hand-over when Accounting is implicated"; steward survey Finance & Investor Relations 9) | no: the strategy takes in what the case shows about controls, not about the person; the case record stays in Accounting & financial reporting | when the strategy is revised from a fraud case |
| A named hand-over of a finding that implicates someone in Accounting & financial reporting | The finding, naming the person it implicates, for an outside investigator | Accounting & financial reporting (financial fraud controls or investigation), by named hand-over to Compliance, over the same row (steward survey Finance & Investor Relations 9; Risk & Compliance 15) | yes: names a person; held in Compliance only for the outside investigation | when a finding implicates someone in Accounting & financial reporting |
| Control test results for the fraud controls | Whether each tested fraud control works | Compliance (control testing; same subdomain) | no | when the strategy is reviewed after a test |
| The fraud risk position | Fraud risk as recorded in the enterprise risk register | Enterprise risk (same domain; Enterprise risk officer) | no | when the strategy is set or reviewed |
| *Proposed.* The wish to read the strategy | Which version; an input fact, not a request that is approved | Accounting & financial reporting (Financial controller); Enterprise risk officer | no | when the strategy is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The fraud-prevention strategy, or its revision | The strategy the fraud controls are operated under (Management glossary). Open: its content (entry, open question 2) | Accounting & financial reporting (context-map row; cross-domain contract); held in Compliance | no |
| The fraud risk the strategy addresses | Fraud risk, in Compliance's terms, for the enterprise risk register | Enterprise risk (same domain; graph edge "destination of fraud risk for the enterprise register") | no |

## Preconditions

1. For a revision in `mgmt:journey/suspected-financial-fraud`: the financial fraud investigation has established the facts and the loss and reported its findings (stage 5; specification, "A weakness a fraud case shows leads to a revision of the strategy", Given).
2. For reading: a strategy has been set.

## Guarantees

1. The strategy is set or revised in Compliance by a person; *Proposed:* AI only helps with analysis and drafting ("The strategy is set in Compliance and Finance operates the controls under it"; graph mode, a candidate).
2. The strategy, and each revision, reaches Accounting & financial reporting, where Finance operates the fraud controls under it and does not set or change it (same scenario; policy, points 2 and 3).
3. A weakness a fraud case shows leads to a revision of the strategy, and no control is changed by the revision itself ("A weakness a fraud case shows leads to a revision of the strategy"; policy, point 1).
4. Setting or revising the strategy operates no fraud control and establishes no facts about a person ("Setting the strategy operates no control and makes no finding about a person").
5. Expenses and company cards are covered by the strategy and their fraud controls are operated in Accounting & financial reporting ("Expenses and company cards are covered by the strategy and controlled in Accounting & financial reporting"; policy, point 4).
6. The fraud risk the strategy addresses is passed to Enterprise risk for the register ("The fraud risk the strategy addresses reaches the enterprise risk register"; graph edge).
7. *Proposed.* Nothing is invented where the strategy's content, its review interval or who agrees it is not recorded: the work stops on the open question (entry, open questions 1 and 2).
8. Where suspected fraud implicates the Financial controller, or anyone else in Accounting & financial reporting, it is not investigated there: the finding passes to Compliance by named hand-over, and Compliance has it investigated by an outside investigator ("Fraud implicating the Financial controller is investigated under Compliance"; steward survey Risk & Compliance 15 and Finance & Investor Relations 9). The investigation runs in `mgmt:capability/controller-fraud-outside-investigation`; this contract promises only where it is placed.
9. Every other finding reaches Compliance without names; the strategy is revised from what a finding shows about controls, never from who was involved (steward survey Finance & Investor Relations 9; guarantee 4). No scenario of its own.

## Error behaviour

All codes are *new*, proposed in this run's notes, except the two reused ones marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The strategy is asked for and none has been set | `mgmt.not-found.fraud-prevention-strategy-not-set` | Nothing is returned as the strategy | Has the strategy set |
| *Proposed.* The strategy is to be set and who agrees it (the Compliance officer or the Management Team) is not recorded | `mgmt.undecided.fraud-prevention-strategy-agreement-not-set` | The strategy is set by the accountable role holder and the use is flagged | Stops and raises the open question (entry, open question 1) |
| *Proposed.* What the strategy must contain, or how often it is reviewed, is needed | `mgmt.undecided.fraud-prevention-strategy-content-not-defined` | Nothing is assumed as content or interval (guarantee 7) | Stops and raises the open question (entry, open question 2) |
| The strategy is asked to operate or change a control, or to establish facts about a person | `mgmt.not-permitted.fraud-strategy-operates-no-control-and-finds-no-facts` | Nothing of the kind is done (guarantee 4) | Takes the control to Accounting & financial reporting and the facts to financial fraud investigation |
| *Proposed.* A control is to be changed after a revision | `mgmt.undecided.fraud-control-change-authority` (existing) | The control stays as it was | Stops and raises the open question (financial fraud controls contract) |
| Accounting & financial reporting has not received the strategy | `mgmt.not-ready.fraud-prevention-strategy-not-received` (existing; raised on the Finance side) | No control is operated as if the strategy called for it | Compliance publishes the strategy |

## Rules enforced

- `mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy`: guarantees 2, 3, 4 and 5 (points 1 to 4).
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: the strategy goes out in the open-host form every domain consumes as is (output; context map, section 2). Whether the strategy is itself an obligation is open (entry, open question 6).
- The capability's candidate mode (graph: AI-assisted): guarantee 1. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of *Investigating suspected financial fraud* (`mgmt:journey/suspected-financial-fraud`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Financial fraud investigation (`mgmt:capability/financial-fraud-investigation`) | precedes | Fraud-prevention strategy | Stage 5 before stage 6; precondition 1 rests on its findings, which reach Compliance over the row Accounting & financial reporting to Compliance. `requires` is not claimed: no decision names the edge (open question 3) |
| Financial fraud controls (`mgmt:capability/financial-fraud-controls`) | requires | Fraud-prevention strategy | The controls' precondition 1: the strategy has reached Accounting & financial reporting (financial fraud controls contract) |
| Fraud-prevention strategy | parallel_with | Provision and liability accounting (`mgmt:capability/provision-and-liability-accounting`) | Both used in stage 6; booking the loss does not wait on the strategy, nor the strategy on the booking |

## Links

- Capability entry: [`../capabilities/fraud-prevention-strategy.md`](../capabilities/fraud-prevention-strategy.md)
- Specification: [`../specifications/fraud-prevention-strategy.feature`](../specifications/fraud-prevention-strategy.feature)
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"
- Cross-domain contracts it relies on: [`compliance-to-accounting-financial-reporting-fraud-prevention-strategy`](compliance-to-accounting-financial-reporting-fraud-prevention-strategy.md) (the strategy out)

## Open questions

1. Who agrees the strategy (entry, open question 1).
2. Its content and review interval (entry, open question 2).
3. *Settled for findings (steward survey Finance & Investor Relations 9, as amended; second open register mgmt2-032; confirmations of 10 December 2026, points 16 and 20):* findings reach Compliance without names, or by named hand-over where someone in Accounting & financial reporting is implicated, over the row Accounting & financial reporting to Compliance; `mgmt.undecided.fraud-findings-link-not-agreed` is no longer raised here. Still open: how the operation of the controls comes back (entry, open question 3), and whether financial fraud investigation now `requires` this capability (no decision names the edge).
4. Whether the strategy reaches Payables directly (entry, open question 4).
5. Whether payroll is covered (entry, open question 5).
6. Whether the strategy is an obligation in the obligations register (entry, open question 6).
7. Steward survey Risk & Compliance 15 and Finance & Investor Relations 9 place an investigation implicating the Financial controller, or anyone in Accounting & financial reporting, under Compliance with an outside investigator, on a named hand-over (guarantee 8). It runs in `mgmt:capability/controller-fraud-outside-investigation` (open register mgmt-065; second open register mgmt2-032).
