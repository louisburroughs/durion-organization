---
id: mgmt:catalog/contract/employee-expense-reimbursement
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/employee-expense-reimbursement
graph_nodes: [mgmt:capability/employee-expense-reimbursement]
sources:
  - mgmt:catalog/capability/employee-expense-reimbursement
  - mgmt:catalog/specification/employee-expense-reimbursement
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/team-spend-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
---

# Employee expense reimbursement: capability contract

Promises an employee that a claim within the expense rules is reimbursed, promises each team that a reimbursed expense is charged to the team it belongs to and recorded in its books, and promises the corporation that a claim outside the rules is paid only on a role holder's decision. Written for `bss:journey/operating-budget-cycle`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The expense claim | What an employee spent and claims back, with its evidence, and the team it belongs to. *Proposed:* Open: how it reaches Payables (entry, open question 3) | The employee; held in Payables. *Proposed:* Open: no role or row (entry, open questions 3 and 5) | yes | always |
| *Proposed.* The expense rules | What may be claimed. Open: not recorded anywhere (entry, open question 1) | Open | no | always, for the check |
| The team's confirmation of the claim | That the team has confirmed the claim against its operating budget. Settled for the Business Support Team, which confirms its own claims as a Product Team does (Business Support decision Team Management 12); *Proposed:* open for the other teams (entry, open question 2) | The team's own budget subdomain (Business Support: Team budget & profit-share allocation) | no | for a Business Support Team member's claim; *Proposed:* Open for the others |
| *Proposed.* The role holder's decision on an exception | Whether a claim outside the rules is reimbursed | Payables specialist (candidate; entry, open question 7) | yes (it is about an employee's claim) | when a claim is outside the rules |
| The approved payment run | A payment run to execute (payment run planning contract, guarantee 1) | Capital planning (same domain) | as the payments due | when the reimbursement is paid in a payment run |
| The team's accounts in the books | That the team has its own accounts | Accounting & financial reporting (same domain) | no | always |
| A fraud control's hold, and its release | That the claim is held by a financial fraud control, and its release by a role other than the claimant (Finance & Investor Relations 9) | Accounting & financial reporting (financial fraud controls; same domain) | yes | when a control holds |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The outcome of the check | Within the expense rules, or *Proposed:* outside them and held for a role holder | Payables | yes |
| *Proposed.* A claim held as an exception | The claim and why it is outside the rules | Payables specialist | yes |
| The reimbursement due | The reimbursement as a payment due for a run | Capital planning (same domain). *Proposed:* Open: Payroll & benefits, where it is paid with payroll (entry, open question 4) | yes |
| The reimbursement | The payment to the employee | The employee; Banks & lenders (external party), which carry it out | yes |
| The reimbursed expense, for recording by team | That an expense was reimbursed, and the team it is charged to (graph: "destination of reimbursed expenses for recording by team") | Accounting & financial reporting (same domain) | *Proposed:* Open: whether it names the employee; flagged yes until decided |

## Preconditions

1. An employee has made an expense claim that names the team it belongs to ("A claim within the expense rules is reimbursed and charged to the team it belongs to", first Given).
2. *Proposed.* The expense rules exist to check the claim against (same scenario, second Given). Open: nothing recorded makes this true (entry, open question 1).
3. The team has its accounts in the books (domain map, Accounting & financial reporting; made true by `mgmt:capability/team-and-consolidated-bookkeeping`).
4. For paying in a payment run: a payment run that includes the reimbursement has been approved (`mgmt:capability/payment-run-planning`, guarantees 1 and 2) and released by Treasury controls administration (Finance & Investor Relations 4).
5. For a claim a fraud control has held: a role other than the claimant has released it (Finance & Investor Relations 9).

## Guarantees

1. A claim within the expense rules is reimbursed to the employee ("A claim within the expense rules is reimbursed and charged to the team it belongs to").
2. Each reimbursed expense is charged to the team it belongs to, and to no other (same scenario; graph description).
3. *Proposed.* A claim outside the expense rules is never reimbursed by the check: it is held for a role holder, and is reimbursed only on that role holder's decision ("A claim outside the expense rules goes to a role holder and is not paid by the check"; rests on the capability's candidate mode).
4. A reimbursed expense is passed on for recording and is in the books of the team it belongs to ("A reimbursed expense is recorded in the books of the team it belongs to").
5. Nothing here changes a team's budget (books policy, point 5; no scenario).
6. A claim a financial fraud control holds is neither reimbursed nor rejected until a role other than the employee who claimed it releases it ("A claim held by a fraud control waits for release by another role"; Finance & Investor Relations 9).
7. The reimbursement is paid only in a payment run released by a role separate from scheduling and paying (Finance & Investor Relations 4).

## Error behaviour

