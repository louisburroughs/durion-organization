---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/pt-finance
status: draft
owner: Product Team (Durion Product Team)
---

# Apply-2 notes: pt-finance (second confirmation cycle, Step 1)

Domain: Finance (Team budget & P&L; Profit participation allocation; Purchasing & outside services). Read: [`../APPLY-2.md`](../APPLY-2.md), [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md) with [`../CHOICES.md`](../CHOICES.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) (items and section 3), and my round-1, round-2 and round-3 files. Items that touch Finance: C-15 (with Q-024), C-26 item 4 (with Q-065), C-27 (with Q-100, Q-067 and J10), Q-052 and Q-053 (W-66), Q-061, Q-062, Q-063, Q-089, Q-095 (W-48), Q-130 (row 16). Q-047 changes no Finance file (only Management files cite the spend-report code). Only Finance's own entries, specifications, contracts and tool designs were changed; every file stays `status: draft`. Nothing here is policy content and nothing is invented: where a source names no exact change, it is listed below.

## Changed

| Item | File | Change |
| --- | --- | --- |
| Q-095 (W-48) | `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md` | Error row for `bss.undecided.disputed-figure-route` removed. A paragraph under Guarantees states the route (not an error: the figure stays as reported, guarantee 4; the dispute goes through Service request intake to Product economics & profit participation, `product-results-explanation` guarantee 9; a dispute about the rules goes on to Accounting & financial reporting, where a wrong figure in the books is corrected; row "Dispute of a figure in an explained P&L" to be drawn). "Promises nothing" sentence no longer names a disputed figure; retirement note added. Sources: Financial Advisory 9; ROUND-3-OUTCOME (Q-095). |
| Q-095 | `ontologies/product-team/knowledge-catalog/capabilities/product-p-l-review.md` | Exception "The team disagrees with a figure" restated as above; sources added. |
| Q-095 | `ontologies/product-team/tools/operations/product-p-l-review.yaml` | Code removed from `record-p-l-reading`; open note records why. |
| Q-095 | `ontologies/product-team/knowledge-catalog/specifications/product-p-l-review.feature` | Header: a disputed figure is no longer "undecided"; it is decided elsewhere (Financial Advisory 9, Q-095) and covered by the existing scenario "Reading the P&L changes none of its figures". No scenario added or changed. |
| Q-130 (row 16) | `ontologies/product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md` | Error row for `pt.undecided.budget-comparison-handover-not-agreed` removed, with a retirement note. Note under Outputs restated (the comparison leaves the team only inside its own request for advice, Financial Advisory 7, on the narrowed row "expense, budget and funding advice"; Enterprise risk receives only the team's risk report, L3). Open question 4 settled. Sources added. |
| Q-130 | `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml` | Code removed from `read-budget-comparison`; open note restated. |
| C-15, Q-024 | `ontologies/product-team/knowledge-catalog/contracts/product-purchasing.md` | Input "The Management Team's decision on an above-limit purchase": from Governance, `mgmt:capability/above-limit-purchase-decision`, a recorded exception or a decline, never changing the limit, on the drawn two-way row "Above-limit purchases for decision and signature" (Management row "Product Teams \| Governance"). Open question 2: the subdomain and route are settled; the role stays a role question; the code for "awaiting the decision" stays open. Sources added. |
| C-15, Q-024 | `ontologies/product-team/knowledge-catalog/capabilities/product-purchasing.md` | Exception "above the outside-buying limit" and open question 1 restated as in the contract. Source added. |
| C-15, Q-024 | `ontologies/product-team/knowledge-catalog/contracts/purchase-submission-for-payment.md` and `.../capabilities/purchase-submission-for-payment.md` | `mgmt.undecided.team-purchase-above-limit` replaced by `mgmt.not-ready.above-limit-purchase-not-decided` (raised by Payables: paid only with the Management Team's recorded decision; Payables never weighs the purchase). Sources added. |
| C-15, Q-024 | `ontologies/product-team/knowledge-catalog/contracts/purchasing-outside-services-to-payables-purchases-for-payment.md` | Same replacement; the error row split (above the limit without a recorded decision; the limit has no value). "The purchase for payment" now reads "within its limits, or above them with the Management Team's recorded decision". Note that the Management row (line 296) is to be widened by the cartographer; the Product Team row needs no change. Sources added. |
| Q-052, Q-053 (W-66) | `ontologies/product-team/tools/operations/product-purchasing.yaml` | `check-purchase-fit`: new conditional input "Budget and limit guidance" from `bss:subdomain/sourcing-purchasing`. Consumed events: `bss:event/budget-and-limit-guidance/budget-and-limit-guidance` (check-purchase-fit); `bss:event/sourcing-options-advice/sourcing-options`, `bss:event/quote-comparison/quote-comparison`, `bss:event/purchase-requirements-definition/purchase-requirements-drafts` (propose-order, on "Sourcing and vendor advice"); `mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held` (request-order-under-shared-contract). Output of check-purchase-fit names Governance's capability. Open question added. |
| Q-053 | `ontologies/product-team/knowledge-catalog/contracts/product-purchasing.md` | "Sourcing and vendor advice" names the three events; new input row "Budget and limit guidance" (conditional, never a precondition). |
| Q-053, Q-100, C-27 | `ontologies/product-team/tools/operations/outside-service-contracting.yaml` | `request-contract`: new conditional inputs "Vendor selection guidance" (from `bss:subdomain/vendor-management`, the emitter's subdomain in the Business Support graph) and "The signed-off result of a vendor check" (from `bss:subdomain/security-policy-risk`; never a precondition; no event consumed because none is named on the emitting side). Consumes `bss:event/vendor-selection-guidance/vendor-selection-guidance`. Open question reworded. |
| Q-053, Q-100, Q-063 | `ontologies/product-team/knowledge-catalog/contracts/outside-service-contracting.md` | Two input rows as above; "Rules enforced" notes both are conditional. Related capabilities: new row `outside-service-contracting` `precedes` `vendor-data-recovery` (Q-063 option A, basis and note as agreed), replacing the edge to `customer-environment-and-data-migration`. Sources added. |
| Q-053 | `ontologies/product-team/tools/operations/operating-budget-planning.yaml` | `propose-revised-budget` input widened to "Budget or expense advice"; consumes `bss:event/expense-advice/expense-advice`. `record-alternative-decision` consumes `bss:event/funding-and-phasing-options/alternatives-set-out` (note on its advice input). |
| Q-053, Q-089 | `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md` | Input "Budget advice" widened to "Budget or expense advice", naming both events; the advice row label narrowed to "expense, budget and funding advice" in Links. Source added. |
| Q-053 | `ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml` | `propose-vendor-exit-plan` consumes `bss:event/vendor-dependency-advice/vendor-dependency-advice` and, for the exit side only, `bss:event/renewal-and-exit-advice/renewal-and-exit-advice`; input note and open questions updated. |
| Q-053, Q-061, Q-062, C-26 item 4 | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md` | Advice input names both events. Related capabilities: the `vendor-data-recovery` `requires` edge (C-26 item 4) and the removal of the two `relates_to` edges (Q-061 A, Q-062) are recorded "for the graph". Sources added. |
| Q-061, Q-062, C-26 | `ontologies/product-team/knowledge-catalog/capabilities/team-vendor-exit-planning.md` | "Where it sits": the Procurement and Enterprise risk edges are marked for removal (bullets kept until the graph changes); the new `requires` edge noted. Sources added. |
| Q-089 | `.../capabilities/financial-risk-reporting.md`, `.../contracts/financial-risk-reporting.md`, `.../capabilities/operating-budget-planning.md`, `.../capabilities/revenue-and-cost-forecasting.md`, `.../contracts/revenue-and-cost-forecasting.md` (all under `ontologies/product-team/knowledge-catalog/`) | Quoted row label narrowed to "expense, budget and funding advice". |

Not written: `pt:operation/team-vendor-management/record-vendor-review` (my Q-053 row 12 Proposal). It is not among C-06's six commands, so it stays a Proposal and the event `bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance` stays unconsumed.

## Graph changes needed

| Item | Graph | Change (exact ids) |
| --- | --- | --- |
| C-27, Q-067 (J10) | `ontologies/product-team/knowledge-graph/graph.yaml` | Add `pt:journey/product-purchase-to-payment` `uses` `bss:capability/vendor-security-requirements` (`stage: 3`); keep the existing `uses` of `bss:capability/vendor-security-requirements-guidance` at stage 3 (line 17939). |
| C-27, Q-067 (J10) | `ontologies/business-support/knowledge-graph/graph.yaml` | Re-point the edge at line 24623: `bss:capability/vendor-security-requirements-guidance` `precedes` `pt:capability/team-vendor-management` becomes `bss:capability/vendor-security-requirements` `precedes` `pt:capability/team-vendor-management`, still `precedes`, same `basis` and `note`. |
| Q-061 (option A) | Product Team graph | Remove `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement` (line 13995). |
| Q-062 | Product Team graph | Remove `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/enterprise-risk` (line 14005). |
| Q-063 (option A) | Product Team graph | Remove `pt:capability/outside-service-contracting` `precedes` `pt:capability/customer-environment-and-data-migration` (line 27179). Add `pt:capability/outside-service-contracting` `precedes` `pt:capability/vendor-data-recovery`, props `basis: "pt:journey/team-vendor-exit stages 3 and 4; open register 2, pt2-051"`, `note: "Stage 3 (contracting of the replacement) before stage 4. Mere order: the recovery does not need the replacement's contract."` |
| C-26 item 4 (Q-065) | Product Team graph | Add `pt:capability/vendor-data-recovery` `requires` `pt:capability/team-vendor-exit-planning` (not in the graph today). The basis is `pt-product-development`'s to word; Finance's reading: the recovery's input "The decision to leave the vendor" (its precondition 2) comes from the approved exit plan. |
| Q-089 (optional, wording only) | Product Team graph | `pt:capability/operating-budget-planning` `relates_to` `bss:subdomain/pricing-budgeting-expense-advisory` (line 13032): `role` "pricing, expense, budget and funding advice" to "expense, budget and funding advice". |

No node is added for Finance. The new node `mgmt:capability/above-limit-purchase-decision` (C-15) is `mgmt-strategy-governance`'s; if it wants an edge from the Product Team side, Finance's reading is `pt:capability/product-purchasing` `precedes` `mgmt:capability/above-limit-purchase-decision`, only for a purchase above the outside-buying limit (as `price-setting` `precedes` `above-limit-price-decision`). That is a **Proposal**, not in any source; it needs agreement from `mgmt-strategy-governance`.

## Error codes needed

| Item | Team | Change |
| --- | --- | --- |
| Q-130 | Product Team `errors.md` | **Retire** `pt.undecided.budget-comparison-handover-not-agreed` (row 201), no replacement; source "Q-130, consent of `bss-financial-advisory` (round 3); Financial Advisory 7; L3; second confirmation cycle, 10 December 2026". No contract table or tool-design `errors` list cites it now. Line 333 mentions it in another row's text; the steward checks it. |
| Q-095 | Business Support `errors.md` | **Retire** `bss.undecided.disputed-figure-route`, no replacement. No Product Team contract table or tool design cites it now (only retirement notes). |
| Q-024, C-15 | Management `errors.md` | Retire `mgmt.undecided.team-purchase-above-limit`; add `mgmt.not-ready.above-limit-purchase-not-decided` (meaning as Q-024). Its "Raised by" should include `pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment`, and it is cited in `pt:catalog/contract/purchase-submission-for-payment`. `mgmt:catalog/contract/team-purchase-payment` (entry and contract) still cites the old code: `mgmt-finance-investor-relations`' files. |
| Q-024 | Product Team | **Still open, not added:** the Product Team code for "the purchase is above the limit and Governance has not decided it" (`product-purchasing` error table, "New code needed"). `product-purchasing.yaml` still lists `bss.undecided.purchase-above-outside-buying-limit` on three operations until a code replaces it. No source names it. |

## Context-map links implied

| Item | Both subdomains | Teams | Label |
| --- | --- | --- | --- |
| Q-100, C-27 (W-15) | Purchasing & outside services ↔ Security policy & risk | Product Team, Business Support | "Request for a vendor check and the vendor's evidence; the signed-off result back, as advice before the team's choice and not an approval of the purchase" (two-way) |
| Q-095 (W-13) | Team budget & P&L → Product economics & profit participation | Product Team (line 329), Business Support (line 266) | Widen "Dispute of a figure that feeds pay" to "Dispute of a figure in an explained P&L, from Team budget & P&L" |
| Q-089 (W-12) | Team budget & P&L ↔ Pricing, budgeting & expense advisory | Product Team (line 295), Business Support | Narrow "pricing, expense, budget and funding advice" to "expense, budget and funding advice" (the pricing row to Pricing & subscriptions is `pt-go-to-market`'s and `bss-financial-advisory`'s) |
| Q-024 (W-05) | Product Teams → Payables | Management (line 296) | Widen "Purchases the team has made within its limits, for payment" with "or above them, with the Management Team's recorded decision"; the Product Team mirror (line 243) is unchanged |
| C-15 | Purchasing & outside services ↔ Governance | Product Team (line 264), Management (line 293) | No new row: both rows already carry above-limit purchases and the result back. Whether line 264's "the signature result back" should add "the decision back" is for the cartographer; no source words it |

## Other domains' files

| Item | Owner | File | Change |
| --- | --- | --- | --- |
| Q-024 | `mgmt-finance-investor-relations` | `ontologies/management/knowledge-catalog/contracts/team-purchase-payment.md`, `.../capabilities/team-purchase-payment.md` | Replace `mgmt.undecided.team-purchase-above-limit` with `mgmt.not-ready.above-limit-purchase-not-decided`. |
| Q-095 | `mgmt-finance-investor-relations` | none | Confirm that its round-2 consent covered the second leg (Accounting & financial reporting for a figure that does not feed pay). Its round-3 file does not say; the apply proceeded on ROUND-3-OUTCOME's reading. If it did not, Finance falls back to a narrowed Product Team code for that leg only. |
| Q-100, C-27 | `bss-data-management-security` | `ontologies/business-support/tools/operations/vendor-security-requirements.yaml` | `approve-vendor-assessment-result` sends the approved result `to: "open"` and emits no event. To name the receiver `pt:subdomain/purchasing-outside-services` and an event id, so that `pt:operation/outside-service-contracting/request-contract` can consume it. |
| Q-053 | `bss-procurement-advisory` | `ontologies/business-support/tools/operations/vendor-selection-guidance.yaml` | Its event's `cross_domain_contract` is the Sourcing & purchasing contract while the capability sits in Vendor management; Finance copied the contract as given. Whether a Vendor management contract should carry it is that agent's to say. |
| Q-095 | `bss-financial-advisory` | `ontologies/business-support/knowledge-catalog/contracts/product-results-explanation.md` | Nothing more; its guarantee 9 is what Finance now cites. |

## Open points

| Item | Point |
| --- | --- |
| Q-095 | `mgmt-finance-investor-relations`' confirmation of the second leg is still without an answer (CHOICES.md, "Still without an answer"). |
| Q-024 | The accountable role in Governance for `above-limit-purchase-decision` is a role question (Management open question 13). The Product Team code for "awaiting Governance's decision" is not named. |
| Q-100 | The signed-off vendor check result has no event id; the input is designed and nothing is consumed. |
| Q-053 row 9 | The renewal half of `renewal-and-exit-advice` has no consumer until `pt.undecided.vendor-renewal-decision-route` (R) is settled; the "emitted, not consumed" warning for renewals is intended. |
| Q-053 row 12 | `record-vendor-review` stays a Proposal (not in C-06); `vendor-performance-review-guidance` stays unconsumed. |
| Q-130 row 19 | `pt.undecided.profit-share-split-revision` stays open (evidence on state wage-deduction law, and Canadian provincial employment standards, then policy content). |
| C-26 item 3 | Held until `bss-legal` agrees; not Finance's edge. |
| Generators | Permissions are unchanged (no operation added). `python3 scripts/generate_tools.py` and `validate_tools.py` must run in Step 3 for the new `consumes` entries. |
