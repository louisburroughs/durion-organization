---
id: mgmt:catalog/contract/investment-case-management
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/investment-case-management
graph_nodes: [mgmt:capability/investment-case-management]
sources:
  - mgmt:catalog/capability/investment-case-management
  - mgmt:catalog/specification/investment-case-management
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/contract/strategic-theme-setting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (9)
---

# Investment case management: capability contract

Promises Capital planning that what it receives from the product portfolio is one approved, current investment case per product and Product Team, stated in the portfolio's own terms, and promises the portfolio that nothing but that case is sent.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Strategic themes and goals | The corporate themes and goals the portfolio follows | Strategy | no | always |
| Product results | A product's results, back from its Product Team | Product roadmap & improvement (Product Team), per the Product Team context map | no | always. Open: which results, and how often |
| A team's funding request | A request for extra funding, separate from the team's budget; the team's draft budget stays with the team (Finance 9, Product Team decisions) | Product Team (a new product's team or a running team): Team budget & P&L, on the two-way row "Funding requests; the decision back", under `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests` (events `pt:event/operating-budget-planning/extra-funding-requested` and `pt:event/budget-tracking-and-variance/extra-funding-requested`). This capability is the contract's Management side and answers with Capital planning (open register 2, pt2-027; Confirmation 9, 10 December 2026) | no | when a team asks for more funding |
| Capital planning's part in the answer | Whether, and how much, the funding envelopes allow for the request (Confirmation 9) | Capital planning | no | before the decision back on a funding request |
| The team's health and financial risk | Arrives inside the team's results report, not separately (Strategy & Governance 11) | The Product Team's results report; Enterprise risk's register summary arrives on a new row; benchmarks and pricing advice are optional inputs | no | for the portfolio review |
| Funding envelopes | The money available, within which the portfolio is shaped | Capital planning | no | when an envelope has been set. Open: how it changes a case (entry, open question 2) |
| The approval of the case | That the holder of the approving role approves or declines the drafted case | Portfolio steward (candidate role) | no | always, before a case is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The investment case for a product and its Product Team | Product, outcome, capacity, cost and timing (context map, section 2) | Capital planning | no |
| The decision back on a funding request | Whether, and how much, extra funding is granted; event `mgmt:event/investment-case-management/funding-request-decided` (draft name, Confirmation 17) | The requesting Product Team's Team budget & P&L, on the same two-way row (Confirmation 9) | no |

The context map also carries "portfolio progress" to Existing investor relations and "portfolio decisions, funding, capacity" to Product Teams. The graph does not give either to this capability; neither is an output here (open question 3).

## Preconditions

1. The corporate themes and goals are set (`mgmt:capability/strategic-theme-setting`, guarantee 1; context map, Strategy to Product portfolio management).
2. *Proposed.* The product's results have come back from its Product Team (context map, Product Teams and Product portfolio management; graph, mode reason).
3. Before a case is sent: the holder of the approving role has approved it (specification, "An approved investment case is sent to Capital planning"; rests on the candidate mode).
4. Before the decision back on a funding request: the team's request has arrived and Capital planning has given its part of the answer (Confirmation 9, 10 December 2026).

## Guarantees

