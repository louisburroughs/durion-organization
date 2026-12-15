---
id: mgmt:catalog/capability/product-succession-and-retirement
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/product-succession-and-retirement]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11, Strategy & Governance other 20, Finance & Investor Relations 7)
  - ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from review, who carries out a product retirement)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
---

# Product succession and retirement

Decides the succession, transfer and retirement of products in the portfolio. It decides; the product's own team carries the decision out.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Carrying out a succession, transfer or retirement sits in the Product Team's Product succession & continuity subdomain (Management domain map, Decisions from review).

## Roles

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief technology officer (technical side of succession, transfer and retirement).
- In the candidate journeys: the Product Team's Continuity steward prepares the succession case, and the Chief executive officer takes part in the decision (`mgmt:journey/product-succession-or-retirement`, stages 1 and 2). In `mgmt:journey/collective-separation` the Portfolio steward gives the signal of the change that causes the departures (stage 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: these decisions affect customers and team members' livelihoods, so people decide; AI supplies the analysis and transition plans.

## Starts when

A Product Team prepares a succession case, or the portfolio review or a failure determination calls for a decision (trigger of the candidate journey `mgmt:journey/product-succession-or-retirement`).

## Ends when

The decision is made and recorded, has come back to the product's team to carry out and, where it means people will leave, has been signalled to Employment & separation. In the candidate journey the capability is used again at the close of the product in the portfolio (stage 6), once the Product Team has completed the succession, transfer or retirement.

## Exceptions

Settled by a recorded decision or the operating model:

- A Product Team treats its own agreement as the decision: it is not the decision ([policy](../policies/product-succession-and-retirement-reserved-to-the-management-team.md), points 1 and 3).
- A termination is asked of the decision itself: the decision ends nobody's employment (policy, point 5).

Not settled; each is an open question:

- The Management Team does not agree on the decision (it is the team's consensus decision: Strategy & Governance 11 and 1).
- The Product Team contests the decision, or cannot carry it out.
- Where the members of a retired product's team go next (journey gap).

## Rules it depends on

- [The succession, transfer and retirement of a product are reserved to the Management Team](../policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft): a sale or spin-off is not decided here but in [Product sale and spin-off](product-sale-and-spin-off.md).
- "The portfolio asks for capacity (roles, skills, timing), never for named people ... no personal data flows back" (Management context map, section 2, Strategy & Governance to Human Resources). Recorded there; no catalog entry.

## Used by

- `mgmt:journey/collective-separation`, stage 1, "Signal of the change that causes the departures".
- `mgmt:journey/product-succession-or-retirement`, stages 2 and 6.
- `mgmt:journey/portfolio-review-cycle`, stage 5; `mgmt:journey/failing-team-response`, stage 4; `mgmt:journey/product-financial-wind-down`, stage 1.
- Per the Business Support graph: `bss:journey/product-end-economics` (stage 2) and `bss:journey/contract-ending-on-product-retirement-or-sale`.

## Specification

[`../specifications/product-succession-and-retirement.feature`](../specifications/product-succession-and-retirement.feature)

## Contract

[`../contracts/product-succession-and-retirement.md`](../contracts/product-succession-and-retirement.md) (draft)

## Open questions

1. Settled (Strategy & Governance 11, Strategy & Governance 1): the decision is reached by the Management Team's consensus; a succession case agreed by the team may propose retirement. The retirement decision goes with its end date to Revenue collection & billing operations and Accounting & financial reporting (Finance & Investor Relations 7); per-customer steps sit in customer off-boarding (Strategy & Governance other 20).
2. What the decision is judged on, and what "a successful product must remain supported" requires: no criteria and no definition of "successful".
3. Where the members of a retired product's team go next, and whether they are offered places in other teams first (gaps in `mgmt:journey/product-succession-or-retirement` stage 5 and `mgmt:journey/collective-separation` stage 2).
4. No context-map row carries the signal of a retirement or transfer from Product portfolio management to Employment & separation; the only row to Human Resources carries team capacity needs to Talent acquisition.
5. The decision reaches the Product Team on a row whose Product Team end is New product & ontology proposals, while the graph relates this capability to Product succession & continuity. The existing cross-domain contract for that row covers venture decisions only.
6. Whether a succession decision other than transfer or retirement (splitting the team, recruiting successors: operating model) is one decision or several, and how it joins [Product Team rebuilding](product-team-rebuilding.md).
7. Whether the decision is reported to the board or to investors, and when, is not recorded.
8. What law binds a retirement toward customers (notice, data return) is the Product Team's and Business Support's side; nothing is stated here.
