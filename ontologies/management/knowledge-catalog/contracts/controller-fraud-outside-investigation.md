---
id: mgmt:catalog/contract/controller-fraud-outside-investigation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/controller-fraud-outside-investigation
graph_nodes: [mgmt:capability/controller-fraud-outside-investigation]
sources:
  - mgmt:catalog/capability/controller-fraud-outside-investigation
  - mgmt:catalog/specification/controller-fraud-outside-investigation
  - mgmt:catalog/contract/financial-fraud-investigation
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
---

# Outside investigation of fraud implicating the Financial controller: capability contract

Promises the corporation that a suspicion of fraud that implicates the Financial controller is not investigated in Accounting & financial reporting but under Compliance by an outside investigator the Compliance officer instructs; that the Financial controller takes no part in it; and that the findings are recorded by a person and handed to those who must act, without the investigation deciding a conduct outcome, pursuing a claim, changing the controls or booking the loss. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A suspicion implicating the Financial controller | That a fraud alert or a report of suspected fraud implicates the Financial controller, by name | Accounting & financial reporting, by named hand-over (Finance & Investor Relations 9); or anyone who reports (journey trigger). Open: how a report arrives | yes | always |
| The decision to instruct an outside investigator | That the Compliance officer has decided an investigator is needed and which | Compliance officer | no | before the investigator is instructed |
| The engagement of the investigator | That the investigator is engaged as a corporate purchase | Procurement (Corporate purchasing) | no | before the investigator is instructed |
| The outside investigator's findings | The facts established and the loss | Outside investigator (external party, through Compliance's anti-corruption layer) | yes, flagged | always, to record findings |
| The wish to see an investigation | Which investigation | Compliance officer | no | when read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for engagement | That an outside investigator is needed, as a corporate purchase | Procurement (Corporate purchasing) | no |
| The instruction to the outside investigator | What is to be investigated and what is asked of the investigator | Outside investigator (external party, through the anti-corruption layer) | yes, flagged |
| The investigation record | That a suspicion was taken up, who was instructed and where the investigation stands | Compliance (held in Compliance) | yes, flagged |
| The findings | The facts and the loss as the investigator established them, as the Compliance officer recorded them | Compliance officer; to Employment & separation (for any conduct outcome), Disputes & claims (where the loss becomes a claim) and Enterprise risk (the loss). Open: no context-map row for the delivery to Employment & separation | yes, flagged |

## Preconditions

1. A suspicion of financial fraud implicates the Financial controller and has been handed to Compliance by name ("A suspicion that implicates the Financial controller is investigated under Compliance by an outside investigator", Given; Finance & Investor Relations 9).
2. For the instruction to the investigator: the engagement is in place as a corporate purchase ("The outside investigator is engaged through Corporate purchasing", Then).
3. For recording findings: the outside investigator has delivered its findings ("Findings are recorded by a person and handed to those who must act", Given).
4. For reading: an investigation exists for what is asked about.

## Guarantees

1. The suspicion is not investigated in Accounting & financial reporting, and the Financial controller takes no part in the investigation or in any stage of the branch ("A suspicion that implicates the Financial controller is investigated under Compliance by an outside investigator"; open register, mgmt-065).
2. The Compliance officer instructs the outside investigator, and the investigator is instructed only once the engagement is in place through Corporate purchasing ("The outside investigator is engaged through Corporate purchasing").
3. The Compliance officer holds the stages the Financial controller holds in any other case ("The Compliance officer takes the stages the Financial controller would hold").
4. The findings are recorded by a person, and are handed on only after they are recorded ("Findings are recorded by a person and handed to those who must act").
5. No outcome about the Financial controller's employment is decided in the investigation, and no claim is taken in or pursued in it ("The investigation decides no conduct outcome and pursues no claim"; policy `disputes-and-claims-handled-in-disputes-claims`, points 1 and 3).
6. The investigation leaves the fraud-prevention strategy and the controls unchanged and books nothing (policy `fraud-controls-operated-in-finance-under-compliance-strategy`, point 2).
7. No AI agent instructs the investigator, records the findings or decides what follows (graph mode, human-only; "No AI agent instructs the investigator or records the findings").
8. No hand-over to another domain is made over an assumed link: where no agreed link carries the findings, they stay with the Compliance officer and the open question is raised.

## Error behaviour

New codes are listed in the open register apply notes (Error codes needed).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An investigation of the Financial controller is begun in Accounting & financial reporting | `mgmt.not-permitted.controller-fraud-investigated-in-finance` (new) | Nothing is investigated there (guarantee 1) | Hands the suspicion to Compliance by name |
| The investigator is to be instructed and no engagement is in place | `mgmt.not-ready.outside-investigator-not-engaged` (new) | Nobody is instructed (guarantee 2) | Has the engagement made through Corporate purchasing |
| The investigator does not deliver | `mgmt.provider-unavailable.outside-investigator-not-delivering` (new) | The investigation stays open; nothing is concluded | Asks the investigator again; replacement is open |
| Findings are handed on before they are recorded | `mgmt.not-ready.fraud-findings-not-established` (existing) | Nothing is handed over (guarantee 4) | Records the findings first |
| Findings are to reach Employment & separation and no agreed link carries them | `mgmt.undecided.fraud-findings-handover-not-agreed` (existing) | The findings stay with the Compliance officer (guarantee 8) | Stops and raises the open question |
| It is asked whether the facts are reported to an authority | `mgmt.undecided.fraud-report-to-authorities` (existing) | Nothing is reported by this capability | Stops and raises the open question |
| Records are to be preserved | `mgmt.undecided.fraud-records-preservation-route` (existing) | No hold is requested over an assumed route | Stops and raises the open question |
| The investigation is asked for and does not exist | `mgmt.not-found.controller-fraud-investigation-not-found` (new) | Nothing is returned | Checks which investigation is meant |

## Rules enforced

- `mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy`: guarantee 6 (point 2).
- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 5 (points 1 and 3).
- Guarantee 1 rests on the decision of 7 December 2026 and the open register decision mgmt-065; guarantee 7 rests on the graph's candidate mode, not on a catalog rule.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Outside investigation of fraud implicating the Financial controller | relates_to | Financial fraud investigation (`mgmt:capability/financial-fraud-investigation`) | In the branch for the Financial controller it replaces that capability at stage 4 of `mgmt:journey/suspected-financial-fraud`; no ordering edge is claimed |
| Outside investigation of fraud implicating the Financial controller | requires | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | The investigator is engaged as a corporate purchase before it is instructed (guarantee 2) |

## Links

- Capability entry: [`../capabilities/controller-fraud-outside-investigation.md`](../capabilities/controller-fraud-outside-investigation.md)
- Specification: [`../specifications/controller-fraud-outside-investigation.feature`](../specifications/controller-fraud-outside-investigation.feature)
- Decisions: steward survey Risk & Compliance 15 and Finance & Investor Relations 9; open register mgmt-065.
- Cross-domain contracts it relies on: none written. The outside investigator is an external party; the hand-over from Accounting & financial reporting and the delivery to Employment & separation have no context-map row.

## Open questions

1. What qualifies an outside investigator and how Compliance chooses one (entry, open question 1).
2. Who besides the Compliance officer reads the findings (entry, open question 2).
3. Whether the route applies to others in Accounting & financial reporting (entry, open question 3).
4. Reporting to an authority, preserving records and joining HR's investigation (entry, open question 4).
5. The context-map rows for the named hand-over and the delivery to Employment & separation (entry, open question 5).
