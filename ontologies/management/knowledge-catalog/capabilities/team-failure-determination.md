---
id: mgmt:catalog/capability/team-failure-determination
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/team-failure-determination]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11)
  - ontologies/management/domain-models/domain-map.md (Product portfolio management)
  - ontologies/management/domain-models/context-map.md (Product portfolio management to Enterprise risk; Product Teams and Product portfolio management)
  - ontologies/product-team/domain-models/context-map.md (design rule 4)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-30, P-31)
---

# Team failure determination

Determines, from product results and risk signals, whether a Product Team is failing.

A failing team and a failing product are two different things (The Board, P-31, fifth open register, 11 December 2026). A team is judged failing on signs of poor decision-making, not on its product's results; which signs count is not stated and is still open. A failing product may have causes inside or outside the team and is not by itself a sign of a failing team. A failing product is never automatic: Product portfolio management opens a review when named signals hold for a period (sustained losses beyond the team's approved budget, a declining product health assessment, or a key dependency the team cannot cover), and the review chooses improve, transfer, split, cover or retire (The Board, P-30, fifth open register; draft). The figures and periods of those signals are not set. The opening sentence above is the graph's description; where it reads product results as a sign of a failing team, P-31 governs.

It makes and records the determination. The response to a failing team (support, cover, rebuilding, transfer or retirement) is chosen here by the Management Team's consensus (Strategy & Governance 11), carried out by the capabilities of that response, and nobody's employment ends by it.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map gives Product portfolio management "determining whether a team is failing"; the operating model reserves it: the Management Team "determines whether a team is failing and whether to continue supporting its product".

The graph relates the capability to Enterprise risk ("destination of product and delivery risk").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; "Weighing of product results against the corporate goals"); Chief technology officer (`mgmt:role/chief-technology-officer`; "Weighing of technical and delivery signals").

## How it is done

Candidate. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Signals can be monitored by rule, but declaring a team failing is a grave judgement that people must own."

## Starts when

Product results or risk signals suggest a Product Team is failing (`mgmt:journey/failing-team-response`, trigger), or the portfolio review identifies a product needing action (`mgmt:journey/portfolio-review-cycle`, stage 5).

## Ends when

A determination is recorded: the team is failing, or it is not (`mgmt:journey/failing-team-response`, outcome). If the team is failing, the choice of response follows in other capabilities (same journey, stage 4), and the product and delivery risk passes to Enterprise risk (context-map row; stage 5).

## Exceptions

Settled by a source:

- **A Product Team does not declare a team failing**, its own or another ([policy](../policies/team-failure-determination-reserved-to-the-management-team.md), point 2).
- **A determination ends nobody's employment.** Only a termination decision of the Management Team, in Employment & separation, does ([invariant](../invariants/only-management-ends-employment.md)).
- **Monitoring is not the determination.** Signals can be monitored by rule; the determination is a judgement people own (graph, mode reason; candidate).

Not settled; each is an open question:

- The figures behind "failing" are not set. The shape is set as draft policy content (The Board, P-56, 10 December 2026, recommended by `pt-product-evolution` and `pt-finance`): Product portfolio management sets an envelope, a time box and milestones for a new product; a review, never automatic, follows missed milestones, losses beyond the envelope over a set number of periods, or a team that cannot keep the product supported. The figures are decided later. Outside Financial Advisory, the Portfolio steward reads a product's P&L view only for a portfolio decision on that product (The Board, R-10).
- The product's results have not come back from its team.
- The team disagrees with the determination, or was not heard before it.
- A determination of failing is taken as the referral of a case that may end in termination (`mgmt:journey/termination`, stage 1).

## Rules it depends on

- [Determining that a Product Team is failing is reserved to the Management Team](../policies/team-failure-determination-reserved-to-the-management-team.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [The succession, transfer and retirement of a product are reserved to the Management Team](../policies/product-succession-and-retirement-reserved-to-the-management-team.md) and [First members and rebuilding sit in Product portfolio management](../policies/first-members-and-rebuilding-in-portfolio.md) (Management Team, drafts): the responses that may follow.
- No external constraint is linked. Where a determination leads to people losing their employment, the law on termination and on a collective separation applies in those capabilities, not here ([Advance notice of a collective separation](../policies/advance-notice-of-a-collective-separation.md), United States and Canada, federal level only).

## Used by

- `mgmt:journey/termination`, stage 1, "Referral of the case".
- `mgmt:journey/failing-team-response`, stage 3; `mgmt:journey/portfolio-review-cycle`, stage 5; `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1.

## Specification

[`../specifications/team-failure-determination.feature`](../specifications/team-failure-determination.feature)

## Contract

[`../contracts/team-failure-determination.md`](../contracts/team-failure-determination.md) (draft)

## Personal data

A determination is about a team and its product, not about a person, and the product results and risk signals it rests on are held as facts about the product. A small team's determination can still bear on identifiable people; no fact about a named member's performance or conduct is an input (those are Human Resources' and each team's own). Whether a determination names members when it raises a termination case is open.

## Open questions

1. **The criteria for "failing"**: P-31 separates a failing team (signs of poor decision-making; which signs is open) from a failing product (P-30's named signals; figures and periods not set). Which capability holds the failing-product review is not named. Before P-31, the shape was set (P-56: missed milestones, losses beyond the envelope over a set number of periods, a team that cannot keep the product supported; a review, never automatic), the figures are not (gap in `mgmt:journey/failing-team-response`, stage 3, to be narrowed to the figures). Until they are, the determination is a judgement against that shape.
2. Settled (Strategy & Governance 11, Strategy & Governance 1): the determination, and the choice of response to a failing team, are reached by the Management Team's consensus. A team's health and financial risk reach the portfolio review inside its results report, with Enterprise risk's register summary on a new row and benchmarks and pricing advice as optional inputs. The graph's accountable role is still a candidate.
3. **Hearing of the team** before the determination: "No capability gives the team a hearing before determination; the step is a proposal" (same journey, stage 2). Whether the team may contest the determination is not recorded.
4. **From failing to termination.** `mgmt:journey/termination`, stage 1, lists this capability under "Referral of the case". The failing-team journey's responses are support, cover, rebuilding, transfer or retirement, none of which is termination. Whether a determination of failing refers members to a termination case, who refers them, and what is passed to Employment & separation is not recorded; no context-map row carries it.
5. **Teams other than Product Teams.** The operating model and the domain map speak of a Product Team. Whether the Business Support or Technical Team can be determined to be failing is not recorded.
6. **What the team is told**, and by what link: the row "decisions on new ventures, succession and failure" reaches the Product Team's New product & ontology proposals; its contract covers the venture decision only.
7. **"Whether to continue supporting its product"** (operating model) is determined together with failure in the source; in the graph it falls to Product succession and retirement.
