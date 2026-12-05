---
id: bss:domain-model/review/operating-budget-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting and managing the team's operating budget

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/operating-budget-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-team-management-1`, `mgmt-finance-investor-relations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-team-management-1` | When the Business Support Team's spending diverges from its operating budget, which plans are adjusted (the work plan only, or also the budget by a new consensus), and does the adjustment need the team's consensus or only the work coordinator's approval? | The stages of bss:journey/operating-budget-cycle (stage 5 would use Consensus decision-making and Operating budget management as well as Team work planning) and the outcome of the scenario 'A divergence is passed on for the adjustment of the team's plans'. |
| `bss-team-management-1` | Does Budget-to-actuals tracking compare only the expense and company-card spend the Management Team reports, or all of the team's actuals from the books (payroll cost, supplier spend)? | The specification's outcome (what the comparison holds) and whether stage 4 needs a hand-over from Accounting & financial reporting, which has no context-map row. |
| `mgmt-finance-investor-relations-1` | Does Team purchase payment pay the Business Support Team's (and the Technical Team's) own purchases, or is a non-Product team's buying 'for the corporation' and so placed through Procurement and paid through supplier invoice processing and supplier payment? | The capabilities of stage 3 of bss:journey/operating-budget-cycle (and of the matching Technical Team journey), and a context-map row from each team to Payables or to Procurement |
| `mgmt-finance-investor-relations-1` | Does the team an expense claim or a company card belongs to confirm the claim, the card request or the card spend before Payables pays or issues, given that the spend is charged to the team's own budget? | The outcome of the first scenario of the employee-expense-reimbursement specification and of the card-issue scenarios, and a stage-3 hand-over between the team's budget capability and Payables |
| `mgmt-finance-investor-relations-1` | Where are the expense rules and the card limits set: in Payables, in Governance with the other limits, or by each team for its own budget? | The owner of a missing rule-setting capability, and whether any claim can be paid without a person (the expense specification assumes rules exist) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-team-management-1` | bss:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payables | The Business Support Team's agreed operating budget, so that spend can be reported 'against the team's budget'. No context-map row carries it (same gap as mgmt:catalog/contract/team-spend-reporting, open question 2). |
| `bss-team-management-1` | mgmt:subdomain/accounting-financial-reporting | bss:subdomain/team-budget-profit-share-allocation | The team's actuals from the books. The graph relates the capability to Accounting & financial reporting as 'source of the team's actuals' and the journey puts Team and consolidated bookkeeping in stage 4; the only context-map row into this subdomain is the spend report from Payables. |
| `mgmt-finance-investor-relations-1` | bss:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payables | A purchase the Business Support Team has made from its own operating budget, for payment (the only purchases row is from Product Teams) |
| `mgmt-finance-investor-relations-1` | tech:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payables | A purchase the Technical Team has made from its own budget, for payment (its graph uses the capability; no row) |
| `mgmt-finance-investor-relations-1` | open | mgmt:subdomain/payables | An employee's expense claim and a request for a company card, from any team (no row; the teams' rows carry only the spend report out) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/employment-separation | mgmt:subdomain/payables | The leaver signal for a card holder whose card must be withdrawn (graph edge only) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/payables | mgmt:subdomain/payroll-benefits | Reimbursements that are paid with payroll (graph edge only) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/payables | pt:subdomain/purchasing-outside-services | What became of a purchase passed on for payment (paid, waiting or stopped) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How an employer's reimbursement of an employee's business expenses is treated for income and payroll tax, and what evidence and timing that treatment depends on | US federal; then Canada (federal) | IRS publications and regulations (irs.gov); Canada Revenue Agency guidance (canada.ca) |
| `mgmt-finance-investor-relations-1` | Whether an employer must reimburse employees' work expenses, including those of remote work | The US states where employees work (not listed); then Canadian provinces | State labour departments and statutes; provincial employment standards |
| `mgmt-finance-investor-relations-1` | Information returns and withholding on payments to suppliers who are individuals or unincorporated | US federal; then Canada (federal) | IRS instructions for information returns; Canada Revenue Agency guidance |
| `mgmt-finance-investor-relations-1` | What a card issuer and the card schemes require of a company card programme (liability, cancellation, disputed transactions) | US; then Canada | Issuer programme terms (none held); PCI Security Standards Council for any card data Durion itself would hold |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Team purchase payment: ontologies/business-support/domain-models/journey-map.md (bss:journey/operating-budget-cycle, stage 3) and the Technical Team's graph use mgmt:capability/team-purchase-payment for a non-Product team's own purchases, while ontologies/management/domain-models/context-map.md, the Product Team context map and the capability's graph description limit it to purchases Product Teams make within their limits. Would change stage 3's capabilities; needs agreement from bss-team-management, tech-team-management and mgmt-shared-operations (Procurement). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-team-management-1` | What counts as a divergence of spending from the budget (no threshold or measure is recorded). | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The period compared; the budget period and the spend report's period are both undefined. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The row 'Expense and company-card spend reported against the team's budget' into Business Support has no cross-domain contract; the Management Team owns what is exposed and would write it. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Whether Financial Advisory uses Budget-to-actuals tracking for Product Teams' spend (bss:journey/spend-variance-advice, stage 1, has a recorded gap); needs agreement from bss-financial-advisory. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Whether the comparison shows which person claimed or spent; follows the Management Team's open question on the spend report. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | No Business Support capability names the team's own spending decisions (journey map gap, stage 3). | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The Team work planning contract names no divergence from the budget among its inputs; it would need one if the triggers edge is accepted. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The graph marks the capability basis: proposal; no domain map states it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Role question: who holds the Business Support budget steward role. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What happens to a team purchase above the limit, and what the limit check uses while the delegated limits have no values. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether receipt of what was bought is confirmed before payment (already a gap in Paying a supplier invoice), and how an invoice is matched to a team's purchase. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a reimbursement is paid in a payment run or with payroll, and the missing row to Payroll & benefits. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The limits AI pays expense claims within and what the review afterwards tests; who the role holder for exceptions is. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether withdrawing a leaver's card waits for approval; how the card issuer is paid; how a lost or misused card reaches the fraud controls and Enterprise risk. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How 'personal data stays inside this domain' (Human Resources) bears on expense claims and card-holder data held in Payables; the personal-data and unattended-AI flags need review by Data Management & Security. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | No graph role is 'an employee who claims' or 'a card holder', so neither can be a caller in a tool design. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The validator makes every command of an AI-autonomous capability unattended, so the role holder's decision on an expense exception (the secondary mode) has no operation; and it puts approval before effect on card settlement, which the graph says runs by rule. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The Payables rows to the Business Support and Technical Teams (spend reported against the team's budget) still have no cross-domain contract; they belong to Team spend reporting, which was not in this run. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
