---
id: mgmt:domain-model/review/survey-knock-on/pt-finance
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Product Team, Finance

Decisions: `ontologies/product-team/domain-models/decisions-steward-survey.md`, Finance 1–20. Finance 14 is "Same as" and was skipped. Finance 16, 17, 19 and 20 needed no change in Finance files (they are listed for other domains below). All changed files stay `status: draft`. Paths are relative to `ontologies/product-team/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| Finance 1, 2, 3, 4 | knowledge-catalog/capabilities/bonus-structure-design.md | Standing structure agreed by consensus; allocations follow by rule; only a stake particular to one member counts; Governance sets the rules, Payroll checks facts only; allocations held in this subdomain's own record; "nothing allocated"; corrections. Open questions 2, 3 and 9 settled; 1, 4 and 6 updated |
| Finance 1, 2, 3, 4 | knowledge-catalog/specifications/bonus-structure-design.feature | Rewritten, 12 scenarios (standing structure, no consensus, shared and particular stake, allocations by rule, rebuilt team, nothing allocated, corrections with and without a split change, failing item returned) |
| Finance 1, 2, 3, 4 | knowledge-catalog/contracts/bonus-structure-design.md | Inputs and outputs; preconditions 1–5; guarantees 1–10; error rows (existing `pt.not-ready.profit-share-split-not-agreed`; Payroll's code in plain text) |
| Finance 1, 3, 4 | tools/operations/bonus-structure-design.yaml | Governance input from `mgmt:subdomain/governance`; hand-over covers "nothing allocated" and corrections; receive-failing-item operation removed (needs a permission) and noted as an open question |
| Finance 1, 3 | knowledge-catalog/policies/bonus-structure-within-corporate-rules.md | Points 1, 3, 4, 5; footnote; open questions 1 and 2 |
| Finance 1, 2, 4 | knowledge-catalog/capabilities/profit-share-allocation.md | Split agreed by consensus and recorded in the team decision record; particular stake only |
| Finance 1, 2, 4 | knowledge-catalog/specifications/profit-share-allocation.feature | Split to the team decision record; 2 scenarios added |
| Finance 1, 2, 4 | knowledge-catalog/contracts/profit-share-allocation.md | Guarantees 6 and 7; open questions 1, 2, 4, 5, 7 |
| Finance 1, 2, 4 | tools/operations/profit-share-allocation.yaml | record-agreed-split: output to `pt:subdomain/consensus-decisions-escalation`; guarantees 6, 7 |
| Finance 1, 3, 4 | knowledge-catalog/contracts/profit-participation-allocation-to-payroll-benefits-bonus-allocations.md | Exposed: allocations by rule, "nothing allocated", correction; Required: failing item with reasons; permitted interactions; error rows; open questions 2 and 4 |
| Finance 5, 6, 7, 8, 9, 11 | knowledge-catalog/capabilities/operating-budget-planning.md | Forecast is the only input; draft, then Business Support advice and limit guidance, then consensus; plans commit no spend; agreed budget to the books; shortfall and funding request; one limit check |
| Finance 5, 6, 7, 8, 9, 11 | knowledge-catalog/specifications/operating-budget-planning.feature | Scenario 1 rewritten; scenarios added: no draft without a forecast, advice on the draft, plan commits no spend, above-limit item, funding request |
| Finance 5, 6, 7, 8, 9, 11 | knowledge-catalog/contracts/operating-budget-planning.md | Inputs (forecast, limit guidance, limit check); outputs (budget to the books, funding request); precondition 4; guarantees 7–11; error rows; related edges; open questions 12, 13 |
| Finance 6, 7 | knowledge-catalog/capabilities/revenue-and-cost-forecasting.md | Forecast as the only budget input; plans stand on the role's approval |
| Finance 6, 7 | knowledge-catalog/specifications/revenue-and-cost-forecasting.feature | Approved forecast, no consensus step; roadmap and people inputs |
| Finance 6, 7 | knowledge-catalog/contracts/revenue-and-cost-forecasting.md | Roadmap and people inputs; precondition 4; guarantee 5; open question 1 settled |
| Finance 6, 7 | tools/operations/revenue-and-cost-forecasting.yaml | Inputs from `pt:subdomain/product-roadmap-improvement` and `pt:subdomain/membership-hiring`; approve-forecast guarantee 5 |
| Finance 8, 9, 10 | knowledge-catalog/capabilities/budget-tracking-and-variance.md | Actuals from the books; shortfall made known; deferral or refusal recorded; funding route; issued credit or refund is a cost |
| Finance 8, 9, 10 | knowledge-catalog/specifications/budget-tracking-and-variance.feature | Scenarios for actuals, shortfall, deferral or refusal, funding route, credit as a cost |
| Finance 8, 9, 10 | knowledge-catalog/contracts/budget-tracking-and-variance.md | Actuals input from Accounting & financial reporting; precondition 4; guarantees 5–7; new-code error row in plain text |
| Finance 8, 10 | tools/operations/budget-tracking-and-variance.yaml | Actuals from `mgmt:subdomain/accounting-financial-reporting`; removed `pt.undecided.revenue-and-credit-actuals-source-undefined`; record-need-deferral noted as needed |
| Finance 11, 12, 13 | knowledge-catalog/capabilities/outside-service-contracting.md | One limit check; signature result returns here; vendor only once signed; shared vendors first, not binding |
| Finance 11, 12, 13 | knowledge-catalog/specifications/outside-service-contracting.feature | 4 scenarios added (signature result, returned contract, shared vendors first, one limit check) |
| Finance 11, 12, 13 | knowledge-catalog/contracts/outside-service-contracting.md | Inputs (signature result, shared list); output (signed contract to vendor management); guarantees 6–8; error rows; open questions 8, 9 |
| Finance 11, 12, 13 | tools/operations/outside-service-contracting.yaml | Shared-list input from `mgmt:subdomain/procurement`; error swapped to `pt.not-permitted.shared-vendor-stays-with-procurement`; guarantee numbers; record-signature-result noted as needed |
| Finance 12, 13 | knowledge-catalog/capabilities/team-vendor-management.md | Vendor managed only once the contract is signed; shared vendors stay with Procurement |
| Finance 12, 13 | knowledge-catalog/contracts/team-vendor-management.md | Signed-contract input; shared vendors |
| Finance 12 | tools/operations/team-vendor-management.yaml | Signed-contract input from `pt:subdomain/purchasing-outside-services` |
| Finance 7, 13, 15, 18 | knowledge-catalog/capabilities/team-vendor-exit-planning.md | Business Support advises only; the team drafts and approves; renewal and exit advice for a failing vendor; product end leaves shared vendors; model change notice from Product engineering |
| Finance 7, 13, 15, 18 | knowledge-catalog/specifications/team-vendor-exit-planning.feature | 3 scenarios added (failing vendor, product end, model notice); advice scenario extended |
| Finance 7, 13, 15, 18 | knowledge-catalog/contracts/team-vendor-exit-planning.md | Guarantees 6–8; approval-route row removed; open question 1 settled |
| Finance 15, 18 | tools/operations/team-vendor-exit-planning.yaml | Notice from `pt:subdomain/product-engineering`; approve-vendor-exit-plan no longer open; approval-route error removed; guarantee 6 |
| Finance 7, 11, 13 | knowledge-catalog/capabilities/product-purchasing.md | Above-limit purchase decided by the Management Team; one limit check; shared vendors first; open questions 1 and 3 settled in part |
| Finance 7, 11, 13 | knowledge-catalog/specifications/product-purchasing.feature | 2 scenarios added (above-limit purchase, shared vendors first) |
| Finance 7, 11, 13 | knowledge-catalog/contracts/product-purchasing.md | Inputs; guarantees 6–8; above-limit row as a new code in plain text; open questions 2 and 4 settled in part |
| Finance 11 | tools/operations/product-purchasing.yaml | check-purchase-fit: limit from `bss:subdomain/service-catalog-service-levels`; guarantees 3, 6, 7 |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| Finance 1, 2 | Product Team | `pt:journey/bonus-structure-and-payout`: stage 3 becomes the standing structure only and its gap is removed; stage 4 adds uses `pt:capability/bonus-structure-design` (allocations by rule) (applied) |
| Finance 3 | Product Team | `pt:journey/bonus-structure-and-payout` stage 1: a Governance capability that sets the bonus rules (no id exists; see Open points) (not applied: no Governance capability id exists for the bonus rules) |
| Finance 4 | Product Team | `pt:capability/bonus-structure-design` precedes `mgmt:capability/bonus-payout` becomes triggers (applied) |
| Finance 6 | Product Team | Add `pt:capability/operating-budget-planning` requires `pt:capability/revenue-and-cost-forecasting` (applied) |
| Finance 6 | Product Team | Remove `pt:capability/revenue-expectation-forecasting` precedes `pt:capability/operating-budget-planning` and `pt:capability/commitment-and-capacity-matching` precedes `pt:capability/operating-budget-planning`; add `pt:capability/commitment-and-capacity-matching` precedes `pt:capability/revenue-and-cost-forecasting` (applied) |
| Finance 5 | Product Team | Add `pt:capability/operating-budget-planning` precedes `bss:capability/budget-and-limit-guidance` and `bss:capability/budget-planning-advice` (applied) |
| Finance 5, 6, 8 | Product Team | `pt:journey/operating-budget-setting`: swap stages 3 and 4 (draft before advice); stage 2 also uses `pt:capability/revenue-and-cost-forecasting`; remove the stage 6 gap (applied) |
| Finance 8 | Product Team | Add `pt:capability/operating-budget-planning` triggers `mgmt:capability/team-and-consolidated-bookkeeping` (applied) |
| Finance 8 | Product Team | Add `pt:capability/budget-tracking-and-variance` requires `mgmt:capability/team-and-consolidated-bookkeeping` (applied) |
| Finance 8 | Product Team | Add relates_to from `pt:capability/operating-budget-planning` and `pt:capability/budget-tracking-and-variance` to `mgmt:subdomain/accounting-financial-reporting` (applied) |
| Finance 7 | Product Team | `pt:journey/revenue-and-cost-forecast`: remove uses of consensus decision-making at stage 5; outcome becomes "approved" (applied) |
| Finance 9 | Product Team | `pt:journey/budget-revision` stage 4: replace `mgmt:capability/team-spending-decisions` with `mgmt:capability/investment-case-management`, remove `pt:capability/product-results-reporting` and the gap (not applied: conflicts with Team Management 17 (stage 4 uses only capital-allocation) and with Finance 9 pass-2 note (the funding stage leaves the journey); product-results-reporting is already off stage 4) |
| Finance 9 | Product Team | `pt:journey/budget-revision` stage 3: remove `pt:capability/trade-off-reporting`; add `pt:capability/budget-tracking-and-variance` (recording a deferral or refusal) (applied) |
| Finance 10 | Product Team | `pt:journey/budget-tracking-and-variance` stage 2: remove `bss:capability/credit-and-refund-advice`; rename the stage to the issued credit or refund as a cost from the books (applied) |
| Finance 12 | Product Team | `pt:journey/outside-service-contracting` stage 4: add uses `pt:capability/outside-service-contracting` (signature result received) (applied) |
| Finance 12 | Product Team | Add `bss:capability/signature-routing` precedes `pt:capability/outside-service-contracting` and `mgmt:capability/above-limit-contract-signature` precedes `pt:capability/outside-service-contracting` (not applied: the above-limit-contract-signature edge is already present; the bss signature-routing precedes edge conflicts with Legal 1 and Service Management 7 (requires from the Product Team side) for the same pair) |
| Finance 12 | Product Team | Add `pt:capability/outside-service-contracting` precedes `pt:capability/team-vendor-management` (applied) |
| Finance 15 | Product Team | `pt:journey/team-vendor-exit` stage 2: replace `bss:capability/vendor-dependency-advice` with `bss:capability/renewal-and-exit-advice`; change the `pt:capability/key-dependency-tracking` precedes `bss:capability/vendor-dependency-advice` edge to match (applied) |
| Finance 12 | Business Support | `bss:journey/recruiting-partner-engagement`: move `pt:capability/team-vendor-management` after the signature stage (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Finance 8 | Product Team | `pt.not-ready.actuals-not-received` | Actuals for the period have not come back from the books, so the variance cannot be worked out (applied) |
| Finance 11 | Product Team | `pt.not-ready.above-limit-item-not-decided` | A budget item or purchase is above the published limit and the Management Team has not decided it (used by operating-budget-planning and product-purchasing; would replace `bss.undecided.purchase-above-outside-buying-limit` there) (applied) |
| Finance 12 | Product Team | `pt.declined.vendor-contract-returned-unsigned` | The signature route returned the contract unsigned; no vendor is engaged (applied) |
| Finance 1, 4, 8, 9, 13, 15 | Product Team | Candidates to retire once no other file uses them: `pt.not-ready.bonus-allocations-not-agreed`, `pt.undecided.vendor-exit-plan-approval-route`, `pt.undecided.revenue-and-credit-actuals-source-undefined`, `pt.undecided.funding-request-route-not-defined`, `pt.undecided.separate-contract-with-shared-vendor` | Settled by the decisions; competency questions and product-results-reporting may still cite some (applied; `pt.not-ready.bonus-allocations-not-agreed` has no row in errors.md, so there was nothing to retire there) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Finance 3 | Management, Governance | Product Team, Profit participation allocation | Corporate bonus rules | Published constraint (applied: product-team) (applied: management, already present) |
| Finance 3 | Management, Payroll & benefits | Product Team, Profit participation allocation | Failing bonus item, with reasons (the existing bonus-allocations row becomes two-way) | Agreed message (applied: product-team) (applied: management, already present) |
| Finance 8, 10 | Product Team, Team budget & P&L | Management, Accounting & financial reporting | Agreed team budget | Agreed message (applied: product-team) (applied: management) |
| Finance 8, 10 | Management, Accounting & financial reporting | Product Team, Team budget & P&L | Actuals, including issued credits and refunds as costs | Agreed message (applied: product-team) (applied: management, already present) |
| Finance 9 | Product Team, Team budget & P&L | Management, Product portfolio management | Funding request, and the decision back | Agreed message (two-way) (applied: product-team) (applied: management, already present) |
| Finance 12 | Management, Governance (above limit); Business Support, Contract support (within limit) | Product Team, Purchasing & outside services | Signature result | Agreed message (applied: product-team) (applied: business-support) (applied: management, already present) |
| Finance 13 | Management, Procurement | Product Team, Purchasing & outside services | Published list of shared vendors (may widen the existing row) | Published constraint (applied: product-team) (applied: management, already present) |
| Finance 11 | Product Team, Purchasing & outside services; Team budget & P&L | Management, Governance | Above-limit purchases and budget items for decision | Agreed message (escalation, not a routine gate) (applied: product-team) (applied: management, already present) |
| Finance 6 | Product Team, DevOps | Product Team, Team budget & P&L | Capacity cost | Agreed message (applied) |
| Finance 6 | Product Team, Product roadmap & improvement | Product Team, Team budget & P&L | Agreed roadmap | Agreed message (applied) |
| Finance 6 | Product Team, Membership & hiring | Product Team, Team budget & P&L | People the work needs | Agreed message (applied) |
| Finance 4 | Product Team, Profit participation allocation | Product Team, Consensus decisions & escalation | The agreed split, for the team decision record | Agreed message (applied) |
| Finance 18 | Product Team, Product engineering | Product Team, Purchasing & outside services | Model change notice | Agreed message (applied) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| Finance 11 | Product Team | Open question on limits: the check method is settled (one check against the service catalog; above it the Management Team decides); the values are still undefined (applied) |
| Finance 9 | Product Team | Open question on the funding route: settled (funding request to Product portfolio management, with Capital planning) (not applied: no open question on the funding route is listed in the domain map) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| Finance 4 | `pt-management` | team-decision-record (capability, specification, contract, tool design) | Holds only the bonus structure and the split, never per-member allocations (applied) |
| Finance 2 | `pt-management` | consensus-decision-making | Only a stake particular to one member counts; a shared stake does not (applied) |
| Finance 6, 7 | `pt-management` | commitment-and-capacity-matching | Feeds the forecast, not the budget; plans stand on the role's approval (applied) |
| Finance 9 | `pt-management` | trade-off-reporting | Leaves the budget-revision journey (applied) |
| Finance 6, 7 | `pt-product-development` | capacity-and-cost-planning | Capacity cost feeds the forecast; plan stands on the role's approval |
| Finance 18 | `pt-product-development` | Product engineering capability that receives the model change notice | Passes it to Purchasing & outside services and SRE |
| Finance 6, 7 | `pt-go-to-market` | revenue-expectation-forecasting; commercial-results-reporting | Feeds the forecast, not the budget directly |
| Finance 7, 10, 11 | `pt-customer-experience` | service-credit-and-refund-decisions | Issued credit is a cost from the books; limit check; commits no spend outside the budget |
| Finance 9 | `pt-product-evolution` | product-results-reporting | Leaves the budget-revision funding stage (applied) |
| Finance 6 | `pt-product-evolution` | roadmap-prioritization | Agreed roadmap feeds the forecast (applied) |
| Finance 3, 4 | `mgmt-human-resources` | bonus-payout (capability, specification, contract, tool design) | Checks facts only; returns a failing item with reasons; accepts "nothing allocated" and corrections; a code for the failing item (applied; the code is listed for stage B) |
| Finance 3 | `mgmt-strategy-governance` | Governance capability for corporate bonus rules (none exists) | Sets the bonus rules |
| Finance 2 | `mgmt-strategy-governance` | Conflict-of-interest rule | Particular stake only |
| Finance 11 | `mgmt-strategy-governance` | Limit check and above-limit decision | One check against the service catalog; decides above-limit purchases and budget items |
| Finance 9 | `mgmt-strategy-governance` | investment-case-management | Receives the team's funding request |
| Finance 8, 10 | `mgmt-finance-investor-relations` | team-and-consolidated-bookkeeping | Receives the agreed budget; returns actuals including issued credits and refunds |
| Finance 9 | `mgmt-finance-investor-relations` | Capital planning | Joins the funding decision |
| Finance 13 | `mgmt-shared-operations` | Shared vendor list; product-financial-wind-down stage 3 | Publishes and holds shared vendors; a product's end leaves them untouched |
| Finance 5, 16 | `bss-financial-advisory` | budget-planning-advice; budget-and-limit-guidance | Advice and limit guidance come on the team's draft, before consensus |
| Finance 10 | `bss-financial-advisory` | credit-and-refund-advice | Leaves the budget-tracking stage |
| Finance 15, 16 | `bss-procurement-advisory` | vendor-dependency-advice; renewal-and-exit-advice; vendor-dependency-preparation stage 5 | Advice only; renewal and exit advice is for a failing vendor (applied) |
| Finance 12, 17 | `bss-legal` | signature-routing | Signature result returns to Outside service contracting |
| Finance 11 | `bss-service-management` | Service catalog | Publishes the limit values the one check reads |
| Finance 18 | `tech-ai-agent-engineering` | model-provider-watch | The notice goes to Product engineering |
| Finance 13 | `tech-architecture-standards` | shared-vendor-selection | Shared vendors considered first, not binding |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| Finance 3 | No Governance capability for the corporate bonus rules exists in any graph, and the rules' content is not recorded |
| Finance 11 | Which capability holds the one limit check, the limit values, and which Management subdomain decides an above-limit item are not recorded |
| Finance 9 | No Product Team capability is named to send the funding request; operating-budget-planning and budget-tracking-and-variance carry it for now |
| Finance 12 | Who signs within the limits (Business Support Contract support or the team) is not recorded |
| Finance 13 | Whether a team may hold a separate contract with, or order under, a shared vendor's contract is not decided |
| Finance 18 | Which Product engineering capability passes the model change notice is not recorded |
| Finance 15 | The approver of the vendor exit plan was inferred from Finance 7 (the role); to confirm |
| Finance 3, 8, 9, 12 | Tool operations needed but not added, because each needs a regenerated permission: record-signature-result, record-need-deferral, record-returned-bonus-item, send the agreed budget to the books, send a funding request |
| All | `validate_catalog.py` and `validate_tools.py` were not run (no shell in this pass); run both before applying |
| Finance 14, 16, 17, 19, 20 | Finance 14 is "Same as"; 16, 17, 19 and 20 change no Finance file |

## Pass 2: rows from other domains

Rows addressed to `pt-finance` in the other agents' "Other domains' files" sections. Paths are relative to `ontologies/product-team/`. The ` (applied)` marks were not written into the other agents' notes files (this run edits only Finance files and this file); the outcome of each row is here. `validate_catalog.py` and `validate_tools.py` were not run (no shell); guarantee numbers and error codes in the changed tool design were checked by hand. Rows already carried by an earlier run or by pass 1 are marked "already there".

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-financial-advisory` | FA 3 | contracts/financial-risk-reporting.md; capabilities/financial-risk-reporting.md | Applied: "team P&L explained" lands in Team budget & P&L; the input row and open question 6 / entry point 7 say so and that the context-map row still ends in Profit participation allocation. Already there: profit-share-allocation, product-p-l-review, price-setting and the profit-share-allocation tool design. The context map is shared and not edited here (cartographer) |
| `bss-financial-advisory` | FA 5, 7 | operating-budget-planning and revenue-and-cost-forecasting (entries, contracts, specifications, tool designs) | Already there (guarantees 7 to 11 of the budget contract; guarantee 7 of the forecast contract; Financial Advisory 5 and 7 in the sources). No change |
| `bss-legal` | Legal 10, 11 | contracts/team-vendor-management.md; specifications/team-vendor-management.feature; contracts/team-vendor-exit-planning.md | Applied: renewals and exits are decided in Purchasing & outside services (open question 1 settled in part; guarantee 7); a single vendor's exit is helped by Contract support, with data-return obligations passing to the capability that recovers the data (input rows, guarantee 8, one scenario); same input on the exit-planning contract. Who decides inside the subdomain (role or consensus) stays open |
| `bss-procurement-advisory` | Procurement Advisory 10 | contracts/team-vendor-management.md | Applied: input row for the summary of an incident's outcome and the notification decision (no record), conditional; needs agreement from `bss-data-management-security`; no context-map row yet |
| `bss-procurement-advisory` | Procurement Advisory 3 | contracts/product-purchasing.md; specifications/product-purchasing.feature; contracts/team-vendor-management.md; specifications/team-vendor-management.feature | Applied: a quote-comparison correction notice is an input to purchasing, even after ordering (guarantee 9, one scenario); the renewal advice-not-ready warning before a notice date is an input to vendor management (guarantee 7, one scenario) |
| `bss-procurement-advisory` | Procurement Advisory 2 | operating-budget-planning (contract, specification, entry) | Already there (guarantee 8: the guidance stage is not skipped, does not wait, "not given, values missing"; scenario "Limit guidance with values missing does not hold up the budget"). The journey stage 3 itself is the graph steward's |
| `bss-service-management` | Service Management 7 | contracts/outside-service-contracting.md; tools/operations/outside-service-contracting.yaml | Contract already there (guarantee 8, the one check in `bss:capability/signature-routing`). Applied in the tool design: check-signature-limit note now names signature-routing as the holder of the check |
| `mgmt-finance-investor-relations` | Finance & Investor Relations 8 | contracts/team-vendor-exit-planning.md | Applied in part: open question 2 now says a product's retirement execution ends the vendors and hands final invoices and cards to Payables, so the exit plan hands Payables nothing itself. The row's target `product-retirement-execution` belongs to `pt-product-evolution` (applied there) |
| `mgmt-human-resources` | HR 13 | bonus-structure-design, profit-share-allocation (entries, contracts, specifications, tool designs) | Already there (one route to Bonus payout carrying the ids of recorded consensus decisions; nothing sent while consensus fails). No change |
| `mgmt-shared-operations` | SO8 | contracts/product-purchasing.md | Applied: guarantee 10, Procurement's spend overview adds no new reporting duty to the team; needs agreement from `mgmt-shared-operations` |
| `mgmt-team-management` | TM 17 | none | Not applied: it asks that Product Team journey stages use Team spend reporting and capital allocation, which is a graph change (journey stages) for the Product Team steward; no Finance file states the old position. Already carried in pass 1 (budget-revision stage 4) |
| `pt-go-to-market` | GTM 1 | tools/operations/outside-service-contracting.yaml | Applied: `pt.undecided.delegated-signatory-not-named` removed from hand-over-contract-for-signature; open note says signature routing holds the one check and a Contract support role on Governance's list signs within the limit (Legal 1; Service Management 7). Contract: the code was not used there |
| `pt-go-to-market` | GTM 13 | contracts/marketing-fund-allocation.md; contracts/profit-participation-allocation-to-marketing-marketing-fund.md; tools/operations/marketing-fund-allocation.yaml | Already there (guarantee 7, open questions 1 and 2 settled; no file uses `pt.undecided.campaign-funding-without-profit-share`) |
| `pt-go-to-market` | BSS other 18 (Marketing & Analytics Enablement other 18) | contracts/operating-budget-planning.md; contracts/revenue-and-cost-forecasting.md | Already there (revenue expectation only, never sales targets; guarantee 7 and 6) |
| `pt-management` | Management 7 | contracts/marketing-fund-allocation.md; contracts/r-d-fund-allocation.md | Already there (guarantee 8, open questions settled; `pt.undecided.decision-revisiting` not used in any Finance file) |
| `pt-management` | Management other 18 | bonus-structure-design, profit-share-allocation (contracts, tool designs) | Already there (only a stake particular to one member counts; `pt.undecided.personal-stake-in-decision` not used in any Finance file) |
| `pt-product-development` | Product Development 11, 16 | contracts/team-vendor-exit-planning.md; contracts/product-purchasing.md; contracts/outside-service-contracting.md; tools/operations/outside-service-contracting.yaml | Applied: failure notice and published vendor services from SRE, and the chosen hosting or provider from Product engineering, as inputs (exit planning and purchasing); outside-service-contracting contract already had them, its tool design now has the input and guarantee 9. No context-map row yet |
| `pt-product-evolution` | PE 6 | contracts/r-d-fund-allocation.md | Already there (guarantee 7, open question 3 settled; `pt.undecided.innovation-trial-funding-source` not used in any Finance file) |
| `tech-architecture-standards` | A&S 7 | contracts/product-purchasing.md | Applied: licence advice as an input to purchasing, recorded on receipt, never a precondition; needs agreement from `bss-legal` |
| `tech-team-management` | TM2 | profit-share-allocation, bonus-structure-design (entries, contracts, specifications) | Already there (allocation by the team's consensus; common escalation route: facilitation, then Governance, which returns the matter). The payout journey stage is the steward's |

Not changed: the tool designs of team-vendor-management, team-vendor-exit-planning and product-purchasing do not yet carry the new input rows (a new input fact needs no new permission, but no row names an exact operation; left for the tool-design pass).
