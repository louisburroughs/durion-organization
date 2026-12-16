---
id: mgmt:catalog/contract/controller-fraud-outside-investigation
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-032)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-034)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-097)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (4, 5, 20)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-21, mgmt3-065; mgmt3-016)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-04, mgmt4-064; R-01, mgmt4-073; C-06)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-012)
---

# Outside investigation of fraud implicating someone in Accounting & financial reporting: capability contract

Promises the corporation that a suspicion of fraud that implicates the Financial controller, or anyone else in Accounting & financial reporting, is not investigated in Accounting & financial reporting but under Compliance by an outside investigator the Compliance officer instructs, once a legal hold covering the records has been requested; that the person implicated takes no part in it; and that the findings are recorded by a person and each reader receives only what it must act on, without the investigation deciding a conduct outcome, pursuing a claim, changing the controls or booking the loss. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A suspicion implicating someone in Accounting & financial reporting | That a fraud alert or a report of suspected fraud implicates the Financial controller or anyone else in Accounting & financial reporting, by name | Accounting & financial reporting, by named hand-over (Finance & Investor Relations 9; context-map row 117); or anyone who reports (journey trigger). *Proposed:* Open: how a report arrives | yes | always |
| The legal hold request | That Compliance has requested a legal hold covering the records, through `bss:capability/legal-hold-handling` (second open register, mgmt2-034); Compliance holds the hold notice (confirmations of 10 December 2026, point 5) | Compliance (Compliance officer), at stage 3 of `mgmt:journey/suspected-financial-fraud` | no | before the investigator is instructed |
| The decision to instruct an outside investigator | That the Compliance officer has decided an investigator is needed and which, and that it meets the three tests (independent, competent, bound; third open register, P-21) | Compliance officer | no | before the investigator is instructed |
| The investigator's signed declaration | The confidentiality and conflicts declaration the investigator has signed, and its statement that it reports only to Compliance (P-21) | Outside investigator (external party, through the anti-corruption layer) | yes (names the investigator's lead) | before the investigator is instructed |
| The record of the investigator's choice | At least two firms' proposals, each checked against the three tests with evidence; the choice on fit, availability and cost, with reasons; that nobody implicated took part; and the board's confirmation, without them, where a founder or a board member is implicated (fourth open register, P-04) | Compliance officer; the board where a founder or a board member is implicated | no | before the investigator is instructed |
| The engagement of the investigator | That the investigator is engaged as a corporate purchase | Procurement (Corporate purchasing) | no | before the investigator is instructed |
| The outside investigator's findings | The facts established and the loss | Outside investigator (external party, through Compliance's anti-corruption layer) | yes, flagged | always, to record findings |
| *Proposed.* The wish to see an investigation | Which investigation | Compliance officer | no | when read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for engagement | That an outside investigator is needed, as a corporate purchase | Procurement (Corporate purchasing) | no |
| The instruction to the outside investigator | What is to be investigated and what is asked of the investigator | Outside investigator (external party, through the anti-corruption layer) | yes, flagged |
| The investigation record | That a suspicion was taken up, who was instructed and where the investigation stands | Compliance (held in Compliance) | yes, flagged |
| Notice that an investigation is open | That an investigation of someone in Accounting & financial reporting is open, whoever is investigated, for the board through `mgmt:capability/board-reporting` (mgmt2-031; confirmations of 10 December 2026, point 20) | Governance | no |
| What to preserve | Only which records must be preserved under the legal hold; never the hold notice itself, and never who is implicated (confirmations of 10 December 2026, point 5). On this branch the Compliance officer cannot rule out that Accounting & financial reporting is implicated, so the Records manager places the hold and receives what to preserve (fourth open register, R-01 and C-06). Sent as the event `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named` on the cross-domain contract [`compliance-to-records-management-retention-records-to-preserve`](compliance-to-records-management-retention-records-to-preserve.md), which replaces the retired contract to Accounting & financial reporting | Records management & retention (Business Support, `bss:subdomain/records-management-retention`) | no |
| The implication judgement | The Compliance officer's judgement whether Accounting & financial reporting may be implicated, recorded in the hold request (fourth open register, R-01) | Business Support, Records management & retention, with the hold request | no |
| The findings | The facts and the loss as the investigator established them, as the Compliance officer recorded them | Compliance officer | yes, flagged |
| The findings that concern an employee | The findings, for any conduct outcome | Employment & separation, over the row "Compliance -> Employment & separation" (mgmt2-022) | yes, flagged |
| What a claim needs | The findings a claim or an insurance claim rests on | Disputes & claims (same domain) | yes, flagged |
| The loss and the risk entry | The established loss, for the risk register | Enterprise risk (same domain) | no |
| The loss amount and the control failures | Only the established loss amount and the control failures it must correct, for stage 6; never the findings in full (mgmt2-031) | Accounting & financial reporting | no |
| The result for the board | When the investigation closes: the established loss and the control failures found (mgmt2-031) | Governance, for the board through `mgmt:capability/board-reporting` | no |

