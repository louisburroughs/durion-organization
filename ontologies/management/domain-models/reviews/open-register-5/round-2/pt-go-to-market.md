---
id: mgmt:review/open-register-5-round-2/pt-go-to-market
status: draft
owner: Product Team
---

# Round 2: pt-go-to-market

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| pt5-050 | Can live with | B: remove the edge `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication`; keep `requires` `bss:capability/signature-routing`. | This is my round-1 answer, and `bss-legal` gives the same one. Since C-01 and conflict 10 the Product Team routing has no check of its own and checks no value. It calls the one check in `bss:capability/signature-routing`, which already `requires` `delegated-limits-publication`. |
| pt5-051 | Can live with (Go-to-Market pair only); stand aside on the other two pairs | **Proposal:** Product Evolution ↔ Go-to-Market: **Partnership**. Why: "The roadmap sets what is released and when; launch reviews and market studies feed back into the roadmap and into proposals." I can also live with **Customer–supplier, Product Evolution → Go-to-Market**. | The existing links run both ways: Product roadmap & improvement ↔ Marketing (launch hand-over and launch review, pt3-048), and Marketing → New product & ontology proposals (market study, Product Evolution decision 9). Partnership matches how the map already draws Product Evolution ↔ Product Development. The pairs with Customer Experience and Product Development belong to those domains' agents, and `context-map-cartographer` owns the drawing. |
| pt5-063 | Can live with | The path through off-boarding: billing ends the subscription and sends **Proposal** `mgmt:event/non-payment-service-stop/subscription-ended` to Customer success & accounts. The off-boarding reaches `record-subscription-end` on the widened row 112, and that operation records the end without ending it again. | `mgmt-finance-investor-relations` gives the same path, so the two answers differ only in wording. The event name and its contract are Management's to define. My round-1 wording for `subscription-order-handling.yaml` stays a Proposal. |
| X14 | Can live with | **A:** central billing ends the subscription; `record-subscription-end` records the end. | Side A matches `when_not_to_use` and guarantee 13 of `subscription-order-handling.md`, and the pt5-063 path that both answering agents gave. The Management open question in `non-payment-service-stop.yaml` should be reworded to match. That rewording is `mgmt-finance-investor-relations`'s to make. I could live with B only if Management decided that order handling, not billing, makes the end, and P-34's billing ownership was changed to match. |

## Cross-team conflicts

- X14 (already reported): the wording of the Management open question in `management/tools/operations/non-payment-service-stop.yaml` ("`record-subscription-end` ends it") still contradicts the Product Team operation. I am not resolving it here; `mgmt-finance-investor-relations` owns that wording.
