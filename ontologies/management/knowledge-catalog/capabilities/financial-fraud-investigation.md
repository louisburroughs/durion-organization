---
id: mgmt:catalog/capability/financial-fraud-investigation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/financial-fraud-investigation]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Decisions from review, "Who owns employee expenses, company cards and financial fraud?" and "Can a Management Team member's complaint be investigated from inside?")
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Accounting & financial reporting; no row carries fraud findings out of Accounting & financial reporting)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/supplier-or-third-party-claim; mgmt:journey/suspected-financial-fraud; mgmt:journey/insurance-claim; mgmt:journey/fraud-prevention-strategy-cycle)
  - ontologies/management/knowledge-graph/graph.yaml (capability, its edges, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - mgmt:catalog/capability/financial-fraud-controls
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-032)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-034)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-097)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmations 5 and 20)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-025, Q-026, Q-028, Q-042)
---

# Financial fraud investigation

Investigates suspected financial fraud, establishes the facts and the loss, and reports the findings to those who must act on them.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map places "preventing, detecting and investigating financial fraud under Compliance's strategy" in this subdomain. Operating the controls that detect fraud is a capability of its own in the same subdomain (`mgmt:capability/financial-fraud-controls`); the strategy sits in Compliance (Risk & Compliance).

The graph ties the capability to four subdomains in other domains, as destinations of what it finds:

- Compliance: "destination of findings under the fraud-prevention strategy".
- Employment & separation (Human Resources): "handling of the conduct of an employee involved".
- Disputes & claims (Risk & Compliance): "destination of cases that lead to a claim".
- Enterprise risk (Risk & Compliance): "destination of the loss for risk reporting and insurance".

Rows to all four are decided: Compliance, Disputes & claims and Employment & separation (Finance & Investor Relations 9; Risk & Compliance 15; Confirmation 20, 10 December 2026), and Enterprise risk on the main branch, carrying only the loss and the risk entry (second confirmation cycle, Q-026, 10 December 2026; Open questions 3).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Payables specialist (payment, expense and card records relevant to the case); Billing operations specialist (billing, refund and credit records relevant to the case).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: establishing facts about people is confidential and consequential, so a person leads; AI analyses the transactions.

## Starts when

A fraud control flags an anomaly, or someone reports suspected financial fraud (trigger of `mgmt:journey/suspected-financial-fraud`). The fraud alert is what was detected, not a finding (glossary, "Fraud alert"; `mgmt:catalog/contract/financial-fraud-controls`, guarantee 5).

## Ends when

The facts and the loss are established and the findings are reported to those who must act on them (graph description; outcome of `mgmt:journey/suspected-financial-fraud`). In `mgmt:journey/supplier-or-third-party-claim` the capability's part ends with the report, at stage 1, that a supplier or another party has failed to meet what it owes the corporation; taking in and pursuing the claim is Disputes & claims' (stages 2 to 4).

## Exceptions

Settled by a map, a decision or the graph:

- The investigation does not set or change the fraud-prevention strategy or the controls; the strategy is Compliance's ([policy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md)). Correcting the controls is a later stage of `mgmt:journey/suspected-financial-fraud` (stage 6), in financial fraud controls and the fraud-prevention strategy.
- The investigation decides nothing about an employee's conduct: that is handled in Employment & separation (graph edge), where corrective outcome decisions sit (`mgmt:journey/suspected-financial-fraud`, stage 5).
- The investigation does not take in or pursue a claim: every claim by or against the corporation, whoever the other party, is handled in Disputes & claims ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), points 1 and 3).
- The investigation books nothing: booking the loss is provision and liability accounting (`mgmt:journey/suspected-financial-fraud`, stage 6; `mgmt:journey/supplier-or-third-party-claim`, stage 5).

