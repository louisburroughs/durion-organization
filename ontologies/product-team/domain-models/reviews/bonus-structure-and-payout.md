---
id: pt:domain-model/review/bonus-structure-and-payout
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting the bonus structure and sending bonuses for payout

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/bonus-structure-and-payout` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`, `pt-finance-1`, `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | What does Payroll & benefits check before paying a team's bonus allocations (that each person is a current employee, is a member of the allocating team, and that the total is within the bonus portion of the team's profit participation), and what happens when a check fails: is the whole allocation held, only the failing bonus, or is it returned to the team? | The specification's outcome (no scenario covers a failed check today) and possibly the journey's stages (the Management journey has 'Receipt and check of the allocation' as its own stage; this journey has none). |
| `mgmt-human-resources-1` | Does the payout test an allocation against the corporate rules a bonus structure must fit, or is fitting them the team's own responsibility with no test at payout? The rules are not defined, and an interface to a Product Team may not be a routine approval gate. | The specification's outcome (guarantee 2 says the payout approves nothing) and where the corporate bonus rules are owned. |
| `mgmt-human-resources-1` | Which capability hands the bonus allocations over? Stage 4 names the Profit participation steward but uses only Management capabilities. | The journey's stages (a Product Team capability in stage 4, or the hand-over made part of bonus structure design or the team decision record). |
| `mgmt-human-resources-1` | Are bonuses paid in the ordinary pay run or in a payment of their own, and does a role holder approve before the money moves? | The specification's outcome and whether bonus payout stays deterministic with no approval of its own. |
| `pt-finance-1` | What are the corporate rules a bonus structure must stay within, and which Management Team subdomain sets them (Governance, as the graph says, or Role and pay frameworks in Talent acquisition, as the journey's stage 1 says)? | Stage 1 of pt:journey/bonus-structure-and-payout (which capability it uses) and the outcome of the scenarios 'The team sets its bonus structure by consensus within corporate rules' and 'A structure outside corporate rules is not set', which cannot be checked today. |
| `pt-finance-1` | Do the bonus allocations need the team's consensus each time, or do they follow by rule from a structure the team has already agreed? | Stage 3 of the journey (whether Consensus decision-making is used for allocations) and the outcome of the scenario 'Agreed bonus allocations are sent to Payroll & benefits to be paid' (precondition 5). |
| `pt-finance-1` | Every member has a personal stake in the bonus structure and in their own allocation. Does the conflict-of-interest rule apply to this decision, and how? | The outcome of the specification: no scenario can be written for the consensus on a structure in which every member is interested until Governance's rule is recorded. |
| `pt-finance-1` | Is sending the allocations to Payroll part of Bonus structure design (as its graph description says), so that it is also used at stage 4, or does the capability end at stage 2? | The journey's stage 4 (which capabilities it uses). |
| `pt-finance-1` | Is 'membership in a Product Team is required to participate in defining its bonus structure' (operating model, a working draft) adopted as a rule? | The outcome of the scenario 'Only members of the team take part in defining its bonus structure' and point 3 of the new policy. |
| `pt-management-1` | Does the team decision record hold each member's agreed bonus allocation (pay of a named person), or only the agreed bonus structure, with the allocations held in Profit participation allocation? | The specification's outcome (what scenario 1's entry holds and who can find it), the personal-data flags on the operations, and whether a hand-over from Profit participation allocation exists. |
| `pt-management-1` | Are recording the consensus outcome (Consensus decision-making, record-consensus-outcome) and the entry in the team decision record one act or two? The same question is open in the Business Support Team. | Whether Team decision record stays a separate capability at stage 3 of this journey (and of the thirty or so other stages that pair the two), or folds into Consensus decision-making. |
| `pt-management-1` | Does Bonus payout (Management Team) rely on the recorded decision, or only on the allocations sent by Bonus structure design? | The edge from Team decision record to Bonus payout (precedes or requires) and a precondition of the payout contract. |
| `pt-management-1` | Who confirms the wording of a decision entry: one member, the Consensus facilitator, or every member ('members must confirm', graph mode reason)? | The specification's outcome for scenario 2 and the approver of approve-decision-entry. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | mgmt:subdomain/payroll-benefits | pt:subdomain/profit-participation-allocation | That the team's bonuses have been paid (the row 'Bonus allocations from the team's profit participation' runs one way, into the Management Team). |
| `mgmt-human-resources-1` | open (Business Support calculates the profit participation; Accounting & financial reporting owns the rules) | mgmt:subdomain/payroll-benefits | The bonus portion of the team's profit participation, if the payout is to test the allocations against it. |
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | mgmt:subdomain/payroll-benefits | That each person named is a current employee and a member of the allocating team. Same domain (shared model), so no cross-domain contract is needed; listed because the check itself is undecided. |
| `mgmt-human-resources-1` | bss:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payroll-benefits | Business Support's own bonus allocations (the graph relates the capability to this subdomain as a source; neither context map has a row). Outside this journey. |
| `mgmt-human-resources-1` | tech:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payroll-benefits | The Technical Team's own bonus allocations (as above; no row). Outside this journey. |
| `mgmt-human-resources-1` | mgmt:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payroll-benefits | The Management Team's own allocation after the board's approval (mgmt:journey/mgmt-profit-share-allocation hands to bonus payout; no row in section 1 of the Management context map). Outside this journey. |
| `pt-finance-1` | mgmt:subdomain/governance (per the graph) or mgmt:subdomain/talent-acquisition (per the journey's stage 1) | pt:subdomain/profit-participation-allocation | The corporate rules a bonus structure must stay within. The only Governance row into the Product Team near it carries the code of conduct and conflict-of-interest rule, to Consensus decisions & escalation. |
| `pt-finance-1` | pt:subdomain/membership-hiring | pt:subdomain/profit-participation-allocation | Membership changes affecting who the bonus structure covers (graph: Membership coordinator contributes). |
| `pt-finance-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/consensus-decisions-escalation | The draft bonus structure and draft allocations for the team's consensus decision, and the decision back. |
| `pt-finance-1` | mgmt:subdomain/payroll-benefits | pt:subdomain/profit-participation-allocation | The outcome of the payout (paid, or which allocation could not be paid). Both maps show the bonus allocations link one-way. |
| `pt-finance-1` | pt:subdomain/responsibilities-tmlus | pt:subdomain/profit-participation-allocation | The allocation of responsibilities as an input to the design of the structure; the context-map row runs the other way only. |
| `pt-management-1` | bss:subdomain/records-management-retention | pt:subdomain/consensus-decisions-escalation | The retention schedule and legal holds that reach the team's decision record (Product Team domain map, Decisions from review; graph relates_to edge). No row in either team's context map. |
| `pt-management-1` | pt:subdomain/consensus-decisions-escalation | pt:subdomain/profit-participation-allocation | The recorded decision on the bonus structure and allocations, back to the subdomain that raised the matter (Management domain to Finance domain). The only in-team row out of Consensus decisions & escalation is 'team decisions' to Product roadmap & improvement. |
| `pt-management-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/consensus-decisions-escalation | The agreed bonus allocations of named members, if the decision record is to hold them (personal data). No row; whether it crosses at all is open. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | How a bonus paid through payroll is taxed and withheld (the journey's outcome says 'with tax withheld'; the RAG's withholding note covers a new employee's first wage payment only). | US federal, and each US state where people work (not listed) | IRS employer guidance on supplemental wages (www.irs.gov); state revenue agencies (not on the allow-list) |
| `mgmt-human-resources-1` | Whether a bonus paid from a team's profit participation changes what is owed for hours worked by an employee who is paid for overtime. | US federal, and each US state where people work (not listed) | US Department of Labor guidance (www.dol.gov) |
| `mgmt-human-resources-1` | When an allocated bonus must be paid, and what is owed to a person who leaves between the allocation and the payment. | US states where people work (not listed); Canada federal and provincial | State and provincial wage-payment law; www.dol.gov and www.canada.ca for the federal position |
| `mgmt-human-resources-1` | Source deductions on a bonus. | Canada federal, and the province of employment | Canada Revenue Agency payroll guidance (www.canada.ca) |
| `mgmt-human-resources-1` | Whether the records an employer must keep of pay extend to a bonus payment, and for how long. | US federal and Canada federal; states and provinces not covered | The existing research note behind mgmt:catalog/policy/employment-and-payroll-records-kept, extended; www.dol.gov, www.canada.ca |
| `pt-finance-1` | How a bonus paid from profit participation is treated for payroll tax withholding and reporting, and whether that differs from regular pay | US federal; US states where members work (not listed); Canada federal and provinces | Tax authority guidance (www.irs.gov for the US; the Canadian federal tax authority is not on the allow-list) |
| `pt-finance-1` | Whether a bonus paid under a structure agreed in advance changes what is owed to employees entitled to overtime pay | US federal; US states where members work (not listed); Canada provinces | Labour regulator guidance (US Department of Labor; candidate for the allow-list) |
| `pt-finance-1` | When an agreed bonus becomes owed and by when it must be paid, including to a person whose employment ends before payout | US states where members work (not listed); Canada provinces | State and provincial wage-payment law or regulator guidance |
| `pt-finance-1` | Whether equal-pay, pay-transparency or anti-discrimination law constrains how members set each other's bonuses | US federal; US states where members work (not listed); Canada federal and provinces | Regulator guidance (US Equal Employment Opportunity Commission; candidate for the allow-list) |
| `pt-finance-1` | Whether a bonus plan set by the members themselves must be in writing or disclosed to them in a particular form | US states where members work (not listed); Canada provinces | State and provincial employment law or regulator guidance |
| `pt-management-1` | Whether a team's record of the bonus allocations it agreed for named members counts as a pay or payroll record that an employer must keep, and for how long | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on employer recordkeeping (wage and hour, tax); the Management RAG's payroll records note covers payroll records held by the Management Team, not a team's own decision record |
| `pt-management-1` | What privacy rules apply to a team-held record stating the pay of named employees, and who within a team may see it | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on employee personal information; Business Support's privacy policy (not in the repository) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-human-resources-1` | pt:journey/bonus-structure-and-payout says it hands to 'Management: payroll processing', while both context maps and the Management domain map put the receipt of bonus allocations in Payroll & benefits as bonus payout (mgmt:capability/bonus-payout). Same subdomain, different capability; changes no owner, but it changes which contract the Product Team's hand-over meets. Files: ontologies/product-team/knowledge-graph/graph.yaml, ontologies/management/domain-models/context-map.md. |
| `mgmt-human-resources-1` | The Management Team's journey mgmt:journey/profit-share-bonus-payout has five stages (calculation, allocation, receipt and check, payment with withholding, charging the cost to the team); the Product Team's journey ends at 'Submission of bonus allocations for payout' with no check stage. The two describe the same payout differently; would change a journey's stages if aligned. |
| `pt-finance-1` | The Product Team graph relates Bonus structure design to mgmt:subdomain/governance for 'the corporate rules the structure must stay within', while stage 1 of pt:journey/bonus-structure-and-payout reads 'the corporate bonus and pay rules' from mgmt:capability/role-and-pay-frameworks (Talent acquisition) and bss:capability/role-and-pay-framework-alignment. Neither holds a bonus rule. Would change the journey's stage 1; put to the steward. |
| `pt-finance-1` | The two context maps word the same link differently: Product Team 'bonus allocations'; Management 'Bonus allocations from the team's profit participation'. Changes no stage, owner or outcome; quoted in the cross-domain contract, neither chosen. |
| `pt-finance-1` | The graph description of pt:capability/bonus-structure-design includes 'sending the resulting bonus allocations to be paid', but the journey uses the capability at stage 2 only and stage 4 uses Management capabilities alone. Put to the steward. |
| `pt-finance-1` | The journey's stage 3 has the allocations agreed by consensus; the graph's mode_reason calls calculating and sending allocations rule-based (deterministic secondary mode). The contract follows the journey; put to the steward. |
| `pt-management-1` | The Business Support Team's log records decisions 'and their status' (bss:capability/team-decision-log); the Product Team graph description of pt:capability/team-decision-record names no status. Not resolved: the Product Team files leave status open. Would change a specification's outcome only if a status is required; otherwise park in the Product Team domain map. |
| `pt-management-1` | bss:catalog/contract/team-decision-log says 'a member has confirmed' the wording; the Product Team graph's mode reason says 'members must confirm'. Reported, not resolved (for_steward question 4). |

