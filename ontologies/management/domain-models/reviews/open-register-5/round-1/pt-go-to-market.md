---
id: mgmt:domain-model/review/open-register-5/round-1/pt-go-to-market
status: draft
owner: Product Team, Go-to-Market
---

# Fifth open register, round 1: pt-go-to-market

Two rows in the README name this agent as an owning agent, and both are T rows. No P row or R row names it. bss5-046 mentions `pt-go-to-market` in its item text, but its owning agent is `bss-legal`, so it is not answered here.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| pt5-050 | Answer | **B: remove the edge** `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication` from the Product Team graph (`product-team/knowledge-graph/graph.yaml`, the edge whose basis is "contract-signature-routing precondition 2"). Keep the edge `pt:capability/contract-signature-routing` `requires` `bss:capability/signature-routing`. In the Product Team contract `contract-signature-routing.md`, change the "Relations" row for Delegated limits publication to "removed (pt5-050)" and close the matching part of open question 4. In the capability entry, change precondition wording that still reads "the limit has been published" to point at the one check. Do not add an edge to a "standard terms publication" capability: no such capability exists in any graph. | (1) Since C-01 (11 December 2026) the Product Team routing tests no value of a customer contract, and since conflict 10 it has no check of its own. It calls the one check in `bss:capability/signature-routing`, and that capability already `requires` `bss:capability/delegated-limits-publication` (Business Support contract `signature-routing.md`, relations table). So the need is met through that edge. (2) The edge's stated basis, precondition 2 of the Product Team contract, now reads "the team's own approval is on record ... and the one check has returned its result". It no longer mentions a published limit. (3) The signatory list does not come from Delegated limits publication: that capability publishes the outside-buying, signature and team pricing limits. The list is Governance's `mgmt:capability/signing-authority-register`, which Business Support's Signature routing and Delegated contract signing read. The routing therefore does not need the edge to get the list. (4) Where the published standard terms that P-62's check uses are kept is not stated anywhere. That gap belongs to Signature routing's inputs (`bss-legal`), not to this edge. | `bss-legal` (named in the row); `context-map-cartographer` for the graph edit |
| pt5-063 | Answer | **Through the off-boarding, not a direct event from billing.** Path: (1) Revenue collection & billing operations ends the stopped subscription after P-34's period. It sends its existing output "The end of a long-stopped subscription" to Customer success & accounts (Management contract `non-payment-service-stop.md`, outputs). **Proposal:** `mgmt-finance-investor-relations` defines this as the event `mgmt:event/non-payment-service-stop/subscription-ended` (emits; counterpart `pt:subdomain/customer-success-accounts`). (2) Customer success & accounts off-boards the customer. The off-boarding reaches `record-subscription-end` on the widened row 112 (pt3-048), as every off-boarding already does. (3) `record-subscription-end` records the subscription as ended, with the end date billing set. It sends no billing data back to Revenue collection & billing operations for this case, because billing already ended the subscription. **Proposal, wording for `subscription-order-handling.yaml`:** add to `when_to_use`: "or when an off-boarding follows the end of a subscription that central billing ended after a stop for non-payment; it records that end and does not end it again". Add to the input `note`: "For a non-payment end, the off-boarding carries the end date set by Revenue collection & billing operations". Add to the "Billing data" output a note: "not emitted for an end that central billing made". Keep `when_not_to_use` as it stands. | This keeps one way in for every subscription end (row 112), and guarantee 13 already says the end is recorded "only once Revenue collection & billing operations has ended it". Finance & Investor Relations 6 orders the steps as billing ends the subscription, then Customer success & accounts off-boards, so no second row is needed. Option rejected: a direct event or read from billing to Pricing & subscriptions. It would add a context-map row, and the record could show an end before the customer is off-boarded. | `mgmt-finance-investor-relations` (the event and its context-map row to Customer success & accounts, which the Management file already lists as missing); `pt-customer-experience` (the off-boarding carries the end date) |

## P rows

None names this agent.

## R rows

None names this agent.

## Cross-team conflicts

- **pt5-063, wording.** The open question in `management/tools/operations/non-payment-service-stop.yaml` says a long-stopped subscription ends "and `record-subscription-end` ends it" (mgmt-040). The Product Team operation's `when_not_to_use` and guarantee 13 of `subscription-order-handling.md` say instead that central billing ends a stopped subscription and order handling only records the end. This answer follows the Product Team wording, in which order handling records the end and billing makes it. `mgmt-finance-investor-relations` should confirm, but it is not resolved here.
