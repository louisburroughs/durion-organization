---
id: mgmt:catalog/capability/employee-expense-reimbursement
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/employee-expense-reimbursement]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables; Decisions from review, "Who owns employee expenses, company cards and financial fraud?")
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to Payables, Payables to Accounting & financial reporting; section 3, Payables rows for each team)
  - ontologies/business-support/domain-models/journey-map.md (Setting and managing the team's operating budget, stage 3)
  - ontologies/management/knowledge-catalog/glossary.md (Payment run)
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/contract/team-spend-reporting
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
---

# Employee expense reimbursement

Receives employees' expense claims, checks them and reimburses them, charging each to the team it belongs to.

## Where it sits

Payables subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Employee expenses sit in Payables by decision. The payment runs the reimbursements are paid in are scheduled in Capital planning; reimbursed expenses are recorded by team in Accounting & financial reporting; reimbursements paid with payroll are paid in Payroll & benefits (graph). The spend is reported back to each team by a capability of its own ([Team spend reporting](team-spend-reporting.md)).

## Roles

- Accountable: Payables specialist (`mgmt:role/payables-specialist`).
- Contributing: Treasurer (payment runs the reimbursements are paid in).
- In `bss:journey/operating-budget-cycle`, stage 3 names the Business Support budget steward and the Payables specialist.
- The employee who claims is not a role in any graph (Open questions 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason given in the graph: AI checks claims against the expense rules and pays those in policy; exceptions go to a role holder.

## Starts when

An employee makes an expense claim. In `bss:journey/operating-budget-cycle`, stage 3 ("Spending within the budget"), that is a Business Support Team member claiming an expense that belongs to the team's operating budget.

## Ends when

The claim is reimbursed and charged to the team it belongs to, with the reimbursed expense passed on for recording in that team's books; or the claim is held for a role holder as an exception and that role holder has decided it.

## Exceptions

Settled by a map, a decision or the graph:

- A claim outside the expense rules is not paid by AI: it goes to a role holder (graph, mode reason; candidate).
- Every reimbursement is recorded (context map: "Every payment is recorded"), in the books of the team it belongs to.

Not settled; each is an open question:

- The expense rules themselves, and where they are set.
- Whether the team the claim belongs to confirms it before it is paid, for teams other than the Business Support Team (settled for it: Team Management 12).
- A claim that names no team, or a team the claimant is not a member of.
- Whether a reimbursement is paid in a payment run or with payroll.
- A claim made after the employee has left, or withdrawn by the employee.
- A reimbursement paid in error.

## Rules it depends on

- [Spend is reported back to each team against its budget](../policies/spend-reported-back-to-each-team.md) (Management Team, draft): point 1, employee expenses sit in Payables.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): point 3, every payment is recorded.
- "Payments are made within the cash plan" (Management context map, Capital planning to Payables). Recorded on the map; no catalog entry.
- "The expense rules" (graph, mode reason). Named there only; no source states them or says where they are set (Open questions 1). No rule is stated here.
- "Personal data stays inside this domain" (Management domain map, Human Resources). An expense claim is personal data that Payables holds outside Human Resources; how the statement bears on it is not recorded.

## Used by

- `bss:journey/operating-budget-cycle`, stage 3, "Spending within the budget".
- Also, per the graphs, journeys of the Management and Product Teams; not examined for this entry.

## Specification

[`../specifications/employee-expense-reimbursement.feature`](../specifications/employee-expense-reimbursement.feature)

## Contract

[`../contracts/employee-expense-reimbursement.md`](../contracts/employee-expense-reimbursement.md) (draft). No cross-domain contract was written: the links to Capital planning and Accounting & financial reporting are inside the domain; no context-map row carries a claim from a team to Payables, or a reimbursement from Payables to Payroll & benefits (Open questions 3 and 4). The spend reported back to the teams is carried by the spend reporting contracts.

## Personal data

An expense claim is personal data: it belongs to an employee and shows what the employee spent, where and when, and the details needed to pay the employee. It is held in Payables and flagged in the contract. Whether what is passed on for recording, or reported to the team, names the employee is open (spend reporting entry, open question 5).

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or tax rule: how a reimbursement is treated for tax and wage purposes, and whether a state requires an employer to reimburse, are listed in the run notes, evidence needed.

## Open questions

1. **The expense rules.** What may be claimed, with what evidence and by when, and where the rules are set (Payables, Governance, or each team for its own budget). Business Support advises Product Teams on expenses; no source says it sets the rules. Until they exist, nothing is "in policy" and AI pays nothing: the contract stops on `mgmt.undecided.expense-rules-not-defined`.
2. **Whether the team confirms a claim before it is paid.** The claim is charged to the team's budget, which the team owns; the graph has AI paying claims in policy with no step in the team. *Settled for the Business Support Team:* it confirms its own claims and card spend against its operating budget, as a Product Team does, and Payables pays (Business Support decision Team Management 12). Still open for the other teams: no Product Team, Technical or Management decision records it.
3. How a claim reaches Payables and how the team it belongs to is known: no context-map row carries it.
4. Which reimbursements are paid with payroll, and how they cross to Payroll & benefits in Human Resources: no context-map row.
5. No role in any graph is "an employee who claims"; the tool design cannot name the claimant as a caller.
6. The limits AI works within (an amount above which a person decides, for example), and what the review afterwards tests.
7. Who the role holder for exceptions is; the graph names the accountable Payables specialist only.
8. Whether an employee's company-card spend and expense claims are handled as one process.
9. Outside law (US federal tax and wage law; the states where employees work, which are not listed; then Canada) has no source in the RAG.
10. **Settled (Finance & Investor Relations 9, 7 December 2026):** a financial fraud control may hold a claim but never reject it, and a role other than the claimant releases it. **Settled (Finance & Investor Relations 4):** a reimbursement paid in a payment run waits for its release by Treasury controls administration. Whether reimbursements go with payroll instead (question 4) is still open.
