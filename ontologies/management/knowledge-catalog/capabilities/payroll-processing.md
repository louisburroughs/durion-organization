---
id: mgmt:catalog/capability/payroll-processing
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/payroll-processing]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources; Payroll & benefits; Decisions from review, roles and base pay)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
---

# Payroll processing

Calculates and pays employees' pay each cycle and passes the payroll costs to the books. This entry covers only what the journey *Employing a person a team has selected* needs: setting a new employee up on payroll so that the pay cycle can pay the person. The pay run itself (`mgmt:journey/payroll-run`) is not covered.

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Payroll and benefits belong to the Management Team (operating model, evidence only; Management domain map, Responsibilities confirmed in review).

## Roles

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: Reward and retention specialist (pay and reward decisions feeding each cycle).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-led and human-approved secondary mode. Provider: in-house. Reason given in the graph: pay calculation and posting to the books are rule-based; a role holder approves each pay run before money moves. The set-up of a new employee moves no money; the approval of a pay run belongs to the pay run, which this entry does not cover.

## Starts when

In this journey: the new employee's [employment record](employee-record-keeping.md) is open and states where the person works (stage 6).

## Ends when

In this journey: the new employee is on payroll, at the published base pay rate of the person's published role (journey outcome: "The person is employed, on payroll and benefits").

## Exceptions

Settled by a recorded decision for the pay run, which this entry does not otherwise cover (steward survey Human Resources 14):

- Payroll & benefits runs the payroll; Capital planning approves the payroll funding and releases it under the bank mandate, in a role separate from scheduling and paying; Payables pays.
- Payroll taxes are remitted on time even when a payment fails.
- In the year of a move between teams, profit share is split by time in each team, product-to-product moves included, under a rule Accounting & financial reporting publishes; the eligibility set-up requires that rule.

Not settled; each is an open question:

- A fact the set-up needs has not been supplied (for example how the person is to be paid).
- The person works in a high-wage area of the US: whether pay adjustment bands exist is not decided (Management domain map, open question 4). The published rate stays the South Carolina benchmark meanwhile.
- The person works in a place for which the payroll tax set-up cannot be completed (see [payroll tax withholding](payroll-tax-withholding.md)).
- The person withdraws before employment starts, after the set-up.

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): the new employee's base pay is the published rate for the role (points 2 and 6); pay and reward decisions within the published rates sit in Talent retention (point 5).
- "Payroll pays what retention decides" (Management context map, Talent retention to Payroll & benefits). No catalog entry.
- "Pay must be lawful" (Management context map, Compliance to Payroll & benefits: payroll tax and employment rules). No catalog entry; the RAG holds US federal and Canada federal rules only (the policies below); no state or provincial rule.
- "Payroll is recorded in each team's books" (Management context map, Payroll & benefits to Accounting & financial reporting). No catalog entry.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry (Management domain map, open question 8).
- [Payroll tax withholding for a new employee](../policies/payroll-tax-withholding-for-a-new-employee.md) (`mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee`; external constraint, draft): withholding starts with the first wage payment. US federal and Canada federal only; no state or provincial law.
- [Every new hire is reported to the State Directory of New Hires](../policies/new-hire-reporting-to-the-state-directory.md) (`mgmt:catalog/policy/new-hire-reporting-to-the-state-directory`; external constraint, draft). US federal only; where the report sits is open.
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (`mgmt:catalog/policy/employment-and-payroll-records-kept`; external constraint, draft): the pay and payment records kept. US federal and Canada federal only.

## Used by

- `mgmt:journey/new-hire-employment`, stage 7, "Set-up on payroll, tax withholding and benefits".
- Also, per the graphs (not covered by this entry): `mgmt:journey/payroll-run`, `mgmt:journey/period-close`, `mgmt:journey/cash-and-payment-run-cycle`, `mgmt:journey/year-end-payroll-reporting`, `mgmt:journey/yearly-pay-rate-adjustment`, `mgmt:journey/pay-change-after-advancement`, `mgmt:journey/employee-transfer-between-teams`, `mgmt:journey/profit-share-bonus-payout`, `mgmt:journey/benefits-enrolment-and-claims`, `mgmt:journey/leave-request`, `mgmt:journey/long-absence`, `mgmt:journey/wage-complaint`, `mgmt:journey/voluntary-separation`, `mgmt:journey/death-in-service`, `mgmt:journey/collective-separation`, `mgmt:journey/mgmt-profit-share-allocation`, `pt:journey/bonus-structure-and-payout`. The generated journey maps hold the full list.

## Specification

[`../specifications/payroll-processing.feature`](../specifications/payroll-processing.feature)

## Contract

[`../contracts/payroll-processing.md`](../contracts/payroll-processing.md) (draft)

## Open questions

1. Which facts the set-up needs from the new employee (for example how the person is to be paid) is not defined. *Proposed (shape only):* "how the employee is to be paid", a kind of fact the employee supplies; the context map shows payroll payments passing through banks.
2. The pay cycle, the first pay of a person who starts part-way through a cycle, and whether a role's published rate is a yearly or an hourly figure are not recorded.
3. Whether a new employee's hours are recorded and paid as worked depends on wage-and-hour law that is not in the RAG (US federal and the states where people work, which are not listed; then Canada). Nothing here states it.
4. Who is told that the person is on payroll: the journey's outcome needs it before the hand-over to the team (stage 9), but new-hire intake's contract names no such input.
5. How "personal data stays inside this domain" fits pay data passing to banks and, in a government inquiry, facts and records passing to Compliance (Management context map).
6. Pay adjustment bands for high-wage areas of the US (Management domain map, open question 4).
7. The rest of the capability (the pay run, the payroll costs passed to the books) is not specified here; the context-map row "Payroll costs" to Accounting & financial reporting has no cross-domain contract yet. Where the approval before money moves sits is settled (Capital planning approves and releases the funding; steward survey Human Resources 14), so the graph's secondary-mode reason ("a role holder approves each pay run before money moves") states an old position if read as a Payroll & benefits approval.
