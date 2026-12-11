---
id: mgmt:review/open-register-4-apply-4/pt-finance
status: draft
owner: Product Team (Finance)
---

# Fourth open register, apply step 1: pt-finance

Domain: Finance in the Product Team (Team budget & P&L; Profit participation allocation; Purchasing & outside services). Sources: `BOARD-ANSWERS.md`, `FINAL-SET.md`, `ROUND-2-OUTCOME.md` (section 2 and the section 6 apply notes), `CHOICES.md` and the W rows in `register-product-team.md` and `register-business-support.md`. Only Finance's own files were changed. No check script was run from this pass (no shell); the steward's and main session's runs will show any slip.

**Numbering.** P and R numbers restart in each register. In the files, the fourth register's numbers are always marked "fourth open register". P-01, P-11, P-13, P-31, P-37 (late-invoice window), P-39, R-09, R-10, R-31 and R-37 without that mark are the third register's, as before. The fourth register's P-37 (the reserve) is a different item from the third register's P-37 (the late-invoice window), and both are used here.

## Changed

All paths are under `ontologies/product-team/`.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/team-vendor-management.md` | Warning input row: "or at once, if the notice date the team states is already fewer than 30 days away", and one warning only if the date is 7 days away or less. Error row: "New code needed" replaced by `pt.not-permitted.renewal-beyond-coordinator-authority`. New guarantee 11: a renegotiated contract or signed amendment that changes price, term, scope or terms is measured against the limits again as a new contract; a renewal on unchanged terms is not (marked as the Proposal if the steward treats it as policy, with "no re-check" as the alternative). Sources. | bss4-040, pt4-053, pt4-054 |
| `knowledge-catalog/specifications/team-vendor-management.feature` | New scenario "A notice date already fewer than 30 days away is warned of at once". | bss4-040 |
| `tools/operations/team-vendor-management.yaml` | `record-vendor-renewal-decision`: adds `pt.not-permitted.renewal-beyond-coordinator-authority` to `errors` and guarantee 11; `open_note` no longer says the code is missing or the re-check unstated. | pt4-053, pt4-054 |
| `knowledge-catalog/contracts/outside-service-contracting.md` | New precondition 5 (pt4-054 re-measure). Open question 4: P-03's rule for the dollar cap; "The Board sets" wording not present, cap set by the Management Team (K-18). Open question 7 settled. New output row and guarantee 11: the request for a vendor check, as `pt:event/outside-service-contracting/vendor-check-requested`. Sources. | pt4-054, P-03 (fourth), bss4-029 (W), C29 |
| `tools/operations/outside-service-contracting.yaml` | `check-signature-limit` and `hand-over-contract-for-signature` list precondition 5. New operation `request-vendor-check` (command, AI-assisted, with a person) and the emitted event `pt:event/outside-service-contracting/vendor-check-requested` on `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check`. | pt4-054, bss4-029 (W) |
| `knowledge-catalog/contracts/purchase-submission-for-payment.md`; `tools/operations/purchase-submission-for-payment.yaml` | New guarantee 6: after a product's end, an invoice within the third register's P-37 window is booked to the closing accounts; a later one "is passed to Payables and booked as Period close decides (P-37 does not say where)"; participation is final only after the window; the window's length is cited, not restated. `hand-over-purchase-for-payment` lists guarantee 6. | pt4-049 |
| `knowledge-catalog/contracts/profit-share-allocation.md`; `tools/operations/profit-share-allocation.yaml` | New precondition 3: no split for a wound-down product's last period until its participation is final after the window; error row citing `pt.not-ready.profit-participation-not-calculated` (to be widened). Open question 2 rewritten: C-04 (Financial Advisory's definition of profit), the fourth register's P-37 (reserve: rule now, figure at the first operating budget; pre-profit funding repaid before participation), and K-23 (a credit or refund booked as a cost) in place of the old "lowers revenue" wording. `record-agreed-split` lists precondition 3. | pt4-049, C-04, P-37 (fourth), K-23 |
| `knowledge-catalog/capabilities/marketing-fund-allocation.md`; `capabilities/r-d-fund-allocation.md`; `policies/team-allocates-its-own-profit-participation.md` | "Distributable profit, losses and reserves are open" replaced by C-04 and the fourth register's P-37; what happens to a held share stays open. | C-04, P-37 (fourth) |
| `knowledge-catalog/contracts/product-purchasing.md`; `capabilities/product-purchasing.md`; `tools/operations/product-purchasing.yaml` | P-03's cap rule and P-16 ("used across teams" means on Procurement's published list) in open question 2 and the `check-purchase-fit` note. New output row, guarantee 13, operation `request-budget-and-limit-guidance` (command; callers Team finance steward and Team purchasing coordinator; optional; never a precondition) and emitted event `pt:event/product-purchasing/budget-and-limit-guidance-request` on `bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`. | pt4-052, P-03, P-16 (fourth) |
| `knowledge-catalog/contracts/operating-budget-planning.md` | Error row: "New code needed" replaced by `pt.not-ready.above-limit-item-not-decided`. Open question 5: before a first operating budget the funding envelope is the budget (bss4-046); who sets the envelope (C-08); figures set per venture with the default review trigger (fourth register's P-36). | pt4-025 (W), bss4-046, C-08, P-36 (fourth) |
| `knowledge-catalog/contracts/product-p-l-review.md` | Input "The product-level P&L view": from "Open" to "always, for the owning team", citing R-10 and the Business Support replacement code. "to be retired" now "retired". The `precedes` edge note no longer cites `bss.undecided.p-l-view-readers`. Sources. | pt4-055, C31 |
| `knowledge-catalog/contracts/budget-tracking-and-variance.md`; `tools/operations/budget-tracking-and-variance.yaml` | The usage-report reader is confirmed as `pt:role/team-finance-steward`, no new role. | R-14 (fourth) |
| `knowledge-catalog/contracts/bonus-structure-design.md`; `tools/operations/bonus-structure-design.yaml`; `knowledge-catalog/policies/bonus-structure-within-corporate-rules.md`; `knowledge-catalog/contracts/profit-participation-allocation-to-payroll-benefits-bonus-allocations.md` | New guarantee 13: a part period is counted in calendar days (P-08 option A, as written). `pt.undecided.bonus-coverage-on-membership-change` removed from the contract table, both operations' `errors` and the cross-domain contract's table; open question 6 settled. | P-08 (fourth) |
| `knowledge-catalog/contracts/purchasing-outside-services-to-devops-vendor-exit-plan.md` (new) | Cross-domain contract for the row "Purchasing & outside services \| DevOps \| The decision to leave the vendor (the approved vendor exit plan)". | pt4-027 (W), pt3-032 |
| `knowledge-catalog/contracts/team-vendor-exit-planning.md`; `tools/operations/team-vendor-exit-planning.yaml` | New output row and guarantee 9. `approve-vendor-exit-plan` emits `pt:event/team-vendor-exit-planning/vendor-exit-plan-approved` (counterpart `pt:subdomain/devops`) and lists guarantee 9. Links updated. | pt4-027 (W) |
| `tools/permissions.yaml` | Descriptions written, `described: true`, for 9 Finance permissions: `budget-tracking-and-variance/` record-need-deferral, request-extra-funding, record-funding-decision; `operating-budget-planning/` hand-over-agreed-budget, request-extra-funding; `product-purchasing/request-order-under-shared-contract`; `team-vendor-management/` record-vendor-incident-summary, record-vendor-review, record-vendor-renewal-decision. | pt4-033 (W) |
| `tools/access-capabilities.yaml` | Label and description written, `described: true`, for `pt:access/budget-tracking-and-variance`, `pt:access/operating-budget-planning`, `pt:access/product-purchasing` and `pt:access/team-vendor-management`. | pt4-033 (W) |

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml`, for the Product Team steward.

