---
id: mgmt:catalog/contract/financial-fraud-investigation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/financial-fraud-investigation
graph_nodes: [mgmt:capability/financial-fraud-investigation]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
  - mgmt:catalog/capability/financial-fraud-investigation
  - mgmt:catalog/specification/financial-fraud-investigation
  - mgmt:catalog/contract/financial-fraud-controls
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-032)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-034)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-097)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmations 5 and 20)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-025, Q-026, Q-028, Q-042)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-017, mgmt3-028, mgmt3-044)
  - mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee
  - mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry
  - mgmt:catalog/contract/accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss
---

# Financial fraud investigation: capability contract

Promises the corporation that suspected financial fraud is investigated with a person leading, that the facts and the loss are established by the investigation and not taken from an alert, and that the findings are reported without the investigation deciding an employee's conduct, pursuing a claim, changing the controls or booking the loss. Written for `mgmt:journey/supplier-or-third-party-claim`, stage 1 ("Report of the failure"). A row runs from Accounting & financial reporting straight to Disputes & claims (Risk & Compliance 15), so a fraud loss that becomes a claim is delivered there; findings that concern an employee's conduct go to Employment & separation on the row drawn under Confirmation 20 (10 December 2026); and on the main branch of `mgmt:journey/suspected-financial-fraud` (nobody in Accounting & financial reporting implicated) only what Enterprise risk must act on, the loss and the risk entry, goes to Enterprise risk on the row agreed in the second confirmation cycle (Q-026, 10 December 2026).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A fraud alert | That a control found an anomaly, in which transaction and area (`mgmt:catalog/contract/financial-fraud-controls`, Outputs) | Financial fraud controls (same subdomain) | yes, flagged: it may point at a person | when the suspicion comes from a control |
| A report of suspected fraud | That someone suspects financial fraud, in which area. *Proposed:* Open: what a report must hold and how it arrives (entry, Starts when) | *Proposed:* Open: anyone, per the journey trigger ("someone reports") | yes, flagged: it may name a person | when the suspicion is reported rather than detected |
| Records relevant to the case | Payment, expense and card records | Payables (same domain); Payables specialist | yes, flagged: they may belong to an employee, a card holder or a person at a supplier | as the case calls for |
| Records relevant to the case | Billing, refund and credit records | Revenue collection & billing operations (same domain); Billing operations specialist | yes, flagged: they may identify a customer | as the case calls for |
| *Proposed.* The wish to see findings | Which investigation; an input fact, not a request that is approved | Financial controller | no | when findings are read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The investigation record | That a suspicion was taken up, from which alert or report, in which area, and where the investigation stands | Accounting & financial reporting; Financial controller | yes, flagged |
| The findings | The facts established and the loss, with which of the destinations the graph names the case concerns: Compliance, Employment & separation, Disputes & claims, Enterprise risk | Financial controller. To Compliance without names (Finance & Investor Relations 9); a loss for a claim to Disputes & claims (Risk & Compliance 15); what concerns an employee's conduct to Employment & separation, which takes the findings as given and decides any conduct outcome (Confirmation 20; Q-025). Enterprise risk receives only the loss and the risk entry (next row) | yes, flagged: findings may concern a person; none named to Compliance; to Employment & separation only what it must act on (Finance & Investor Relations other 17) |
| The loss and the risk entry, for Enterprise risk | On the main branch only: the loss established and the risk entry Enterprise risk must act on; nothing more of the findings (Q-026) | Enterprise risk (Risk & Compliance), received at `mgmt:operation/enterprise-risk-register/record-risk-report`; where the loss may be insured, also at the input "Notice of a loss that may be insured" of `mgmt:operation/insurance-programme-management/hand-over-claim-notification`. Mirrors row 162 (Compliance to Enterprise risk, outside-investigation branch) | no |
| A suspicion implicating someone in Accounting & financial reporting | Named hand-over, for an outside investigator (Finance & Investor Relations 9) | Compliance (Risk & Compliance) | yes |
| A report of a failure by a supplier or another party | That the findings show a supplier or another party failed to meet what it owes the corporation, and the loss | Disputes & claims (Risk & Compliance), straight from Accounting & financial reporting (Risk & Compliance 15; `mgmt:journey/supplier-or-third-party-claim` stage 1). The row is decided and drawn in the context map | yes, flagged where the other party is a person |

## Preconditions

