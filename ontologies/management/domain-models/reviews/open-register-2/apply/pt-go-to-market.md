---
id: mgmt:domain-model/review/open-register-2/apply/pt-go-to-market
status: draft
owner: Durion Product Team (Go-to-Market)
---

# Apply notes: pt-go-to-market

Items carried: pt2-003, pt2-007, pt2-028, pt2-030, pt2-032, pt2-034 (Go-to-Market named first in the final answer or the register row); mgmt2-010, mgmt2-058, bss2-026, bss2-027, pt2-019, pt2-023, bss2-021 (they change files Go-to-Market owns); W row pt2-035. Every file changed keeps `status: draft` and carries the source line for the item. Nothing was invented: the Proposals of pt2-030 (part 3), pt2-019 and pt2-032 are written as Proposals or as the consented wording, and pt2-021 (readiness criteria) stays parked as policy content.

## Changed

| Item | File | Change |
| --- | --- | --- |
| pt2-003 | `ontologies/product-team/knowledge-catalog/capabilities/product-launch-coordination.md` | Account executive removed from the contributing roles; its part in a launch is stated as the accountable role of `pt:capability/sales-readiness-confirmation`; "sales readiness sits with the Account executive (graph edge)" reworded. |
| pt2-003 | `ontologies/product-team/knowledge-catalog/contracts/product-launch-coordination.md` | Sales readiness input names `sales-readiness-confirmation`, owned by the Account executive, in place of "(graph edge)". |
| pt2-003 | `ontologies/product-team/knowledge-catalog/capabilities/sales-readiness-confirmation.md`, `.../contracts/sales-readiness-confirmation.md` | Role note says the older `relates_to` on Product launch coordination is removed. |
| pt2-007 | `ontologies/product-team/knowledge-catalog/capabilities/contract-signature-routing.md`, `.../contracts/contract-signature-routing.md` | States that the `parallel_with` edge to Signature routing is removed; only `requires` stands (the contract's Related capabilities row already said so). |
| bss2-026 | `contract-signature-routing` (entry, contract, specification, tool design) | New guarantee 7 and an error row: an unavailable listed signer is replaced by another holder on Governance's list; a decline on the merits, or no listed holder able to sign, returns the contract to the team with the reason (`bss.declined.within-limit-signature-declined`); never sent to Governance as above the limit; the team may revise and ask again. Two scenarios added. `record-signature-result` lists the code and guarantee 7; its open note is updated. Contract open question 3 records the settlement. |
| bss2-027 | `contract-signature-routing` (entry, contract, specification); `customer-contract-register` (entry, contract) | The signature record (who signed, when, under which signing-authority-register entry and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing`; the register keeps the contract and the fact and authority of signing. One scenario added; register open question 2 marked settled in part. |
| pt2-034 | `customer-contract-register` (entry, contract, tool design) | Chargeback request and evidence ride the existing two-way row Sales & customer contracts to the Management Team; "no context-map row" removed from inputs, outputs, open question 7 and `hand-over-chargeback-evidence`. Error row and tool-design use of `pt.undecided.chargeback-evidence-handover-not-agreed` removed. Role stays parked (pt2-072). |
| pt2-023 | `customer-contract-register` (entry, contract, tool design) | Go-to-Market's agreement to the row Sales & customer contracts to Customer support is recorded; "row to be added" removed (output row, open question 4, entry open question 7, `read-promised-service-levels` open note). |
| pt2-019 | `customer-contract-register` (entry, contract, tool design) | New output "A customer's notice contact" to Customer success & accounts, read for the delivery of an approved breach notice (consented Proposal of `pt-customer-experience`); added to `read-register-entry`. |
| pt2-028, mgmt2-010, mgmt2-058 | `price-setting` (entry, contract, tool design) | The request rides the existing two-way row "Requests for a price outside the team pricing limit; the answer back" to `mgmt:capability/above-limit-price-decision`; error row and tool-design use of `pt.undecided.price-request-to-governance-handover-not-agreed` removed; `request-price-outside-limit` closed (`open: false`, guarantees 1, 9, 10). Related capabilities gets `precedes` Above-limit price decision (only outside the limit; not `requires`). New guarantee 10: Pricing & subscriptions records no count of exceptions and owes no report. Entry Exceptions and open question 2 updated. |
| bss2-021 | `ontologies/product-team/knowledge-catalog/contracts/price-setting.md` | Input "Team P&L explained" includes the issued profit participation, as the reworded row carries it. |
| pt2-030 | `sales-readiness-confirmation` (entry, contract, specification, tool design) | Acceptance (configured, or returned with reasons; not a re-check of the price) is read from `pt:capability/billing-service-configuration`, which receives it on the row widened to two-way; tool input `from` changed to `pt:subdomain/pricing-subscriptions`. New input "Whether the launch sells" marked **Proposal** (part 3). Open questions: part 1 settled, part 2 parked as pt2-021 (P), part 3 a Proposal. One scenario added. |
| pt2-030 | `billing-service-configuration` (entry, contract, specification, tool design) | New input and output for the acceptance of the hand-over; new guarantee 6; new deterministic command `record-handover-acceptance` (secondary mode, no approval; errors `pt.not-found.billing-setup-not-found`); "no context-map row carries the hand-over" corrected to the existing row, widened to two-way. One scenario added. |
| pt2-030 | `ontologies/product-team/knowledge-catalog/capabilities/product-launch-coordination.md` | Proposal (part 3) noted: a launch "sells" is marked when this capability takes it in. |
| pt2-032 | `plan-and-subscription-design` (entry, contract, specification header, tool design) | SRE's confirmation input lists the consented fields (plan, per level: level, can be met, basis, approved or declined by the Site reliability engineer, date); reached through the `requires` edge, no new row; open questions closed. |
| pt2-035 | `billing-service-configuration` (entry title, contract title, specification Feature, tool-design header); `price-setting` (entry, contract, tool design); `plan-and-subscription-design` (entry, contract); `sales-readiness-confirmation` (contract, specification, tool design) | The old label "Billing service configuration (Product Team)" replaced by "Agreed price and plan handover" (id unchanged); the Management capability keeps its own name. |

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml`.

| Item | Change |
| --- | --- |
| pt2-003 | Remove the edge `pt:role/account-executive` `relates_to` `pt:capability/product-launch-coordination` (props.role "Sales readiness for the release"). The edge `pt:capability/sales-readiness-confirmation` `owned_by` `pt:role/account-executive` already exists. |
| pt2-007 | Remove the edge `pt:capability/contract-signature-routing` `parallel_with` `bss:capability/signature-routing` (props.basis "bss:journey/contract-request-to-signature stage 6"). The `requires` edge between the same two stays. |
| mgmt2-010 | Add the edge `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision`, props `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)"`, `condition: "Only for a price, credit or refund outside the team pricing limit; most prices never leave the team"`. Apply once if `mgmt-strategy-governance` lists the same edge. |
| pt2-035 | Relabel `pt:specification/billing-service-configuration` to "Agreed price and plan handover (specification)" and `pt:contract/billing-service-configuration` to "Agreed price and plan handover: capability contract" (ids unchanged). The capability node already carries the label. |

## Error codes needed

| Item | Code | Team file | What |
| --- | --- | --- | --- |
| bss2-026 | `bss.declined.within-limit-signature-declined` | Business Support `contracts/errors.md` | Used now by `pt:catalog/contract/contract-signature-routing` and `record-signature-result`. Meaning: a listed Contract support signer declines a within-limit contract on the merits, or no listed holder can sign; the contract is not signed and returns to the requesting team with the reason, never to Governance as above the limit; the team may revise and ask again. Defined by `bss-legal` (its Proposal); if not, the Business Support steward adds it with this meaning. |
| pt2-028 | `pt.undecided.price-request-to-governance-handover-not-agreed` | Product Team `contracts/errors.md` | Retire under the first-register mgmt-099 rule: no contract or tool design uses it now; keep the row, marked retired, replacement "none: the existing row Pricing & subscriptions to the Management Team carries the request (open register 2 pt2-028)". No competency question cites it. |
| pt2-034 | `pt.undecided.chargeback-evidence-handover-not-agreed` | Product Team `contracts/errors.md` | Retire under the same rule: no contract or tool design uses it now; replacement "none: the existing two-way row carries the request and the evidence (open register 2 pt2-034)". It is also cited in `decisions-steward-survey.md` (a record, not changed). No competency question cites it. |
| pt2-035 | `pt.not-ready.billing-handover-not-accepted`, `pt.not-permitted.billing-setup-sets-no-prices`, `pt.not-ready.plan-not-configured-in-billing` | Product Team `contracts/errors.md` | Wording only: their rows say "Billing service configuration" for the Product Team capability; read "Agreed price and plan handover" (for `plan-not-configured-in-billing`, check whether the Management capability is meant first). |

## Context-map links implied

| Item | Map | Row |
| --- | --- | --- |
| pt2-030 | Product Team (line 225) and Management (line 272) | Widen "Pricing & subscriptions: Agreed prices and plans for configuration in central billing, without re-checking the price" to **Two-way**, adding "the acceptance of the hand-over (configured, or returned with reasons) back", received by `pt:capability/billing-service-configuration`; the Management side names the Revenue collection & billing operations capability that sends it (`mgmt:capability/billing-service-configuration`, for `mgmt-finance-investor-relations` to confirm). Table and `.dot` in both maps. |
| pt2-034 | Management (line 273) | Name Sales & customer contracts as the Product Team subdomain on "Requests for chargeback evidence; the evidence back" (as `mgmt-finance-investor-relations` asked). No new row in the Product Team map. |
| pt2-028 | none | The existing rows (Product Team line 226; Management line 241) already carry it; no change. |
| pt2-023 | none | The row Sales & customer contracts to Customer support (Product Team line 114) stays as drawn. |

## Domain map

None.

## Other domains' files

| Item | File | Owner | Row |
| --- | --- | --- | --- |
| pt2-023 | `ontologies/product-team/knowledge-catalog/contracts/support-service-design.md`, `support-request-handling` entries and contracts, and `support-service-design` tool design | `pt-customer-experience` | Remove the "agreement of pt-go-to-market not recorded" statements and the use of `pt.undecided.promised-service-levels-to-customer-support-not-agreed`; Go-to-Market agrees to the row with no objection. Then the code is retired (and `bss.undecided.promised-service-levels-to-customer-support-not-agreed`, bss2-064, by `bss-service-management`). |
| pt2-034 | `ontologies/management/tools/operations/payment-dispute-handling.yaml` | `mgmt-finance-investor-relations` | Replace the stale code `mgmt.undecided.chargeback-evidence-route` and its open question with the existing row (Management line 273). |
| bss2-026, bss2-027 | `bss:capability/delegated-contract-signing` files | `bss-legal` | Keep the signature record there; the hand-back of a declined within-limit contract to the team with the reason. Go-to-Market's side is written to match. |
| pt2-035 | `ontologies/product-team/domain-models/capability-map.md`, `role-map.md`, `journey-map.md`, the catalog `index.md` files and `tools/lexicon.yaml` | generators | Regenerate (`generate_capability_maps.py`, `generate_catalog_index.py`, `generate_tools.py`) so the new label, the new operation `record-handover-acceptance` and its permission appear. Older review notes and competency questions that say "Billing service configuration" for the Product Team capability are left as records. |

## Open points

| Item | Point |
| --- | --- |
| pt2-030 | Part 2 (what else makes sales ready) is policy content parked as pt2-021 (P). Part 3 (when a launch "sells") is a Proposal only. No event or cross-domain contract is written for the widened row. |
| pt2-034 | The role that supplies chargeback evidence stays a role question (pt2-072, R). |
| bss2-026 | Who is on Governance's list of delegated signatories is Governance's register and a role question. |
| bss2-027 | How long the signature record is kept is set by Records management & retention (policy content). |
| pt2-019 | What an entry in the register holds otherwise (open question 1) is still open; who tells individuals under a business customer's contract waits on evidence (pt2-020, E). |
| mgmt2-058 | The value of the team pricing limit stays open (mgmt-101, P). |
| pt2-028 | No cross-domain contract or event is written for the price-request row. |
