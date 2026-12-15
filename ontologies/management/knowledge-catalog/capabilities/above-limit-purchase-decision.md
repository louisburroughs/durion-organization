---
id: mgmt:catalog/capability/above-limit-purchase-decision
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-029, mgmt3-062, pt3-031, A11, P-05, P-07, P-31, R-31)
---

# Above-limit purchase decision

Decides a team's request to buy something above the outside-buying limit: it approves that one purchase as a recorded exception, or declines it, and never changes the limit. (Proposed by `mgmt-strategy-governance` under Q-024 and added by The Board's answer C-15 in the second confirmation cycle, 10 December 2026; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) It is shaped like [Above-limit price decision](above-limit-price-decision.md), its counterpart for the team pricing limit; contracts above the signature limit stay with [Above-limit contract signature](above-limit-contract-signature.md). The limit itself is set in [Delegated limit setting](delegated-limit-setting.md) and is not changed here. Of the three limits (Strategy & Governance 5), each now has its own above-limit capability.

## Roles

Named by The Board (R-31, 10 December 2026; mgmt3-108, mgmt3-109):

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`), who decides.
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`), who records the exception and returns it to the team.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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

Settled in the third open register (10 December 2026):

- **Evidence for the limit's review** (mgmt3-062): purchase exceptions are evidence for reviewing the outside-buying limit, read as a count and a reason at the limit's review in Delegated limit setting; they never change a limit on their own.
- **Payables** (mgmt3-029): `mgmt:capability/team-purchase-payment` `requires` this capability, only above the outside-buying limit; the decision comes with the purchase from Purchasing & outside services.
- **The row** (pt3-031, conflict A11): the Product Team row reads "Above-limit purchases for decision and signature; the decision (a recorded exception, or declined with reasons) and the signature result back", two-way, matching the Management mirror.
- **The limit's draft value** (The Board, P-31; the percentage is `mgmt-strategy-governance`'s proposal, with no stated source): one purchase up to 10% of the team's approved yearly budget; the Management Team sets an upper dollar cap at the first operating budget (The Board, K-18, 10 December 2026: not the board, as P-31 first said). Business Support buying outside help or an outside training programme has no separate limit and uses this one (P-05); a Product Team's own AI model provider account also falls under it (P-07).

Not settled; each is an open question:

- The upper dollar cap, and publication of the limit in the service catalog.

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

1. *Settled* (The Board, R-31): the CEO decides; the Corporate secretary records and returns.
2. *Draft value set* (P-31); the upper dollar cap is still to be set.
3. *Settled*: `pt:capability/product-purchasing` `precedes` this capability (D-06, in the Product Team graph); `team-purchase-payment` `requires` it above the limit (mgmt3-029, listed for the graph).
4. *Settled* (mgmt3-062): yes, as a count and a reason at the limit's review. The optional edge `above-limit-purchase-decision` `precedes` `delegated-limit-setting` (condition "at the limit's review") was accepted "with or without"; it is listed for the graph as optional.
