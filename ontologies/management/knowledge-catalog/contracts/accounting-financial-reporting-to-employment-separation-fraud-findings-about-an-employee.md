---
id: mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/accounting-financial-reporting
  to: mgmt:subdomain/employment-separation
  carries: "Findings of a fraud investigation that concern an employee, for any conduct outcome"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/accounting-financial-reporting
  - mgmt:subdomain/employment-separation
  - mgmt:capability/financial-fraud-investigation
  - mgmt:capability/corrective-outcome-decisions
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Employment & separation)
  - mgmt:catalog/capability/financial-fraud-investigation
  - mgmt:catalog/contract/financial-fraud-investigation
  - mgmt:catalog/specification/financial-fraud-investigation
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 20)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-025)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-017)
---

# Fraud findings about an employee: cross-domain contract

Accounting & financial reporting gives Employment & separation the findings of a financial fraud investigation that concern an employee, so that Employment & separation can decide any conduct outcome. It covers only the main branch of `mgmt:journey/suspected-financial-fraud`, where nobody in Accounting & financial reporting is implicated. It promises nothing about the outcome: Employment & separation takes the findings as given and decides. Written in the third open register (work item mgmt3-017, 10 December 2026).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Accounting & financial reporting | Employment & separation | Findings of a fraud investigation that concern an employee, for any conduct outcome (the main branch of suspected-financial-fraud, nobody in Accounting & financial reporting implicated) | Employment & separation is a reader of the findings in both branches (mgmt2-033; Confirmation 20) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. On the other branch (someone in Accounting & financial reporting implicated) the findings come from Compliance's outside investigation on the row Compliance to Employment & separation; this contract does not cover that branch.

## Owner

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team: it owns the meaning of the findings it exposes. Employment & separation (Human Resources domain) receives them and owns every conduct outcome. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/financial-fraud-investigation` (operation `hand-over-findings`). Receiving capability: `mgmt:capability/corrective-outcome-decisions` (operation `record-corrective-outcome`, input "Findings of a fraud investigation in Accounting & financial reporting that concern an employee"), as its tool design names it.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The findings that concern an employee | The facts the investigation established about the employee's part, and the loss; only what Employment & separation must act on (Finance & Investor Relations other 17) | yes: they concern a named employee | When the findings are established (capability contract, guarantee 2) |

Event: `mgmt:event/financial-fraud-investigation/employee-findings-handed-over`, emitted by `mgmt:operation/financial-fraud-investigation/hand-over-findings`.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from Employment & separation on this link | The row runs one way | no | – |

## Permitted interactions

Kind of interface: a hand-over of established findings inside the Management Team, one way.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Accounting & financial reporting | Pass the established findings that concern an employee | Decide or propose an outcome about the employee's conduct (capability contract, guarantee 5); pass findings before they are established; pass findings from the branch where someone in Accounting & financial reporting is implicated |
| Employment & separation | Take the findings as given and decide any conduct outcome | Re-investigate the facts on this link; ask Accounting & financial reporting for the findings in full beyond what concerns the employee |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Fraud alert | Management | Not a finding; an alert does not cross this link |
| Findings | none | The facts and the loss the investigation established; not in a glossary (reported for the Management glossary) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Findings are asked for or to be passed before the investigation has established them | `mgmt.not-ready.fraud-findings-not-established` | Waits for the established findings |
| An outcome about the employee's conduct is asked of the investigation | `mgmt.not-permitted.conduct-outcome-by-fraud-investigation` | Decides the outcome itself, in Employment & separation |
| The suspicion implicates someone in Accounting & financial reporting | `mgmt.not-permitted.controller-fraud-investigated-in-finance` | Receives the findings from Compliance's outside investigation instead, on the row Compliance to Employment & separation |

## Links

- Capability contracts on each side: Accounting & financial reporting: [`financial-fraud-investigation`](financial-fraud-investigation.md). Employment & separation: [`corrective-outcome-decisions`](corrective-outcome-decisions.md).
- Specification: [`../specifications/financial-fraud-investigation.feature`](../specifications/financial-fraud-investigation.feature)
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md)
- Decisions: Finance & Investor Relations 9; open register 2, mgmt2-033 and Confirmation 20; second confirmation cycle, Q-025.

## Open questions

1. *Settled* (Confirmation 20; Q-025): Employment & separation takes the findings as given and does not re-investigate them.
2. Which security, privacy and retention rules bind the findings once received is Business Support's privacy policy and Employment & separation's retention schedule; neither is recorded here.
