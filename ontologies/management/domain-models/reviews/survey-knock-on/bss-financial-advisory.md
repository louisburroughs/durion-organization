---
id: mgmt:domain-model/review/survey-knock-on/bss-financial-advisory
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Financial Advisory (Business Support Team)

Decisions: `ontologies/business-support/domain-models/decisions-steward-survey.md`, rows "Financial Advisory 1" to "Financial Advisory other 20". Rows 6, 12, 13, 14, 18 and 20 say **Same as** and are carried by the other question. Rows 15, 16, 17 and 19 are owned by other domains; Financial Advisory stood aside behind the owner, so nothing in this domain's files changes for them (see "Other domains' files"). Row 8 is owned by Finance & Investor Relations; only the budget planning advice entry mentions it.

Files are those of the ten capabilities `part_of` a Financial Advisory subdomain; eight were changed. Funding and phasing options and Credit and refund advice were not changed.

Note on checks: this agent had no shell, so `validate_catalog.py` and `validate_tools.py` could not be run. Every backticked error code left in a contract and every code in a tool design was checked by hand against `ontologies/business-support/knowledge-catalog/contracts/errors.md` (all exist); new codes are written in contracts as plain text, not backticked, until they are defined. Guarantee and precondition numbers in the tool designs were checked against the edited contracts. Pass 2 should run both validators.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| FA 1, 2, 3, 7 | `ontologies/business-support/knowledge-catalog/capabilities/product-p-l-reporting.md` | Built once per closed period, never on request or from an open period; standing basis of cost driver analysis; planned costs excluded; interim method labelled provisional until method, definitions and standards are agreed; destination Team budget & P&L; open questions 1 and 8 closed, 2 to 4 narrowed |
| FA 1, 2 | `ontologies/business-support/knowledge-catalog/specifications/product-p-l-reporting.feature` | 4 scenarios added: once per closed period; none from an open period; planned cost not in the view; provisional interim method |
| FA 1, 2, 3 | `ontologies/business-support/knowledge-catalog/contracts/product-p-l-reporting.md` | Inputs (closed period, interim method); precondition 4 added; guarantees 6 to 8 added; open-period row now a not-ready outcome (new code); method/definitions rows removed as errors; related edges updated (requires to precedes for budget and expense advice; cost driver analysis requires the view); open questions 1 and 6 closed |
| FA 1, 2, 3 | `ontologies/business-support/tools/operations/product-p-l-reporting.yaml` | Record operation scheduled per closed period, inputs and errors adjusted, guarantees 1 to 8; read operation note on "team P&L explained"; still open (interim method content, new code) |
| FA 1, 2 | `ontologies/business-support/knowledge-catalog/capabilities/cost-allocation.md` | Planned costs (pay adjustment) not allocated; open periods not allocated; interim method; yearly pay adjustment use to be removed; open question 1 closed, 2 and 3 narrowed |
| FA 1, 2 | `ontologies/business-support/knowledge-catalog/specifications/cost-allocation.feature` | Background folded into scenarios; pay-adjustment scenario reworded; 3 scenarios added: planned cost not allocated; open period not allocated; provisional interim method |
| FA 1, 2 | `ontologies/business-support/knowledge-catalog/contracts/cost-allocation.md` | Planned-cost input removed; preconditions reworded; guarantees 5 to 7 added; planned-cost and open-period rows now declined/not-ready outcomes (new codes); method-not-defined row removed; yearly pay adjustment edges marked for removal; open question 1 closed |
| FA 1, 2 | `ontologies/business-support/tools/operations/cost-allocation.yaml` | Record operation: planned-cost and open-period inputs removed, interim method, errors trimmed, guarantees 1 to 7; notes updated |
| FA 1, 2, 3 | `ontologies/business-support/knowledge-catalog/capabilities/cost-driver-analysis.md` | Requires the view for a closed period; interim method labelled provisional; reaches the team in "team P&L explained"; open questions 1 to 3 closed, 4 narrowed |
| FA 1, 2, 3 | `ontologies/business-support/knowledge-catalog/specifications/cost-driver-analysis.feature` | Background adds the view for the closed period; scenario 1 rests on the view; 2 scenarios added: provisional analysis; analysis reaches the team in the explained P&L |
| FA 1, 2, 3 | `ontologies/business-support/knowledge-catalog/contracts/cost-driver-analysis.md` | View input always; precondition 3 added; guarantees 6 and 7 added; period, definition and hand-over-to-team error rows removed, no-view row added; edges: requires the view, pricing advice requires it; open questions 1 to 3 closed |
| FA 1, 2, 3 | `ontologies/business-support/tools/operations/cost-driver-analysis.yaml` | Propose and read operations closed; approve operation output to the explanation instead of open; errors adjusted; only the record stays open |
| FA 1, 10 | `ontologies/business-support/knowledge-catalog/capabilities/pricing-advice.md` | Requires cost driver analysis for an existing product; proposed or pre-profit product: cost estimates and comparable products, limit as it would apply, no profit participation figure; open questions 2 and 3 closed |
| FA 10 | `ontologies/business-support/knowledge-catalog/specifications/pricing-advice.feature` | Scenario 1: limit as it would apply; 1 scenario added: proposed product rests on cost estimates and comparable products, no profit participation figure |
| FA 1, 10 | `ontologies/business-support/knowledge-catalog/contracts/pricing-advice.md` | Inputs: cost driver analysis, cost estimates and comparable products; precondition 4 rewritten; guarantees 8 and 9 added; no-results row replaced by no-analysis row; proposed-product row narrowed to destination; open questions 1 and 2 closed or narrowed |
| FA 1, 10 | `ontologies/business-support/tools/operations/pricing-advice.yaml` | Propose operation inputs and errors adjusted, guarantees 8 and 9; open note narrowed (destination, estimates source, limit value) |
| FA 4, 5, 7, 8 | `ontologies/business-support/knowledge-catalog/capabilities/budget-planning-advice.md` | Team shares results, forecast and spend; two capabilities, both reviewed before issue; partial advice without results or forecast; team registers its agreed budget with Payables; open questions 5 and 8 closed |
| FA 4, 5, 7 | `ontologies/business-support/knowledge-catalog/specifications/budget-planning-advice.feature` | Scenario 1 Given reworded (team shares results); 3 scenarios added: partial advice; advisor works from what the team shares; review before issue |
| FA 4, 5, 7 | `ontologies/business-support/knowledge-catalog/contracts/budget-planning-advice.md` | Inputs: results, forecast and spend from the team; precondition 4 removed; guarantees 7 to 9 added; no-results error row removed; open question 2 closed |
| FA 5, 7 | `ontologies/business-support/tools/operations/budget-planning-advice.yaml` | Inputs from Team budget & P&L (conditional), partial-advice output, error removed, preconditions and guarantees renumbered |
| FA 4, 5, 7 | `ontologies/business-support/knowledge-catalog/capabilities/expense-advice.md` | Review before issue (graph mode to change); partial advice; team-shared inputs; review-afterwards exception replaced; open questions 1 to 3 closed |
| FA 4, 5, 7 | `ontologies/business-support/knowledge-catalog/specifications/expense-advice.feature` | Scenario 1 Given reworded; 3 scenarios added: partial advice; advisor works from what the team shares; review before issue |
| FA 4, 5, 7 | `ontologies/business-support/knowledge-catalog/contracts/expense-advice.md` | Inputs from the team; precondition 4 removed; guarantees 7 to 9 added; no-results row removed; found-wrong row replaced by not-accepted (new code); edges updated; open questions 1 to 3 closed |
| FA 4, 5, 7 | `ontologies/business-support/tools/operations/expense-advice.yaml` | Issue operation inputs, errors, preconditions, guarantees adjusted; open note and file notes record that review-before-issue waits on the graph's mode |
| FA 1, 9, 10 | `ontologies/business-support/knowledge-catalog/capabilities/profit-participation-calculation.md` | Business Support review plus Accounting & financial reporting confirmation before issue; dispute route; no figure before profit, stage 5 leaves the journey; closed period; open questions 1 and 3 closed, 5 and 6 narrowed |
| FA 9, 10 | `ontologies/business-support/knowledge-catalog/specifications/profit-participation-calculation.feature` | Scenario 1: issue after confirmation; 4 scenarios added: review and confirmation before issue; unconfirmed figure not issued; dispute route; no figure without profit |
| FA 1, 9, 10 | `ontologies/business-support/knowledge-catalog/contracts/profit-participation-calculation.md` | Inputs: closed period, confirmation, dispute; output: dispute on the rules; preconditions 4 and 5; guarantee 2 fixes the order; guarantees 6 to 8; funding-envelope, open-period and confirmation rows become new-code outcomes; edge to budget advice marked for removal; open questions 1 and 2 closed |
| FA 1, 9, 10 | `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` | Propose operation: period input, envelope input removed, errors trimmed, guarantee 8; approve operation: confirmation code removed, open note states the split still needed |
| FA 3, 9, 11 | `ontologies/business-support/knowledge-catalog/capabilities/product-results-explanation.md` | Destination Team budget & P&L; review before issue for pay-feeding figures (mode to change); dispute route; every affected team told before the effective date on a modelled figure; calculation needed only for a profit-rule change; open questions 1 to 4 and 6 closed or narrowed |
| FA 3, 9, 11 | `ontologies/business-support/knowledge-catalog/specifications/product-results-explanation.feature` | Scenario 1 adds confirmation and destination; 4 scenarios added: every affected team told before the date; pricing-limit change without calculation; review before issue; dispute route |
| FA 3, 9, 11 | `ontologies/business-support/knowledge-catalog/contracts/product-results-explanation.md` | Inputs and outputs (effective date, modelled figure, dispute, destination); preconditions 1 to 3 reworded; guarantee 6 replaced, 7 to 10 added; dispute and destination rows removed, two new-code rows added; edge requires replaced by precedes (calculation before explanation); open questions 2 to 5 closed |
| FA 3, 9, 11 | `ontologies/business-support/tools/operations/product-results-explanation.yaml` | Outputs and event counterpart moved to `pt:subdomain/team-budget-pl`; inputs reworded; dispute and destination errors removed; guarantees adjusted; notes record review-before-issue waits on the mode and other teams wait on context-map rows |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| FA 1 | business-support | Replace `bss:capability/cost-driver-analysis` `parallel_with` `bss:capability/product-p-l-reporting` with `bss:capability/cost-driver-analysis` `requires` `bss:capability/product-p-l-reporting` |
| FA 1 | business-support | Replace `bss:capability/cost-driver-analysis` `precedes` `bss:capability/pricing-advice` with `bss:capability/pricing-advice` `requires` `bss:capability/cost-driver-analysis` |
| FA 1 | management | Remove `mgmt:journey/yearly-pay-rate-adjustment` `uses` `bss:capability/cost-allocation` (stage 2) and `mgmt:capability/role-and-pay-frameworks` `precedes` `bss:capability/cost-allocation` |
| FA 1 | business-support | Remove `bss:capability/cost-allocation` `parallel_with` `mgmt:capability/cash-flow-and-treasury-management`, `precedes` `mgmt:capability/pay-and-reward-decisions`, `precedes` `mgmt:capability/consensus-decision-making` (all from the yearly pay adjustment) |
| FA 5 | business-support | Replace `bss:capability/budget-planning-advice` `requires` `bss:capability/product-p-l-reporting` with `bss:capability/product-p-l-reporting` `precedes` `bss:capability/budget-planning-advice` |
| FA 5 | business-support | Replace `bss:capability/expense-advice` `requires` `bss:capability/product-p-l-reporting` with `bss:capability/product-p-l-reporting` `precedes` `bss:capability/expense-advice` |
| FA 7 | business-support | `bss:journey/budget-planning-advice` stage 2 roles: remove `bss:role/product-economics-analyst`; add `tech:role/team-budget-steward`, `bss:role/bss-budget-steward`, `mgmt:role/management-budget-steward` beside `pt:role/team-finance-steward` (the team assembles) |
| FA 4 | business-support | `bss:capability/expense-advice` `props.mode`: `ai-autonomous` to `ai-led-human-approved` (review before issue) |
| FA 9 | business-support | `bss:capability/product-results-explanation` `props.mode`: `ai-autonomous` to `ai-led-human-approved` (explanations of pay-feeding figures reviewed before issue); keep `mode_secondary` `ai-assisted` |
| FA 9 | management | Add node `mgmt:capability/calculated-allocation-confirmation`, label "Calculated allocation confirmation", `part_of` `mgmt:subdomain/accounting-financial-reporting` (needs agreement from `mgmt-finance-investor-relations`); add `bss:capability/profit-participation-calculation` `triggers` it, and `bss:capability/product-results-explanation` `requires` it |
| FA 10 | business-support | Remove `bss:journey/new-product-economics` `uses` `bss:capability/profit-participation-calculation` (stage 5); remove stage "Inclusion in profit participation" and renumber stage 6 to 5 (`uses` `bss:capability/budget-planning-advice` stage 6 to 5); update the journey's description and outcome, which still name inclusion in profit participation |
| FA 10 | business-support | Remove `bss:capability/profit-participation-calculation` `precedes` `bss:capability/budget-planning-advice` (from new-product-economics stage 5 to 6) |
| FA 11 | business-support | Replace `bss:capability/product-results-explanation` `requires` `bss:capability/profit-participation-calculation` with `bss:capability/profit-participation-calculation` `precedes` `bss:capability/product-results-explanation` |
| FA 11 | business-support | `bss:journey/profit-rule-or-limit-change-impact` stage 3 roles: add `tech:role/team-budget-steward`, `bss:role/bss-budget-steward`, `mgmt:role/management-budget-steward`; stage 4: add `uses` `tech:capability/operating-budget-planning`, `bss:capability/operating-budget-management`, `mgmt:capability/operating-budget-planning` |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| FA 1 | bss | `bss.not-ready.period-not-closed` | A P&L view, an allocation or a profit participation is asked for a period not yet closed in the Management Team's books. Replaces `bss.undecided.p-l-view-from-open-period` and `bss.undecided.cost-allocation-from-open-period` |
| FA 1 | bss | `bss.declined.planned-cost-not-allocated` | A planned cost (a planned pay adjustment included) is not allocated; it goes to Pricing, budgeting & expense advisory. Replaces `bss.undecided.cost-allocation-of-planned-cost` |
| FA 10 | bss | `bss.not-ready.product-has-no-profit` | No profit participation figure for a proposed or pre-profit product until it has profit. Replaces `bss.undecided.profit-participation-of-product-on-funding-envelope` |
| FA 9 | bss | `bss.not-ready.allocation-not-confirmed-by-accounting` | Accounting & financial reporting has not yet confirmed the calculated allocation against the books; nothing is issued or explained as the team's figure. Replaces `bss.undecided.management-confirmation-of-calculated-allocations` |
| FA 9 | bss | `bss.declined.allocation-not-confirmed-by-accounting` | Accounting & financial reporting did not confirm the calculated allocation; nothing is issued, the calculation is made again |
| FA 4 | bss | `bss.declined.expense-advice-not-accepted` | The reviewing role does not accept prepared expense advice before issue; nothing is given, it is prepared again. Replaces `bss.undecided.expense-advice-found-wrong-at-review` once the mode changes |
| FA 9 | bss | `bss.declined.results-explanation-not-accepted` | The reviewing role does not accept a prepared explanation of pay-feeding figures; nothing is given, it is prepared again |
| FA 1, 2, 3, 5, 9 | bss | Retire (no longer raised by any Financial Advisory contract or tool design): `bss.undecided.p-l-report-definitions-not-defined`, `bss.undecided.cost-driver-analysis-period`, `bss.undecided.cost-driver-definition`, `bss.undecided.cost-driver-analysis-handover-to-team`, `bss.undecided.disputed-figure-route`, `bss.undecided.results-explanation-destination` | Settled by the decisions; check no other domain's contract uses them before removing. `bss.undecided.cost-allocation-method-not-defined` and `bss.undecided.no-product-results-baseline` stay (still used by other capabilities) |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| FA 3 | Business Support, Product economics & profit participation | Product Team, Team budget & P&L | "team P&L explained" (one message; Profit participation allocation and Pricing & subscriptions read it there). Replaces the Product Team map's row ending in Profit participation allocation; the cross-domain contract `bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation` is to be re-pointed | Open host service |
| FA 9 | Product Team, Team budget & P&L | Business Support, Product economics & profit participation | Dispute of a figure that feeds pay | Customer–supplier (service the team requests) |
| FA 9 | Business Support, Product economics & profit participation | Management Team, Accounting & financial reporting | Calculated figures for confirmation against the books; confirmation back; disputes on the rules passed on (may extend the existing two-way row "profit rules ⇄ allocations") | Customer–supplier |
| FA 11 | Business Support, Product economics & profit participation | Technical Team, Team budget & profit-share allocation | Effect of a profit-rule or pricing-limit change, explained before the effective date (beside the existing row "profit participation") | Open host service |
| FA 11 | Business Support, Product economics & profit participation | Business Support, Team budget & profit-share allocation | Effect of a profit-rule or pricing-limit change, explained before the effective date (between domains inside Business Support) | Customer–supplier |
| FA 11 | Business Support, Product economics & profit participation | Management Team, Team budget | Effect of a profit-rule or pricing-limit change, explained before the effective date | Open host service |
| FA 8 | Product Team, Team budget & P&L | Management Team, Payables | The team's agreed budget, registered (Payables' spend report already comes back) | Customer–supplier (owned by `mgmt-finance-investor-relations`; listed in case its notes do not) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| FA 2, 10 | Product Team | Open question 4 ("Profit definitions: ... cost allocation ... and funding for products that aren't yet profitable") is partly answered: no profit participation figure until a product has profit (FA 10), and an interim, provisional cost allocation is used until the method is agreed (FA 2). The question stays open for the definitions themselves |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| FA 3 | `pt-finance` | `ontologies/product-team/domain-models/context-map.md` and Team budget & P&L / Profit participation allocation entries and tool designs | "team P&L explained" lands in Team budget & P&L; Profit participation allocation and Pricing & subscriptions read it there (needs agreement, named in the decision) |
| FA 3 | `pt-go-to-market` | Pricing & subscriptions capability entries | Reads "team P&L explained" in Team budget & P&L |
| FA 5, 7 | `pt-finance` | `pt:capability/revenue-and-cost-forecasting`, `pt:capability/operating-budget-planning` entries, contracts, tool designs | The team assembles results, forecast and spend and shares them with its request; the forecast is used when it exists, not required (needs agreement, named in FA 5) |
| FA 7 | `mgmt-finance-investor-relations` | `mgmt:capability/team-spend-reporting` contract and tool design | Spend report goes to the team only; no caller from Financial Advisory and no standing link to it |
| FA 9 | `mgmt-finance-investor-relations` | `mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules` (its open question 4) and the confirming capability | Accounting & financial reporting confirms calculated figures against the books before issue and takes disputes on the rules (needs agreement, named in the decision) |
| FA 10 | `mgmt-finance-investor-relations` | Profit participation rules; `mgmt:capability/funding-envelope-accounting` | Whether the rules need a pre-profit rule, and what counts as having profit |
| FA 1 | `mgmt-human-resources`, `mgmt-finance-investor-relations` | `mgmt:capability/pay-and-reward-decisions`, `mgmt:capability/cash-flow-and-treasury-management` contracts | Cost allocation leaves stage 2 of the yearly pay adjustment; the planned adjustment is costed in Pricing, budgeting & expense advisory |
| FA 11 | `tech-team-management`, `bss-team-management`, `mgmt-team-management` | Team budget & profit-share allocation / Team budget entries | Each is told the effect of a profit-rule or pricing-limit change before the effective date |
| FA 15 | `bss-data-management-security` | Identity & access management files | Owned there (identity separate; one register flagging the holding team). Nothing in Financial Advisory's files |
| FA 16 | `mgmt-human-resources` | People-risk and readiness files | Owned there (aggregates only). Nothing in Financial Advisory's files |
| FA 17 | `bss-coaching-advice` | Mediation suitability screening files | Owned there (fact and outcome kept as process history). Nothing in Financial Advisory's files |
| FA 19 | `mgmt-team-management` | Management Team TMLU record-keeping | Owned there (a capability once members' TMLUs are ratified). Nothing in Financial Advisory's files |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| FA 1 | Which capability of Pricing, budgeting & expense advisory costs a planned pay adjustment at stage 2 of `mgmt:journey/yearly-pay-rate-adjustment` is not named; no replacement `uses` edge is proposed |
| FA 1, 10 | Pricing advice `requires` cost driver analysis (FA 1), but for a proposed or pre-profit product the advice rests on cost estimates instead (FA 10); the `requires` edge holds only for an existing product |
| FA 2 | What the interim method is, and who states it, is not written down anywhere; the tool designs keep the record operations open |
| FA 4, 9 | Tool designs for Expense advice and Product results explanation cannot show review before issue until the graph's mode changes (the validator ties an ai-autonomous command to review after effect); propose and approve operations and their permissions are to be added then |
| FA 9 | The profit participation tool design still issues and returns in one approve operation; splitting it (return, then issue after a consumed confirmation event) needs a new operation and permission, which this pass cannot add without regenerating `permissions.yaml` |
| FA 9 | Whether an explanation of a period's results with no pay-related figure is also reviewed before issue is not stated |
| FA 10 | Where a proposed product's cost estimates come from, and where pricing advice for a Venture proposer arrives, are not stated |
| FA 11 | Where an explained change lands in the Technical, Business Support and Management Teams is not stated; the explanation tool design has no output for them until the context-map rows exist |
| FA 3 | The event `bss:event/product-results-explanation/team-p-l-explained` now has Team budget & P&L as counterpart but still names the cross-domain contract that ends in Profit participation allocation; that contract is to be re-pointed in pass 2 |
| FA 5 | Funding and phasing options still has product results as a precondition; the decision names only budget and expense advice, so it was not changed |
| All | `validate_catalog.py` and `validate_tools.py` were not run (no shell in this agent); pass 2 should run them |