1. An approved case is sent to Capital planning and is the current case for that product and Product Team ("An approved investment case is sent to Capital planning").
2. A case that is not approved is never sent, and no funding is requested on a draft ("A case that is not approved is not sent").
3. The case is the single message from the portfolio to Capital planning: nothing else from the portfolio model is sent in its place, and the case is stated in the portfolio's own terms ("The investment case is the single message from the portfolio to Capital planning").
4. The case states product, outcome, capacity, cost and timing ("An approved investment case is sent to Capital planning"; context map, section 2).
5. A case is refreshed when product results, the themes and goals or the funding envelopes change, and a refreshed case is approved again before it is sent ("A case is kept current").
6. Capacity is stated as roles, skills and timing; the case names no person and holds no personal data ("A case asks for capacity and never names people").
7. A team's request for extra funding is received here as a separate funding request; Product portfolio management decides it with Capital planning (Product Team Finance 9; Confirmation 9).
8. A team's health and financial risk reach the portfolio review inside its results report (Strategy & Governance 11).
9. Every funding request gets a decision back to the requesting team's Team budget & P&L on the same row; the decision changes no team budget, which changes only when the team agrees a revision by its own consensus (Product Team Finance 9; Confirmation 9).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A case is to be sent and has not been approved | `mgmt.not-ready.investment-case-not-approved` | Nothing is sent (guarantee 2) | Take the draft to approval |
| *Proposed.* The drafted case is declined at approval | `mgmt.declined.investment-case-not-accepted` | The draft does not stand and is not sent | Change the draft and propose it again |
| *Proposed.* A case is asked for and none exists for that product or Product Team | `mgmt.not-found.investment-case-not-found` | Nothing is returned as a case | Have a case prepared |
| *Proposed.* The product's results have not come back | `mgmt.not-ready.product-results-missing` | No case is drafted or refreshed on assumed results | Obtain the results from the Product Team. Open: what happens when a case is due meanwhile |
| *Proposed.* No corporate themes and goals have been set | `mgmt.not-found.themes-and-goals-not-set` | No case is drafted as following themes that do not exist | Wait, or ask that themes and goals be set (strategic theme setting contract) |
| The venture envelope the case needs would go beyond the portfolio funding envelope or its conditions | `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` (replaces the undecided code for a case outside its funding envelope, fourth open register; The Board, C-08) | No investment decision is made and no venture envelope is set (The Board, C-08, 11 December 2026) | Takes it back to Capital planning first |
| *Proposed.* The case does not follow the corporate themes and goals | `mgmt.undecided.investment-case-not-aligned-with-themes` | Open | Stops and raises the open question |
| *Proposed.* The Product Team disagrees with the case about its product | `mgmt.undecided.investment-case-contested-by-team` | Open | Stops and raises the open question (entry, open question 3) |
| A decision back on a funding request is to be sent and Capital planning has not given its part | `mgmt.not-ready.funding-request-capital-planning-part-missing` | No decision is sent (precondition 4) | Ask Capital planning for its part, then decide |

## Rules enforced

No catalog policy or invariant exists for this capability. It upholds two statements of the Management context map (section 2) that have no catalog entry: the investment case is the one published message between Product portfolio management and Capital planning (guarantees 3 and 4), and the portfolio asks for capacity, never for named people (guarantee 6).

## Related capabilities

Edges inside `mgmt:journey/people-strategy-and-workforce-planning` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Investment case management | requires | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Precondition 1: Strategy is the "source of themes and goals" (graph edge; context map row) |
| Capital allocation (`mgmt:capability/capital-allocation`) | requires | Investment case management | Funding is requested per product through the case: Product portfolio management is the "source of investment cases" (graph edge; context map row) |

Not reported as edges: the funding envelopes coming back from capital allocation (the two rows run both ways; reporting a second `requires` would make a cycle, and which comes first is open); and workforce planning's use of the portfolio's plans (open question 1).

## Links

- Capability entry: [`../capabilities/investment-case-management.md`](../capabilities/investment-case-management.md)
- Specification: [`../specifications/investment-case-management.feature`](../specifications/investment-case-management.feature)
- Rules: none in the catalog
- Decisions: Management domain map, Decisions from review, "Where does product portfolio management sit?"
- Cross-domain contracts it relies on: [`product-portfolio-management-to-capital-planning-investment-cases`](product-portfolio-management-to-capital-planning-investment-cases.md); [`team-budget-pl-to-product-portfolio-management-funding-requests`](../../../product-team/knowledge-catalog/contracts/team-budget-pl-to-product-portfolio-management-funding-requests.md) (Product Team catalog; the Management side here, Confirmation 9)

## Open questions

1. What workforce planning takes from the portfolio at stage 1 of the journey: the investment cases, their capacity element, or a separate capacity request (entry, open question 1). No hand-over to Talent acquisition is written here.
2. The row "Funding envelopes" (Capital planning to Product portfolio management) is owned on the Capital planning side; its cross-domain contract is not this domain's to write.
3. Which capability produces "portfolio progress" for Existing investor relations and "portfolio decisions, funding, capacity" for Product Teams: the graph gives neither to investment case management, although `mgmt:journey/investor-reporting-cycle` uses it at "Assembly of portfolio progress".
4. The row from Product Teams ("product results back") is two-way and its Product Team side is Product roadmap & improvement; no cross-domain contract for it exists, and the results are the Product Team's to expose.
5. Whether a case may be sent while an earlier approved case is under revision, and which one Capital planning then relies on.
