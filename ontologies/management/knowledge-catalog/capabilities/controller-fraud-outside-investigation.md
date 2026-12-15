---
id: mgmt:catalog/capability/controller-fraud-outside-investigation
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/controller-fraud-outside-investigation]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from review, "Who owns employee expenses, company cards and financial fraud?")
  - ontologies/management/domain-models/context-map.md (Compliance to Outside investigator, external party; Procurement, Suppliers)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/suspected-financial-fraud)
  - mgmt:catalog/capability/financial-fraud-investigation
  - mgmt:catalog/capability/fraud-prevention-strategy
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 21)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-008)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-032)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-034)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-097)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (4, 5, 20)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-21, mgmt3-065; E-07, mgmt3-113)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-04, mgmt4-064; R-01, mgmt4-073; C-06)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-012)
---

# Outside investigation of fraud implicating someone in Accounting & financial reporting

Has fraud that implicates the Financial controller, or anyone else in Accounting & financial reporting, investigated by an outside investigator, instructed by Compliance, so that nobody investigates their own area or themselves.

Candidate capability, proposed by the open register decision mgmt-065 (9 December 2026) and widened by the second open register, mgmt2-032 (10 December 2026). Nothing here is agreed. The widened graph label was confirmed by The Board on 10 December 2026 (confirmations, point 4; graph id unchanged).

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The capability reaches its domain through `part_of` Compliance; no `relates_to` edge from the Risk & Compliance domain is drawn (second open register, mgmt2-008). The decision of 7 December 2026 (steward survey Risk & Compliance 15; Finance & Investor Relations 9, as amended in review): fraud that implicates the Financial controller, or anyone else in Accounting & financial reporting, is not investigated in Accounting & financial reporting. It passes to Compliance by named hand-over and is investigated under Compliance by an outside investigator; the route covers anyone in Accounting & financial reporting, not only the Financial controller (second open register, mgmt2-032). The outside investigator is an external party that connects to Compliance through an anti-corruption layer (Management context map). The engagement is bought through Corporate purchasing in Procurement (Procurement's Suppliers row, `mgmt-shared-operations`).

Financial fraud investigation (`mgmt:capability/financial-fraud-investigation`, Accounting & financial reporting) keeps every other case. In `mgmt:journey/suspected-financial-fraud` this capability replaces it at stages 4 and 5 on the branch `controller-implicated` (open register mgmt-065; second open register mgmt2-097).

## Roles

- Accountable: Compliance officer (`mgmt:role/compliance-officer`). On the branch, the Compliance officer takes the stages (4 to 6) that the Financial controller holds in any other case.
- The Corporate buyer (`mgmt:role/corporate-buyer`) holds the engagement as a corporate purchase; that is Procurement's capability, not this one.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only. Provider: third-party (the outside investigator). Reason: who is investigated, and whether the investigator is independent, are matters of trust and judgement that a person in Compliance decides; no AI agent instructs the investigator, receives the findings on the corporation's behalf or decides what follows.

## Starts when

A suspicion of financial fraud implicates the Financial controller or anyone else in Accounting & financial reporting (reported by someone, or found through a fraud control), and it has been handed to Compliance by name (Finance & Investor Relations 9). In `mgmt:journey/suspected-financial-fraud` that is stage 4 ("Investigation of the facts and loss") on the branch `controller-implicated`, after Compliance has requested a legal hold at stage 3 (mgmt2-034).

## Ends when

The outside investigator has established the facts and the loss, the Compliance officer has recorded the findings, and each reader has received only what it must act on (second open register, mgmt2-031): Employment & separation the findings that concern an employee, for any conduct outcome; Disputes & claims what it needs for a claim or an insurance claim; Enterprise risk the loss and the risk entry; Accounting & financial reporting only the established loss amount and the control failures it must correct, for stage 6, never the findings in full; and Governance the result (the established loss and the control failures found) for the board through board reporting. The correction of the controls follows in stage 6 under the Compliance officer.

## Exceptions

Settled by a recorded decision:

- A suspicion that implicates the Financial controller, or anyone else in Accounting & financial reporting, is not investigated in Accounting & financial reporting, and the person implicated takes no part in it, in any stage of the branch (open register, mgmt-065; Finance & Investor Relations 9; second open register, mgmt2-032).
- The Compliance officer instructs the outside investigator; the engagement is bought through Corporate purchasing (open register, mgmt-065).
- Records are preserved by the legal hold route: when the outside investigation starts, Compliance requests a legal hold directly through `bss:capability/legal-hold-handling` (stage 3 of the journey), before the investigator is instructed. The capability has no preservation rule of its own (second open register, mgmt2-034).
- The outside investigation stays apart from Human Resources' investigation. Its findings that concern an employee go to Employment & separation, which decides any conduct outcome on them (`mgmt:capability/corrective-outcome-decisions`; an outcome short of termination, or a referral to the reserved termination decision through `mgmt:journey/termination`). Human Resources does not re-investigate the same facts and does not instruct or join the outside investigator, and the investigator does not decide employment (second open register, mgmt2-033).
- Who reads the findings (second open register, mgmt2-031): Compliance; Employment & separation (conduct outcome), Disputes & claims (a claim or an insurance claim) and Enterprise risk (the loss and the risk entry), each receiving only what it must act on; Accounting & financial reporting only the established loss amount and the control failures it must correct, never the findings in full. Governance is told through `mgmt:capability/board-reporting` whenever someone in Accounting & financial reporting is investigated that the investigation is open (confirmations of 10 December 2026, point 20) and, when it closes, the result goes to the board through board reporting; Governance acts on none of the findings and does not investigate. Existing investor relations gets only what Governance releases under the disclosure policy.
- The findings reach Employment & separation over the Management context-map row "Compliance -> Employment & separation: findings of an outside fraud investigation that concern an employee, for any conduct outcome (controller-implicated branch of suspected-financial-fraud)" (second open register, mgmt2-022); a row is drawn for each other reader of the findings (Accounting & financial reporting, Disputes & claims, Enterprise risk) (confirmations of 10 December 2026, point 20).
- Compliance holds the hold notice. On this branch Accounting & financial reporting is always treated as implicated and is given nothing about the hold: not the hold request, not the Compliance officer's judgement and not what to preserve; all of it goes to Records management & retention (fourth open register, L4-21 and C-06; fifth open register, mgmt5-012 and mgmt5-013). From the investigation it gets only the established loss amount and the control failures to correct.
- The investigation decides nothing about the employment of the person implicated: conduct outcomes sit in Employment & separation, as for any case (`mgmt:capability/financial-fraud-investigation`, exceptions; mgmt2-033).
- The capability does not take in or pursue a claim: that is Disputes & claims' ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md)).
- It does not set or change the fraud-prevention strategy or the controls: that is Compliance's strategy and Finance's operation ([policy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md)).
- An outside investigator is acceptable only if it meets three tests (third open register, P-21, mgmt3-065; policy content The Board set, draft; marked "needs evidence", no outside source is in the RAG): **independent** (no work on Durion's accounting, books or audit in the last three years, and no tie to Accounting staff); **competent** (the lead holds a forensic accounting or fraud examination credential); **bound** (signs a confidentiality and conflicts declaration, and reports only to Compliance).
- How the investigator is chosen (fourth open register, P-04, mgmt4-064; policy content The Board set, draft; marked "needs evidence"): Compliance asks at least two firms for a proposal, checks each against the three tests with evidence, chooses on fit, availability and cost, and records the reasons. Nobody implicated takes part in the choice; if a founder or a board member is implicated, the board, without them, confirms the choice. The firm signs the declaration of the third test before it is instructed. Whether the firm is engaged through outside counsel to protect privilege, and which credentials count as competent, turn on law and professional standards not in the RAG (US and Canada not checked; third open register, E-07).
- The hold on this branch (fourth open register, R-01, mgmt4-073, and C-06): the Compliance officer judges whether Accounting & financial reporting may be implicated and records the judgement in the hold request. On this branch someone in Accounting & financial reporting is implicated by the branch's own condition, so the Records manager (`bss:role/records-manager`) places the hold, and the records-to-preserve contract goes to Records management & retention (`bss:subdomain/records-management-retention`), not to Accounting & financial reporting. This replaces, for this branch, the earlier wording that Accounting & financial reporting is told what to preserve (confirmations of 10 December 2026, point 5), which still holds when the Compliance officer rules implication out on another route.

Not settled; each is an open question:

- Whether and by whom suspected fraud is reported to an authority (needs evidence, second open register mgmt2-035; same point as in `mgmt:capability/financial-fraud-investigation`, open question 6). A research note "Duties to report to authorities" is to be added once its sources' licence is known (third open register, E-07, mgmt3-113); none is in the RAG yet.

## Rules it depends on

- [Finance operates the fraud controls under Compliance's strategy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md) (Management Team, draft).
- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft).
- Business Support's rule on who may request a legal hold: Compliance may request one directly (domain map, Compliance); the hold itself is handled in `bss:capability/legal-hold-handling` (`bss-data-management-security`).
- No external constraint is linked: no law on investigating an officer, on the independence of an investigator or on reporting fraud is in the RAG (US federal and the states involved, which are not listed; Canada). No law is stated here.

## Used by

- `mgmt:journey/suspected-financial-fraud`, on the branch `controller-implicated`: stage 4 (replacing `mgmt:capability/financial-fraud-investigation`; open register mgmt-065) and stage 5 (replacing it again; second open register mgmt2-097, which also removes the stage 5 gap); in that branch, stage 6 with the Compliance officer in place of the Financial controller. The branch condition's widening to anyone in Accounting & financial reporting (mgmt2-032) is listed in the second open register's apply notes.

## Specification

[`../specifications/controller-fraud-outside-investigation.feature`](../specifications/controller-fraud-outside-investigation.feature)

## Contract

[`../contracts/controller-fraud-outside-investigation.md`](../contracts/controller-fraud-outside-investigation.md) (draft)

## Personal data

Yes, flagged. The investigation concerns a named person in Accounting & financial reporting and the records it draws on may identify employees, card holders or suppliers' staff. Which security, privacy and retention rules bind the investigation record is for Business Support's Data Management & Security to say. **Proposal** of `bss-data-management-security`, not adopted (second open register, mgmt2-034): the investigator works from copies in a restricted repository (`bss:capability/restricted-repository-management`) with access through Identity & access management, and for the hold's duration Accounting & financial reporting withdraws the implicated person's ability to change or dispose of records through Identity & access management.

## Evidence

No outside evidence is in the RAG for this capability. See the legal points above, which are open.

## Open questions

1. *Decided 10 December 2026 (third open register, P-21, mgmt3-065):* the three tests (independent, competent, bound; Exceptions). Marked "needs evidence". *Decided 11 December 2026 (fourth open register, P-04, mgmt4-064):* how Compliance chooses (compare at least two firms; Exceptions). Also marked "needs evidence" (E-07).
2. *Decided 10 December 2026 (second open register, mgmt2-031):* the readers of the findings and what each receives (Exceptions). Which person reads them in each subdomain is a role question.
3. *Decided 10 December 2026 (second open register, mgmt2-032):* the route covers anyone in Accounting & financial reporting.
4. Reporting to an authority: needs evidence (mgmt2-035; the research note is to be added after a licence check, third open register E-07). *Decided 10 December 2026:* preservation by the legal hold route (mgmt2-034); the investigation stays apart from Human Resources' (mgmt2-033).
5. *Decided 10 December 2026 (second open register, mgmt2-022):* the row Compliance to Employment & separation is drawn; the named hand-over from Accounting & financial reporting to Compliance is row 117 of the Management context map.
6. *Decided 10 December 2026 (The Board's confirmations, point 5):* Compliance holds the hold notice; Accounting & financial reporting is told only what to preserve. The Proposal under Personal data stays not adopted. *Changed 11 December 2026 (fourth open register, R-01 and C-06):* where the Records manager places the hold, as on this branch, the records-to-preserve contract goes to Records management & retention (Exceptions). *Settled (fourth open register, L4-21; fifth open register, mgmt5-013):* this branch always counts as implicated, and Accounting & financial reporting gets only the loss amount and the control failures. *Decided 11 December 2026 (fifth open register, mgmt5-012, round 3):* where Accounting may be implicated, nothing about the hold travels on the Compliance to Accounting & financial reporting row.
7. *Decided 10 December 2026 (The Board's confirmations, points 4 and 20):* the wording "anyone in Accounting & financial reporting" is confirmed for the label, branch condition and error text; Governance is told whenever someone in Accounting & financial reporting is investigated; a context-map row is drawn for each reader of the findings.
