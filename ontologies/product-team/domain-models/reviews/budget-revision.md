---
id: pt:domain-model/review/budget-revision
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Revising the budget for an unplanned need

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/budget-revision` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`, `pt-finance-1`, `pt-management-1`, `pt-product-evolution-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | Should stage 4 of pt:journey/budget-revision ('Request for additional funding from the Management Team') use mgmt:capability/team-spending-decisions at all? By its description and the domain map the capability decides the Management Team's own operating budget only, and funding envelopes sit in Capital planning (capital allocation, already in the stage). | The stage's capabilities (removing this one from pt:journey/budget-revision) and the specification's fourth scenario, which today says such a request is not decided here. |
| `mgmt-team-management-1` | Is every item of the Management Team's operating spending a consensus decision, or may routine items within set limits be decided by one member or by rule (the graph's mode reason assumes limits that are not set)? | The specification's first two scenarios and the tool design (a rule-following operation for routine items). |
| `pt-management-1` | In pt:journey/budget-revision, is the decision at stage 3 taken on a trade-off report (Project management) or on a revised draft budget (Operating budget planning), and which of the two carries the unplanned need to the team? No context-map row links Project management with Team budget & P&L. (Needs agreement from pt-finance.) | The stages of pt:journey/budget-revision (which capability stage 3 uses) and the specification outcome of Trade-off reporting (the budget-effect scenario) |
| `pt-product-evolution-1` | How does a Product Team ask for funding beyond its budget, and which Management capability decides it: does the statement of the need and its cost travel with the product results to Product portfolio management (and on as an investment case to Capital planning), as its own message, or to Team spending decisions? The journey map records this as the gap on stage 4. | The capabilities in stage 4 of pt:journey/budget-revision (whether product-results-reporting, capital-allocation and team-spending-decisions belong there), the owner of the funding request, and whether a specification scenario and an operation for a funding request are written. |
| `pt-product-evolution-1` | Must the team agree a product results report by consensus before it is handed to the Management Team, or is the Roadmap steward's approval enough? | The specification's first two scenarios (a consensus precondition) and a requires edge from product-results-reporting to consensus-decision-making. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | mgmt:subdomain/team-budget | mgmt:subdomain/procurement | What the Management Team has decided to purchase from its own operating budget (the graph edge exists; Team Management and Shared Operations are different domains and no context-map row carries it) |
| `mgmt-team-management-1` | pt:subdomain/team-budget-pl | mgmt:subdomain/capital-planning | A Product Team's request for funding beyond its budget (pt:journey/budget-revision stage 4; the Product Team context map shows only 'funding' flowing into Product roadmap & improvement) |
| `mgmt-team-management-1` | mgmt:subdomain/payables | mgmt:subdomain/team-budget | Expense and company-card spend reported against the Management Team's own budget (rows exist for the other three teams only) |
| `pt-finance-1` | open (Business analytics, or Revenue collection & billing operations of the Management Team) | pt:subdomain/team-budget-pl | Revenue actuals for the period (the tracking journey uses Commercial results reporting; no row carries it) |
| `pt-finance-1` | pt:subdomain/customer-success-accounts | pt:subdomain/team-budget-pl | Decisions on service credits and refunds, so their cost can be tracked (graph edge; no context-map row) |
| `pt-finance-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/team-budget-pl | The cost of the service credits and refunds issued (graph edge; no context-map row) |
| `pt-finance-1` | pt:subdomain/team-budget-pl | mgmt:subdomain/payables | The team's agreed budget, so spend can be set against it (also open in mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget, question 1) |
| `pt-finance-1` | pt:subdomain/team-budget-pl | bss:subdomain/pricing-budgeting-expense-advisory | The budget comparison or a stated shortfall, for variance and funding advice (the advice row is two-way but its cross-domain contract names only the request and the draft budget) |
| `pt-management-1` | pt:subdomain/team-budget-pl | pt:subdomain/project-management | The unplanned need, its cost, the variance and the budget effect of the options, for the trade-off report (pt:journey/budget-revision, stages 1 and 3; graph contributing role Team finance steward) |
| `pt-product-evolution-1` | pt:subdomain/team-budget-pl | pt:subdomain/product-roadmap-improvement | The product P&L and, in the budget revision journey, the unplanned need, its cost and the team's decision on reprioritization, as the basis for what goes to the Management Team. |
| `pt-product-evolution-1` | pt:subdomain/product-roadmap-improvement | pt:subdomain/team-budget-pl | Funding and capacity received from the Management Team, for the operating budget (stage 6 of pt:journey/product-results-and-portfolio-exchange uses Operating budget planning). |
| `pt-product-evolution-1` | pt:subdomain/product-roadmap-improvement | mgmt:subdomain/capital-planning | A request for funding beyond the team's budget: pt:journey/budget-revision stage 4 uses mgmt:capability/capital-allocation directly, but the context maps carry funding to a Product Team only through Product portfolio management. |
| `pt-product-evolution-1` | pt:subdomain/product-roadmap-improvement | mgmt:subdomain/team-budget | A request for funding beyond the team's budget: stage 4 uses mgmt:capability/team-spending-decisions; no context-map row links it to a Product Team and the journey map says its application to Product Teams is unconfirmed. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-team-management-1` | The Product Team graph (pt:journey/budget-revision, stage 4) uses mgmt:capability/team-spending-decisions for a Product Team's request for additional funding, while the Management graph description and domain map limit the capability to the Management Team's own operating budget and place funding envelopes in Capital planning. The journey itself records it as unconfirmed. Answer would change the journey's stages; put to the steward. Needs agreement from pt-finance and mgmt-finance-investor-relations. |
| `pt-finance-1` | The Management Team's spend report is described as spend 'set against its budget' (mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget), while the Product Team graph gives the comparison of actuals with the budget to pt:capability/budget-tracking-and-variance. The two overlap only if Payables holds the team's budget, which no row carries. Files: ontologies/management/knowledge-catalog/contracts/payables-to-team-budget-pl-spend-against-budget.md, ontologies/product-team/knowledge-graph/graph.yaml. Would change none of: a journey's stages, a capability's owner, a specification's outcome; park in the Management domain map. |
| `pt-product-evolution-1` | pt:journey/budget-revision stage 4 uses mgmt:capability/capital-allocation, but mgmt:catalog/capability/capital-allocation says funding asked for by any route other than the investment case is not allocated, and both context maps carry funding to a Product Team only through Product portfolio management. Product Team journey map against the Management catalog and context map; would change the journey's stage 4. |
| `pt-product-evolution-1` | pt:journey/budget-revision stage 4 uses mgmt:capability/team-spending-decisions (Management Team's own Team budget subdomain); the journey map itself says its application to Product Teams is unconfirmed and no context-map row links it to a Product Team. Would change the journey's stage 4 and possibly a capability's owner. |
| `pt-product-evolution-1` | 'Product results' means the product's actual figures in the Business Support glossary and what a team sends back to Product portfolio management in the Management glossary. Changes no stage, owner or outcome; park in the Management domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | What follows when a spending item does not fit what is left of the operating budget (the 'must fit the existing budget' decision is recorded for hires only). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether this decision is the 'confirmation of need and budget' corporate purchasing lists as an open input, and whether it and the Corporate buyer's approval are one approval or two. Needs agreement from mgmt-shared-operations. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether uses of the profit share other than payments to members are decided through this capability (mgmt:journey/mgmt-profit-share-allocation stage 4), given its description names the operating budget only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | How the conflict-of-interest rule applies to a spending item in which a member has a personal stake. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether every spending decision is written to the Management Team's decision record. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | bss:journey/over-limit-purchase-advice stage 3 also uses this capability; whether that use is a Product Team's over-limit purchase (not this capability's) was not examined in this run. | ontologies/business-support/domain-models/domain-map.md |
| `pt-finance-1` | Variance thresholds, and when a variance becomes a matter for the Management Team; the graph's mode reason assumes thresholds that are not set. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | The budget period and the reporting period. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether the comparison of spend with budget is made in Payables (the spend report is 'against the team's budget'), in the team, or both; depends on how the agreed budget reaches Payables. Needs agreement from mgmt-finance-investor-relations. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | What a usage report adds to budget tracking, given that usage is never a basis for charging a team. | ontologies/business-support/domain-models/domain-map.md |
| `pt-finance-1` | Whether people costs and supplier spend are in the comparison; personal data if the spend report shows spend by person; carry-over of unspent profit-share funds; who may state an unplanned need. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | The journey's stage 4 gap (how a team asks for funding beyond its budget) is outside this capability and stays with the journey. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What a trade-off report must contain, and what 'fair and complete' is checked against | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What a member's capacity is and where it is read from (same point as Commitment and capacity matching) | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether any member, or only the Work coordinator, approves a report; who holds the Work coordinator role | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What follows when the team cannot reach consensus on a trade-off (the 5 December 2026 route covers hiring decisions only) | ontologies/product-team/domain-models/domain-map.md (open question 2) |
| `pt-management-1` | Whether progress reported back to the Management Team on mandatory cross-team changes uses this report or Progress tracking | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Which results a product results report holds, for which period and how often (Management glossary: not recorded). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | No context-map row between Product roadmap & improvement and Team budget & P&L in either direction (product P&L in; funding and capacity received out). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | 'Product results' is defined differently in the Business Support and Management glossaries and not at all in the Product Team glossary. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Which Management capability passes portfolio decisions, funding and capacity to a team, and what each contains; whether 'funding' on the row is the funding envelope. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a team may do about a portfolio decision (ask for one, contest it), and whether a portfolio decision binds the roadmap. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | What 'capacity' on the row means and whether it or the usage analysis can identify a person or customer; personal-data flags not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether referrals of a reserved change, risk reports and retirement completion reports that other journeys send through this capability are product results or their own messages. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | The Team governance liaison and the Team finance steward are named in the capability's journey stages and have no graph edge to it; the liaison is given access on that basis. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Retention of earlier reports and of received decisions; what becomes of an earlier report when a new one is handed over. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | The two context maps word the row differently (Product Team: subdomain and 'product results ⇄ portfolio decisions, funding, capacity'; Management: 'Product Teams' and 'Portfolio decisions, funding, capacity; product results back'). | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