1. A fraud alert has been raised or suspected financial fraud has been reported (trigger of `mgmt:journey/suspected-financial-fraud`; "Suspected fraud is investigated with a person leading and AI analysing the transactions", Given).
2. The suspicion concerns an area the capability covers: payments, expenses, cards, billing, refunds, credits or the books (journey description; graph edges of the contributing roles; "The records of the area concerned are drawn on", Given).
3. For a report of a failure by a supplier or another party: the findings have been established (guarantee 2; "Findings that a supplier or another party owes the corporation are reported as a failure", Given).
4. *Proposed.* For reading findings: an investigation exists for what is asked about.

## Guarantees

1. *Proposed.* The Financial controller leads the investigation, and AI analyses the transactions concerned; the AI does not establish the facts on its own ("Suspected fraud is investigated with a person leading and AI analysing the transactions"; candidate mode).
2. The facts and the loss are established by the investigation; an alert is treated as what was detected, not as a finding (glossary "Fraud alert"; `mgmt:catalog/contract/financial-fraud-controls`, guarantees 5 and 6; financial fraud controls specification, "Operating the controls establishes no facts about a person").
3. The records relevant to the case are drawn on where they are kept; the investigation does not move them out of their subdomains ("The records of the area concerned are drawn on").
4. Where the findings show that a supplier or another party failed to meet what it owes the corporation, that failure and the loss are reported for a claim, and the investigation does not take in or pursue the claim ("Findings that a supplier or another party owes the corporation are reported as a failure"; policy `disputes-and-claims-handled-in-disputes-claims`, points 1 and 3).
5. No outcome about an employee's conduct is decided in the investigation ("An employee's conduct is left to Employment & separation"; graph edge to Employment & separation).
6. The investigation leaves the fraud-prevention strategy and the fraud controls unchanged, and books nothing ("The investigation neither changes the controls nor books the loss"; policy `fraud-controls-operated-in-finance-under-compliance-strategy`, point 2; `mgmt:journey/suspected-financial-fraud`, stage 6).
7. No hand-over to another domain is made over an assumed link: findings leave only on the four agreed rows (Compliance, Disputes & claims, Employment & separation and Enterprise risk), and each destination receives only what it must act on (Finance & Investor Relations 9 and other 17; Risk & Compliance 15; Confirmation 20; second confirmation cycle, Q-026 and Q-042; no scenario).
8. Findings reach Compliance without names, except a finding that implicates someone in Accounting & financial reporting, which passes to Compliance by named hand-over and is not investigated here: Compliance has it investigated by an outside investigator ("A suspicion that implicates someone in Accounting & financial reporting is handed to Compliance"; Finance & Investor Relations 9).
9. On the main branch, Enterprise risk receives the loss and the risk entry, and nothing else of the findings ("Enterprise risk receives only the loss and the risk entry"; Q-026).

## Error behaviour

All codes are draft. No scenario covers the `undecided` ones; they stop and raise the open question. `mgmt.undecided.vendor-issue-to-claim-handover` is no longer raised here (third open register, mgmt3-044): the failure and the loss are reported to Disputes & claims on the decided row (guarantee 4), and intake decides whether it is a claim.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An investigation is to be opened with no fraud alert and no report of suspected fraud | `mgmt.not-ready.fraud-suspicion-not-recorded` | No investigation is opened | Brings the alert or the report |
| *Proposed.* The suspicion concerns an area the capability does not cover (payroll, for example) | `mgmt.undecided.fraud-investigation-outside-named-areas` | Nothing is assumed about the area | Stops and raises the open question (entry, open question 10) |
| The suspicion implicates the Financial controller or anyone else in Accounting & financial reporting | `mgmt.not-permitted.controller-fraud-investigated-in-finance` | It is not investigated here (guarantee 8) | Hands it to Compliance by name; Compliance has an outside investigator investigate |
| *Proposed.* Records are to be preserved and Accounting & financial reporting may not request a legal hold | `mgmt.undecided.fraud-records-preservation-route` | No hold is requested over an assumed route | Stops and raises the open question (entry, open question 4) |
| *Proposed.* It is asked whether the facts are reported to law enforcement or another authority | `mgmt.undecided.fraud-report-to-authorities` | Nothing is reported by this capability | Stops and raises the open question (entry, open question 6) |
| An outcome about an employee's conduct is asked of the investigation | `mgmt.not-permitted.conduct-outcome-by-fraud-investigation` | No outcome is decided (guarantee 5) | Takes the findings to Employment & separation on the row drawn under Confirmation 20 |
| The investigation is asked to pursue recovery from a supplier or another party | `mgmt.not-permitted.claim-pursuit-by-fraud-investigation` | No claim is pursued (guarantee 4) | Reports the failure for a claim |
| A report of a failure is asked for before the findings are established | `mgmt.not-ready.fraud-findings-not-established` | No failure is reported | Completes the investigation first |
| *Proposed.* Findings are asked for and no investigation exists | `mgmt.not-found.fraud-investigation-not-found` | Nothing is returned | Checks which investigation is meant |

