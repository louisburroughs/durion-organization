---
id: pt:catalog/capability/product-health-assessment
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-health-assessment]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Evolution, Product succession & continuity; "What the team decides, and what is reserved"; Open questions, 5)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - pt:catalog/contract/product-results-reporting
  - pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-30, P-31)
---

# Product health assessment

Judging from roadmap and product results whether the product and its team remain sustainable.

In the journey *Reviewing the product portfolio* (stage 1, Collection of product results and health) it is where the team's own judgement of its product's health is made, so that the review has it next to the product results, the product P&L and the team's financial risk. The capability is a proposal of the domain agent (graph, `basis: proposal`), not taken from a domain map.

## Where it sits

Subdomain **Product succession & continuity**, in the Product Team's **Product Evolution** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Product roadmap & improvement ("source of product health"). The context-map row "product health" runs from Product roadmap & improvement to Product succession & continuity, inside the same domain ("Product health informs succession and continuity").

No context-map row carries the judgement out of the team. The row to the Management Team, "product results ⇄ portfolio decisions, funding, capacity", starts in Product roadmap & improvement and is carried by Product results reporting. See Open questions, 1.

## Roles

- **Accountable:** Continuity steward (`pt:role/continuity-steward`).
- **Contributing:** Roadmap steward (`pt:role/roadmap-steward`; roadmap and product results as health evidence); Business analyst (`pt:role/business-analyst`; usage and results analysis for the assessment).
- **In the journeys, from other roles:** Portfolio steward (`mgmt:role/portfolio-steward`) and Enterprise risk officer, who collect results and risk signals in the Management Team's journeys; Team finance steward (`pt:role/team-finance-steward`) in the same stages.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with a deterministic secondary mode; provider **in-house**. Reason given there: "Result indicators can be computed by rule, but judging whether a team remains sustainable is a judgement about people."

## Starts when

Any of these, each from a journey (all candidates):

- A portfolio review is due, or the strategy changes (`mgmt:journey/portfolio-review-cycle`, stage 1).
- A roadmap round or results period ends, or a change in the team or product prompts a review (`pt:journey/product-health-and-continuity-review`, stage 2, after results and health signals are collected).
- A succession need is to be recognized (`pt:journey/succession-decision`, stage 1) or a succession case prepared (`mgmt:journey/product-succession-or-retirement`, stage 1).
- Product results or risk signals suggest a Product Team is failing (`mgmt:journey/failing-team-response`, stage 1).

## Ends when

The team has "a current judgement of product health" (outcome of `pt:journey/product-health-and-continuity-review`), made by the Continuity steward. In the portfolio review it is collected with the product results; what is given to the Management Team, and how, is not recorded (Open questions, 1).

## Exceptions

Settled by a recorded decision or by the sources:

- **The judgement finds the product or the team not sustainable.** It declares no team failing: declaring a team failing is reserved outside the Product Team (Product Team domain map, "What the team decides, and what is reserved"; [policy](../../../management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md)).
- **The judgement points to a split, successors, a transfer or a retirement.** It decides none: the Management Team does ([policy](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)). The team sets out its situation and options in Succession case preparation.
- **Only computed indicators exist.** They are not a judgement: whether a team remains sustainable is a judgement about people, made by a person (the graph's reason for the mode; candidate).
- **The roadmap, the budget or a member's commitments would have to change.** Nothing is changed here; each sits in Product roadmap & improvement, Team budget & P&L or Responsibilities & TMLUs.

Not settled; each is an open question:

- What "sustainable" means, and the figures and periods of a product's signals and the signs of a failing team (partly settled, fifth open register P-30, P-31) (Product Team domain map, open question 5; gap on stage 2 of `pt:journey/product-health-and-continuity-review`; gap on stage 3 of `mgmt:journey/failing-team-response`).
- Which indicators are computed, from which results and for which period.
- Whether the team agrees the judgement by consensus, and what follows when members disagree with it.
- What the judgement may say about named members.
- The Management Team's own view differs from the team's judgement.

## Rules it depends on

- [Determining that a team is failing is reserved to the Management Team](../../../management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md) (Management Team, draft).
- [The succession, transfer and retirement of a product are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft).
- No rule in a catalog says what a health judgement rests on or who makes it; the Continuity steward's judgement rests on the graph's candidate mode and owner.

## Used by

- `mgmt:journey/portfolio-review-cycle`, "Reviewing the product portfolio", stage 1, Collection of product results and health.
- Other journeys in the graphs, not taken through phase 5 for this capability: `pt:journey/product-health-and-continuity-review` (stage 2), `pt:journey/succession-decision` (1), `mgmt:journey/failing-team-response` (1), `mgmt:journey/product-succession-or-retirement` (1).

## Specification

[`../specifications/product-health-assessment.feature`](../specifications/product-health-assessment.feature)

## Contract

[`../contracts/product-health-assessment.md`](../contracts/product-health-assessment.md) (draft)

## Open questions

1. **How the judgement reaches the Management Team.** Three Management journeys use the capability at their first stage, and no context-map row leaves Product succession & continuity for the Management Team. Whether the judgement travels inside the product results report (the row from Product roadmap & improvement, `pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results`), as its own message, inside a succession case, or not at all is not recorded.
2. **The criteria.** No source defines "sustainable" or "failing", for a product or for a team (Product Team domain map, open question 5). Until they exist, the judgement has no stated measure. *Settled in part (fifth open register P-30 and P-31, pt5-075, The Board, 11 December 2026; draft):* a product's failure is never automatic. Product portfolio management opens a review when named signals hold for a period: sustained losses beyond the team's approved budget, a declining product health assessment, or a key dependency the team cannot cover; the review chooses improve, transfer, split, cover or retire. The figures and periods are not set (for The Board to set). A failing team is a different matter: it is judged on signs of poor decision-making, not on its product's results, and a failing product, whose causes may lie inside or outside the team, is not by itself a sign of a failing team; which signs count is still open. A declining judgement made here is one of the product's signals; it declares nothing (guarantee 3).
3. **The indicators.** The graph says result indicators "can be computed by rule"; no source names them, their sources or their period. The product results themselves are open in the same way (`pt:catalog/contract/product-results-reporting`, open question 2). Account health (aggregated, without personal data) and the product P&L reach Product roadmap & improvement on agreed rows (decisions from the steward survey, Product Evolution 19), so they can be read here from inside the domain.
4. **Whose judgement it is.** The graph makes the Continuity steward accountable; `pt:journey/product-health-and-continuity-review` adds a team agreement at stage 5. Whether the judgement stands on the steward's word or on the team's consensus is not recorded, nor is what follows when the Management Team's view differs.
5. **Judgement about people.** A judgement of whether a team remains sustainable may concern named members. What it may say, who may see it inside and outside the team, and how long it is kept are not recorded. No legal point is stated here: no source in the RAG covers what US federal or state law (states not listed) or Canadian law requires for employee personal information of this kind.
6. **Role question, parked:** who holds the Continuity steward role is a role question for the Management domain map's open questions.
