---
id: mgmt:review/open-register-3-apply-3/pt-go-to-market
status: draft
owner: Product Team (Go-to-Market)
---

# Apply 3: pt-go-to-market

The third open register's decisions on Go-to-Market (Marketing, Sales & customer contracts, Pricing & subscriptions, Business analytics) are carried into this domain's own catalog entries, specifications, contracts and tool designs. Sources: `FINAL-SET.md` sections 2 to 8, `BOARD-ANSWERS.md` and `REVISIT.md`.

**Escalation path (E-0 to E-3).** No Go-to-Market file sends a team's unresolved matter to Governance or The Board. Where a team fails to reach consensus, the files say "escalate as the consensus contract sets out", which points to `pt-management`'s contract, so no wording changed for that. The "to Governance" requests in Price setting, Customer terms negotiation and Contract signature routing are above-limit requests under reserved authority, not consensus escalations. They stay as they are. The Price setting entry now names the general route as E-0 to E-2 give it.

## Changed

All paths are under `ontologies/product-team/`.

| File | Change | Source |
| --- | --- | --- |
| `tools/operations/customer-screening-referral.yaml` | Both `consumes` entries now name `mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening`; the open question note says the split is settled | pt3-028, A8, R2-4.1 |
| `knowledge-catalog/contracts/customer-screening-referral.md` | Links and open question 1 name the split screening contract | pt3-028, A8 |
| `knowledge-catalog/contracts/revenue-expectation-forecasting.md` | New output "The effect of a pricing option" (sent to the advice request only); new guarantee 5 (the four conditions); the error row replaces `pt.undecided.revenue-expectations-for-unagreed-prices` with `pt.declined.option-effect-not-revenue-expectations`; open question 6 settled | pt3-027 |
| `knowledge-catalog/capabilities/revenue-expectation-forecasting.md` | Open question 5 settled with the four conditions | pt3-027 |
| `knowledge-catalog/specifications/revenue-expectation-forecasting.feature` | Header updated; 2 scenarios added: the effect of an option stays with the advice request; offered as revenue expectations, it is declined | pt3-027 |
| `tools/operations/revenue-expectation-forecasting.yaml` | `propose-revenue-expectations` raises `pt.declined.option-effect-not-revenue-expectations` instead of the undecided code and cites guarantee 5; open note and open question updated | pt3-027 |
| `knowledge-catalog/contracts/subscription-order-handling.md` | Inputs name the widened row 112; the outside-plan error row now uses `pt.declined.subscription-change-outside-plan-rules` (referred to Customer terms negotiation); the hand-over code row is narrowed to wind-down or hand-over; open question 3 partly settled; new open question 7; guarantee 10 records P-30 | pt3-048, P-30 |
| `knowledge-catalog/capabilities/subscription-order-handling.md` | The outside-plan change moves to settled; open question 3 partly settled; P-30 recorded on the self-service first fee | pt3-048, P-30 |
| `knowledge-catalog/specifications/subscription-order-handling.feature` | Header updated; scenario added: "A change the plan's rules do not cover is declined and referred" | pt3-048 |
| `tools/operations/subscription-order-handling.yaml` | `record-subscription-change`: declined code replaces the undecided one; the hand-over code is removed; input note names row 112; `open: false`. `record-subscription-end`: notes narrowed to wind-down or hand-over (the code stays) | pt3-048 |
| `knowledge-catalog/contracts/commercial-results-reporting.md` | Billing and revenue data input now comes from Revenue collection & billing operations on the new row (wording from round 3); new guarantee 7 (billing figures are not booked revenue); the `billing-and-revenue-data-source-undefined` error row is removed; Links and open question 2 updated | pt3-048 (round 3), R3-W6 |
| `knowledge-catalog/capabilities/commercial-results-reporting.md` | New settled exception (billing figures are not booked revenue); open question 2 settled, with what is still open | pt3-048 (round 3) |
| `knowledge-catalog/specifications/commercial-results-reporting.feature` | Header updated; scenario added: "Billing figures are not reported as booked revenue" | pt3-048 |
| `tools/operations/commercial-results-reporting.yaml` | Billing input `from: mgmt:subdomain/revenue-collection-billing-operations`, `required: conditional`, `personal_data: true` (flagged until the privacy policy is applied); undecided code removed; guarantee 7 cited; notes updated; no `consumes` entry (no contract or event exists yet) | pt3-048 |
| `knowledge-catalog/contracts/analytics-data-preparation.md`, `knowledge-catalog/capabilities/analytics-data-preparation.md`, `knowledge-catalog/specifications/analytics-data-preparation.feature`, `tools/operations/analytics-data-preparation.yaml` | Billing and revenue data come on the new row; `pt.undecided.billing-and-revenue-data-source-undefined` is no longer cited anywhere in this domain | pt3-048 |
| `knowledge-catalog/contracts/contract-signature-routing.md` | Measure input set; new guarantee 8 (total value over the committed term after discounts; non-standard terms go higher); `pt.undecided.contract-measure-against-signature-limit` row removed; open question 4 records P-31's form of the signature limit | P-62, P-63, P-31 |
| `knowledge-catalog/capabilities/contract-signature-routing.md` | Exception added (measure); open question 1 and the "Not settled" line updated | P-62, P-63, P-31 |
| `knowledge-catalog/specifications/contract-signature-routing.feature` | Header updated; 2 scenarios added (measure by total value; non-standard terms go higher whatever the value) | P-62 |
| `tools/operations/contract-signature-routing.yaml` | `check-contract-against-signature-limit`: the measure input comes from Sales & customer contracts, always required; undecided code removed; guarantee 8 cited; open note updated | P-62 |
| `knowledge-catalog/contracts/customer-terms-negotiation.md` | New guarantee 8 (a discount counts as price against the pricing limit; a non-price term against the signature limit; what the Account executive may agree alone); `pt.undecided.negotiated-term-against-pricing-limit` row removed; open question 2 settled | P-63, P-31 |
| `knowledge-catalog/capabilities/customer-terms-negotiation.md` | Exception added; "Not settled" line and open question 1 updated | P-63, P-31 |
| `tools/operations/customer-terms-negotiation.yaml` | Undecided code removed from both operations; guarantee 8 cited; `record-agreed-terms` now also lists `pt.not-ready.term-outside-agreed-range-not-agreed` (already defined, and the contract's own row); notes updated | P-63 |
| `knowledge-catalog/capabilities/price-setting.md` | Sources add FINAL-SET; Exceptions add R-31 (the CEO decides above-limit prices; the Corporate secretary records the exception and returns it), the limit's measure and form (P-31, P-63, P-64), and the general consensus route as E-0 to E-2 give it; open question 1 updated | R-31, P-31, P-63, P-64, E-0 to E-2 |
| `knowledge-catalog/contracts/price-setting.md` | Open question 1 updated (P-31, P-63, P-64, R-31) | same |
| `tools/operations/price-setting.yaml` | `check-price-against-limit` open note updated; open question on bss3-032 (new contract for the advice row; the proposed inbound request event id) | P-31, bss3-032 |
| `knowledge-catalog/contracts/sales-readiness-confirmation.md` | New guarantee 4 (P-51 minimum list for sales); open question 1 settled | P-51 |
| `knowledge-catalog/capabilities/sales-readiness-confirmation.md` | Exception added (minimum list); "Not settled" and open question 1 updated | P-51 |
| `knowledge-catalog/capabilities/product-launch-coordination.md` | Open question 2 records the minimum lists for sales and support | P-51 |
| `knowledge-catalog/contracts/product-launch-coordination.md` | New guarantee 9 (each area's confirmation means its minimum list is met; Marketing confirms none for another area) | P-51 |
| `tools/operations/customer-contract-register.yaml` | `hand-over-chargeback-evidence`: the role question is settled (Account executive, already caller and approver); `open: false` | R-38 |
| `knowledge-catalog/contracts/customer-contract-register.md`, `knowledge-catalog/capabilities/customer-contract-register.md` | The Account executive supplies chargeback evidence | R-38 |
| `knowledge-catalog/capabilities/billing-service-configuration.md` | "Used by" notes the stage 6 rename and the Delivery engineer leaving the stage (graph change for the steward; The Board confirms) | pt3-020 |
| `knowledge-catalog/contracts/opportunity-management.md` | Open question 3 settled: a contract request for a deal goes straight to Contract support, not through Service request intake | bss3-047 |

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml`:

1. **`pt:journey/price-and-plan-change`, stage 6** (pt3-020, option A; FINAL-SET section 9 point 11, The Board confirms): rename "Configuration in the billing service" to "Hand-over of agreed prices and plans for configuration in central billing"; remove `pt:role/delivery-engineer` from its roles, leaving `pt:role/pricing-steward` and `mgmt:role/billing-operations-specialist`. The `uses` edges stay.
2. **`pt:journey/price-and-plan-change`, stage 4 gap** (R-31, P-31): the gap says the accountable Governance role is not agreed. R-31 names `mgmt:role/chief-executive-officer` (decides) and `mgmt:role/corporate-secretary` (records the exception and returns it to the team). Proposed gap text: "The pricing limit is not yet set by Governance or published (form: P-31). Outside the limit only (branch above-limit-price): the chief executive officer approves the one price as a recorded exception, which the Corporate secretary records and returns to the team, and the limit is unchanged; or declines it with reasons, and the team revises the price at stage 3 (R-31)." Whether the two Management roles are added to stage 4's roles, or only to a branch variant, is the steward's call. The branch method is a proposal.
3. **`pt:journey/lead-to-signed-contract`, stage 4 gap** ("Negotiation of terms on the team's plans and prices") (P-63): replace it with "The team pricing limit and the delegated signature limit are not yet set and published (form: P-31). A negotiated discount counts as price against the pricing limit; a non-price term counts against the signature limit (P-63)." Or keep only the first sentence.
4. **`pt:journey/lead-to-signed-contract`, stage 6 gap** (P-62, P-31): "the values of the limits" is now "the limits are not yet set and published (form: P-31); a contract is measured by its total value over the committed term after discounts, and non-standard terms go higher whatever the value (P-62)". The part about which Contract support role is on the list is unchanged.
5. **`pt:journey/commercial-results-reporting`, stage 1**: remove the gap (pt3-048, round 3: "then retire and drop the stage 1 gap").
6. No new roles and no new capabilities.

## Error codes needed

In the Product Team `knowledge-catalog/contracts/errors.md` (steward):

| Action | Code | Meaning, raised by, replacement | Source |
| --- | --- | --- | --- |
| Add | `pt.declined.option-effect-not-revenue-expectations` | The effect of a pricing option the team has not agreed was offered to the budget or the forecast as revenue expectations. Nothing is given to Team budget & P&L; the calculation stays with the pricing advice request. Raised by `pt:catalog/contract/revenue-expectation-forecasting` (`propose-revenue-expectations`). Retry: no; use it only in the advice request. | pt3-027 |
| Retire | `pt.undecided.revenue-expectations-for-unagreed-prices` | Replacement `pt.declined.option-effect-not-revenue-expectations`. No Go-to-Market file cites it now. | pt3-027 |
| Add | `pt.declined.subscription-change-outside-plan-rules` | A change to a subscription was asked for that the plan's rules do not cover. The subscription is unchanged; the request is referred to Customer terms negotiation as a contract change. Raised by `pt:catalog/contract/subscription-order-handling` (`record-subscription-change`). | pt3-048 |
| Retire | `pt.undecided.subscription-change-outside-plan-rules` | Replacement `pt.declined.subscription-change-outside-plan-rules`. Not cited in this domain now. | pt3-048 |
| Narrow | `pt.undecided.subscription-change-handover-not-agreed` | To: "The ending of subscriptions at a product's wind-down, or their hand-over to another team, is to arrive from Product succession & continuity and no context-map row carries it to Pricing & subscriptions." Still cited by `record-subscription-end` and the contract. | pt3-048 (rounds 2 and 3) |
| Retire | `pt.undecided.billing-and-revenue-data-source-undefined` | Replacement: none (the row Revenue collection & billing operations to Business analytics carries the data). No Go-to-Market file cites it now; check other teams with grep. | pt3-048 (round 3) |
| Retire | `pt.undecided.contract-measure-against-signature-limit` | Replacement: none. The measure is set by P-62; a limit with no value still raises `bss.undecided.delegated-limit-values`. Not cited in this domain now. | P-62 |
| Retire | `pt.undecided.negotiated-term-against-pricing-limit` | Replacement: none. P-63 sets the measure; a limit with no value still raises `bss.undecided.delegated-limit-values`. Not cited in this domain now. | P-63 |
| Keep | `pt.undecided.launch-handover-not-agreed` | Kept until the row Product roadmap & improvement to Marketing is drawn (still a Proposal; needs `pt-product-evolution`). | pt3-048 |
| Keep | `pt.undecided.customer-data-use-in-analysis` | The evidence (E-06) is not added; state law is parked (E-01). | E-01, E-06 |

## Context-map links implied

| From (subdomain, team) | To (subdomain, team) | Label | Direction | Source |
| --- | --- | --- | --- | --- |
| Revenue collection & billing operations (Management Team) | Business analytics (Product Team) | "Billing and revenue data for the team's own product only, as collected by the billing service (invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions), read-only; not the booked revenue, which comes from the books; customer personal data only as Business Support's privacy policy allows" | One-way, to the team | pt3-048 (round 3), R3-W6 |
| Customer success & accounts (Product Team) | Pricing & subscriptions (Product Team) | Widen row 112 to "A change or ending of a subscription asked for by the customer, or at off-boarding; moving an existing customer at renewal" | As drawn | pt3-048, R3-W5 |
| Pricing, budgeting & expense advisory (Business Support) | Pricing & subscriptions (Product Team) | Existing two-way pricing-advice row: gets its own cross-domain contract (bss3-032); the label does not change | Two-way | bss3-032 |

No row changes for the escalation path in Go-to-Market. The row "Consensus decisions & escalation | limits, contract signature, escalations" belongs to `pt-management`'s subdomain and is the cartographer's.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/business-support/knowledge-catalog/contracts/<new pricing-advice contract to Pricing & subscriptions>` | When `bss-financial-advisory` writes it (bss3-032), please tell Go-to-Market its id. `price-setting.yaml` then switches its `consumes` of `bss:event/pricing-advice/pricing-options-given` to it. Go-to-Market names the inbound request event `pt:event/price-setting/pricing-advice-requested` (a name only; no request operation is designed yet). | `bss-financial-advisory` |
| `ontologies/product-team/knowledge-catalog/contracts/errors.md` | The rows in "Error codes needed" | Product Team steward |
| `ontologies/management/...` (Revenue collection & billing operations) | A cross-domain contract and an event for the new billing-data row to Business analytics. Then `commercial-results-reporting.yaml` and `analytics-data-preparation.yaml` add a `consumes` entry. The note that payment card data does not pass on the row is for Business Support's privacy policy (`bss-data-management-security`). | `mgmt-finance-investor-relations` |
| `ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml` | Remove `pt:role/business-analyst` from the callers of `list-feedback` (pt3-024 B). This is not a Go-to-Market file. | `pt-customer-experience` |
| `ontologies/product-team/tools/operations/product-purchasing.yaml` | `pt.not-ready.above-limit-item-not-decided` on all three operations (pt3-019) | `pt-finance` |
| `ontologies/business-support/knowledge-graph/graph.yaml` (`bss:journey/pricing-advice`) | Remove the stage 5 gap; add the D-13 hand-off to `hands_to` (bss3-029) | Business Support steward |
| `ontologies/product-team/knowledge-catalog/capabilities/support-launch-readiness-confirmation.md` and its contract | P-51's support list (help content published, support briefed, known issues listed, escalation route named) | `pt-customer-experience` |

## Collisions with points to confirm

1. **P-31, signature limit, against customer contracts.** P-31 sets the signature limit as "within that limit [the outside-buying limit: one purchase up to 10% of the team's approved yearly budget], 12 months or less, on standard terms". A customer contract is a sale, not a purchase, and P-62 measures it by total value over the committed term. P-31 does not say whether that 10% budget measure applies to sales contracts as written, or only to purchases. I wrote P-31 as given, quoted, in `contract-signature-routing` (contract open question 4; entry open question 1). This changes the outcome of a specification (which customer contracts route above the limit), so it should go to The Board with point 5 or the P-31 confirmation. Owner of the limit: `mgmt-strategy-governance`.
2. **P-62 "goes higher".** I read "goes higher" as the above-limit route, which ends in signature by the Management Team (Governance). The new scenario says so. If The Board meant another route, the scenario changes.
3. **pt3-020.** The stage change waits for The Board's confirmation (FINAL-SET section 9 point 11). I changed only the "Used by" note of `billing-service-configuration.md`. The capability's own contributing-role edge to the Delivery engineer and the operation callers stay, because pt3-020 touches only the stage.
4. **E-2 and above-limit decisions.** E-2 makes the Management Team's decision binding on a team's unresolved matter. The above-limit price decision (R-31, the CEO) is a reserved-authority request, not an escalation, so E-2 does not touch it. I wrote nothing that joins the two. Point 6 of section 9 (reserved matters) does not change Go-to-Market's files.

## Open points

1. **No operation for "the effect of a pricing option".** pt3-027 places the calculation in the advice request but names no operation. Whether it gets its own query in `revenue-expectation-forecasting.yaml` or travels with the Product Team's advice request event is not designed. Noted in that file's open questions.
2. **No request operation for pricing advice.** bss3-032 leaves the inbound request event ids to the Product Team. `pt:event/price-setting/pricing-advice-requested` is a proposed name. It is not added as an `emits` entry, because the new contract id does not exist yet and no request operation is designed. The same question arises for New product & ontology proposals (`pt-product-evolution`'s event).
3. **The billing-data row has no contract or event.** `commercial-results-reporting.yaml` and `analytics-data-preparation.yaml` name the input but consume nothing. The `personal_data` flag is set to true until Business Support's privacy policy is applied to the row.
4. **The `triggers` edge from Opportunity management to Service request intake** (`opportunity-management` contract, Related capabilities). bss3-047 says the request does not go through intake but does not name the edge. Whether to remove it is for the steward with `bss-service-management`. It is not removed.
5. **Subscriptions at a retirement** (R3-W5). Whether the off-boarding row (line 100) and row 112 already carry each subscription's end at a retirement, leaving only a hand-over to another team, is not settled here. Park it in the Product Team domain map's open questions, for `pt-product-evolution`.
6. **Where P-51's lists live as a rule.** They are written into the sales readiness and launch coordination contracts as guarantees. No policy entry is written. Whether one should be is for the steward.
7. **P-34, P-35 and P-36** (a stopped subscription ends after 90 days; 60 days' notice before billing ends at a wind-down; pro-rata refunds). These touch the ending of subscriptions, but they govern central billing (`mgmt-finance-investor-relations`) and Customer success. Nothing is written in Go-to-Market files. If The Board wants `record-subscription-end` to cite them, that needs the owners' wording.
8. **Evidence.** E-06 (customer data in analysis, marketing consent) is added only after a licence check, and E-01 (states and provinces) is parked. So `pt.undecided.customer-data-use-in-analysis` and the marketing-consent points in `marketing-material-compliance-check` stay open. Their answers stay federal only.
9. **Competency questions** in `ontologies/product-team/domain-models/competency-questions.md` that cite the five retired codes were not retested (pt3-016 is not Go-to-Market's item). They are flagged here.
