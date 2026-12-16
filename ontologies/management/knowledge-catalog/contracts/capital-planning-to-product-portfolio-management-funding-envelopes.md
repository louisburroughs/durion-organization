---
id: mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/capital-planning
  to: mgmt:subdomain/product-portfolio-management
  carries: "The funding envelope for the portfolio: the capital available for ventures and any conditions on its use; Capital planning's part in the answer on a team's funding request"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/capital-planning
  - mgmt:subdomain/product-portfolio-management
  - mgmt:capability/capital-allocation
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to Product portfolio management and the opposite row; section 2, Strategy & Governance to Finance & Investor Relations)
  - ontologies/management/domain-models/domain-map.md (Capital planning row; Decisions from review, "Where does product portfolio management sit?")
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/specification/capital-allocation
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 9)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C39; C-08, P-36)
---

# Funding envelopes: cross-domain contract

Capital planning makes known to Product portfolio management the funding envelope set for the whole portfolio (the capital available for ventures and any conditions on its use), within which Product portfolio management sets each venture's envelope at the investment decision (C-08, fourth open register, 11 December 2026, draft), so that the product portfolio is shaped within the money available. It promises nothing about any product decision.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Capital planning | Product portfolio management | The funding envelope for the portfolio: the capital available for ventures and any conditions on its use; Capital planning's part in the answer on a team's funding request | The portfolio is shaped within the money available (open register 2, CONFIRMATIONS point 9, 10 December 2026) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. The opposite row (Product portfolio management to Capital planning, "Investment cases for products and teams") is a separate link, owned by Product portfolio management. Section 2 of the same map sets the pattern between the two domains: customer–supplier, with an anti-corruption layer in Finance.

## Owner

Capital planning subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of a funding envelope. Product portfolio management (Strategy & Governance domain) is its customer, and owns the investment case and every portfolio decision. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/capital-allocation`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The funding envelope for the portfolio | Funding envelope: the capital available for ventures and any conditions on its use (C-08) | no | When the capital allocation is decided (capability contract, guarantees 1, 2 and 5) |
| *Proposed:* notice that an envelope has changed, been released or been transferred | A change to an envelope already made known | no | Open (open question 2) |
| Capital planning's part in the answer on a team's funding request | Whether, and how much, the funding envelopes allow for the request; event `mgmt:event/capital-allocation/funding-request-part-given` (draft name, Confirmation 17), consumed by `mgmt:operation/investment-case-management/record-funding-request-decision` | no | When Product portfolio management passes on a team's funding request (Confirmation 9, 10 December 2026) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The investment case for each product and team | The one published message: product, outcome, capacity, cost, timing | no | Before an envelope is set (capability contract, precondition 2). It travels on the opposite link |
| A team's funding request, passed on | The need, its cost and any shortfall against the agreed budget, as Product portfolio management received it from the team (Product Team Finance 9) | no | Before Capital planning gives its part (Confirmation 9). It travels on the opposite link; no event carries it yet |

No fact about a person crosses this link: an investment case asks for capacity, never for named people.

## Permitted interactions

Kind of interface: an agreed, published message between two domains of one team (context map, section 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Capital planning | Set and make known the funding envelope for the portfolio and its conditions | Set a venture's own envelope (amount, time box and milestones: Product portfolio management, C-08, P-56); change an investment case, or shape a product decision through its financial models (context map, section 2) |
| Capital planning | | Set an envelope for the corporation's own capital spending (`mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`) |
| Capital planning | Give its part in the answer on a team's funding request | Decide the request, or send anything to the team (Confirmation 9: Product portfolio management answers, with Capital planning) |
| Product portfolio management | Set each venture's envelope within the portfolio envelope at the investment decision (C-08, P-56); shape the portfolio within it; ask for funding through an investment case; bring back to Capital planning first a venture envelope that would go beyond the portfolio envelope or its conditions (C-08) | Set a venture envelope beyond the portfolio envelope or its conditions without first coming back to Capital planning; Ask for funding by any other route than the investment case (context map, section 2: "one published investment case") |
| Product portfolio management | | Use "portfolio" in a financial sense on this link: it means the product portfolio (context map, section 2) |

Whether Product portfolio management may question or return an envelope, and what then happens, is Open (open question 3).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Funding envelope | none | Used in both maps and the graph; in no glossary (reported for the Management glossary) |
| Investment case | none | Owned by Product portfolio management; in no glossary (reported for the Management glossary) |
| Portfolio | CLAUDE.md conventions | Always the product portfolio; financial holdings are "investments" or "capital" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No investment case has been received for a product or team | `mgmt.not-ready.investment-case-not-received` | Product portfolio management sends the investment case |
| Envelopes are asked for before the allocation is decided | `mgmt.not-ready.capital-allocation-not-decided` | Wait for the decision |
| An envelope is asked for a product or team that has none | `mgmt.not-found.funding-envelope-not-set` | Check whether an investment case exists for it |
| *Proposed.* An envelope has to change between planning rounds | `mgmt.undecided.funding-envelope-change-between-rounds` | Stop and raise the open question |

## Links

- Capability contracts on each side: Capital planning: [`capital-allocation`](capital-allocation.md). Product portfolio management: [`investment-case-management`](investment-case-management.md); opposite link: [`product-portfolio-management-to-capital-planning-investment-cases`](product-portfolio-management-to-capital-planning-investment-cases.md).
- Specifications: [`../specifications/capital-allocation.feature`](../specifications/capital-allocation.feature)
- Rules: [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Management domain map, Decisions from review, "Where does product portfolio management sit?" ("Its link to capital planning is defined in the context map").

## Open questions

1. *Answered in part* (C-08 and P-36, fourth open register, 11 December 2026, draft): the portfolio envelope on this link is the capital available for ventures and any conditions on its use; a venture's envelope (amount, time box and milestones) is set by Product portfolio management within it. What the conditions may be, and the phasing, are not recorded. No figure is set.
2. How a changed, released or transferred envelope is made known. Several journeys adjust envelopes (wind-down, sale or spin-off, succession); no rule covers it.
3. Whether Product portfolio management may return an envelope, and how a disagreement between the investment cases and the money available is settled. Approval is settled (Finance & Investor Relations 2: Management Team consensus, then the board); a return or disagreement is not.
4. How an envelope goes on from Product portfolio management to a Product Team ("Portfolio decisions, funding, capacity") is that subdomain's side. Settled (Finance & Investor Relations 1): the envelope travels to the team through Product portfolio management; Capital planning does not tell teams directly.
5. A team's funding request passed on for Capital planning's part (Confirmation 9) is read here as the team's request, not as Product portfolio management asking for funding by a route other than the investment case; whether a grant then changes an envelope between planning rounds is open (open question 2; capital allocation contract, open question 6).
