---
id: mgmt:domain-model/review/open-register-2/confirm-apply/pt-finance
status: draft
owner: Product Team (Durion Product Team)
---

# Confirm-apply notes: pt-finance (Step 2)

Domain: Finance (Team budget & P&L; Profit participation allocation; Purchasing & outside services). Read: [`BRIEF.md`](BRIEF.md), [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), the four `lists-*.md` files and [`../apply/pt-finance.md`](../apply/pt-finance.md). Only Finance's own catalog entries, specifications, contracts and tool designs were changed; every file stays `status: draft`. Points 1, 2, 5, 10, 13, 14, 15, 19 and 20 touch no Finance file (no Finance file cites the point 15 codes or the codes point 14 renames or retires; see Open points for point 14(b)).

## Changed

| Point | File | Change |
| --- | --- | --- |
| 3 | `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md` | Guarantee 6, "Rules enforced" and open question 11: the binding budget-check result is a numbered point of `mgmt:catalog/policy/hiring-within-corporate-procedures` (an application policy changeable by decision), not an invariant; the invariant entry and node are removed. Source line for confirmation 3 added. |
| 3 | `ontologies/product-team/knowledge-catalog/capabilities/operating-budget-planning.md` | Open question 13 and "Rules it depends on" reworded as in the contract. Source lines for confirmations 3 and 9 added. |
| 9 | `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md` | Output "A funding request": Proposal wording removed. The Management side is `mgmt:capability/investment-case-management`, answering with Capital planning. The decision back is received by Budget tracking and variance. Open question 13 updated. |
| 9 | `ontologies/product-team/knowledge-catalog/capabilities/operating-budget-planning.md` | Open question 6: the Management side and the receiver of the decision back are named. |
| 9 | `ontologies/product-team/tools/operations/operating-budget-planning.yaml` | `request-extra-funding`: open note settled, `open: false`. |
| 23 | same file | The consumed event `pt:event/operating-budget-planning/budget-advice-received` had no emitter. It is replaced by the emitter's own id, `bss:event/budget-planning-advice/budget-advice`, with `operation: record-alternative-decision`. This clears both this file's warning and Business Support's "emitted, not consumed" warning. The emitted `draft-budget-for-advice` keeps its id: `bss-financial-advisory` has already changed its consumer to that id in this pass. |
| 9 | `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml` | New command `pt:operation/budget-tracking-and-variance/record-funding-decision` (draft name, confirmation 17). It records the decision back against the request it answers, for either sending capability. It is deterministic, has no approval, the Team finance steward is the caller with `ai_agent: unattended`, and it changes no budget. The event `mgmt:event/investment-case-management/funding-request-decided` is consumed. `request-extra-funding` is now `open: false` with its note settled. |
| 23 | same file | Events consumed: `mgmt:event/team-spend-reporting/spend-report` (under `mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget`) and `bss:event/team-usage-reporting/usage-report` (under the Business Support usage-report contract), both by `record-budget-comparison`. This clears the other teams' "not consumed" warnings. The first open question is reworded. |
| 9 | `ontologies/product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md` | New input "The decision back on a funding request", new output "The recorded decision back", new guarantee 8, a note under Outputs, open question 9 (settled) and a source line. |
| 9 | `ontologies/product-team/knowledge-catalog/specifications/budget-tracking-and-variance.feature` | New scenario "The decision back on a funding request is recorded and changes no budget". |
| 9 | `ontologies/product-team/knowledge-catalog/contracts/team-budget-pl-to-product-portfolio-management-funding-requests.md` | Owner: the Proposal is replaced by confirmation 9. The Required row names the event, the emitting operation and the receiving operation. Open questions 1 and 2 are settled. Links reworded and a source line added. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md` | `pt.undecided.p-l-reading-handover-not-agreed` and `bss.undecided.cost-allocation-method-not-defined` rows removed, with a note saying why. The output to Product roadmap & improvement now states the row (Product Evolution 19). New guarantees 6 (the reading carries the view's stated interim method and its provisional label, Financial Advisory 2) and 7 (the reading reaches Product roadmap & improvement only as "The team's P&L"). Related-capabilities row, open questions 3 and 7, and the intro to the questions updated. Source lines added. |
| 16 | `ontologies/product-team/knowledge-catalog/capabilities/product-p-l-review.md` | "Ends when", the cost-allocation exception and open questions 3 and 7 updated. Source lines added. |
| 16, 23 | `ontologies/product-team/tools/operations/product-p-l-review.yaml` | Both codes removed from `record-p-l-reading` and `read-p-l-reading`. Guarantees 6 and 7 cited. `read-p-l-reading` is `open: false`. Consumes `bss:event/product-results-explanation/team-p-l-explained` (operation `read-explained-p-l`), which clears Business Support's warning. Open questions reworded. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-management.md` | Input "The signed contract" names the two drawn two-way rows that bring the signature result back. The error row for `pt.undecided.signed-vendor-contract-handover-not-agreed` is narrowed to reading the vendor record from outside the subdomain. Open question 2 settled. Source line added. |
| 16 | `ontologies/product-team/tools/operations/team-vendor-management.yaml` | The code is removed from `propose-vendor-record-entry` (kept on `list-team-vendors`). Input note, open note and the file's first open question updated. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md` | Inputs from SRE and Product engineering name their drawn rows (Product Development 11 and 16; Finance other 18 with pt-054). The error row for `pt.undecided.vendor-exit-handover-not-agreed` is narrowed to the assessment or plan crossing out of the subdomain. Open question 4 is settled in part. Source lines added. |
| 16 | `ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml` | The code is removed from `propose-vendor-exit-plan` (kept on `read-vendor-exit-plan`). Input notes and open note updated. |
| 23 | `ontologies/product-team/tools/operations/profit-share-allocation.yaml` | Consumes `bss:event/profit-participation-calculation/profit-participation-issued` (operation `propose-split`), which clears Business Support's warning. Input note and open questions updated. |
| 23 | `ontologies/product-team/tools/operations/revenue-and-cost-forecasting.yaml` | Consumes `pt:event/revenue-expectation-forecasting/revenue-expectations-approved` under `pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations` (operation `propose-forecast`), which clears `pt-go-to-market`'s warning. Open question reworded. |