## Preconditions

1. A suspicion of financial fraud implicates the Financial controller or anyone else in Accounting & financial reporting and has been handed to Compliance by name ("A suspicion that implicates someone in Accounting & financial reporting is investigated under Compliance by an outside investigator", Given; Finance & Investor Relations 9; mgmt2-032).
2. For the instruction to the investigator: the engagement is in place as a corporate purchase ("The outside investigator is engaged through Corporate purchasing", Then).
3. For recording findings: the outside investigator has delivered its findings ("Findings are recorded by a person and each reader receives only what it must act on", Given).
4. *Proposed.* For reading: an investigation exists for what is asked about.
5. For the instruction to the investigator: a legal hold covering the records has been requested ("Records are preserved by a legal hold before the investigator is instructed", Given; mgmt2-034).
6. For the instruction to the investigator: the investigator meets the three tests and has signed the confidentiality and conflicts declaration ("Only an investigator that is independent, competent and bound is instructed", Given; third open register, P-21).
7. For the instruction to the investigator: the investigator was chosen by the fourth open register's method (P-04): at least two firms were asked for a proposal, each was checked against the three tests with evidence, the choice was made on fit, availability and cost with the reasons recorded, nobody implicated took part, and, if a founder or a board member is implicated, the board without them confirmed the choice ("The investigator is chosen by comparing at least two firms", Given).

## Guarantees

