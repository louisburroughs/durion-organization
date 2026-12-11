# Apply 4, Step 1: `pt-go-to-market` (Go-to-Market)

Domain: Marketing, Sales & customer contracts, Pricing & subscriptions, Business analytics (Product Team). Written 11 December 2026. Only this domain's files were changed. No check was run (this agent has no shell): the steward runs them in the apply.

## Changed

All paths are under `ontologies/product-team/`.

| Source | File | Change |
| --- | --- | --- |
| pt4-046 | `knowledge-catalog/contracts/opportunity-management.md` | Related-capabilities row "Opportunity management triggers Service request intake" removed; the `precedes` Contract drafting row now says it carries the hand-off alone; open question 3 settled. |
| pt4-047 (P-51) | `knowledge-catalog/policies/launch-ready-means-minimum-lists-met.md` (new, `status: draft`) | "Launch-ready" means each area's minimum list is met: Sales (billing hand-over accepted, standard terms available, sales roles briefed, trade-screening route for new markets abroad) and Support (help content published, support briefed, known issues listed, escalation route named). Teams may add items; each area confirms its own list; no new gate. Governs Sales readiness confirmation, Product launch coordination and Support launch readiness confirmation. |
| pt4-047 | `knowledge-catalog/contracts/sales-readiness-confirmation.md` | Guarantee 4 cites the policy; open question 1 updated; policy added to sources, Rules enforced, Links. |
| pt4-020, pt3-048, pt4-047 | `knowledge-catalog/contracts/product-launch-coordination.md` | Input "What is released and when" now on the two-way row Product roadmap & improvement / Marketing; the launch review also goes back to Product roadmap & improvement; guarantee 9 cites the policy; error row `pt.undecided.launch-handover-not-agreed` removed; open question 4 settled. |
| pt4-020 | `tools/operations/product-launch-coordination.yaml` | `pt.undecided.launch-handover-not-agreed` removed from `record-launch` and `record-launch-review`; `record-launch-review` gains the output "The launch review, back to the roadmap" to `pt:subdomain/product-roadmap-improvement`; open questions updated. |
| pt4-042, pt4-048 (C), P-34, P-35, P-36, K-19 | `knowledge-catalog/contracts/subscription-order-handling.md` | Input row: retirement ends arrive on the off-boarding rows. New guarantee 13 (a subscription stopped for non-payment ends as `customer-off-boarding` guarantee 11 states, P-34; "needs evidence" kept) and 14 (a retirement end respects P-35 notice and P-36 refund as minimums, stated in `product-retirement-execution`; this capability sets neither). Error row `pt.undecided.subscription-change-handover-not-agreed` narrowed to a hand-over or transfer to another team. Open question 3 updated; sources added. |
| same | `tools/operations/subscription-order-handling.yaml` | `record-subscription-end`: `when_not_to_use`, guarantees `[3, 4, 5, 13, 14]`, notes and an open question updated. |
| pt4-042 | `knowledge-catalog/capabilities/subscription-order-handling.md` | Open question 3 updated. |
| pt4-050 (b) | `tools/operations/revenue-expectation-forecasting.yaml`, `knowledge-catalog/contracts/revenue-expectation-forecasting.md` | The open question is rewritten: the advice's effect goes with the request and Price setting consumes it. |
| pt4-051 (a), P-03, P-17 | `knowledge-catalog/contracts/price-setting.md` | New output "The pricing advice request" (event `pt:event/price-setting/pricing-advice-requested`, contract `bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`). New guarantee 11: asking is never a gate; the effect is labelled and consumed by Price setting. New guarantee 12: under P-03 the dollar cap also caps one discount; no figure until the first operating budget, and the agents' figures are not checked. New open question 6 (P-03, P-17). |
| same | `tools/operations/price-setting.yaml` | New operation `pt:operation/price-setting/request-pricing-advice` (command, permission `pt:permission/price-setting/request-pricing-advice`, pricing-steward, AI `with_person`) emitting `pt:event/price-setting/pricing-advice-requested` to `bss:subdomain/pricing-budgeting-expense-advisory`. Notes for P-03 and P-17 added to `check-price-against-limit`. |
| C-01, P-41, K-17, conflict 10 | `knowledge-catalog/contracts/contract-signature-routing.md` | Rewritten: a customer contract is checked for no value. Standard terms with the team's approval on record go to the delegated signatory. Non-standard terms go to the Management Team whatever the value. New input "The team's own approval"; new output "The team's own approval, for the one check" to Signature routing (asked in `bss-legal.md`, row 76); new guarantee 8 (P-41). Removed `bss.undecided.delegated-limit-values` and `pt.not-permitted.team-signature-above-delegated-limit`. Uses two new codes (below). Open question 4 settled. |
| same | `knowledge-catalog/specifications/contract-signature-routing.feature` | Rewritten as 11 scenarios: standard and non-standard terms, approval on record, no value test. |
| same | `tools/operations/contract-signature-routing.yaml` | Rewritten to match. The operation ids are kept. New input (the team's approval) and new output (approval to `bss:subdomain/contract-support`); the errors use the two new codes. |
| same | `knowledge-catalog/capabilities/contract-signature-routing.md` | First Exceptions bullet: C-01 and P-41 override the earlier value wording. The "not settled" limit bullet is replaced and open question 1 updated. |
| P-41, P-03, K-17, C-01 | `knowledge-catalog/contracts/customer-terms-negotiation.md` | Guarantee 8 extended. New guarantee 9 (P-41 in full: the Account executive alone; consensus beyond the discount range within the limit or for a plan exception; above the team pricing limit the above-limit route, where the CEO decides (R-31); non-standard terms go to the Management Team (P-62)). New guarantee 10 (P-03). New output "The team's own approval, on record". New error row `pt.not-ready.customer-contract-approval-not-recorded`. |
| same | `tools/operations/customer-terms-negotiation.yaml` | `record-agreed-terms`: new output (approval on record), guarantees up to 10, note extended. |
| pt4-028, P-19 | `tools/operations/commercial-results-reporting.yaml`, `tools/operations/analytics-data-preparation.yaml`, `knowledge-catalog/contracts/analytics-data-preparation.md` (open question 3), `knowledge-catalog/contracts/commercial-results-reporting.md` (Links) | Billing data from Revenue collection & billing operations reaches Business analytics. The personal-data flag is reviewed and kept `true`. Under P-19 no card data passes (only the token, the last four digits and the card type stay with billing). The sending side writes the contract and the event. |
| pt4-063 | `knowledge-catalog/contracts/marketing-materials-production.md` (error row), `knowledge-catalog/capabilities/marketing-materials-production.md` (open question 7) | `pt.undecided.publication-outside-the-team` narrowed to where describing ends and publication begins. |
| P-36, C-08 (asked in `pt-product-evolution.md`) | `knowledge-catalog/contracts/market-and-competitor-analysis.md` | Line 59: there are no company-wide incubation criteria; Product portfolio management sets each venture's envelope, time box and milestones. Source added. |
| pt4-017 | `domain-models/competency-questions.md` | Retest notes ("fourth open register, pt4-017") on pt-lead-01, -04, -05, pt-pricing-03, -05, pt-methodlife-01, pt-methodhelp-02, pt-marketing-method-02, pt-positioning-02, -03. Each one says which retired code no longer applies and what replaces it. The results are **not re-graded**. |
| pt4-033 | `tools/permissions.yaml` | Descriptions written and `described: true` for 8 permissions: `billing-service-configuration/record-handover-acceptance`, `customer-contract-register/hand-over-chargeback-evidence`, `customer-screening-referral/issue-blocked-prospect-message`, `price-setting/request-price-outside-limit`, `sales-readiness-confirmation/record-sales-readiness` and `read-sales-readiness`, `subscription-order-handling/record-subscription-activation`, `usage-analysis/approve-insight-for-decision`. |
| pt4-033 | `tools/access-capabilities.yaml` | Labels and descriptions written and `described: true` for `pt:access/billing-service-configuration`, `customer-contract-register`, `customer-screening-referral`, `marketing-material-compliance-check`, `price-setting`, `sales-readiness-confirmation`, `subscription-order-handling`, `usage-analysis`. |

## Graph changes needed

In `ontologies/product-team/knowledge-graph/graph.yaml` unless stated:

1. Remove the edge `pt:capability/opportunity-management` `triggers` `bss:capability/service-request-intake` (pt4-046). Business Support's mirror is the stage-1 `uses` of its journey in `ontologies/business-support/knowledge-graph/graph.yaml` (about lines 17350 to 17359, per C34). Business Support decides that one.
2. Add a Rule node `pt:policy/launch-ready-means-minimum-lists-met`, with `governed_by` edges from `pt:capability/sales-readiness-confirmation`, `pt:capability/product-launch-coordination` and `pt:capability/support-launch-readiness-confirmation`. Add a `documented_by` edge to the policy's Document node if that is the convention.
3. Decide whether `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication` stays. A customer contract no longer reads a value limit (C-01). The routing still needs the published list of delegated signatories, so the edge may stay with a new label. Not changed here.
4. No new roles.

## Error codes needed

In `ontologies/product-team/knowledge-catalog/contracts/errors.md`:

- **Add** `pt.not-ready.customer-contract-approval-not-recorded`: routing was asked for and the approval P-41 requires is not on record (the Account executive's, or the team's consensus where P-41 asks for it). Nothing is routed or signed. **Already cited** in `contract-signature-routing` and `customer-terms-negotiation`, so `validate_catalog.py` fails until it is added.
- **Add** `pt.not-permitted.non-standard-terms-signed-under-delegation`: a contract with any term outside the published standard terms cannot be signed in the team or under delegated authority; it goes to the Management Team. **Already cited** in `contract-signature-routing`.
- **Retire** `pt.not-permitted.team-signature-above-delegated-limit` if no other file cites it. It is replaced by the code above.
- **Retire** `pt.undecided.launch-handover-not-agreed` (pt4-020). No Go-to-Market file cites it now.
- **Narrow** `pt.undecided.subscription-change-handover-not-agreed` to a hand-over or transfer to another team (pt4-042).
- **Narrow** `pt.undecided.publication-outside-the-team` to where describing ends and publication begins (pt4-063; the meaning may already have been changed by `pt-customer-experience`).
- `bss.undecided.delegated-limit-values` is no longer cited by `contract-signature-routing`. Whether it stays is for Business Support.

## Context-map links implied

None new. The rows used already exist in `ontologies/product-team/domain-models/context-map.md`:

- the two-way row Product roadmap & improvement / Marketing (pt3-048);
- the off-boarding rows (about rows 100 and 112);
- the pricing-advice row with Business Support;
- the billing-data row from Revenue collection & billing operations to Business analytics (about row 273).

The widening under pt4-043 belongs to `context-map-cartographer`.

## Other domains' files

| Domain | File | Change asked |
| --- | --- | --- |
| `pt-customer-experience` | `ontologies/product-team/knowledge-catalog/contracts/support-launch-readiness-confirmation.md` (and its capability entry) | Cite `pt:catalog/policy/launch-ready-means-minimum-lists-met` (P-51) for the Support list. |
| `mgmt-finance-investor-relations` | Management catalog and `tools/operations` for Revenue collection & billing operations | Write the cross-domain contract and event for billing data sent to Business analytics (pt4-028), with no card data (P-19). |
| `bss-financial-advisory` | `ontologies/business-support/tools/operations/pricing-advice.yaml` | `consumes` `pt:event/price-setting/pricing-advice-requested`. Their notes say this is done. |
| `bss-legal` | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | Name the hand-over of the team's approval (now an output here). Their notes say the approval input and error row are added. No cross-domain contract or event exists for it yet. |
| `mgmt-strategy-governance` | `ontologies/management/knowledge-catalog/contracts/above-limit-contract-signature.md` | Consistent with "non-standard customer terms go to the Management Team whatever the value". Their notes say precondition 1 is widened. Nothing more asked. |
| Steward | `ontologies/product-team/domain-models/domain-map.md` | The Sales & customer contracts row still describes "contracts within delegated limits". C-01 means a customer contract is routed by its terms, not its value. Reword if the steward agrees. |

## W rows done and not done

| Row | Status |
| --- | --- |
| pt4-017 | Done for this domain's questions (retest notes; not re-graded). |
| pt4-020 | Done on this side: `product-launch-coordination` updated and the code no longer cited. The steward retires the code. |
| pt4-028 | This side done (flag reviewed and kept; P-19 noted). Not done: the contract and the event belong to the sending side (`mgmt-finance-investor-relations`). |
| pt4-033 | Done for this domain's 8 permissions and 8 access capabilities. |
| pt4-001, pt4-006, pt4-008 | No work for this domain (pt4-008 settled when all checks passed in LEFT-OPEN-3). |

## Open points

1. No source says how `record-subscription-end` learns that central billing has ended a subscription stopped for non-payment. This is listed as an open question in the tool design.
2. No source names how the team's approval reaches Signature routing (no cross-domain contract and no event). The output row says so.
3. No cross-domain contract or event exists yet for the launch review sent back to Product roadmap & improvement.
4. The specifications have no scenarios yet for these new guarantees:
   - `price-setting` 11 and 12;
   - `customer-terms-negotiation` 9 and 10;
   - `subscription-order-handling` 13 and 14;
   - `product-launch-coordination` 9;
   - `sales-readiness-confirmation` 4.
5. The new permission `pt:permission/price-setting/request-pricing-advice` needs `python3 scripts/generate_tools.py`. Its description and access capability are then TODO. The new policy needs `python3 scripts/generate_catalog_index.py`.
6. The evidence for pt4-097 and pt4-098 stays parked (E-01 to E-03). The flags "needs evidence" (P-34) and "figure not checked" (P-03) are kept.
7. No check was run.