## Graph changes needed

None required by the changes above. The point 8 edges are under Proposals; nothing is to be applied until The Board confirms them.

## Error codes needed

All in `ontologies/product-team/knowledge-catalog/contracts/errors.md` unless stated otherwise.

| Point | Code | Change |
| --- | --- | --- |
| 16 | `pt.undecided.p-l-reading-handover-not-agreed` | **Retire.** Confirmed match: Product Evolution 19 (as amended) makes the team's P&L an agreed message from Team budget & P&L to Product roadmap & improvement, and the row is drawn in the Product Team context map. No contract or tool design cites it now. Source: "Settled and retired: Product Evolution 19; open register 2, confirmation 16". |
| 16 | `pt.undecided.signed-vendor-contract-handover-not-agreed` | **Do not retire; reword (steward's match rejected as a full answer).** Finance 12 and the drawn two-way signature rows settle the signed contract's arrival. Nothing settles who outside Purchasing & outside services may read the team vendor record (contract open question 3). New meaning: "The team's vendor record is to be read by a subdomain outside Purchasing & outside services that no context-map row links for it; nothing crosses on an unrecorded link." Raised by `pt:catalog/contract/team-vendor-management` (operation `list-team-vendors` only). |
| 16 | `pt.undecided.vendor-exit-handover-not-agreed` | **Do not retire; reword (steward's match rejected as a full answer).** L3, Product Development 11 and 16, Finance other 18 and pt-054 settle supplier risk, the reliability dependency and failure notice, and the model change notice, all on drawn rows. Nothing settles who outside the subdomain reads the assessment or the plan. New meaning: "The dependency assessment or the exit plan is to be read by, or passed to, a subdomain outside Purchasing & outside services that no context-map row links for it; nothing crosses on an unrecorded link." Raised by `pt:catalog/contract/team-vendor-exit-planning` (operation `read-vendor-exit-plan` only). |
| 16 | `pt.undecided.financial-risk-report-handover-not-agreed` | **Do not retire (steward's match rejected).** L3, pt-031 and pt-032 settle the route to Enterprise risk, which no longer raises the code. The code's remaining case is the portfolio review collecting the report (contract open question 3, which needs `mgmt-strategy-governance` and would change a journey's stages), and no decision settles it. Reword the meaning to drop "to Enterprise risk": "The report is to pass to the portfolio review and no context-map row carries it; nothing is passed on an unrecorded link." |
| 16 | `bss.undecided.cost-allocation-method-not-defined` (Business Support) | **Confirmed for the Product Team side** (Financial Advisory 2: interim method stated in the output, labelled provisional). `pt:catalog/contract/product-p-l-review` and its tool design no longer cite it. The code stays Business Support's to retire or keep: `bss:catalog/contract/profit-participation-calculation` still raises it (note for `bss-financial-advisory` and the Business Support steward). |
| 16 | `mgmt.undecided.spend-report-readers`, `mgmt.undecided.team-budget-not-available-for-spend-report` (Management list rows 40 and 41) | **Confirmed from the Finance side** (Conflict 5 and Conflict 6). Only Management files cite them (`payables-to-team-budget-pl-spend-against-budget`, `team-spend-reporting`), so no Finance file changes. Retirement is for `mgmt-finance-investor-relations` and the Management steward. |
| 16 | Doubtful codes owned by `pt-finance` (Product Team list 1b, rows 1, 2, 3, 12, 16, 19, 20, 21, 25, 26, 54, 55) | **Kept open.** No decision settles any of them in full: corporate procedures, the bonus remainder, the content of the corporate bonus rules, where the forecast goes, the comparison going to advisors, revising a split after allocation, a nil or loss period, another use or a remainder, the request, draft and build-or-buy rows, who decides a renewal, and commitments above the R&D or marketing portion. Also kept open: `mgmt.undecided.outside-buying-limit-not-defined` (the values are policy content), `bss.undecided.p-l-view-readers` and `bss.undecided.disputed-figure-route` (Business Support doubtful rows 21 and 50; Financial Advisory 9 covers only figures that feed pay). |
| 15 | none | No Finance file cites a point 15 code. |

## Context-map links implied

None new. Every row these changes rely on is already drawn:

- Product Team: Team budget & P&L to Product roadmap & improvement, "The team's P&L"; SRE to Purchasing & outside services; Product engineering to Purchasing & outside services (model change notice; hosting or provider chosen); Purchasing & outside services to Project management (vendor risk result).
- The two-way signature rows to Business Support and to the Management Team.
- Team budget & P&L, "Funding requests; the decision back" (two-way).

## Domain map

No change required. Optional, for the Product Team steward: Product Team domain map open question 4 (cost allocation and profit definitions) could note that, until a method is agreed, the P&L view uses a stated interim method labelled provisional (Business Support Financial Advisory 2).

## Other domains' files

| Point | Owner | File | Change |
| --- | --- | --- | --- |
| 23 | `mgmt-human-resources` | `ontologies/management/tools/operations/bonus-payout.yaml` | Consume `pt:event/bonus-structure-design/bonus-allocations-agreed` under `pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations`, operation `mgmt:operation/bonus-payout/record-bonus-allocations`. Its input "The team's bonus allocations" already comes from Profit participation allocation. |
| 23 | `mgmt-finance-investor-relations` | `ontologies/management/tools/operations/team-purchase-payment.yaml` | Consume `pt:event/purchase-submission-for-payment/purchase-for-payment` under `pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment`, operation `mgmt:operation/team-purchase-payment/record-team-purchase-for-payment`. `supplier-invoice-processing` also names the fact as an input; which of the two consumes it is that agent's choice. |
| 23 | `pt-go-to-market` | `ontologies/product-team/tools/operations/campaign-management.yaml` (and `marketing-goal-setting.yaml` if wanted) | Consume `pt:event/marketing-fund-allocation/marketing-fund-committed` under `pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund`. `propose-campaign-plan` already takes "The marketing fund committed" as an input. |
| 23 | `pt-product-evolution` | `ontologies/product-team/tools/operations/roadmap-prioritization.yaml` or `local-innovation-trials.yaml` | Consume `pt:event/r-d-fund-allocation/r-d-fund-committed` under `pt:catalog/contract/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund`. The counterpart is Product roadmap & improvement, so the roadmap is the natural receiver. `record-local-innovation-trial` also takes trial funding from Profit participation allocation. The choice is that agent's. |
| 23 | `pt-management` | a Responsibilities & TMLUs tool design | Consume `pt:event/bonus-structure-design/bonus-structure-agreed` under `pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure`. That contract's open question 3 says no receiving capability is named (`responsibility-allocation` is used at the same stage but does not mention a bonus structure), so the receiver is `pt-management`'s to name. |
| 23 | `bss-financial-advisory` | `ontologies/business-support/tools/operations/budget-planning-advice.yaml` | Nothing more: it now consumes `pt:event/operating-budget-planning/draft-budget-for-advice`, and this pass's change makes Finance consume its `bss:event/budget-planning-advice/budget-advice`. |
| 9 | `mgmt-strategy-governance` | `ontologies/management/tools/operations/investment-case-management.yaml` | Nothing more: it already emits `mgmt:event/investment-case-management/funding-request-decided`, which `pt:operation/budget-tracking-and-variance/record-funding-decision` now consumes. |
| 16 | `bss-financial-advisory` | `ontologies/business-support/knowledge-catalog/contracts/errors.md` | `bss.undecided.cost-allocation-method-not-defined` is no longer cited by any Product Team contract or tool design. |
| 16 | `mgmt-finance-investor-relations` | `ontologies/management/knowledge-catalog/contracts/errors.md` | For its own review, not a finding: `mgmt.undecided.team-purchase-above-limit` ("no rule says what follows" an above-limit team purchase) may be answered by Product Team Finance 11 (above a limit the team may plan the item, and the Management Team decides it, as for signature). It is in no Step 1 list. `pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment` still cites it. |

## Open points

| Point | Item |
| --- | --- |
| 23 | These Business Support and Management events are emitted towards Finance's subdomains and no Finance tool design consumes them yet: `bss:event/budget-and-limit-guidance/budget-and-limit-guidance`, `bss:event/delegated-limits-publication/published-limits`, `bss:event/expense-advice/expense-advice`, `bss:event/expense-advice/team-budget-for-sourcing`, `bss:event/funding-and-phasing-options/alternatives-set-out`, `bss:event/pricing-advice/pricing-options-given` (Pricing & subscriptions may be the receiver), `bss:event/purchase-requirements-definition/purchase-requirements-drafts`, `bss:event/purchase-requirements-definition/vendor-contract-facts`, `bss:event/quote-comparison/quote-comparison`, `bss:event/renewal-and-exit-advice/renewal-and-exit-advice`, `bss:event/sourcing-options-advice/sourcing-options`, `bss:event/vendor-dependency-advice/vendor-dependency-advice`, `bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance`, `bss:event/vendor-security-requirements-guidance/vendor-check-result`, `bss:event/vendor-selection-guidance/vendor-selection-guidance`, `bss:event/profit-participation-calculation/calculated-allocation-returned`, `mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held`. **The consumer side is `pt-finance`**: Product purchasing, Outside service contracting, Team vendor management and exit planning, Operating budget planning, and Bonus structure design for the returned allocation. They are not designed in this pass. Each needs a choice of receiving operation, and several advice events would map to the same operation. One more Finance pass, or the owners' notes, can name them. |
| 23 | The reading of the P&L reaches Product roadmap & improvement as an agreed message (Product Evolution 19), but no event or cross-domain contract carries it. That is for `pt-finance` with `pt-product-evolution`. Product results reporting already names it as an input fact. |
| 16 | `pt:catalog/specification/product-p-l-review` has no scenario for the new guarantees 6 and 7. The decisions are recorded (Financial Advisory 2, Product Evolution 19), so a scenario can be added in the next pass. |
| 16 | The way back of Contract support's help with a single team vendor's exit has no context-map row: the Product Team row "Requests for support with a single team vendor's exit" runs one way, out to Business Support. Legal 11 names the help but not the row. This is for the cartographer and `bss-legal`; it is not a Finance decision. |
| 9 | The permission `pt:permission/budget-tracking-and-variance/record-funding-decision` appears only when `generate_tools.py` is run (main session). |
| 14(b) | `bss.undecided.funding-beyond-budget-route` is retired on Business Support's reading (confirmation 14). No Finance file cites it. The clause it rests on (the advice names the separate funding request) agrees with Finance 9 and with the funding-request contract. |
| — | Unchanged and still open: Q10 of `operating-budget-planning` stays a Proposal (pt2-024). pt2-062 and pt2-063 (TODO descriptions and unconsumed events, named to "pt-* domain agents") are taken here only for the events above. pt2-064, pt2-069 and pt2-071 are P and R rows. |

## Proposals for The Board

### Point 8

These are proposals, not decisions. Each builds on the graph as it stands (`ontologies/product-team/knowledge-graph/graph.yaml`) and the decisions cited. Adopting one needs The Board's confirmation, recorded in the Product Team `decisions-steward-survey.md`, and then the Product Team steward applies it to the graph.

**Proposal 8-F1 (pt2-005): `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/enterprise-risk` ("destination of supplier risk the team reports"). Remove it.**

- Why: since L3 a team's own vendor risk reaches Enterprise risk only inside the team's one risk report. The graph already has `team-vendor-exit-planning` `precedes` `pt:capability/team-risk-reporting` (basis L3), and stage 5 of `pt:journey/team-vendor-exit` now uses `team-risk-reporting` (pt2-005). pt-032 removed the same kind of edge for `financial-risk-reporting` for the same reason. Keeping the edge would suggest a direct route the decisions ruled out.
- Builds on: L3; pt-032; pt2-005; graph edges at `team-vendor-exit-planning` and the `team-vendor-exit` stage 5 `uses` edge.
- To adopt: The Board confirms removal. No context-map change is needed (row "Purchasing & outside services | Project management | the team's own vendor risk result" already exists).

**Proposal 8-F2 (pt2-005): `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement` ("the vendors every product depends on, with their supplier risk and exit planning"). Keep it as it is.**

- Why: the role text already describes only vendors every product depends on, whose supplier risk and exit planning stay with Procurement (Finance 13; contract guarantees 3 and 7; error `pt.not-permitted.shared-vendor-exit-planning-stays-with-procurement`). The capability really does relate to Procurement through that boundary. pt2-005 removed only the journey's use of `mgmt:capability/supplier-risk-and-exit-planning` at stage 5, not this relation.
- Alternative (not recommended): remove it, if The Board reads pt2-005 as ending every link to Procurement from this capability. Guarantee 3 would then rest only on the policy `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (already a `governed_by` edge).
- Builds on: Finance 13; pt2-005; the contract's guarantees 3 and 7.

**Proposal 8-F3 (pt2-051): `pt:capability/outside-service-contracting` `precedes` `pt:capability/customer-environment-and-data-migration` (basis "journey-map", note "Stage 3 before stage 4. Mere order; weak"). Remove it and do not redraw it.**

- Why: its only basis was stage 3 before stage 4 of `pt:journey/team-vendor-exit`. Stage 4 now uses `pt:capability/vendor-data-recovery` (pt2-051), and the two capabilities share no other journey. Outside-service-contracting is used in the outside-service-contracting, team-vendor-review-and-renewal, team-vendor-exit, team-vendor-dispute, marketing-campaign and production-environment-establishment journeys. Customer-environment-and-data-migration is used in customer-onboarding and customer-environment-setup.
- Why not redraw to `vendor-data-recovery`: what the vendor's contract obliges on the return of data reaches Vendor data recovery from Contract support (`team-vendor-management` guarantee 8; bss-037), not from Outside service contracting. A redrawn edge would be order only and would add nothing the stage numbers do not already show.
- Alternative (not recommended): redraw it as `outside-service-contracting` `precedes` `vendor-data-recovery`, props `basis: "pt:journey/team-vendor-exit, stages 3 and 4 (pt2-051)"`, `note: "Order only."`
- Needs agreement from `pt-product-development` (owner of both `customer-environment-and-data-migration` and `vendor-data-recovery`).

**Position on the edge `pt-product-development` owns (pt2-051): `customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning`.** Finance can live with its removal. Both of its stages changed (stage 4 now uses `vendor-data-recovery`, pt2-051; stage 5 no longer uses `supplier-risk-and-exit-planning`, pt2-005), so it has no basis left. The proposal itself is `pt-product-development`'s.

**mgmt2-010 and mgmt2-052** are not Finance's. `price-setting` `precedes` `above-limit-price-decision` belongs to `pt-go-to-market` and `mgmt-strategy-governance`, and `stage2-product-team.md` records it as applied. `shared-vendor-selection` `precedes` `vendor-sourcing-and-selection` belongs to `mgmt-shared-operations`. Finance has no proposal for either.

### Point 21

Not Finance's (`mgmt-shared-operations` only).