1. **pt4-026.** `pt:journey/product-purchase-to-payment`, stage 4 ("Ordering of the good or service"): add `variants: [{branch: above-limit-purchase, roles: ["pt:role/team-purchasing-coordinator", "pt:role/team-finance-steward", "mgmt:role/chief-executive-officer", "mgmt:role/corporate-secretary"]}]`, as D-13 did for `above-limit-price` in the price journey. Replace the stage's gap ("Which Governance role decides an above-limit purchase is not agreed ...") with the R-31 wording used on the price journey: the CEO approves the one purchase as a recorded exception, which the Corporate secretary records and returns to the team, and the limit is unchanged; or declines it with reasons, and the journey ends with no order. No new role node.
2. **pt4-027.** A `Document` node `pt:contract/purchasing-outside-services-to-devops-vendor-exit-plan` (sources `pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan`), with the same `documented_by` edges the existing cross-domain contract nodes have, from `pt:subdomain/purchasing-outside-services` and `pt:subdomain/devops`. No typed capability edge is proposed: the DevOps capability that consumes the event is for `pt-product-development` to name.
3. **R-14.** None: `pt:capability/budget-tracking-and-variance` is already `owned_by` `pt:role/team-finance-steward`.
4. Optional, if the steward wants it: stage 1 gap of `pt:journey/product-purchase-to-payment` ("The limits for outside buying are not yet defined") could add that the cap's rule is decided (fourth register's P-03) while its value waits for the first operating budget.

