---
id: mgmt:catalog/capability/financial-fraud-controls
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/financial-fraud-controls]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Risk & Compliance, Compliance; Decisions from review, "Who owns employee expenses, company cards and financial fraud?")
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Accounting & financial reporting)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/period-close; mgmt:journey/suspected-financial-fraud; mgmt:journey/finance-system-change; mgmt:journey/control-testing-cycle; mgmt:journey/fraud-prevention-strategy-cycle; mgmt:journey/supplier-invoice-to-payment; mgmt:journey/employee-expense-reimbursement; mgmt:journey/company-card-lifecycle)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
---

# Financial fraud controls

Operates the controls that prevent and detect financial fraud in payments, expenses, cards, billing and the books, under Compliance's fraud-prevention strategy.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The strategy the controls carry out sits in Compliance (Risk & Compliance). Investigating a suspected fraud is a capability of its own in the same subdomain (`mgmt:capability/financial-fraud-investigation`).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Payables specialist (application of the controls to supplier payments, expenses and cards); Billing operations specialist (application of the controls to billing, refunds and credits); Treasurer (application of the controls to bank accounts and payment release).
- The graph ties the capability to Compliance ("the fraud-prevention strategy; testing of the controls") without a contributing role there; the journey maps name the Compliance officer beside it in control testing and in the correction of controls.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: rule-based blocks and AI anomaly detection run on every transaction; a role holder reviews alerts and outcomes afterwards.

## Starts when

A transaction arises in an area the controls cover: a supplier payment, an expense claim, card spend, a billing item, refund or credit, a bank payment release, or an entry in the books (graph description and edges). In `mgmt:journey/period-close`, stage 5 ("Review and lock of the period"), the capability stands beside the period close; the period locks only when every alert is cleared or carried forward with a reason (Finance & Investor Relations 9).

## Ends when

The transaction has passed the controls, or an anomaly has been flagged as an alert and a role holder has reviewed the alert and the outcome afterwards (candidate mode). A flagged anomaly is one trigger of `mgmt:journey/suspected-financial-fraud` ("A fraud control flags an anomaly, or someone reports suspected financial fraud"); from there the matter is the investigation's.

## Exceptions

Settled by a map, a decision or the graph:

- The controls are operated under Compliance's fraud-prevention strategy; Finance does not set the strategy ([policy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md)).
- Operating the controls establishes no facts about a person: establishing the facts and the loss is financial fraud investigation, which a person leads (graph, that capability's description and mode reason).
- A control holds a transaction, never rejects it, and a role other than the requester releases it; the period locks only when every alert is cleared or carried forward with a reason; an alert that concerns someone who operates or reviews the controls goes on a named hand-over to Compliance and an outside investigator (Finance & Investor Relations 9, amended).

Not settled; each is an open question:

- No fraud-prevention strategy is published (Open questions 1).
- What the controls are and what each requires of a payment, a claim, a card, a billing item or a configuration change (Open questions 2).
- A transaction is held by a control: what the affected team or person is told (Open questions 3; holding, never rejecting, and release by a role other than the requester are settled, Finance & Investor Relations 9).
- A control has to be changed, after an investigation or a change of strategy (Open questions 7).
- Payroll: not among the areas the description names (Open questions 8).

## Rules it depends on

- [Finance operates the fraud controls under Compliance's strategy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md) (Management Team, draft; written with this entry).
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): the books are one of the areas the controls cover.
- [Signing authority is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): the bank controls and payment release the Treasurer applies the fraud controls to are operated under that authority; the payment-release controls themselves are treasury controls administration's.
- "Legal and regulatory obligations and the controls that meet them, published once for every domain" (domain map, Compliance): whether a fraud control is also a required control in Compliance's register is not recorded.

## Used by

- `mgmt:journey/period-close`, stage 5, "Review and lock of the period".
- `mgmt:journey/suspected-financial-fraud`, stages 1 ("Detection or report of suspected fraud") and 6 ("Correction of controls and booking of the loss").
- `mgmt:journey/supplier-invoice-to-payment`, stage 3; `mgmt:journey/employee-expense-reimbursement`, stage 2; `mgmt:journey/company-card-lifecycle`, stage 2; `mgmt:journey/finance-system-change`, stage 4; `mgmt:journey/control-testing-cycle`, stage 2; `mgmt:journey/fraud-prevention-strategy-cycle`, stage 2.

## Specification

[`../specifications/financial-fraud-controls.feature`](../specifications/financial-fraud-controls.feature)

## Contract

[`../contracts/financial-fraud-controls.md`](../contracts/financial-fraud-controls.md) (draft)

## Personal data

Yes, flagged. A transaction the controls check may belong to an employee (an expense claim), a card holder, a customer or a person at a supplier, and an alert may point at a person. The alerts are held in Accounting & financial reporting. Which security and privacy policy binds them, and how long they are kept, is for Business Support's Data Management & Security to say; nothing is in a catalog.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule, a standard's requirement or a control framework. See the run notes, evidence needed.

## Open questions

1. What the fraud-prevention strategy contains. It sits in Compliance; no catalog entry holds it, so nothing here names a control.
2. What the controls are, per area, and what each requires. The entries for supplier payment, company card administration, finance system configuration and treasury controls administration each record that what the fraud controls require of them is not stated.
3. **Settled (Finance & Investor Relations 9, 7 December 2026):** a control may hold a payment or claim but never reject it, and a role other than the requester releases it. Still open: what a team whose purchase or claim is held is told. A hold on a team's purchase must not become a routine approval gate on the team.
4. **Settled (Finance & Investor Relations 9):** a period locks only when every alert is cleared or carried forward with a reason.
5. The limits the AI works within beyond holding: what it may only flag. The mode's reason says a role holder reviews "afterwards"; no further limit is set.
6. **Settled (Finance & Investor Relations 9, amended in review):** findings reach Compliance without names, except a finding that implicates someone in Accounting & financial reporting, which passes to Compliance by named hand-over; Compliance has it investigated by an outside investigator. The context-map row for findings to Compliance does not exist yet.
7. Who may change a control and whether Compliance agrees the change (journey *Investigating suspected financial fraud*, stage 6, names both the Financial controller and the Compliance officer). Segregating who may change the finance system's configuration from who posts entries has no capability (gap in `mgmt:journey/finance-system-change`, stage 4).
8. Whether payroll is covered. Payroll sits in Human Resources and is not in the description.
9. How the control status reaches Compliance for control testing, and how fraud risk reaches Enterprise risk: neither has a context-map row (the enterprise risk register entry, open question 5, says the same of fraud risk).
10. How a lost, stolen or misused card reaches the controls (company card administration entry, open question 6): inside the domain, not recorded.