- A suspicion that implicates anyone in Accounting & financial reporting, the Financial controller included, is not investigated here: it passes to Compliance by named hand-over and is investigated by an outside investigator in `mgmt:capability/controller-fraud-outside-investigation`, which replaces this capability at stages 4 and 5 of `mgmt:journey/suspected-financial-fraud` on the branch `controller-implicated` (Finance & Investor Relations 9, amended; open register mgmt-065; second open register mgmt2-032, mgmt2-097).
- On that branch, Accounting & financial reporting receives only the established loss amount and the control failures it must correct, for stage 6 ("Correction of controls and booking of the loss"), never the findings in full (second open register, mgmt2-031). Compliance holds the legal hold notice there, and Accounting & financial reporting is told only what to preserve, since someone in it may be implicated (Confirmation 5, 10 December 2026). Governance is told whenever someone in Accounting & financial reporting is investigated (Confirmation 20); that notice goes from the outside route, not from here.
- On the main route, findings that concern an employee's conduct go to Employment & separation, which takes them as given, does not reinvestigate, and decides any conduct outcome (Confirmation 20; second confirmation cycle, Q-025).
- On the main route, Enterprise risk receives the loss and the risk entry, and nothing else of the findings (second confirmation cycle, Q-026).

Not settled; each is an open question:

- The suspicion concerns someone outside Accounting & financial reporting who works on the investigation, or a C-level executive (Open questions 1 and 7).
- The investigation involves an employee: whether Human Resources also investigates the same facts on the main route (Open questions 2; gap in `mgmt:journey/suspected-financial-fraud`, stage 4).
- Records must be preserved: Accounting & financial reporting is not among those who may request a legal hold (Open questions 4; gap in `mgmt:journey/suspected-financial-fraud`, stage 3).
- The facts may need reporting to an authority (Open questions 6).

## Rules it depends on

- [Finance operates the fraud controls under Compliance's strategy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md) (Management Team, draft): point 1 places investigating in Accounting & financial reporting; point 2 keeps the strategy in Compliance.
- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft): a fraud finding that leads to a claim is pursued there.
- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support Team, draft): Accounting & financial reporting is not named.
- Decision "Can a Management Team member's complaint be investigated from inside?" ("Nobody investigates a complaint about themselves"): recorded for complaints about Management Team members; whether it reaches a fraud investigation is not said (Open questions 1).

## Used by

