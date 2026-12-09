---
id: mgmt:catalog/capability/above-limit-price-decision
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/above-limit-price-decision]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Is there a separate delegated limit for service credits and refunds?")
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams to Governance)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - mgmt:catalog/capability/delegated-limit-setting
  - mgmt:catalog/capability/above-limit-contract-signature
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 24)
---

# Above-limit price decision

Decides a request from a team for a price, or a service credit or refund, above the team pricing limit: it approves that one price, credit or refund as a recorded exception, or declines it. (Proposed by open register item pt-022; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) It is the counterpart of [Above-limit contract signature](above-limit-contract-signature.md) for a price. The limit itself is set in [Delegated limit setting](delegated-limit-setting.md) and is not changed here.

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 24).

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`), as for above-limit contract signature (same reasoning; confirmed by The Board, point 24).
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`), for the record of the exception.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason (*Proposal*): AI checks the request against the limit; an accountable person decides.

## Starts when

A team sends a request for a price, credit or refund above the team pricing limit (Product Team: Go-to-Market 7; the row from Sales & customer contracts to Governance).

## Ends when

The request is approved as a recorded exception, or declined with reasons, and the answer is returned to the team.

## Exceptions

Settled by the open register (9 December 2026, pt-022):

- Governance's answer approves that one price (or credit or refund) as a recorded exception and does not change the team pricing limit.
- A change of the limit is a separate act under reserved authority (`mgmt:capability/delegated-limit-setting`), published through `bss:capability/delegated-limits-publication`; after it prices are re-checked.
- Service credits and refunds fall under the team pricing limit; a credit above it comes here.

Not settled; each is an open question:

- The value of the limit (policy content, mgmt-101).
- What happens to the team's running commitments when the limit later changes.

## Rules it depends on

- Management domain map, Decisions from review (Strategy & Governance 5): only three limits exist, credits and refunds under team pricing.
- Agreement of `pt-go-to-market` is given; `bss-service-management` gave no round 2 response on this item (FINAL-SET).

## Used by

- Per the graph, to be placed: the Product Team's price request (`pt:capability/price-setting`) is its source. No journey stage is placed here yet.

## Specification

[`../specifications/above-limit-price-decision.feature`](../specifications/above-limit-price-decision.feature)

## Contract

[`../contracts/above-limit-price-decision.md`](../contracts/above-limit-price-decision.md) (draft)

## Open questions

1. The accountable role (a role question, parked).
2. Whether a recorded count of exceptions is an input to the next review of the limit (round 1 proposal, not in the final answer).
3. The value of the team pricing limit.