No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A claim is to be checked and no expense rules are recorded | `mgmt.undecided.expense-rules-not-defined` | Nothing is treated as within or outside the rules by assumption; nothing is paid without a person | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A claim names no team, or a team it cannot be shown to belong to | `mgmt.not-ready.expense-claim-team-not-stated` | The claim is not charged to a guessed team (guarantee 2) | The employee states the team; Open: who confirms it |
| *Proposed.* It must be settled whether the team confirms the claim before it is paid (settled for the Business Support Team, which confirms its own: Team Management 12) | `mgmt.undecided.team-confirmation-of-expense-claim` | Nothing is assumed either way | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A claim held by a fraud control is to be reimbursed, or released by the claimant | Code to be added (see the knock-on notes for this domain) | The claim stays held; it is not rejected (guarantee 6) | Waits for release by another role |
| *Proposed.* A claim outside the rules is to be paid and no role holder has decided it | `mgmt.not-ready.expense-exception-not-decided` | The claim is not reimbursed (guarantee 3) | Takes the claim to the role holder |
| *Proposed.* The role holder declines a claim held as an exception | `mgmt.declined.expense-claim-outside-rules` | The claim is not reimbursed and nothing is charged to the team | The employee is told. Open: whether the employee may ask again |
| *Proposed.* A claim is asked for and none is recorded | `mgmt.not-found.expense-claim-not-found` | Nothing is returned as a claim | Checks which claim is meant |
| *Proposed.* The employee withdraws the claim before it is paid | `mgmt.withdrawn.expense-claim-withdrawn` | Nothing is reimbursed or charged | None |
| *Proposed.* It must be chosen whether a reimbursement is paid in a payment run or with payroll | `mgmt.undecided.reimbursement-payment-route` | Nothing crosses to Payroll & benefits on an unrecorded link | Stops and raises the open question (entry, open question 4) |
| The reimbursement is to be paid and no approved payment run includes it | `mgmt.not-ready.payment-run-not-approved` | The employee is not paid outside an approved run | Waits for an approved run |
| *Proposed.* The limits AI pays within, or what the review afterwards tests, must be known | `mgmt.undecided.expense-ai-limits-not-set` | Nothing is paid without a person beyond a recorded limit | Stops and raises the open question (entry, open question 6) |
| The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | The expense is not recorded to a guessed team | Has the accounts opened, then starts again |
| *Proposed.* The bank has not confirmed the payment | `mgmt.provider-unavailable.bank-payment-not-confirmed` (shared with team purchase payment) | The employee is not treated as reimbursed | Asks the bank again; Open |

## Rules enforced

- `mgmt:catalog/policy/spend-reported-back-to-each-team`: point 1 (employee expenses sit in Payables); guarantee 2 makes the later report possible.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: precondition 3, guarantees 4 and 5.
- Management context map, Capital planning to Payables, "Payments are made within the cash plan" (no catalog entry): precondition 4.
- The capability's candidate mode (graph): guarantee 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Setting and managing the team's operating budget* (`bss:journey/operating-budget-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Employee expense reimbursement | parallel_with | Company card administration (`mgmt:capability/company-card-administration`) | Both are in stage 3; no source makes one wait for the other |
| Employee expense reimbursement | triggers | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | A reimbursed expense is passed on for recording by team (graph edge; context map: "Every payment is recorded"); stage 3 to stage 4 |
| Employee expense reimbursement | requires | Financial fraud controls (`mgmt:capability/financial-fraud-controls`) | A held payment or claim is released by a role other than the requester (steward survey Finance & Investor Relations 9) |
| Team spend reporting (`mgmt:capability/team-spend-reporting`) | requires | Employee expense reimbursement | Its precondition 2 (the spend that belongs to the team is recorded in its books) names this capability's description as what produces the expense spend; stage 4 |

The edge with Team purchase payment (`parallel_with`) is in that capability's contract. No edge is reported to Operating budget management (`bss:capability/operating-budget-management`, stage 3): whether the team confirms a claim is open.

## Links

- Capability entry: [`../capabilities/employee-expense-reimbursement.md`](../capabilities/employee-expense-reimbursement.md)
- Specification: [`../specifications/employee-expense-reimbursement.feature`](../specifications/employee-expense-reimbursement.feature)
- Rules: [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md), [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"
- Cross-domain contracts it relies on: none. The spend reported back to a team is carried by [`payables-to-team-budget-pl-spend-against-budget`](payables-to-team-budget-pl-spend-against-budget.md) (Product Teams) through Team spend reporting.

## Open questions

1. Precondition 2 has no source: the expense rules are named in the graph only (entry, open question 1). Every scenario assumes they exist.
2. Whether the team confirms a claim (entry, open question 2). Settled for the Business Support Team, which confirms its own claims against its operating budget, as a Product Team does, and Payables pays (Team Management 12); the decision implies the same for a Product Team, but no Product Team decision records it, so no precondition is added yet.
3. How a claim arrives and who may make one (entry, open questions 3 and 5).
4. Payment with payroll (entry, open question 4).
5. The limits AI works within and the review afterwards (entry, open question 6).
6. Whether the record passed to the books names the employee; the cell is flagged until decided.
