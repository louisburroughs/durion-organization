---
id: mgmt:catalog/capability/above-limit-purchase-decision
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/above-limit-purchase-decision]
sources:
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams to Governance, row 293)
  - ontologies/product-team/domain-models/context-map.md (Management Team, Purchasing & outside services, "Above-limit purchases for decision and signature; the signature result back")
  - mgmt:catalog/capability/above-limit-price-decision
  - mgmt:catalog/capability/delegated-limit-setting
  - mgmt:catalog/contract/team-purchase-payment
---

# Above-limit purchase decision

Decides a team's request to buy something above the outside-buying limit: it approves that one purchase as a recorded exception, or declines it, and never changes the limit. (Proposed by `mgmt-strategy-governance` under Q-024 and added by The Board's answer C-15 in the second confirmation cycle, 10 December 2026; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) It is shaped like [Above-limit price decision](above-limit-price-decision.md), its counterpart for the team pricing limit; contracts above the signature limit stay with [Above-limit contract signature](above-limit-contract-signature.md). The limit itself is set in [Delegated limit setting](delegated-limit-setting.md) and is not changed here. Of the three limits (Strategy & Governance 5), each now has its own above-limit capability.

## Roles

Named by The Board (R-31, 10 December 2026; mgmt3-108, mgmt3-109):

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`), who decides.
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`), who records the exception and returns it to the team.

The graph has no `owned_by` edge for this capability yet; it is listed for the steward.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason (*Proposal*, as for the above-limit price decision): AI checks the request against the published limit and prepares it; an accountable person decides.

## Starts when

A team plans a purchase above the outside-buying limit and asks the Management Team to decide it ("above a limit the team may plan the item but the Management Team decides it, as for signature": Product Team Finance 11). The request comes from the team's Purchasing & outside services on the existing two-way row "Above-limit purchases for decision and signature; the signature result back" (Product Team context map; Management context map row 293, "above-limit purchases ... in; ... the answer ... back").

## Ends when

The purchase is approved as a recorded exception for that one purchase, or declined with reasons, and the answer is returned to the team. The team then passes the purchase to Payables with the recorded decision (`mgmt:capability/team-purchase-payment`, input "The Management Team's recorded decision on an above-limit purchase"); the decision does not go to Payables straight from Governance.

## Exceptions

Settled by The Board's answer C-15 and the agreed wording of Q-024 (second confirmation cycle, 10 December 2026):

- An approval is a recorded exception for that one purchase; the outside-buying limit is unchanged. A change of the limit is a separate act in Delegated limit setting, published through `bss:capability/delegated-limits-publication`.
- A purchase within the limit is not decided here: it stays the team's own.
- Payables never weighs the purchase itself; it pays an above-limit purchase only when the recorded decision comes with it (`mgmt.not-ready.above-limit-purchase-not-decided`, Payables' code).
- If the purchase also needs a contract above the signature limit, signing stays with Above-limit contract signature.

Not settled; each is an open question:

- The value of the outside-buying limit (policy content).
- The accountable role (role question).
- Whether the exceptions recorded here are read as evidence when the limit is reviewed, as the price exceptions are (mgmt2-058); no decision says so.

## Rules it depends on

- Management domain map, Decisions from review (Strategy & Governance 5): only three limits exist, set in Governance.
- Product Team Finance 11: above a limit the team may plan the item but the Management Team decides it.

## Used by

- `pt:journey/product-purchase-to-payment` (*Buying for the product, from need to payment*), stage 4, on the branch `above-limit-purchase` only, where the purchase is above the outside-buying limit; it rejoins at stage 5 (The Board, D-07, 10 December 2026). The typed edge `pt:capability/product-purchasing` `precedes` this capability, only above the outside-buying limit, is in the Product Team graph (The Board, D-06).

## Specification

[`../specifications/above-limit-purchase-decision.feature`](../specifications/above-limit-purchase-decision.feature)

## Contract

[`../contracts/above-limit-purchase-decision.md`](../contracts/above-limit-purchase-decision.md) (draft)

## Open questions

1. The accountable role (Management domain map, open question 13).
2. The value of the outside-buying limit.
3. Whether a typed edge from the team's purchasing capability is drawn (`pt-finance`'s Proposal), and whether one from `team-purchase-payment` is (`mgmt-finance-investor-relations` lists it, draws none).
4. Whether the recorded exceptions count as evidence for reviewing the limit.
