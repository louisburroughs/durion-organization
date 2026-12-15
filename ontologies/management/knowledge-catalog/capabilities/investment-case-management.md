---
id: mgmt:catalog/capability/investment-case-management
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/investment-case-management]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management; Finance & Investor Relations, Capital planning; Decisions from review, "Where does product portfolio management sit?")
  - ontologies/management/domain-models/context-map.md (section 1, rows between Strategy, Product portfolio management and Capital planning; section 2, Strategy & Governance to Finance & Investor Relations and to Human Resources; section 3, Product Teams; Next steps)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/strategic-theme-setting
---

# Investment case management

Prepares and maintains the investment case for each product and Product Team as the single message sent to capital planning.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) "Portfolio" here always means the product portfolio (Management glossary).

## Roles

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief executive officer (alignment of the cases with the corporate strategy).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can build and refresh each case from product results; a role holder approves it before it goes to capital planning.

## What an investment case is

One published message per product and Product Team, stating **product, outcome, capacity, cost and timing** (Management context map, section 2). Product portfolio management and Capital planning work closely, but only through it: Finance translates the case into its own capital-allocation terms behind an anti-corruption layer, which "stops 'portfolio' in its product sense from bleeding into financial language, and stops financial models from shaping product decisions". The five elements are named in the context map; none is defined further.

## Starts when

A product or Product Team needs a case or its case needs refreshing: product results come back from a Product Team, the strategic themes and goals change, or the funding envelopes change. In the candidate journeys: a portfolio review is due or the strategy changes (`mgmt:journey/portfolio-review-cycle`), or a capital planning round opens (`mgmt:journey/portfolio-capital-allocation`). In `mgmt:journey/people-strategy-and-workforce-planning` the capability is not started: the current cases are what stage 1 takes in as "portfolio plans" (see open question 1).

## Ends when

Each product and Product Team has a current, approved investment case, and the approved case has been sent to Capital planning.

## Exceptions

Settled by the maps or by the candidate mode:

- A drafted case that is not approved is not sent to Capital planning (graph, mode reason).
- Nothing else from the portfolio model is sent to Capital planning in place of the case: the case is the single message (graph description; context map, section 2).
- A case does not fit the funding envelope set in Capital planning. *Settled* (The Board, C-08, 11 December 2026): the envelope for the whole portfolio is set in Capital planning; each venture's envelope is set within it in Product portfolio management at the investment decision; a venture envelope that would go beyond the portfolio envelope or its conditions goes back to Capital planning first.

Not settled; each is an open question:

- A case does not follow the corporate themes and goals.
- A Product Team disagrees with the case written about its product.
- Product results are late or missing when a case is due.

## Rules it depends on

No catalog policy or invariant covers this capability yet. It rests on statements in the maps, none of which has a catalog entry:

- The investment case is the one published message between Product portfolio management and Capital planning (Management context map, section 2).
- "The portfolio asks for capacity (roles, skills, timing), never for named people" (Management context map, section 2, Strategy & Governance to Human Resources).
- The corporate themes and goals the case follows: [Strategic theme setting](strategic-theme-setting.md) (draft).

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 1, "Intake of corporate themes, portfolio plans and funding envelopes".
- Also, in the graph, not taken through phase 5: `mgmt:journey/portfolio-capital-allocation` (stage 1), `mgmt:journey/investor-reporting-cycle` (stage 2), `mgmt:journey/portfolio-review-cycle` (stage 3), `mgmt:journey/new-venture-to-running-team` (stage 2) and `mgmt:journey/product-succession-or-retirement` (stage 2).

## Specification

[`../specifications/investment-case-management.feature`](../specifications/investment-case-management.feature)

## Contract

[`../contracts/investment-case-management.md`](../contracts/investment-case-management.md) (draft)

## Open questions

1. **What the people strategy and workforce plan takes from the portfolio.** The journey uses this capability at stage 1 as the source of "portfolio plans", and workforce planning's graph edge names Product portfolio management as the "source of the product and Product Team plans that drive staffing needs". But the investment case is "the single message sent to capital planning", the only context-map row from Product portfolio management to Talent acquisition carries "Team capacity needs", the graph gives that row to other capabilities (`mgmt:capability/new-venture-authorization`, `mgmt:capability/venture-establishment`), and the context map's next steps list the "capacity request" as a published message separate from the investment case. Whether workforce planning reads the investment cases, their capacity element only, or a separate capacity request that no candidate capability yet produces for existing products is not recorded. For the steward: it changes stage 1 of the journey.
2. *Settled in part* (The Board, C-08, 11 December 2026): a case whose venture envelope would go beyond the portfolio envelope goes back to Capital planning first. Still open: how a changed portfolio envelope comes back into a case already approved.
3. How a Product Team takes part in its own case: the map has "product results back" and "portfolio decisions, funding, capacity" out, and nothing on whether the team sees, contributes to or contests the case. Product Teams approximate autonomous enterprises; the case must not become a routine approval gate on them. Partly settled: extra funding is a separate funding request that the team makes to Product portfolio management, which decides it with Capital planning (Product Team Finance 9) and sends the decision back to the team's Team budget & P&L on the same row (Confirmation 9 of the second open register, 10 December 2026: this capability is the Management side of `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests`), and a team's health and financial risk reach the portfolio review inside its results report (Strategy & Governance 11).
4. Whether the case is per product, per Product Team or both: the graph says "for each product and Product Team"; the context map says "funding is requested per product".
5. Whether the Business Support and Technical Teams have investment cases. Nothing records one; their funding is not described through the product portfolio.
6. What "outcome", "capacity", "cost" and "timing" mean in a case, and which period a case covers. "Investment case" is in no glossary.
7. Investor reporting uses the cases for "portfolio progress" (`mgmt:journey/investor-reporting-cycle`); what of a case may leave the company is governed by the disclosure policy and is not covered here.
8. Who approves a case when the holder of the approving role is unavailable or stands aside: a role question (Management domain map, open question 7). A personal stake is handled under Governance's conflict-of-interest rule ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8: the member with the stake declares it and stands aside; P-40 on what standing aside covers); its text is not yet published.