## Rules enforced

- `mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy`: point 1 (investigating sits here) behind every guarantee; point 2 behind guarantee 6.
- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: points 1 and 3, guarantee 4.
- *Proposed.* The capability's candidate mode (graph: "a person leads; AI analyses the transactions"): guarantee 1. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Pursuing a claim against a supplier or other party* (`mgmt:journey/supplier-or-third-party-claim`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Financial fraud investigation | precedes | Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | Order only: stage 1 before stage 2, and the journey lists the investigation among the sources of the reported failure. The row to Disputes & claims is decided (Risk & Compliance 15); intake decides whether the reported failure is a claim, so no `requires` or `triggers` is claimed |
| Financial fraud investigation | precedes | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Journey `mgmt:journey/suspected-financial-fraud`, main branch only (`branch: main`): the loss and the risk entry go to the register after the findings are established (Q-026; third open register, mgmt3-028, 10 December 2026). In the graph |

## Links

- Capability entry: [`../capabilities/financial-fraud-investigation.md`](../capabilities/financial-fraud-investigation.md)
- Specification: [`../specifications/financial-fraud-investigation.feature`](../specifications/financial-fraud-investigation.feature)
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md), [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee`](accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee.md) and [`accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry`](accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry.md) (third open register, mgmt3-017, 10 December 2026; this domain owns the exposed side). The row to Disputes & claims (Risk & Compliance 15) is carried by [`accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss`](accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss.md) (fourth open register, mgmt4-006, 11 December 2026).

## Open questions

1. *Settled* (entry, open question 3): delivery to the four destinations the graph names: Compliance (Finance & Investor Relations 9), Disputes & claims (Risk & Compliance 15), Employment & separation (Confirmation 20, 10 December 2026) and Enterprise risk, the loss and the risk entry only (second confirmation cycle, Q-026). `mgmt.undecided.fraud-findings-handover-not-agreed` is retired with no replacement (Q-042). The cross-domain contracts for the rows to Employment & separation and Enterprise risk are written (mgmt3-017); the one for the row to Disputes & claims is written (fourth open register, mgmt4-006).
2. Settled: a suspicion that implicates someone in Accounting & financial reporting, the investigator included, goes to Compliance by named hand-over and an outside investigator (Finance & Investor Relations 9; guarantee 8). That route covers anyone in Accounting & financial reporting, and on the branch `controller-implicated` of `mgmt:journey/suspected-financial-fraud` `mgmt:capability/controller-fraud-outside-investigation` replaces this capability at stages 4 and 5 (second open register, mgmt2-032, mgmt2-097). From the outside investigator's findings, Accounting & financial reporting receives only the established loss amount and the control failures it must correct, for stage 6 (mgmt2-031). Governance is told whenever someone in Accounting & financial reporting is investigated (Confirmation 20); that notice goes from the outside route, not from this capability.
3. Settled for the route (Confirmation 20): on the main route, findings that concern an employee's conduct go to Employment & separation, which decides any conduct outcome; no facts about the employee go to Human Resources by any other route. Whether Human Resources also investigates the same facts on the main route, as it does not on the outside route (mgmt2-033), is Human Resources' to say. `mgmt.undecided.fraud-investigation-employee-joining-hr` is no longer raised here.
4. Preserving records on the main route (entry, open question 4). On the outside route Compliance requests the legal hold at stage 3 (mgmt2-034) and holds the hold notice; Accounting & financial reporting is told only which records to preserve, since someone there may be implicated (Confirmation 5, 10 December 2026), and receives it in `mgmt:capability/finance-system-configuration` (`record-preservation-instruction`), not here (Q-028; C-06).
5. *Settled for this capability* (third open register, mgmt3-044): the investigation reports the failure and the loss to Disputes & claims on the decided row, and Disputes & claims' intake decides whether it is a claim; this capability no longer raises `mgmt.undecided.vendor-issue-to-claim-handover`. When a vendor issue becomes a claim stays open as a policy point for Disputes & claims and Procurement.
6. Reporting to an authority (entry, open question 6); no source in the RAG.
7. What the AI may read and analyse, and which security, privacy and retention rules bind the investigation record (entry, open question 8; Personal data).
