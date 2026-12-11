# pt-go-to-market: fifth open register, step 1

Files are under `ontologies/product-team/` unless a path says otherwise.

## Changed

- **pt5-020 (scenarios):** eight scenarios added.
  - `knowledge-catalog/specifications/price-setting.feature`: "Pricing advice is never a gate" (g11) and "A discount's value is capped by the one-purchase dollar figure" (g12).
  - `customer-terms-negotiation.feature`: "A customer contract is approved by its terms, not its value, before Signature routing" (g9) and "A discount's value is also capped by the one-purchase dollar figure" (g10).
  - `subscription-order-handling.feature`: "A subscription stopped for non-payment is recorded as ended, not ended here" (g13) and "A subscription ended by a product's retirement respects the notice and refund minimums" (g14).
  - `product-launch-coordination.feature`: "Each area's confirmation means its minimum list is met" (g9).
  - `sales-readiness-confirmation.feature`: "Sales readiness is confirmed only when the sales minimum list is met" (g4).
  - In each matching contract, "No scenario yet." now names the scenario.
- **pt5-063 / X14 (side A):** in `knowledge-catalog/contracts/subscription-order-handling.md`, guarantee 13 now names the route: central billing sends "The end of a long-stopped subscription" to Customer success & accounts. The off-boarding carries billing's end date on the widened row 112, and `record-subscription-end` records that end and never ends the subscription again. In `tools/operations/subscription-order-handling.yaml`, `record-subscription-end` has the same change in its when_not_to_use, input note and open_note, and the old open question is replaced by the settled text. The event id `mgmt:event/non-payment-service-stop/subscription-ended` is kept as a Proposal; whether it is used is for Management to decide.
- **pt5-050 (B):** in `knowledge-catalog/contracts/contract-signature-routing.md`, the Related-capabilities row `requires` Delegated limits publication is removed and its removal noted. Open question 4 now says this is settled. The `requires` link to Signature routing stays.
- **pt5-025:** new draft cross-domain contract `knowledge-catalog/contracts/sales-customer-contracts-to-contract-support-customer-contract-approval.md` (`pt:catalog/contract/sales-customer-contracts-to-contract-support-customer-contract-approval`), on the existing row "contract drafts for deals". It is linked from the routing contract's output row and its Links section, and from the `contract-signature-routing.yaml` output note.
- **pt5-024:** new draft cross-domain contract `knowledge-catalog/contracts/marketing-to-product-roadmap-improvement-launch-review.md` (`pt:catalog/contract/marketing-to-product-roadmap-improvement-launch-review`). It is marked as needing `pt-product-evolution`'s agreement and is linked from `product-launch-coordination.md` (output row, Links, open question 4).
- **pt5-023 (this side):** `tools/operations/analytics-data-preparation.yaml` now has an `events:` entry that consumes `mgmt:event/billing-operations/billing-and-revenue-data-made-available` (cross_domain_contract `mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data`, operation `record-prepared-data`). Its input note and open question 3 of `contracts/analytics-data-preparation.md` now cite the contract and the event. The `personal_data` flag stays true until `bss-data-management-security` reviews it.
- **pt5-090 (E-05 A):** the legal question behind P-34, P-35 and P-36 is stated as open question 8 of `contracts/subscription-order-handling.md`, with a pointer in the tool design's open_questions. It is scoped to US and Canada federal law; states are parked (E-03).
- **pt5-018 / pt5-017:** descriptions written and marked `described: true` in `tools/permissions.yaml`: the four `marketing-material-compliance-check/*` permissions and `price-setting/request-pricing-advice`. In `tools/access-capabilities.yaml`, the `pt:access/price-setting` entry for request-pricing-advice now has a label and a description. No other TODO in these files belongs to Go-to-Market.

## Graph changes needed

- `ontologies/product-team/knowledge-graph/graph.yaml`: remove the edge `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication`. Keep `requires` `bss:capability/signature-routing` (pt5-050 B; ROUND-2-OUTCOME section 5 gives this to `context-map-cartographer`).
- Graph `Document` nodes for the two new contracts, if the steward's practice adds them. No source requires this.

## Error codes needed

None to retire, add or widen. The new contracts cite existing codes only: `pt.not-ready.customer-contract-approval-not-recorded`, `bss.not-ready.required-signature-result-not-on-record`, `pt.not-ready.launch-not-run` and `pt.not-ready.launch-review-not-recorded`.

