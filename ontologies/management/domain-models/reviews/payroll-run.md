---
id: mgmt:domain-model/review/payroll-run
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Running a payroll

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/payroll-run` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-human-resources-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How is a payroll funded and paid: as a payment run that Capital planning approves and Payables executes, as a run Payroll & benefits executes on its own link to the bank after Capital planning approves the funding, or with Capital planning only confirming funding? No context-map row links Payroll & benefits and Capital planning. | Stage 4 of mgmt:journey/payroll-run (whether payment run planning is used there at all, and which role acts), and the payroll outcome of the payment run planning specification, which has no payroll scenario until this is decided. Needs agreement from mgmt-human-resources. |
| `mgmt-finance-investor-relations-1` | Who may release a payment run under the bank mandate, and are two authorizations needed? (The same question as for any movement of cash; Governance keeps the mandate.) | The specification's outcome (the approval scenario names the Treasurer as a candidate only) and whether release sits in payment run planning or in treasury controls administration (a capability's scope, and stage 4 of mgmt:journey/cash-and-payment-run-cycle). |
| `mgmt-human-resources-1` | Who decides the outcome of a complaint that is not about a Management Team member: the Employee relations investigator who investigated it, or someone else? (Gap in mgmt:journey/conduct-complaint stage 5.) | The capability's owner (the graph's accountable role is the investigator) and the specification's first scenario, which now says only that a person decides. |
| `mgmt-human-resources-1` | Is time recorded for every employee, or only for roles that the wage and hour rules require it for? | The specification's outcome for time recording and whose time stage 1 of the payroll run collects. |
| `mgmt-human-resources-1` | Does this capability apply an outcome the board decided about a C-level executive (whose complaint an external investigator investigated), or does that stay with the board and Governance? | The capability's reach and the last specification scenario; possibly a stage of mgmt:journey/management-member-complaint. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/payroll-benefits | mgmt:subdomain/capital-planning | The payroll due for a pay period, to be funded and paid within the cash plan (mgmt:journey/payroll-run stage 4; mgmt:journey/cash-and-payment-run-cycle stage 2 names payroll processing among the payments due) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/capital-planning | mgmt:subdomain/payroll-benefits | That the payroll due is funded within the cash plan, or the approved run for a payroll (Payroll & benefits has its own context-map link to banks for payroll payments) |
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | mgmt:subdomain/governance | Investigation findings about a Management Team member, put to the C-level executives (member below C-level) or the board (C-level executive) for their decision on the outcome |
| `mgmt-human-resources-1` | mgmt:subdomain/governance | mgmt:subdomain/employment-separation | The outcome the C-level executives or the board decided on a complaint about a Management Team member, to be recorded and applied |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | When wages must be paid after a pay period closes, and whether that binds the date of a payroll's payment run | US federal and each state where employees work (states not listed); Canada federal and provincial | Labour regulator guidance or statute (wage payment timing) |
| `mgmt-finance-investor-relations-1` | Whether the corporation's bank mandate, governing documents, a credit facility's covenants or an investor agreement set conditions on releasing payments (for example two authorizations) | US, Delaware for the entity | Durion's corporate documents and bank mandate (not in the RAG) |
| `mgmt-human-resources-1` | Which employees an employer must record hours for, and what state law adds on time records and pay statements | US states where people work (not listed) | State labour department rules |
| `mgmt-human-resources-1` | Which Durion roles are exempt from overtime and hours recordkeeping | US federal | US Department of Labor (Wage and Hour Division) exemption rules, applied to Durion's published roles |
| `mgmt-human-resources-1` | Recording of hours worked for an employer that is not federally regulated | Canada (provinces) | Provincial employment-standards regulators |
| `mgmt-human-resources-1` | What an employer owes after an underpayment of wages, and by when | US federal and states; Canada federal and provinces | US Department of Labor (Wage and Hour Division); state labour departments; Canadian labour-standards regulators |
| `mgmt-human-resources-1` | Protection from retaliation for a person who raises a conduct or wage complaint | US federal and states; Canada | EEOC, US Department of Labor, NLRB; Canadian human-rights and labour-standards regulators |
| `mgmt-human-resources-1` | Whether discussing or disciplining conduct touches protected concerted activity | US federal | NLRB |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Payroll payments: the Management context map gives Payroll & benefits its own external link to Banks & lenders ('Payroll payments') and gives Capital planning a payment-run link to Payables only, while mgmt:journey/payroll-run stage 4 and mgmt:journey/cash-and-payment-run-cycle (payment runs 'for suppliers, expenses and payroll') put payroll through payment run planning. The existing mgmt-human-resources entries (payroll-processing contract: 'the pay run is not in this contract') do not say which. Would change a journey's stages (payroll-run stage 4); raised under for_steward. |
| `mgmt-finance-investor-relations-1` | Release: mgmt:journey/supplier-invoice-to-payment puts payment run planning and treasury controls administration in one stage (4), mgmt:journey/cash-and-payment-run-cycle puts release (stage 4) after scheduling (stage 3), and the graph description of payment run planning says it 'schedules and releases'. Inside one domain; would change a capability's scope. |
| `mgmt-finance-investor-relations-1` | Run scope: plan.txt assigns team-and-consolidated-bookkeeping to this run; the block file does not. Followed the block; see not_written. |
| `mgmt-human-resources-1` | Inside the Management maps, not cross-team: 'Personal data stays inside this domain' (Human Resources) against the decisions that the C-level executives and the board decide the outcome of a complaint about a Management Team member, with that authority recorded in Governance (Strategy & Governance). Findings must leave Human Resources for that decision and no context-map row carries them. Its answer would change no journey stage; it would add two context-map rows. Park in ontologies/management/domain-models/domain-map.md unless the steward takes it with the question on board outcomes. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | When payment runs are made, whether one run carries suppliers, expenses, payroll, tax and profit shares together, and whether a payment may be made outside a run. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Which payments wait when the payments due do not fit within the cash plan (and whether payroll comes first), and what 'within the cash plan' is measured against. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether payments due and the payroll due reach a run as totals or item by item; the tool design flags them as personal data with care, not from a source. Data Management & Security has not reviewed the flags. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether the approver of a run may be the role holder who had it prepared, and what follows a decline (role question). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The rules 'Payments are made within the cash plan' and 'Capital planning operates the bank controls under the authority Governance records' are on the context map only; no policy entry was written because the brief allows a new policy only from a domain map, a decision or the operating model. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The contract covers what holds for every run; the capability's other uses (supplier invoices, expense reimbursement, profit shares, tax payments, Product Team purchases) were not examined journey by journey. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | No precedes edge was reported from payment run planning to payroll tax withholding (stages 3 and 5) or to team and consolidated bookkeeping (stage 6): no source shows a hand-over from a payment run in this journey. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Who records time worked and whether anyone confirms it, given that Product Teams have no managers (role question). | ontologies/management/domain-models/domain-map.md (open question 7, roles) |
| `mgmt-human-resources-1` | The pay period and when it closes are not recorded anywhere. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether time recording and leave administration share one record; what a time record holds (team or product worked for) and whether payroll cost per team draws on it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Correction of a time record after it was supplied to payroll. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether the context-map row 'Payroll tax and employment rules' (Compliance to Payroll & benefits) carries wage and hour rules and leave rules; it has no cross-domain contract and Compliance owns it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Payroll processing's entry, contract and tool design cover only the set-up of a new employee; they have no input for time worked, leave taken or a correction of pay, so the pay run itself is not written. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Which outcomes short of termination exist and on what grounds; what the people concerned and the team are told; whether an outcome can be challenged. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | A decider who is named in the complaint or decided the pay complained about; and the journey gap on keeping a wage-complaint investigation apart from the payroll administrator's own calculation. | ontologies/management/domain-models/domain-map.md (open question 7, roles) |
| `mgmt-human-resources-1` | Complaint intake, complaint investigation and complainant protection and support have no catalog entry; the inputs from them rest on the graph and journey map only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | In mgmt:journey/suspected-financial-fraud stage 5 the role beside corrective outcome decisions is the Employment and separation officer, not the investigator. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