## Error codes needed

In `ontologies/product-team/knowledge-catalog/contracts/errors.md`:

| Code | Action | Meaning or reason |
| --- | --- | --- |
| `pt.undecided.bonus-coverage-on-membership-change` | Retire, no replacement, once nothing cites it | The fourth register's P-08 says how a part period is counted, the only point the code still covered (K-15). No Product Team contract table or tool design cites it now. Still cited, in prose or tables, by: `ontologies/business-support/knowledge-catalog/capabilities/profit-share-allocation.md` (line 111), `ontologies/technical/knowledge-catalog/capabilities/profit-share-allocation.md` (line 110), `ontologies/technical/knowledge-catalog/contracts/errors.md` (line 185), `ontologies/management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md` (line 33), and competency questions in the Management and Product Team maps. |
| `pt.not-ready.profit-participation-not-calculated` | Widen | Also covers a wound-down product's last-period participation that is not yet final because the late-invoice window (third register's P-37) has not ended. Raised by `pt:catalog/contract/profit-share-allocation` (new row, precondition 3). |
| `pt.not-permitted.renewal-beyond-coordinator-authority` | Widen "Raised by" | Add `pt:tools/operations/team-vendor-management` (now listed on `record-vendor-renewal-decision`). |
| `pt.not-ready.above-limit-item-not-decided` | Widen "Raised by" | Add `pt:catalog/contract/operating-budget-planning` (pt4-025). |
| `pt.undecided.credit-or-refund-against-pricing-limit` | Keep for now | pt4-056 and C30: it retires with the Business Support and Management codes once the Management Team sets the dollar cap. It is not cited in Finance's files. |

No new code is needed.

## Context-map links implied

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Purchasing & outside services | Sourcing & purchasing advice | Product Team and Business Support | The row "sourcing and vendor advice" becomes two-way: the team's optional request for budget and limit guidance out, the advice in. Mirror in both maps. | pt4-052 (ROUND-2-OUTCOME section 6) |
| Purchasing & outside services | Security policy & risk | Product Team and Business Support | No change: the two-way row (Product Team map line 362) already names "Request for a vendor check and the vendor's evidence". The request now has an event. | bss4-029 |
| Purchasing & outside services | DevOps | Product Team (one map) | No change: the row "The decision to leave the vendor (the approved vendor exit plan)" is drawn (pt3-032); it now has a contract. | pt4-027 |

## Other domains' files

| File | Change | For |
| --- | --- | --- |
| `ontologies/business-support/tools/operations/budget-and-limit-guidance.yaml` and its contract | `consumes` entry for `pt:event/product-purchasing/budget-and-limit-guidance-request` on `bss:operation/budget-and-limit-guidance/check-fit-within-budget-and-limits`; replace the note "No operation for the team to make the request" and contract open question 1. | `bss-procurement-advisory` (pt4-052 apply note) |
| `ontologies/business-support/tools/operations/vendor-security-requirements.yaml`; `ontologies/business-support/knowledge-catalog/contracts/security-policy-risk-to-purchasing-outside-services-vendor-check.md` | `consumes` entry for `pt:event/outside-service-contracting/vendor-check-requested`; name the event on the input rows "The request for a vendor check" and "The vendor's evidence" (one event carries both); close open question 1. | `bss-data-management-security` (bss4-029) |
| The DevOps tool design that consumes the approved exit plan (likely `ontologies/product-team/tools/operations/vendor-data-recovery.yaml`) | `consumes` entry for `pt:event/team-vendor-exit-planning/vendor-exit-plan-approved` under `pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan`; name the consuming operation in that contract's open question 1. | `pt-product-development` (pt4-027) |
| `ontologies/product-team/knowledge-catalog/glossary.md`, "Vendor exit plan" | "It stands only once the Team purchasing coordinator has approved it" becomes "It stands only once the team has agreed it by consensus (R-37)". | Product Team steward |
| `ontologies/business-support/knowledge-catalog/capabilities/profit-share-allocation.md` (open question 5); `ontologies/technical/knowledge-catalog/capabilities/profit-share-allocation.md` (open question 5); `ontologies/management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md` (line 33) | Cite the fourth register's P-08 (calendar days) instead of `pt.undecided.bonus-coverage-on-membership-change`, so the Product Team code can retire. | `bss-financial-advisory`; `tech-team-management`; `mgmt-human-resources` |