## Context-map links implied

- pt5-063: row 112, Customer success & accounts → Pricing & subscriptions (Product Team, both ends), widened to carry billing's end date for a subscription central billing ended after non-payment. Label: "the end date of a subscription central billing has ended". This is for the cartographer.
- pt5-051: Product Evolution and Go-to-Market (Product Team) coupling is **Partnership**, in `domain-coupling.dot`. This is for the cartographer.
- pt5-025 and pt5-024 add no new row. They use "Sales & customer contracts | contract drafts for deals" (Product Team and Business Support maps) and "Product roadmap & improvement | Marketing (both ways)". Whether the first row's wording should name the approval is for the cartographer to decide.

## Other domains' files

- `ontologies/management/tools/operations/non-payment-service-stop.yaml` (`mgmt-finance-investor-relations`): reword the open question to "and passes it to the Product Team, whose `record-subscription-end` records it". Name both operations in full: `mgmt:operation/non-payment-service-stop/record-subscription-end` and `pt:operation/subscription-order-handling/record-subscription-end`. Also bring line 260 ("record-subscription-end ends it") into line with this: the Product Team operation records the end and does not end the subscription (X14 side A).
- `ontologies/product-team/tools/operations/customer-off-boarding.yaml` and `knowledge-catalog/contracts/customer-off-boarding.md` (`pt-customer-experience`): the off-boarding carries billing's end date to `record-subscription-end` on row 112 (pt5-063).
- Product roadmap & improvement side (`pt-product-evolution`): agree `marketing-to-product-roadmap-improvement-launch-review` and name its receiving operation (pt5-024).
- `bss-legal`: agree `sales-customer-contracts-to-contract-support-customer-contract-approval`, and say whether Signature routing reads the approval or an event carries it (pt5-025).

## W rows done and not done

- Done: pt5-020, pt5-023 (this side), pt5-024 (draft; agreement pending), pt5-025 (draft; `bss-legal`'s agreement pending), pt5-018 (Go-to-Market entries), and pt5-091 for my files. A grep of all 131 Go-to-Market capability, contract, specification and tool-design files found no human-team step sent "to The Board". Every match is a decision citation and is kept.
- Not mine: pt5-017 (generate_tools.py, run by the main session).

## Open points

- Guarantee 8 of `customer-terms-negotiation` still has no scenario, and no W row names it.
- pt5-087 and pt5-088 (E-03 parked; E-04 retry): the flags on `pt.undecided.customer-data-use-in-analysis` and `marketing-material-compliance-check` stay as they are.
- The event id `mgmt:event/non-payment-service-stop/subscription-ended` is still a Proposal for Management.
- The legal question in pt5-090 goes to `research-librarian` (E-05 A).

## Stage 2

Rows applied:
- pt5-024, from `apply/pt-product-evolution.md` (W rows): `pt-product-evolution` agrees with the launch-review contract as written. In `ontologies/product-team/knowledge-catalog/contracts/marketing-to-product-roadmap-improvement-launch-review.md`, the description and open question 1 now record the agreement; only the receiving operation is still open. In `contracts/product-launch-coordination.md`, the output row and open question 4 match (applied).

Rows not applied:
- `pt-product-evolution`'s Proposal that `record-prioritization-proposal` takes the launch review as a conditional input (not applied: it is a Proposal, needs a decision, and the file is Product Evolution's).
- pt5-025, from `apply/bss-legal.md`: Legal's side is done, but its note gives no explicit agreement to `sales-customer-contracts-to-contract-support-customer-contract-approval` and does not say whether an event or a record read carries the approval. The contract stays as it is, with open question 2 (not applied: no exact change named).
- No other row in `apply/` names a Go-to-Market file. The `billing-service-configuration` rows in `apply/mgmt-finance-investor-relations.md` are for Management's file of the same name, not mine.

Validators: `validate_tools.py` reports 4 errors, none in Go-to-Market files (break-glass-access-custody `reassign` verb and its permission, and quote-comparison, belong to other domains). `validate_catalog.py` reports 0 errors. No Go-to-Market warning.

Still needed from a steward:
- Product Team graph: `Document` nodes for the two new Go-to-Market contracts, only if the steward's practice adds them (steward left this open; no source requires it).
- `bss-legal` or the main session: the answer to pt5-025's event-or-record question, and Legal's explicit agreement.