## Found while applying the notes

- edge clash (pt-finance-1): pt:capability/bonus-structure-design triggers mgmt:capability/bonus-payout, but the graph holds precedes for the same pair; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | The cross-domain contract for the row 'Bonus allocations from the team's profit participation' is not written; the Product Team (Profit participation allocation) owns what is exposed, so it falls to pt-finance. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether the team is told that its bonuses have been paid, and by what link. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | How 'personal data stays inside this domain' fits a bonus allocation, which names people and amounts and is decided and recorded in the team before it reaches Human Resources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | How the cost of bonuses reaches the team's books: the context map has payroll costs going to Accounting & financial reporting, while mgmt:journey/profit-share-bonus-payout's last stage also names a Payables role. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Context-map rows for the Business Support, Technical and Management Teams' own bonus allocations to Payroll & benefits, and how the board's approval of the Management Team's allocation reaches payroll. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The capability has no contributing role in the graph; the payroll-run journey names the Reward and retention specialist at the stage that collects bonuses. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The existing entries payroll-processing.md and payroll-tax-withholding.md cover only a new employee's set-up; this journey's stage 4 uses them for paying and withholding on a bonus, which neither entry specifies (the pay run is not written). | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | What the allocations must add up to, what happens to a remainder of the bonus portion, and a period with nil profit or a loss; waits on the profit definitions. | ontologies/product-team/domain-models/domain-map.md (open question 4) |
| `pt-finance-1` | Who the structure covers when membership changes within a period, and whether a former member or former employee can receive an allocation. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What a bonus structure may be based on, whether it names members, and what Responsibilities & TMLUs does with it (written into TMLUs or not). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Timing: how long an agreed structure stands, the period allocations are for, and the date by which they must reach Payroll & benefits. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | No typed edge reported between Bonus structure design and Responsibility allocation, though the journey uses both at stage 2. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | The policy bonus-structure-within-corporate-rules may become a configurable-policy once the corporate rules are set as parameters. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Who holds the candidate role Profit participation steward, and whether one role may confirm that a record or a hand-over matches what the team agreed. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | Privacy requirements for a member's bonus crossing to Payroll & benefits, and review of the personal-data flags in the tool design. | ontologies/business-support/domain-models/domain-map.md |
| `pt-finance-1` | Whether the other teams' bonus allocations cross to Payroll & benefits under the same cross-domain contract (the Management map's row says 'Product Teams'). | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | The realization of the tool design is left not_decided; the Technical Team's Component sourcing has not proposed one. | ontologies/technical/domain-models/domain-map.md |
| `pt-management-1` | How a recorded decision is revisited, changed or replaced, and whether an entry carries a status (the Business Support log has one; the Product Team description does not). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | No retention period is recorded for a team's decision record; the retention schedule's content is not in the repository. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | Whether the decision record shows a declared personal stake or a member standing aside (journey gap at stage 3); the conflict-of-interest rule's content is not in a catalog. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Whether an undecided, escalated or returned matter is shown in the record; the emergency journey uses this capability to record the Management Team's binding decisions, which are not the team's own. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether an entry states the limit set by the Management Team that a decision was taken within, and whether anyone outside the team reads the record. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | No role id exists for a team member as such, so 'members can find it' and 'members must confirm' cannot be expressed in callers.roles or approver_role. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Who holds the Consensus facilitator role, and whether it rotates. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | pt:journey/member-hiring has no stage that records its decisions; the capability now has an entry, so the gap noted in member-hiring-phase-5.md point 6 can be revisited. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The four teams name the same capability differently (Team decision record, Team decision log, Team decision record keeping, Team decision recording) and none is a slot of a common shape. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