- `mgmt:journey/supplier-or-third-party-claim`, stage 1, "Report of the failure" (the journey's trigger names Finance among those who report; "Comes from: Accounting: financial fraud investigation").
- `mgmt:journey/suspected-financial-fraud`, stages 4 ("Investigation of the facts and loss") and 5 ("Reporting of findings and follow-on action"), on the main route only; on the branch `controller-implicated` both stages use `mgmt:capability/controller-fraud-outside-investigation` in its place (open register mgmt-065; second open register mgmt2-097).
- `mgmt:journey/insurance-claim`, stage 1, "Notice of the loss or claim to Enterprise risk".
- `mgmt:journey/fraud-prevention-strategy-cycle`, stage 4, "Intake of fraud findings".

## Specification

[`../specifications/financial-fraud-investigation.feature`](../specifications/financial-fraud-investigation.feature)

## Contract

[`../contracts/financial-fraud-investigation.md`](../contracts/financial-fraud-investigation.md) (draft)

## Personal data

Yes, flagged. The investigation establishes facts that may concern an employee, a card holder, a customer or a person at a supplier, and the records it draws on (payments, expenses, cards, billing, refunds, credits) may identify them. The investigation record is held in Accounting & financial reporting. Which security, privacy and retention rules bind it is for Business Support's Data Management & Security to say; nothing is in a catalog.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. See the run notes, evidence needed (reporting fraud to authorities; investigating employees; US federal and state, Canada federal and provincial).

## Open questions

1. **Settled (Finance & Investor Relations 9, amended in review, 7 December 2026):** a finding or suspicion that implicates someone in Accounting & financial reporting passes to Compliance by named hand-over, and Compliance has it investigated by an outside investigator; other findings reach Compliance without names. No context-map row carries either yet, and how the outside investigator is engaged is not recorded.
2. *Settled for the route* (Confirmation 20, 10 December 2026): on the main route, findings that concern an employee's conduct go to Employment & separation, which decides any conduct outcome; only what it must act on crosses (Finance & Investor Relations other 17). Still open, for Human Resources to say: whether it also investigates the same facts (`mgmt:capability/complaint-investigation`) on the main route, as it does not on the outside route (mgmt2-033) (gap in `mgmt:journey/suspected-financial-fraud`, stage 4).
3. How the findings reach Compliance, Employment & separation, Disputes & claims and Enterprise risk: the graph names all four as destinations. Settled for three: findings reach Compliance without names, with a named hand-over when someone in Accounting & financial reporting is implicated (Finance & Investor Relations 9); a row runs straight from Accounting & financial reporting to Disputes & claims (Risk & Compliance 15); and a row runs to Employment & separation (Confirmation 20). *Settled for the fourth* (second confirmation cycle, Q-026, 10 December 2026): a row runs from Accounting & financial reporting to Enterprise risk for the main branch, carrying only the loss and the risk entry; it mirrors the row from Compliance for the outside investigator's findings. `mgmt.undecided.fraud-findings-handover-not-agreed` is retired (Q-042). The cross-domain contracts for the rows to Employment & separation and Enterprise risk are written, with their events (third open register, mgmt3-017); the one for the row to Disputes & claims is still to be written. On the main branch the investigation `precedes` the Enterprise risk register (mgmt3-028).
4. How records are preserved on the main route: Accounting & financial reporting may not request a legal hold itself; the journey gap says it "would go through Compliance or Disputes & claims", which is not recorded as a route. *Settled for the branch `controller-implicated`* (second open register, mgmt2-034): Compliance requests a legal hold directly through `bss:capability/legal-hold-handling` at stage 3, before the outside investigator is instructed. A **Proposal** of `bss-data-management-security`, worded with this domain's change and not adopted: the investigator works from copies in a restricted repository, and for the hold's duration Accounting & financial reporting, which owns the finance system's configuration, withdraws the implicated person's ability to change or dispose of the held records through Identity & access management. *Settled* (Confirmation 5, 10 December 2026): on that branch Compliance holds the hold notice, and Accounting & financial reporting is told only what to preserve, since someone there may be implicated. *Settled* (second confirmation cycle, Q-028 and C-06): `mgmt:capability/finance-system-configuration` receives which records to preserve (`record-preservation-instruction`), not this capability; who carries out the preservation is answered by The Board (R-27, third open register): the Financial controller, unless Accounting may be implicated, when the Records manager places the hold.
5. *Settled for this capability* (third open register, mgmt3-044, 10 December 2026): a finding that a supplier or another party owes the corporation is reported as a failure, with the loss, to Disputes & claims on the decided row (Risk & Compliance 15; guarantee 4 of the contract), and Disputes & claims' intake decides whether it is a claim. This capability no longer raises `mgmt.undecided.vendor-issue-to-claim-handover`; when a vendor issue, or such a finding, becomes a claim stays open as a policy point in Disputes & claims and Procurement.
6. Whether and by whom suspected fraud is reported to law enforcement or another authority. No source in the repository; Compliance is the single point of contact for government inquiries, which is not the same thing.
7. **Settled (open register item mgmt-065, confirmed 9 December 2026; widened by second open register mgmt2-032 and mgmt2-097, confirmed 10 December 2026):** where the suspected person is anyone in Accounting & financial reporting, the Financial controller included, the capability `mgmt:capability/controller-fraud-outside-investigation` (Compliance; human-only, third-party provider, outside investigator engaged through Corporate purchasing and instructed by Compliance, accountable role the Compliance officer) replaces this capability at stages 4 and 5 of `mgmt:journey/suspected-financial-fraud` on the branch `controller-implicated`, and the Financial controller is removed from the roles of stages 4 to 6 of that branch, where the Compliance officer takes them. Still open: whether an outside investigator is used in other cases (for example a C-level executive).
8. What the AI may analyse and which records it may read; the mode's reason says only that AI analyses the transactions.
9. Who, besides the Financial controller, may read the findings of this capability's own investigations (a role question). *Settled for the outside investigator's findings* (second open register, mgmt2-031): Accounting & financial reporting receives only the established loss amount and the control failures it must correct, for stage 6, never the findings in full; Existing investor relations gets only what Governance releases under the disclosure policy.
10. Whether payroll is covered. Payroll sits in Human Resources and is not among the areas the journeys name; the financial fraud controls entry leaves the same point open.
