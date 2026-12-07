---
id: mgmt:catalog/capability/people-strategy
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/people-strategy]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent acquisition; Decisions from review, people strategy and workforce planning)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# People strategy

Sets the people strategy for the company as a whole, in line with the corporate strategy.

What a people strategy holds is not recorded in any source. This entry states only where it sits, what it follows, how it comes to stand and where it is carried.

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team (Management domain map, Talent acquisition row: "Also people strategy and workforce planning for the company as a whole"; Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?"). A subdomain says where the responsibility lives; it does not act.

The corporate themes and goals the strategy follows are set in Strategy (Strategy & Governance domain). The strategy is carried into pay and reward decisions in Talent retention and into benefits and well-being programmes in Organizational well-being (graph, `relates_to` edges of the capability).

## Roles

Candidates from the graph; none is agreed.

- Accountable: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing: Reward and retention specialist (carrying of the strategy into pay and reward); Well-being and safety coordinator (carrying of the strategy into benefits and well-being programmes).
- In the journey, the Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`) is the role at the stage where the Management Team agrees the strategy.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: strategy is a judgement the Management Team is accountable for; AI helps with analysis and drafting only.

## Starts when

The corporate strategy or the product portfolio plan changes, or the planning cycle comes round (trigger of `mgmt:journey/people-strategy-and-workforce-planning`). Funding envelopes are not taken in: the plan takes the portfolio's team capacity needs, not funding envelopes (steward survey Human Resources 15); the journey's trigger and stage 1 still name them. In that journey the drafting is stage 3, after the intake of corporate themes and portfolio plans (stage 1) and the collection of the teams' own staffing intentions (stage 2).

## Ends when

The people strategy is agreed by the Management Team (stage 5 of the journey, by the team's consensus decision, `mgmt:capability/consensus-decision-making`) and is available to be carried into pay and reward decisions and into benefits and well-being programmes (stage 6). The journey's outcome is "An agreed people strategy and workforce plan, carried into role frameworks, pay, benefits and, where needed, collective measures".

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- No corporate themes and goals are set to follow.
- The Management Team does not reach consensus on the drafted strategy. The route for the Management Team's own deadlocks is recorded (Business Support coaches the team through it; if that does not resolve it, the CEO or the CTO decides, depending on the domain and the weight of the matter); whether the people strategy is weighty enough, and which of the two would decide, is not.
- The drafted strategy would bear on a team's own hiring decision. Hiring decisions stay with the teams (Management domain map, Human Resources); how far a company-wide people strategy reaches a team is not recorded.

## Rules it depends on

No catalog policy or invariant covers the people strategy. Recorded statements this capability rests on:

- People strategy for the company as a whole sits in Talent acquisition (Management domain map).
- "Hiring decisions stay with the teams" and "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry for either.
- The Management Team makes its own collective decisions by consensus (Management domain map, Team Management, Consensus decisions & escalation); see [Consensus decision-making (common)](common-consensus-decision-making.md) and [Consensus decision-making](consensus-decision-making.md).
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): the strategy is carried into pay and reward decisions, which stay within the published rates whatever the strategy says.
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team).

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 3, "Drafting of the people strategy".
- Named in the trigger of `mgmt:journey/benefits-programme-renewal` ("the people strategy calls for a change"); that journey does not use the capability in a stage.

## Specification

[`../specifications/people-strategy.feature`](../specifications/people-strategy.feature)

## Contract

[`../contracts/people-strategy.md`](../contracts/people-strategy.md) (draft)

## Open questions

1. What a people strategy holds (its subjects, its period, its form) is not recorded anywhere. Nothing here states it.
2. That the Management Team agrees the strategy by consensus rests on the candidate journey (stage 5) and on the domain map's statement that the team makes its own collective decisions by consensus. No recorded decision says the people strategy is such a decision, and Governance's list of decisions that belong to the CEO or the CTO names only one entry so far (Management domain map, open question 6).
3. How far the strategy reaches the teams. Hiring decisions stay with the teams, and Product Teams accept as they are only Management-approved standards, Business Support's security and privacy policies and legal and financial obligations (context-map design rules). Whether the people strategy is published to the teams at all, and as what, is not recorded.
4. The journey's stage 2 gap: how the teams' own staffing intentions are gathered without becoming an approval gate is not decided. Whether the people strategy uses those intentions, or only the workforce plan does, is not stated.
5. No context-map row carries the corporate themes and goals from Strategy to Talent acquisition (the rows from Strategy go to Product portfolio management, Capital planning and the Product Teams), and none carries the drafted strategy to Consensus decisions & escalation. The domain-level pattern (Strategy & Governance to Human Resources: published language, anti-corruption layer in Human Resources) speaks of the portfolio's capacity requests only.
6. How the people strategy relates to the workforce plan: the journey drafts the strategy first (stage 3) and the plan second (stage 4), and agrees both together (stage 5). Whether the plan must follow the strategy is not stated.
7. Whether an agreed strategy is replaced as a whole at each cycle or changed in part, and what happens to pay, benefits and programmes already carrying the earlier one, is not recorded. No state model is written.
8. Whether Business Support's People Enablement or Coaching & Advice receive the strategy (their training and materials follow the role and pay frameworks) is not recorded. Needs agreement from `bss-people-enablement` before anything is proposed.
