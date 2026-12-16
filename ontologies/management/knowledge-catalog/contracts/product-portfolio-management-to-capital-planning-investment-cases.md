---
id: mgmt:catalog/contract/product-portfolio-management-to-capital-planning-investment-cases
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/product-portfolio-management
  to: mgmt:subdomain/capital-planning
  carries: "Investment cases for products and teams"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/product-portfolio-management
  - mgmt:subdomain/capital-planning
  - mgmt:capability/investment-case-management
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Product portfolio management to Capital planning, and Capital planning to Product portfolio management; section 2, Strategy & Governance to Finance & Investor Relations)
  - ontologies/management/domain-models/domain-map.md (Product portfolio management; Capital planning; Decisions from review, "Where does product portfolio management sit?")
  - mgmt:catalog/capability/investment-case-management
  - mgmt:catalog/specification/investment-case-management
  - mgmt:catalog/contract/investment-case-management
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
---

# Investment cases for products and teams: cross-domain contract

Product portfolio management sends Capital planning one approved investment case per product and Product Team, and nothing else, so that funding is requested per product in the portfolio's own terms.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Product portfolio management | Capital planning | Investment cases for products and teams | Funding is requested per product |

The row also carries a venture envelope that would go beyond the portfolio envelope, brought back first (C-08), and a team's funding request passed on (Confirmation 9); this contract governs the investment cases only.

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 gives the pattern between the two domains: customer–supplier with an anti-corruption layer in Finance, "through one published investment case (product, outcome, capacity, cost, timing)". The row back, "Funding envelopes" (Capital planning to Product portfolio management), is a separate link owned on the Capital planning side.

## Owner

Product portfolio management subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the investment case. Capital planning (Finance & Investor Relations domain) is its customer and translates the case into its own capital-allocation terms. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/investment-case-management`. Receiving capability: `mgmt:capability/capital-allocation` (graph edge to Product portfolio management, "source of investment cases; destination of funding envelopes"); the event `investment-case-sent` is consumed by `mgmt:operation/capital-allocation/propose-allocation` (Q-050, second confirmation cycle).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The investment case for a product and its Product Team | Product, outcome, capacity, cost and timing | no | When the case is approved (investment case management contract, guarantees 1 and 2) |
| A refreshed case | The same, replacing the earlier case | no | When product results, the themes and goals or the funding envelopes change and the refreshed case is approved (guarantee 5) |

Capacity is stated as roles, skills and timing; no person is named (guarantee 6).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Funding envelopes | The money available, within which the portfolio is shaped | no | On the link back, which this contract does not govern. Open: how an envelope changes a case |

## Permitted interactions

Kind of interface: an agreed, published message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product portfolio management | Send an approved investment case, and a refreshed one | Send a draft, or send anything else from the portfolio model in place of the case |
| Product portfolio management | | Allocate capital or set a funding envelope: that sits in Capital planning (domain map) |
| Capital planning | Read the case and translate it into its own capital-allocation terms | Change the case, or have its financial models shape product decisions (context map, section 2) |
| Capital planning | | Call its own holdings or allocations a "portfolio": the word means the product portfolio (Management glossary) |

Whether Capital planning may return a case, ask for a change or ask for more than the five elements is Open (open question 2).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Portfolio | Management | Always the product portfolio; financial holdings are "investments" or "capital" |
| Product portfolio management | Management | |
| Investment case | Management | Defined in the Management glossary; its five elements are not defined further |
| Funding envelope | Management | Used in the domain map and both rows |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A case is asked for and none exists for that product or Product Team | `mgmt.not-found.investment-case-not-found` | Capital planning asks Product portfolio management to have one prepared; whether a product can be funded with no case is open |
| A case exists only as a draft | `mgmt.not-ready.investment-case-not-approved` | Capital planning waits for the approved case and does not allocate on the draft |
| The venture envelope a case needs would go beyond the portfolio funding envelope or its conditions | `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` | Takes it back to Capital planning before the investment decision, which widens the portfolio envelope or returns the case with the room left (C-08; mgmt5-002) |

## Links

- Capability contracts on each side: Product portfolio management: [`investment-case-management`](investment-case-management.md). Capital planning: `mgmt:catalog/contract/capital-allocation` (written by Finance & Investor Relations).
- Specifications: [`../specifications/investment-case-management.feature`](../specifications/investment-case-management.feature)
- Rules: none in the catalog.
- Decisions: Management domain map, Decisions from review, "Where does product portfolio management sit?" ("Its link to capital planning is defined in the context map").

## Open questions

1. "Investment case" is in the Management glossary; its five elements are not defined beyond their names.
2. Whether Capital planning may return a case or ask for a change, and what happens when the cases together ask for more than is available. Partly settled: when a venture's envelope would exceed the portfolio funding envelope, Capital planning widens it or returns the case with the room left (mgmt5-002).
3. Whether a case is per product, per Product Team or both: the row says "for products and teams", its reason says "per product".
4. Needs agreement from `mgmt-finance-investor-relations`: this contract states Capital planning's side only as the context map states it. `mgmt-finance-investor-relations` agrees it is stated as the capital allocation contract states it; no misstatement found (round 6).
