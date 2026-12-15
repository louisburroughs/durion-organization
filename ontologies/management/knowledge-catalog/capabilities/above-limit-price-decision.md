---
id: mgmt:catalog/capability/above-limit-price-decision
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/above-limit-price-decision]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Is there a separate delegated limit for service credits and refunds?")
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams to Governance)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - mgmt:catalog/capability/delegated-limit-setting
  - mgmt:catalog/capability/above-limit-contract-signature
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 24)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-010)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-058)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-028)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-025, mgmt3-047, P-31, P-63, P-64, R-31)
---

# Above-limit price decision

Decides a request from a team for a price, or a service credit or refund, above the team pricing limit: it approves that one price, credit or refund as a recorded exception, or declines it. (Proposed by open register item pt-022; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) It is the counterpart of [Above-limit contract signature](above-limit-contract-signature.md) for a price. The limit itself is set in [Delegated limit setting](delegated-limit-setting.md) and is not changed here.

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 24).

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`), as for above-limit contract signature (same reasoning; confirmed by The Board, point 24, and again by R-31, 10 December 2026: the CEO decides).
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`), who records the exception and returns it to the team (The Board, R-31).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason (*Proposal*): AI checks the request against the limit; an accountable person decides.

## Starts when

A team sends a request for a price, credit or refund above the team pricing limit (Product Team: Go-to-Market 7). The request is sent by `pt:capability/price-setting` in Pricing & subscriptions, on the existing two-way row "Requests for a price outside the team pricing limit; the answer back" (Product Team context map, Pricing & subscriptions to the Management Team; Management context map, Product Teams to Governance); no other row carries it (open register 2, pt2-028). Price setting `precedes` this capability, only for a price, credit or refund outside the team pricing limit: most prices never leave the team (mgmt2-010). A service credit or refund above the limit may also come from Customer success & accounts, sent by `pt:capability/service-credit-and-refund-decisions` (Go-to-Market 7; Q-093, confirmed by The Board in the second confirmation cycle), on its own row, to be drawn; Revenue collection & billing operations applies it once the recorded exception exists. That request is sent by `pt:operation/service-credit-and-refund-decisions/request-above-limit-credit-or-refund`, and the answer comes from Governance as one event, `mgmt:event/above-limit-price-decision/price-exception-decided`, for approved or declined, consumed by `approve-credit-or-refund-decision`; the recorded exception goes to Revenue collection with the credit or refund on the existing contract, and nothing goes from here straight to refund and credit issuance (open register 3, pt3-025 and mgmt3-047). A credit or refund is measured against the limit as the 12-month total of discretionary credits and refunds to the same customer; credits promised in the signed contract do not count (The Board, P-64). A negotiated discount counts as price (P-63).

## Ends when

The request is approved as a recorded exception, or declined with reasons, and the answer is returned to the team.

## Exceptions

Settled by the open register (9 December 2026, pt-022):

- Governance's answer approves that one price (or credit or refund) as a recorded exception and does not change the team pricing limit.
- A change of the limit is a separate act under reserved authority (`mgmt:capability/delegated-limit-setting`), published through `bss:capability/delegated-limits-publication`; after it prices are re-checked.
- Service credits and refunds fall under the team pricing limit; a credit above it comes here.

Settled by open register 2 (10 December 2026, mgmt2-058):

- No separate count of exceptions to the team pricing limit is recorded. Each above-limit price decision is already a recorded exception here, and stage 1 of `mgmt:journey/delegated-limit-setting` ("Collection of evidence on current limits") reads the number of exceptions from these records as evidence that a limit may no longer fit (*Proposal* of `mgmt-strategy-governance`, carried in the final answer). Pricing & subscriptions records no count and owes no report.

Set by The Board as draft policy content (10 December 2026, P-31; the percentages are `mgmt-strategy-governance`'s proposal, with no stated source): the team pricing limit is a discount up to 20% off the published price, and a credit or refund up to one month's fees; the Management Team sets an upper dollar cap at the first operating budget (The Board, K-18, 10 December 2026: not the board, as P-31 first said).

Not settled; each is an open question:

- The upper dollar cap (set by the Management Team at the first operating budget; K-18, 10 December 2026), and publication of the limit in the service catalog.
- What happens to the team's running commitments when the limit later changes.

## Rules it depends on

- Management domain map, Decisions from review (Strategy & Governance 5): only three limits exist, credits and refunds under team pricing.
- Agreement of `pt-go-to-market` is given; `bss-service-management` gave no round 2 response on this item (FINAL-SET).

## Used by

- Per the graph: `pt:capability/price-setting` `precedes` it, with the condition "only for a price, credit or refund outside the team pricing limit" (open register 2, mgmt2-010; basis FINAL-SET pt-022). `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 4, on the branch `above-limit-price` only, where the price is outside the team's pricing limit; it rejoins at stage 5 (The Board, D-13, 10 December 2026).
- Its records of exceptions are read at stage 1 of `mgmt:journey/delegated-limit-setting` (mgmt2-058).

## Specification

[`../specifications/above-limit-price-decision.feature`](../specifications/above-limit-price-decision.feature)

## Contract

[`../contracts/above-limit-price-decision.md`](../contracts/above-limit-price-decision.md) (draft)

## Open questions

1. *Settled* (9 December 2026, CONFIRMATIONS point 24): the accountable role is the Chief executive officer (a candidate role).
2. *Settled* (10 December 2026, open register 2, mgmt2-058): no separate count is recorded; stage 1 of `mgmt:journey/delegated-limit-setting` reads the number of exceptions from this capability's records.
3. *Draft value set* (The Board, P-31): see Exceptions. The upper dollar cap is still to be set at the first operating budget.
