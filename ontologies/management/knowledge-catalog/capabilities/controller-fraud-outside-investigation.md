---
id: mgmt:catalog/capability/controller-fraud-outside-investigation
status: draft
steward: TBD
version: 0.1.0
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
---

# Outside investigation of fraud implicating the Financial controller

Has fraud that implicates the Financial controller investigated by an outside investigator, instructed by Compliance, so that nobody investigates their own area or themselves.

Candidate capability, proposed by the open register decision mgmt-065 (9 December 2026). Nothing here is agreed.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The decision of 7 December 2026 (steward survey Risk & Compliance 15; Finance & Investor Relations 9): fraud that implicates the Financial controller, or anyone else in Accounting & financial reporting, is not investigated in Accounting & financial reporting. It is investigated under Compliance by an outside investigator. The outside investigator is an external party that connects to Compliance through an anti-corruption layer (Management context map). The engagement is bought through Corporate purchasing in Procurement (Procurement's Suppliers row, `mgmt-shared-operations`).

Financial fraud investigation (`mgmt:capability/financial-fraud-investigation`, Accounting & financial reporting) keeps every other case. In `mgmt:journey/suspected-financial-fraud` this capability replaces it at stage 4 where the suspected person is the Financial controller.

## Roles

Candidates; none is agreed.

- Accountable: Compliance officer (`mgmt:role/compliance-officer`). Where the suspected person is the Financial controller, the Compliance officer takes the stages (4 to 6) that the Financial controller holds in any other case.
- The Corporate buyer (`mgmt:role/corporate-buyer`) holds the engagement as a corporate purchase; that is Procurement's capability, not this one.

## How it is done

Candidate. Mode: human-only. Provider: third-party (the outside investigator). Reason: who is investigated, and whether the investigator is independent, are matters of trust and judgement that a person in Compliance decides; no AI agent instructs the investigator, receives the findings on the corporation's behalf or decides what follows.

## Starts when

A suspicion of financial fraud implicates the Financial controller (reported by someone, or found through a fraud control), and it has been handed to Compliance by name (Finance & Investor Relations 9). In `mgmt:journey/suspected-financial-fraud` that is stage 4 ("Investigation of the facts and loss") in the branch for the Financial controller.

## Ends when

The outside investigator has established the facts and the loss, the Compliance officer has recorded the findings, and they have been handed to those who must act: Employment & separation for any conduct outcome, Disputes & claims where the loss becomes a claim, Enterprise risk for the loss, with the correction of the controls following in stage 6 under the Compliance officer.

## Exceptions

Settled by a recorded decision:

- A suspicion that implicates the Financial controller is not investigated in Accounting & financial reporting, and the Financial controller takes no part in it, in any stage of the branch (open register, mgmt-065).
- The Compliance officer instructs the outside investigator; the engagement is bought through Corporate purchasing (open register, mgmt-065).
- The investigation decides nothing about the Financial controller's employment: conduct outcomes sit in Employment & separation, as for any case (`mgmt:capability/financial-fraud-investigation`, exceptions).
- The capability does not take in or pursue a claim: that is Disputes & claims' ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md)).
- It does not set or change the fraud-prevention strategy or the controls: that is Compliance's strategy and Finance's operation ([policy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md)).

Not settled; each is an open question:

- Whether and by whom suspected fraud is reported to an authority (no source in the repository; same point as in `mgmt:capability/financial-fraud-investigation`, open question 6).
- How records are preserved for this case: the legal hold is requested by Compliance, which may do so directly (`mgmt:capability/government-inquiry-response` is a different case).
- How the investigation joins HR's investigation where the Financial controller is an employee under investigation.

## Rules it depends on

- [Finance operates the fraud controls under Compliance's strategy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md) (Management Team, draft).
- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft).
- No external constraint is linked: no law on investigating an officer, on the independence of an investigator or on reporting fraud is in the RAG (US federal and the states involved, which are not listed; Canada). No law is stated here.

## Used by

- `mgmt:journey/suspected-financial-fraud`, stage 4, in the branch where the suspected person is the Financial controller; and, in that branch, stages 5 and 6 with the Compliance officer in place of the Financial controller (graph changes proposed in the apply notes of the open register).

## Specification

[`../specifications/controller-fraud-outside-investigation.feature`](../specifications/controller-fraud-outside-investigation.feature)

## Contract

[`../contracts/controller-fraud-outside-investigation.md`](../contracts/controller-fraud-outside-investigation.md) (draft)

## Personal data

Yes, flagged. The investigation concerns a named officer and the records it draws on may identify employees, card holders or suppliers' staff. Which security, privacy and retention rules bind the investigation record is for Business Support's Data Management & Security to say.

## Evidence

No outside evidence is in the RAG for this capability. See the legal points above, which are open.

## Open questions

1. What qualifies an outside investigator (independence from Durion and from the person concerned), and how Compliance chooses one. No source.
2. Whether the Compliance officer alone may read the findings, and who else (the board, the CEO) is told and when, since the Financial controller is excluded.
3. Whether suspicion about someone else in Accounting & financial reporting follows the same route (the decision of 7 December 2026 says "anyone in Accounting & financial reporting"; the open register names the Financial controller).
4. Reporting to an authority; preservation of records; joining HR's investigation (see Exceptions).
5. The context-map rows: from Accounting & financial reporting to Compliance (the named hand-over) and from Compliance to Employment & separation (conduct outcome) are not in the Management context map.