1. The suspicion is not investigated in Accounting & financial reporting, and the person implicated takes no part in the investigation or in any stage of the branch ("A suspicion that implicates someone in Accounting & financial reporting is investigated under Compliance by an outside investigator"; open register, mgmt-065; mgmt2-032).
2. The Compliance officer instructs the outside investigator, and the investigator is instructed only once the engagement is in place through Corporate purchasing ("The outside investigator is engaged through Corporate purchasing").
3. The Compliance officer holds the stages the Financial controller holds in any other case ("The Compliance officer takes the stages the Financial controller would hold").
4. The findings are recorded by a person, and are handed on only after they are recorded ("Findings are recorded by a person and each reader receives only what it must act on").
5. No outcome about the employment of the person implicated is decided in the investigation, and no claim is taken in or pursued in it ("The investigation decides no conduct outcome and pursues no claim"; policy `disputes-and-claims-handled-in-disputes-claims`, points 1 and 3).
6. The investigation leaves the fraud-prevention strategy and the controls unchanged and books nothing (policy `fraud-controls-operated-in-finance-under-compliance-strategy`, point 2).
7. *Proposed.* No AI agent instructs the investigator, records the findings or decides what follows (graph mode, human-only; "No AI agent instructs the investigator or records the findings").
8. No hand-over to another domain is made over an assumed link: the findings cross domains only over agreed rows, one for each reader (Employment & separation, mgmt2-022; Accounting & financial reporting and Governance, mgmt2-031; Disputes & claims and Enterprise risk inside Risk & Compliance; confirmations of 10 December 2026, point 20, which has the rows drawn); where no agreed row carries a message, it stays with the Compliance officer and the open question is raised.
9. Each reader receives only what it must act on: Accounting & financial reporting never receives the findings in full, only the established loss amount and the control failures it must correct; Governance is told whenever someone in Accounting & financial reporting is investigated, that the investigation is open, and receives the result for the board, and acts on none of the findings ("Findings are recorded by a person and each reader receives only what it must act on", "Accounting & financial reporting never receives the findings in full", "Governance is told that an investigation of someone in Accounting & financial reporting is open"; mgmt2-031; confirmations of 10 December 2026, point 20).
10. The investigator is instructed only once a legal hold covering the records has been requested through `bss:capability/legal-hold-handling`; the capability keeps no preservation rule of its own ("Records are preserved by a legal hold before the investigator is instructed"; mgmt2-034).
11. The outside investigation stays apart from Human Resources' investigation: Human Resources does not re-investigate the same facts or instruct or join the investigator, and the investigator decides nothing about employment ("The outside investigation stays apart from Human Resources' investigation"; mgmt2-033).
12. Compliance holds the hold notice for the records the investigation needs; only which records to preserve leaves Compliance, to Records management & retention on this branch (guarantee 15); Accounting & financial reporting, where someone may be implicated, is given nothing about the hold: not the hold notice, the hold request, the judgement or which records to preserve (fifth open register, mgmt5-012; "Compliance holds the hold notice and only what to preserve leaves Compliance"; confirmations of 10 December 2026, point 5, as changed by the fourth open register, C-06).
13. Only an outside investigator that meets three tests is instructed: independent (no work on Durion's accounting, books or audit in the last three years, and no tie to Accounting staff), competent (its lead holds a forensic accounting or fraud examination credential) and bound (it has signed a confidentiality and conflicts declaration and reports only to Compliance) ("Only an investigator that is independent, competent and bound is instructed"; third open register, P-21, mgmt3-065; policy content The Board set, draft, marked "needs evidence").
14. The investigator is chosen by comparing at least two firms' proposals against the three tests, with evidence, on fit, availability and cost; the reasons are recorded; nobody implicated takes part; if a founder or a board member is implicated, the board without them confirms the choice ("The investigator is chosen by comparing at least two firms"; fourth open register, P-04, mgmt4-064; policy content The Board set, draft, marked "needs evidence").
15. On this branch the hold request carries the Compliance officer's recorded judgement on implication, the Records manager places the hold, and what to preserve goes to Records management & retention, never to Accounting & financial reporting (fourth open register, R-01 and C-06).

## Error behaviour

New codes are listed in the open register apply notes (Error codes needed).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An investigation of fraud implicating someone in Accounting & financial reporting is begun there | `mgmt.not-permitted.controller-fraud-investigated-in-finance` (existing; meaning widened, see apply notes) | Nothing is investigated there (guarantee 1) | Hands the suspicion to Compliance by name |
| The investigator is to be instructed and no engagement is in place | `mgmt.not-ready.outside-investigator-not-engaged` (existing) | Nobody is instructed (guarantee 2) | Has the engagement made through Corporate purchasing |
| The investigator is to be instructed and no legal hold covering the records has been requested | `mgmt.not-ready.fraud-legal-hold-not-requested` (new, second open register apply notes) | Nobody is instructed (guarantee 10) | Requests the legal hold through `bss:capability/legal-hold-handling` |
| The investigator to be instructed fails one of the three tests, or has not signed the declaration | `mgmt.declined.outside-investigator-not-qualified` (new, third open register apply notes) | Nobody is instructed (guarantee 13) | Chooses another investigator that meets the tests, through Corporate purchasing |
| The investigator to be instructed was not chosen by comparing at least two firms, the reasons are not recorded, someone implicated took part, or the board has not confirmed a choice where a founder or a board member is implicated | `mgmt.declined.outside-investigator-not-qualified` (existing; meaning to be widened, see apply-4 notes) | Nobody is instructed (guarantee 14) | Completes the comparison and records the reasons, or obtains the board's confirmation |
| *Proposed.* The investigator does not deliver | `mgmt.provider-unavailable.outside-investigator-not-delivering` (existing) | The investigation stays open; nothing is concluded | Asks the investigator again; replacement is open |
| Findings are handed on before they are recorded | `mgmt.not-ready.fraud-findings-not-established` (existing) | Nothing is handed over (guarantee 4) | Records the findings first |
| The full findings are asked for by, or are to go to, a reader that may receive only part of them | `mgmt.not-permitted.fraud-findings-beyond-what-reader-acts-on` (new, second open register apply notes) | Nothing beyond what that reader acts on is given (guarantee 9) | Asks only for what it must act on |
| The hold notice, or more than what to preserve, is asked for by or is to go to Accounting & financial reporting | `mgmt.not-permitted.fraud-hold-notice-outside-compliance` (new, confirmations of 10 December 2026, point 5) | Compliance keeps the hold notice; only what to preserve leaves Compliance (guarantee 12) | Asks nothing more; the records are preserved in Records management & retention |
| *Proposed.* It is asked whether the facts are reported to an authority | `mgmt.undecided.fraud-report-to-authorities` (existing) | Nothing is reported by this capability | Stops and raises the open question |
| *Proposed.* The investigation is asked for and does not exist | `mgmt.not-found.controller-fraud-investigation-not-found` (existing) | Nothing is returned | Checks which investigation is meant |

`mgmt.undecided.fraud-findings-handover-not-agreed` and `mgmt.undecided.fraud-records-preservation-route` are no longer raised here: the row to Employment & separation is decided (mgmt2-022) and preservation is by the legal hold route (mgmt2-034).

## Rules enforced

- `mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy`: guarantee 6 (point 2).
- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 5 (points 1 and 3).
- Guarantee 1 rests on the decision of 7 December 2026, the open register decision mgmt-065 and the second open register mgmt2-032; guarantees 8 to 11 rest on the second open register (mgmt2-022, mgmt2-031, mgmt2-034, mgmt2-033), and guarantees 8, 9 and 12 also on The Board's confirmations of 10 December 2026 (points 20 and 5); guarantee 7 rests on the graph's candidate mode, not on a catalog rule.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Outside investigation of fraud implicating someone in Accounting & financial reporting | relates_to | Financial fraud investigation (`mgmt:capability/financial-fraud-investigation`) | On the branch `controller-implicated` it replaces that capability at stages 4 and 5 of `mgmt:journey/suspected-financial-fraud` (mgmt-065; mgmt2-097); no ordering edge is claimed |
| Outside investigation of fraud implicating someone in Accounting & financial reporting | requires | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | The investigator is engaged as a corporate purchase before it is instructed (guarantee 2) |
| Outside investigation of fraud implicating someone in Accounting & financial reporting | requires | Legal hold handling (`bss:capability/legal-hold-handling`) | A legal hold covering the records is requested before the investigator is instructed (precondition 5, guarantee 10; mgmt2-034) |

## Links

- Capability entry: [`../capabilities/controller-fraud-outside-investigation.md`](../capabilities/controller-fraud-outside-investigation.md)
- Specification: [`../specifications/controller-fraud-outside-investigation.feature`](../specifications/controller-fraud-outside-investigation.feature)
- Decisions: steward survey Risk & Compliance 15 and Finance & Investor Relations 9; open register mgmt-065; second open register mgmt2-008, mgmt2-022, mgmt2-031 to mgmt2-034, mgmt2-097; The Board's confirmations of 10 December 2026, points 4, 5 and 20.
- Cross-domain contracts it relies on: [`compliance-to-records-management-retention-records-to-preserve`](compliance-to-records-management-retention-records-to-preserve.md) (fourth open register, C-06), which replaces the retired [`compliance-to-accounting-financial-reporting-records-to-preserve`](compliance-to-accounting-financial-reporting-records-to-preserve.md) (third open register, mgmt3-016); no other written. The outside investigator is an external party. The rows it uses: Accounting & financial reporting to Compliance (named hand-over); Compliance to Employment & separation (mgmt2-022); Compliance to Accounting & financial reporting (the loss amount and control failures only; what to preserve goes to Records management & retention, C-06) and Compliance to Governance (notice and result), drawn under confirmation 20; Disputes & claims and Enterprise risk are inside Risk & Compliance.

## Open questions

1. *Decided (third open register, P-21):* what qualifies an outside investigator (guarantee 13, precondition 6). *Decided 11 December 2026 (fourth open register, P-04):* how Compliance chooses (guarantee 14, precondition 7). Both are marked "needs evidence" (E-07: privilege, credentials; US and Canada not checked).
2. *Decided (mgmt2-031):* the readers and what each receives (guarantee 9). Who reads in each subdomain is a role question.
3. *Decided (mgmt2-032):* the route applies to anyone in Accounting & financial reporting.
4. Reporting to an authority (needs evidence, mgmt2-035). *Decided:* preserving records by the legal hold route (mgmt2-034); apart from HR's investigation (mgmt2-033).
5. *Decided (mgmt2-022):* the row Compliance to Employment & separation; row 117 carries the named hand-over.
6. *Decided (confirmations of 10 December 2026, point 5, as changed by C-06 and mgmt5-012):* Compliance holds the hold notice; on this branch Accounting & financial reporting is given nothing about the hold and what to preserve goes to Records management & retention (guarantees 12 and 15). The request travels on the existing row between Compliance and the Business Support Team ("Legal hold requests ..."); how `bss:capability/legal-hold-handling` keeps the notice with Compliance and tells Accounting & financial reporting only what to preserve is for `bss-data-management-security` (needs agreement from `bss-data-management-security`). The restricted-repository Proposal of `bss-data-management-security` is not adopted (entry, Personal data). *Changed 11 December 2026 (fourth open register, R-01 and C-06):* on this branch what to preserve goes to Records management & retention (guarantee 15). *Settled (fourth open register, L4-21; fifth open register, mgmt5-013):* this branch always counts as implicated. *Decided 11 December 2026 (fifth open register, mgmt5-012):* where Accounting may be implicated, nothing about the hold travels to Accounting & financial reporting: not the hold request, not the judgement and not what to preserve (entry, open question 6).
