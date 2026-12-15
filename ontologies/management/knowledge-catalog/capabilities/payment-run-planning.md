---
id: mgmt:catalog/capability/payment-run-planning
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/payment-run-planning]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it")
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to Payables; Governance to Capital planning; section 3, Banks & lenders to Payables and to Payroll & benefits)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/cash-flow-and-treasury-management
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
---

# Payment run planning

Schedules payment runs and passes each for release under the bank mandate, so that payments are made within the cash plan (The Board, round 5b, 15 December 2026). This entry covers what the journey *Running a payroll* needs (stage 4, "Funding and payment") and what holds for every payment run: a run is scheduled against the cash plan, stands only once a role holder has approved it, and is then passed on as a payment run to execute. Executing a payment at the bank is not covered: it sits in Payables and, for payroll payments, in Payroll & benefits, and release under the bank mandate sits in Treasury controls administration, by the Financial controller (R-13, which K-10 makes replace Finance & Investor Relations 4 on the release).

## Where it sits

Capital planning subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map gives Capital planning "cash flow and treasury, credit facilities and payment runs" (Management domain map, Capital planning row).

## Roles

- Accountable: Treasurer (`mgmt:role/treasurer`).
- Contributing: Payables specialist (`mgmt:role/payables-specialist`): payment proposals due for each run and execution of released runs.
- The journey map names the Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`) beside the Treasurer in the payroll stage; that role is not a contributor to this capability in the graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic part. Provider: in-house. Reason given in the graph: scheduling against the cash plan follows rules; releasing money needs an authorised role holder's approval each run.

## Starts when

In this journey: a pay period has closed and the pay, deductions and withholding for it have been calculated (stages 1 to 3 of `mgmt:journey/payroll-run`), so the payroll due for the pay period is to be funded and paid. In other journeys a payment run date arrives (`mgmt:journey/cash-and-payment-run-cycle`, trigger) or payments due have been assembled (same journey, stage 2). How often a payment run is made, and whether a payroll has a run of its own, are not defined.

## Ends when

A payment run that fits within the cash plan has been approved by a role holder and passed on as a payment run to execute (Management context map, Capital planning to Payables, "Payment runs"). For a payroll, the approved funding is released in Treasury controls administration and Payables pays (Human Resources 14).

## Exceptions

Settled by a map or the candidate mode:

- A run has been prepared and no role holder has approved it: it is not a payment run to execute, and nothing is passed on (graph, mode reason; a candidate).
- No approved cash forecast exists: there is no cash plan to schedule within, so no run is scheduled. The cash forecast stands only once a role holder has approved it (cash flow and treasury management contract, guarantee 2).
- The payments due for the run have not been supplied: no run is scheduled (graph, the Payables specialist's contribution: "payment proposals due for each run").
- The payments due do not fit within the cash plan: the run as prepared is not passed on to be executed ("Payments are made within the cash plan", Management context map).

Not settled; each is an open question:

- Whether the bank mandate needs two authorizations for a release. The release itself is settled: it sits in Treasury controls administration under the bank mandate, by a role separate from scheduling and paying (Finance & Investor Relations 4, 7 December 2026); the mandate's content stays in Governance.
- How a payroll is funded and paid: *settled* (Human Resources 14). Capital planning approves the payroll funding here, Treasury controls administration releases it under the bank mandate in a role separate from scheduling and paying, Payroll & benefits runs the payroll and Payables pays; payroll taxes are remitted on time even when a payment fails. No context-map row yet carries the payroll due from Payroll & benefits to Capital planning.
- Which payments wait when the payments due do not fit within the cash plan, and whether payroll comes before other payments.
- What follows a shortfall beyond the report to Enterprise risk (cash flow and treasury management entry, open question 4).
- The approver declines a prepared run: what happens to the payments due meanwhile is not recorded.
- Whether an employee expense is reimbursed through payroll or through Payables (gap in `mgmt:journey/employee-expense-reimbursement`, stage 3).

## Rules it depends on

- "Payments are made within the cash plan" (Management context map, Capital planning to Payables, "Payment runs"). Recorded on the map; no catalog entry.
- "Capital planning operates the bank controls under the authority Governance records" (Management context map, Governance to Capital planning, "Signing authority and the bank mandate"; Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it"). Recorded on the maps; no catalog entry. The release under it sits in Treasury controls administration (Finance & Investor Relations 4).
- All payments due, tax included, come through Payables (Finance & Investor Relations 4).
- "Every payment is recorded" (Management context map, Payables to Accounting & financial reporting, "Payments") and "Payroll is recorded in each team's books" (Payroll & benefits to Accounting & financial reporting, "Payroll costs"). The recording follows a run; it is not part of this capability.
- The cash plan is the approved cash forecast (Management glossary, "Cash plan"; [cash flow and treasury management](cash-flow-and-treasury-management.md), draft).
- "Only disclosed figures leave the domain" (Management context map, section 2, Finance & Investor Relations). A payment run is internal.

## Used by

- `mgmt:journey/payroll-run`, stage 4, "Funding and payment" (the journey this entry was written for).
- Also, not covered beyond what holds for every run: `mgmt:journey/cash-and-payment-run-cycle` (stage 3), `mgmt:journey/supplier-invoice-to-payment` (stage 4), `mgmt:journey/employee-expense-reimbursement` (stage 3), `mgmt:journey/profit-participation-determination` (stage 5), `mgmt:journey/tax-and-statutory-filing-cycle` (stage 5), `mgmt:journey/tax-assessment-or-audit` (stage 5), and in the Product Team graph `pt:journey/product-purchase-to-payment` (stage 6).

## Specification

[`../specifications/payment-run-planning.feature`](../specifications/payment-run-planning.feature)

## Contract

[`../contracts/payment-run-planning.md`](../contracts/payment-run-planning.md) (draft). No cross-domain contract: the link to Payables is inside Finance & Investor Relations, and no context-map row links Capital planning and Payroll & benefits.

## Personal data

Not settled. The cash plan carries none (cash flow and treasury management entry). Whether the payments due reach a run as totals or payment by payment is not recorded; payment by payment, the reimbursement of a named employee or the payment of a supplier who is an individual would be personal data, held in Payables. Whether the payroll due reaches Capital planning as a total for the pay period or as what each employee is paid is not recorded either; the Management context map keeps personal data inside Human Resources (section 2), and what a named person is paid stays in Payroll & benefits (Open question 7).

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. Points still needed are in Open question 9.

## Open questions

1. **Who may release a payment run: settled in part.** Treasury controls administration releases the run under the bank mandate, by a role separate from scheduling and paying (Finance & Investor Relations 4). Whether two authorizations are needed is the mandate's content, kept in Governance. This entry covers scheduling and the approval of a run, and no movement of cash.
2. **How a payroll is funded and paid: settled** (Human Resources 14): funding approved here, released in Treasury controls administration, paid by Payables, with Payroll & benefits running the payroll. Still open: the context-map row between Payroll & benefits and Capital planning, and which capability remits payroll taxes when a payment fails.
3. How often and when payment runs are made, whether one run carries suppliers, expenses, payroll, tax and profit shares together, and whether a payment may be made outside a run.
4. Which payments wait when the payments due do not fit within the cash plan, and what follows a shortfall.
5. What "within the cash plan" is measured against: the forecast as a whole, the cash held on the day, or an amount set aside for the run. The cash forecast's content is itself open (cash flow and treasury management entry, open question 2).
6. Who approves a run, and whether the approver may be the role holder who had it prepared: a role question (Management domain map, open questions). What happens after a decline.
7. Whether payments due and the payroll due reach a run as totals or item by item (Personal data). Business Support's security and privacy policies would apply to item-level facts about a person.
8. **Division with treasury controls administration: settled.** Scheduling here, release there, payment in Payables, each by a separate role (Finance & Investor Relations 4). `mgmt:journey/supplier-invoice-to-payment`, stage 4, which puts the two in one stage, should separate them.
9. Outside evidence is missing (US first: federal law and the states where employees work, which are not listed; then Canada, federal and provincial): when wages must be paid after a pay period closes, and whether that binds the date of a payroll's payment run; whether the corporation's bank mandate, a credit facility's covenants or an investor agreement set conditions on releasing payments. None is in the RAG, so nothing here states such a rule.
