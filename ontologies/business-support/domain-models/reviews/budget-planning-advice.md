---
id: bss:domain-model/review/budget-planning-advice
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Advising a team on its budget

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/budget-planning-advice` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-financial-advisory-1`, `mgmt-finance-investor-relations-1`, `pt-finance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-financial-advisory-1` | When is a team's product-level P&L view built (once for each closed period, on each request, or both), and may it rest on a period that is not yet closed? | Stage 2 of bss:journey/budget-planning-advice (whether Product P&L reporting is a stage of it or a standing input) and the specification outcome 'the view shows the product's results as the books record them'. |
| `bss-financial-advisory-1` | What separates Expense advice from Budget planning advice at stage 3, where both review the draft budget against product results? | The journey's stage 3 (one capability or two) and the scenarios of bss:capability/expense-advice. |
| `bss-financial-advisory-1` | Should expense advice reach a team before a role has reviewed it (AI-autonomous, candidate) when budget planning advice in the same stage is reviewed first (AI-led, human-approved)? | The specification outcome of expense-advice (a scenario on review) and its operations (a propose and an approve operation in place of issue). |
| `bss-financial-advisory-1` | Is recorded spend (Team spend reporting) an input to the advice, and over which context-map row does it reach Financial Advisory? | The edge from mgmt:capability/team-spend-reporting (precedes to requires), a precondition of expense-advice, and a context-map row in both teams' maps. |
| `bss-financial-advisory-1` | Guarantee 3 of Product P&L reporting depends on Cost allocation, which is not a stage of this journey and whose method is not defined. Should Cost allocation be a stage? | Stage 2 of the journey. |
| `mgmt-finance-investor-relations-1` | How does a team's agreed budget reach the Management Team so that Payables can report spend 'against its budget'? No agreed message carries it; or does the report give spend only and each team sets it against its own budget? | The specification's outcome (first scenario: whether the report shows a comparison or spend alone) and contract precondition 3; possibly a new stage or capability for registering the budget. |
| `mgmt-finance-investor-relations-1` | Is supplier spend part of what is reported back to a team? The graph description and mgmt:journey/team-spend-and-results-reporting stage 1 include it; the decision of record and the three context-map rows say expense and company-card spend only. | The specification's outcome (what the report holds) and the wording of the context-map rows and the capability description. |
| `mgmt-finance-investor-relations-1` | In bss:journey/budget-planning-advice stage 2, does the spend report go only to the team (which may pass it to its advisor), or may Business Support's advisors read a team's spend report directly? | Who the stage's capability serves (roles of stage 2), the callers of the read operation, and whether a context-map row from Payables to Financial Advisory is needed. |
| `pt-finance-1` | Does a forecast of revenue and costs stand on the Team finance steward's approval alone (graph mode reason), or only once the team has agreed it by consensus (pt:journey/revenue-and-cost-forecast ends in 'an agreed forecast' through Consensus decision-making)? | The specification's outcome (scenarios 1 to 3), contract precondition 3 and guarantee 2, and the approver in the tool design. |
| `pt-finance-1` | Is the forecast a required input to Business Support's budget advice at stage 3 of bss:journey/budget-planning-advice, or supplied only when the team has one? | The edge to bss:capability/budget-planning-advice (precedes or requires) and a not-ready outcome in Business Support's contract; needs agreement from bss-financial-advisory. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | mgmt:subdomain/payables (Team spend reporting) | bss:subdomain/pricing-budgeting-expense-advisory | Recorded spend assembled at stage 2 for the budget review. The context maps carry spend reported against the budget from Payables to each team, not to Financial Advisory. |
| `bss-financial-advisory-1` | pt:subdomain/team-budget-pl (Revenue and cost forecasting) | bss:subdomain/pricing-budgeting-expense-advisory | The team's revenue and cost forecast assembled at stage 2. The two-way row 'pricing, expense, budget and funding advice' may cover it, but the cross-domain contract's Required table names only the request and the draft budget. |
| `bss-financial-advisory-1` | bss:subdomain/service-catalog-service-levels (Service request intake) | bss:subdomain/pricing-budgeting-expense-advisory | The routed request for budget or expense advice at stage 1. No row carries a routed request from Service Management to Financial Advisory. |
| `bss-financial-advisory-1` | bss:subdomain/product-economics-profit-participation (Product P&L reporting) | pt:subdomain/team-budget-pl | The explained P&L: the graph names Team budget & P&L as its destination; the Product Team context-map row 'team P&L explained, profit participation' arrives in Profit participation allocation. No row reaches Team budget & P&L. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/payables | mgmt:subdomain/team-budget | The Management Team's own spend reported against its budget (graph relates_to edge; Finance & Investor Relations to Team Management, no context-map row) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/payables | bss:subdomain/pricing-budgeting-expense-advisory | A team's recorded spend for the review of its draft budget (bss:journey/budget-planning-advice stage 2 assembles it; the only rows to Business Support are to its own Team budget & profit-share allocation, and 'team books & actuals' from Accounting & financial reporting to Product economics & profit participation) |
| `mgmt-finance-investor-relations-1` | open (each team's budget subdomain, for example pt:subdomain/team-budget-pl) | mgmt:subdomain/payables | The team's agreed budget, so that spend can be set against it (the same gap as pt:journey/operating-budget-setting stage 6) |
| `pt-finance-1` | pt:subdomain/devops | pt:subdomain/team-budget-pl | Production and infrastructure cost forecasts for the revenue and cost forecast (graph edge; pt:journey/revenue-and-cost-forecast stage 2; pt:journey/capacity-and-cost-cycle stage 3). Between domains (Product Development to Finance); no context-map row. |
| `pt-finance-1` | pt:subdomain/business-analytics | pt:subdomain/team-budget-pl | Usage and customer analysis for the forecast (graph edge; pt:journey/revenue-and-cost-forecast stage 1). No direct row; the Go-to-Market to Finance coupling names only prices and revenue expectations. |
| `pt-finance-1` | pt:subdomain/team-budget-pl | mgmt: capital planning / product portfolio management (subdomain not named in a row) | The forecast, at stage 3 of mgmt:journey/portfolio-capital-allocation (Intake of team budget proposals and funding options). The only related row runs from Product roadmap & improvement (product results, portfolio decisions, funding, capacity). |
| `pt-finance-1` | pt:subdomain/team-budget-pl | pt:subdomain/product-succession-continuity | The forecast for the succession case (pt:journey/succession-decision stage 2). No context-map row. |
| `pt-finance-1` | pt:subdomain/team-budget-pl | pt:subdomain/pricing-subscriptions | The forecast back to price setting (pt:journey/revenue-and-cost-forecast 'Leads to: Go-to-Market: price setting'). The row runs the other way only (revenue expectations). |
| `pt-finance-1` | pt:subdomain/team-budget-pl | bss:subdomain/pricing-budgeting-expense-advisory | The forecast, handed over for the budget advice at stage 2 of bss:journey/budget-planning-advice. A row exists (pricing, expense, budget and funding advice, Two-way), but the cross-domain contract bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice names only the request and the draft operating budget under Required. Reported so that bss-financial-advisory can add it; no event was written. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | Whether a product-level P&L for internal use and for profit participation must follow a financial reporting framework (for example segment or management reporting under US GAAP), or is internal management reporting only. Nothing in the RAG; no law or standard is stated in these files. | US (federal; Delaware entity). Canada: whether a different framework applies to a Canadian operation is unknown. | FASB (US GAAP) and, for comparison, IFRS Foundation; a research note in the Business Support or Management RAG |
| `bss-financial-advisory-1` | Whether payroll cost lines in a small team's books, read by Business Support, count as personal information about an identifiable employee. Not stated in these files; flagged only as an open question. | US (federal and the states involved, not listed); Canada (federal and provincial private-sector privacy law) | Privacy & data protection research note (regulator sources) |
| `mgmt-finance-investor-relations-1` | Whether a report of expense and company-card spend that shows which employee claimed or which card holder spent is personal information subject to privacy or employee-record rules, and who inside a team may see it | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on employee personal information; Business Support's privacy policy (Data Management & Security) |
| `mgmt-finance-investor-relations-1` | Whether card-holder spend data shown in a team report falls under payment-card data protection requirements | Not a jurisdiction: card-scheme standard (applies to US and Canada alike) | PCI Security Standards Council documentation |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-financial-advisory-1` | Destination of the explained P&L: ontologies/business-support/knowledge-graph/graph.yaml relates bss:capability/product-p-l-reporting to pt:subdomain/team-budget-pl ('destination of the explained P&L'); ontologies/product-team/domain-models/context-map.md sends 'team P&L explained, profit participation' to Profit participation allocation. Would change no stage of this journey; park in the Product Team domain map (needs agreement from pt-finance). |
| `bss-financial-advisory-1` | Scope of financial advice: ontologies/business-support/domain-models/domain-map.md scopes it to Product Teams; the journey bss:journey/budget-planning-advice (stages 1 and 5) and mgmt:journey/employee-expense-reimbursement have the Technical, Business Support and Management Teams use it. Would change the journey's stages 1 and 5 (which teams' budget capabilities belong there); already a recorded gap on stage 1. |
| `bss-financial-advisory-1` | Charging, already reported by an earlier run and unchanged: the Business Support domain map says teams are not charged; the Product Team entry operating-budget-planning (open question 8) says whether Business Support services are charged to a team's budget is not recorded. The expense-advice specification follows the Business Support domain map. |
| `bss-financial-advisory-1` | Mode within one stage: the graph proposes Budget planning advice as ai-led-human-approved and Expense advice as ai-autonomous for what the journey shows as one review of the draft budget. Inside one domain, so not cross-team; raised for the steward. |
| `mgmt-finance-investor-relations-1` | Graph and journey versus decision and context maps: mgmt:capability/team-spend-reporting is described as reporting 'expense, card and supplier spend', and mgmt:journey/team-spend-and-results-reporting stage 1 compiles 'supplier, card and expense spend'; the Management domain map decision and the Management, Product Team, Business Support and Technical context-map rows say 'expense and company-card spend'. Would change a specification's outcome (listed for the steward). |
| `mgmt-finance-investor-relations-1` | ontologies/product-team/domain-models/journey-map.md (Tracking spend against the budget, stage 1; purchase to payment, stage 7) names 'Budget spend tracking (Management Team)' with the Payables specialist as the source of a Product Team's spend report; in the Management graph mgmt:capability/budget-spend-tracking is the Management Team's own tracking of its own budget, and the capability that reports spend to teams is mgmt:capability/team-spend-reporting. Not verified against the Product Team graph's edges. Would change which capability those stages use (a journey's stages), not this journey; needs agreement from pt-finance. |
| `mgmt-finance-investor-relations-1` | ontologies/product-team/domain-models/journey-map.md (operating-budget-setting, stage 6) expects the team's agreed budget to be registered in the Management Team's books by Team and consolidated bookkeeping, while no context-map row in either team's map carries the budget; team spend reporting depends on the answer. Listed for the steward. |
| `pt-finance-1` | Product Team graph and journey map: the mode reason of pt:capability/revenue-and-cost-forecasting gives approval of the forecast's assumptions to a role holder, while pt:journey/revenue-and-cost-forecast has 'an agreed forecast' as its outcome via Consensus decision-making. Inside one team; reported under for_steward, not resolved. |
| `pt-finance-1` | bss:journey/budget-planning-advice stage 2 has the forecast assembled for the review of the draft budget, while bss:catalog/contract/budget-planning-advice and the cross-domain contract pricing-budgeting-expense-advisory-to-team-budget-pl-advice name no forecast as an input. Answer would change an edge type and a Business Support precondition; needs agreement from bss-financial-advisory. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-financial-advisory-1` | The cost allocation method, the report definitions and the reporting standards have no content; the deterministic mode of Product P&L reporting cannot be configured until they do. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether the team books and actuals handed to Business Support show one person's pay (payroll costs are recorded in each team's books); if so the input is personal data. Needs agreement from mgmt-finance-investor-relations and bss-data-management-security. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | No cross-domain contract exists for the row 'team books & actuals' (Accounting & financial reporting to Product economics & profit participation); the Management Team owns what is exposed. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The cross-domain contract for the row 'team P&L explained, profit participation' (Business Support owns it) was not written: this journey does not use that hand-over. Write it when bss:journey/product-pl-explanation is run. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The existing cross-domain contract pricing-budgeting-expense-advisory-to-team-budget-pl-advice still marks its 'Expense advice' rows Open; they can now be filled from the expense-advice contract. Not edited in this run. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | New cross-domain contract for the row 'team budgets': who owns the meaning (the upstream subdomain or the team whose budget it is), what is passed on, when, and whether the team must agree. Needs agreement from bss-procurement-advisory and pt-finance. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | mgmt:journey/employee-expense-reimbursement uses Expense advice at its stage 1; what expense advice means for one employee's expense is not recorded and could bring personal data into the capability. | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Teams without a product (Technical, Business Support, Management) and financial advice on their own budgets: the journey's stage 1 gap; a product-level P&L has no meaning for them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Who may read a product-level P&L view outside Financial Advisory (the team itself, the Management Team's portfolio journeys), whether the view and the expense advice are recorded and for how long, and the service level. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | What a recurring expense is, what the effect on product economics is measured in, and which budget the effect is shown against outside this journey. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The existing tool design budget-planning-advice.yaml has a 'consumes' event and realization 'build'; the standing brief now says emitting side only. Not this run's file; noted for the consolidation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Candidate role ids for the Business Support and Management Team budget stewards named in the journey's stage 1 were not found by this run's search, so no operation lists them as callers. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The schedule and period of the spend report, and whether spend of a period that is not closed may be reported (graph: 'on a schedule'; mgmt:journey/team-spend-and-results-reporting: after a close). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a team's spend report shows which person claimed or spent; the personal-data flags are set to yes as a precaution and need review by Data Management & Security. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The identically worded context-map rows from Payables to the Business Support Team and the Technical Team have no cross-domain contract; only the Product Team row was written in this run (the journey's home caller). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | mgmt.not-ready.team-accounts-not-opened is reused from the funding envelope contract; errors.md should add mgmt:catalog/contract/team-spend-reporting to its 'raised by'. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether issue-spend-report may run on its schedule with no person present (deterministic mode; the design keeps a person in the session, as the funding envelope design does). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What the report shows beyond spend (grouping, a mark where spend goes beyond the budget) and whether it must agree with Business Support's product P&L for the same period. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The policy spend-reported-back-to-each-team cites CLAUDE.md's context-map design rules for 'a service, not a gate'; if the catalog check wants every cited rule in a listed source, the rule should be cited from a domain or context map instead. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Only bss:journey/budget-planning-advice was examined; the capability's twelve other journeys (reimbursement, card lifecycle, results reporting, bonus payout, spend overview, limit setting, the teams' budget cycles) may add scenarios. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | The periods a forecast covers and how they relate to the budget period; neither is recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What a forecast must contain (people costs, Business Support usage, service credits and refunds, profit participation). If people costs appear in a form that shows a member's own pay, the forecast is personal data and the contract and tool design flags change. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What happens to an approved forecast when a new one is approved, and how long forecasts are kept; the retention schedule reaches the team's own records and sets no period for a forecast. | ontologies/business-support/domain-models/domain-map.md |
| `pt-finance-1` | A forecast for a product with no revenue yet waits on the profit definitions and funding for unprofitable products (Product Team domain map, open question 4). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | No cross-domain contract exists for the context-map row 'Pricing & subscriptions / Team budget & P&L / revenue expectations'; Pricing & subscriptions owns what is exposed, so it is pt-go-to-market's to write. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | The entry lists pt:journey/succession-decision at stage 2 from the graph; that journey was not examined for this contract. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | The role Team finance steward is a candidate; who holds it is a role question. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | No legal point is stated in these files. If a forecast is later shown to investors or lenders, the rules on forward-looking information would need a source (US federal first, then Canada); that hand-over is not recorded and belongs to mgmt-finance-investor-relations. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
