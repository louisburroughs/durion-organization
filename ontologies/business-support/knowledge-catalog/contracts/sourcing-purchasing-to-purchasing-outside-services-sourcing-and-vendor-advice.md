---
id: bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
status: accepted
steward: bss:role/sourcing-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/sourcing-purchasing
  to: pt:subdomain/purchasing-outside-services
  carries: "sourcing and vendor advice"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/sourcing-purchasing
  - pt:subdomain/purchasing-outside-services
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/budget-and-limit-guidance
  - bss:catalog/specification/budget-and-limit-guidance
  - bss:catalog/contract/budget-and-limit-guidance
  - bss:catalog/policy/procurement-advice-is-advisory
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-052)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-020)
  - ontologies/management/domain-models/decisions-steward-survey.md (D-07, R-31)
---

# Sourcing & purchasing advice to Purchasing & outside services, sourcing and vendor advice: cross-domain contract

Promises a Product Team that asks for it advice on what to buy and how, handed over for the team to decide; the team places its own orders. Written for the journey *Setting the team's operating budget*, so it covers budget and limit guidance only; the rest of what crosses the link (sourcing options, quote comparison, vendor advice) is outside this slice and marked Open.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Sourcing & purchasing advice | sourcing and vendor advice; the team's optional request for budget and limit guidance, with its planned buying and, only if it chooses, its budget line and amount (fourth open register, pt4-052) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Purchasing & outside services | sourcing and vendor advice; the team's optional request for budget and limit guidance, with its planned buying and, only if it chooses, its budget line and amount (fourth open register, pt4-052) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree: both show the row two-way, the team's optional request travelling in (fourth open register pt4-052).

## Owner

Sourcing & purchasing advice (Business Support Team, Procurement Advisory) owns the advice. Purchasing & outside services (Product Team, Finance) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.) The purchase, the order and the vendor relationship are the team's (domain map, Procurement Advisory).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Budget and limit guidance | How the team's planned buying fits within its budget and within the published outside-buying limits; when it does not fit the budget, a pointer to Financial Advisory's alternatives; when it is above a limit, a pointer to the Management Team's Above-limit purchase decision (D-07, R-31) | no | When the team has asked and stated its planned buying (capability contract, preconditions 1 and 2) |
| *Proposed.* Sourcing options, quote comparison and other sourcing advice | Open: their capability entries are accepted; their part of this contract is not written | Open | Open |
| *Proposed.* Vendor advice | Open: the row names it, and it sits in Vendor management advice, a different subdomain from the one on this row; supplier-risk guidance and the checklist cross on the row "Vendor management advice" instead (Open question 2) | Open | Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A request for the advice | That the team wants it. For budget and limit guidance it is sent by `pt:operation/product-purchasing/request-budget-and-limit-guidance` as `pt:event/product-purchasing/budget-and-limit-guidance-request`, consumed on `bss:operation/budget-and-limit-guidance/check-fit-within-budget-and-limits` (pt4-052) | no | Only when the team wants the advice; nothing requires a team to ask, and the request is never a precondition of the team's own purchase-fit check |
| The team's planned buying | What the team plans to buy from outside and what it expects it to cost | *Proposed:* no. Whether a planned purchase can name an outside provider who is one person is not recorded (Open question 4) | For budget and limit guidance |
| The team's budget | Only the budget line and amount the team chooses to share with its request; nothing of it passes automatically from Pricing, budgeting & expense advisory (third open register bss3-034) | no (subject to that contract's open question 4) | When the team shares it; otherwise the budget part is "not given, values missing" |

## Permitted interactions

This is a **service** the team requests. It is never a routine approval gate: "Advice and guidance only. Product Teams place their own orders and manage their own vendors within their limits." (Business Support domain map, Scope decisions, "Procurement").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Purchasing & outside services (Product Team) | Ask for the advice, or not; decide what to buy; place its own orders and manage its own vendors within its limits, whatever the advice says | Go beyond the limits the Management Team sets on the strength of the advice |
| Sourcing & purchasing advice | Give advice and guidance; state the outside-buying limits as the service catalog publishes them; point to Financial Advisory's alternatives when the buying does not fit the budget | Place an order, pay, or choose a vendor for the team; approve or refuse a purchase; set, change or waive a limit; charge the team for the advice |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Advice (as opposed to approval) | bss | Governs both sides |
| Delegated limits | mgmt | "set by the Management Team and published by Business Support in the service catalog. Their values are not yet defined." The outside-buying limits are one of the three kinds |
| Service catalog | bss | Where the limits are published |
| *Proposed.* Operating budget | pt | The row "team budgets" does not say whether the team's budget here is the operating budget |
| Plan that does not fit | bss | It names a purchase |
| Budget and limit guidance | bss | In the glossary |
| *Proposed.* Planned buying | bss | In the glossary (proposed name) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The team asks without stating what it plans to buy | `bss.not-ready.planned-buying-not-stated` | States the planned buying, then asks again |

Limits with no values are not an error: the guidance on the limits is recorded as "not given, values missing" and the journey goes on (Procurement Advisory 2).

## Links

- Capability contracts on each side: [`budget-and-limit-guidance.md`](budget-and-limit-guidance.md). Product Team side: [`product-purchasing.md`](../../../product-team/knowledge-catalog/contracts/product-purchasing.md) (the request for budget and limit guidance); [`team-vendor-management.md`](../../../product-team/knowledge-catalog/contracts/team-vendor-management.md) and [`team-vendor-exit-planning.md`](../../../product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md) (vendor advice).
- Specifications: [`../specifications/budget-and-limit-guidance.feature`](../specifications/budget-and-limit-guidance.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, Scope decisions, "Procurement", "Funding" and "Buying services from outside"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?" and "Who buys, and who advises?"

## Open questions

1. Settled (fourth open register pt4-052, by consent): the team's request and its planned buying travel the other way on `pt:operation/product-purchasing/request-budget-and-limit-guidance`, optional and never a precondition of `check-purchase-fit`; the row becomes two-way in both maps (cartographer). Planned buying above a limit is no longer an error here: the guidance points to the route (D-07, R-31; bss4-020).
2. The row carries "vendor advice" but names only Sourcing & purchasing advice on the Business Support side. Vendor management advice has one row of its own to a Product Team, "Vendor management advice", for supplier-risk guidance and the checklist only (open register bss-022), realized by [`vendor-management-to-purchasing-outside-services-vendor-management-advice.md`](vendor-management-to-purchasing-outside-services-vendor-management-advice.md) (second open register bss2-051); this row is left as it is. Which subdomain owns the rest of the "vendor advice" part of this contract is not recorded.
3. In *Setting the team's operating budget* the guidance serves the budget, which is drafted in Team budget & P&L; this row lands in Purchasing & outside services. Whether the guidance reaches the budget only through the team's own link "spend within budget", or needs a row of its own, is not recorded. Needs agreement from `pt-finance`.
4. Whether a planned purchase can name an individual; if so, what is required is personal data.
5. Sourcing options, quote comparison, purchase requirements and vendor advice cross the same link (their entries name this row); their part of the contract is not written.
6. Whether the Technical Team's or Business Support's own buying is advised over a link like this one is not recorded; neither map has such a row.