## W rows done and not done

| Row | State |
| --- | --- |
| pt4-025 | Done (`operating-budget-planning` contract error row). |
| pt4-026 | Not done here: it is a graph change (journey stage variant). Written exactly under Graph changes needed, item 1, for the steward. |
| pt4-027 | Done: event, cross-domain contract, output row and guarantee on the sending side. The consuming side is `pt-product-development`'s. |
| pt4-033 | Done for Finance's entries: 9 permissions and 4 access capabilities. The two new operations (`request-budget-and-limit-guidance`, `request-vendor-check`) get permission entries only when `python3 scripts/generate_tools.py` is run, and will then need descriptions. That run may also regroup `pt:access/product-purchasing`, so its label may need a second look. |
| bss4-029 | Done in part: the vendor-check request event is named (one event for the request and the evidence). Not done: "the Product Team's request event ids for ... profit participation". No source names a Product Team request to Business Support about profit participation, and no Business Support operation waits for one (pt4-072 settled that questions travel on the drawn explained-P&L and dispute rows). The pricing-advice request event is `pt-go-to-market`'s and was settled by pt4-051. |

## Open points

1. **R-08 and Finance other 18.** The fourth register's R-08 sends a model-provider exit that touches the team's vendor account to `pt:role/team-purchasing-coordinator` directly. Guarantee 8 of `team-vendor-exit-planning` (Finance other 18) says a model change or end notice reaches Purchasing & outside services through Product engineering, not directly from the Technical Team. These may be read together (the notice is addressed to the Product Team contact; the role that acts on the vendor side is the coordinator), but no source says so. Not applied. **What it changes:** an input's route (from `pt:subdomain/product-engineering` or straight from the Technical Team), so a specification's outcome. For the steward, with `pt-product-development` and `tech-ai-agent-engineering`.
2. **pt4-054 may be policy content.** It is written as consented team wording. If the steward treats it as policy, the same text stands as the Proposal, with "no re-check" as the alternative; both contracts say so.
3. **The fourth register's P-03 and the dollar-cap codes.** P-03 sets the cap as a rule now; its dollar value still follows from the first operating budget. Whether the cap counts as "set" for pt4-056 and C30 (retiring the three credit-or-refund codes) is not said. I read it as not yet set, since there is no figure. Not my code to retire.
4. **How the funding envelope is carried into the first operating budget** is still not written (`operating-budget-planning`, open question 5).
5. **What happens to a held profit share or bonus portion** stays open (`profit-share-allocation` question 2; `bonus-structure-design` question 4). P-08's "the unpaid rest stays in the team's share" does not say what is then done with it.
6. **The fourth register's P-15 (quote-comparison table)** and **P-19 (card data)** need nothing in Finance's files. Product purchasing reads the comparison as advice, and no Finance file handles card data.
7. **No scenarios** were added for the new guarantees, except bss4-040: `team-vendor-management` guarantee 11, `outside-service-contracting` precondition 5 and guarantee 11, `purchase-submission-for-payment` guarantee 6, `profit-share-allocation` precondition 3, `product-purchasing` guarantee 13, `bonus-structure-design` guarantee 13 and `team-vendor-exit-planning` guarantee 9.
8. **Checks not run** in this pass: `validate_tools.py` (two new operations, three new emitted events, changed `errors` lists and guarantee numbers), `validate_catalog.py` (the new contract and its sources), `generate_tools.py` (new permissions), `generate_catalog_index.py` (the new contract).
