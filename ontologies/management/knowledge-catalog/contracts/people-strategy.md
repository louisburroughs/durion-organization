---
id: mgmt:catalog/contract/people-strategy
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/people-strategy
graph_nodes: [mgmt:capability/people-strategy]
sources:
  - mgmt:catalog/capability/people-strategy
  - mgmt:catalog/specification/people-strategy
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# People strategy: capability contract

Promises the Management Team a drafted people strategy for the company as a whole that follows the corporate themes and goals, and promises Talent retention and Organizational well-being that only a strategy the Management Team has agreed is carried into pay, benefits and well-being programmes. It promises every team that the strategy names no person and decides no team's hiring.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The corporate themes and goals | The themes and goals the people strategy follows | Strategy (Strategy & Governance). *Proposed:* Open: no context-map row carries them to Talent acquisition | no | always |
| *Proposed.* The portfolio's team capacity needs | Plans for products and Product Teams, as team capacity needs; never funding envelopes (steward survey Human Resources 15) | Product portfolio management (journey stage 1). Open: whether the strategy, or only the workforce plan, uses them | no | Open |
| *Proposed.* The teams' own staffing intentions | What each team intends for its own membership; never a named person | Each team's Membership & hiring (journey stage 2). Open: how they are gathered without becoming an approval gate (journey gap) | no | Open |
| That the Management Team has agreed the drafted strategy | A decision of the Management Team, reached by consensus | Consensus decisions & escalation (Team Management) | no | before the strategy stands as agreed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted people strategy | A draft, for the company as a whole. *Proposed:* Open: what it holds (entry, open question 1) | Consensus decisions & escalation (Team Management), for the team's decision | no |
| The agreed people strategy | The strategy as the Management Team agreed it | Talent retention (pay and reward decisions); Organizational well-being (benefits and well-being programmes). *Proposed:* Open: whether anyone outside Human Resources receives it | no |

## Preconditions

1. Corporate themes and goals are set (`mgmt:capability/strategic-theme-setting`; "The people strategy follows the corporate themes and goals").
2. For the strategy to stand as agreed: the Management Team has agreed the drafted strategy by consensus (`mgmt:capability/consensus-decision-making`; "The people strategy stands only once the Management Team has agreed it").

## Guarantees

1. The drafted people strategy is for the company as a whole and in line with the corporate themes and goals ("The people strategy follows the corporate themes and goals").
2. The people strategy stands as agreed only once the Management Team has agreed it by consensus; a draft is never passed on as the agreed strategy ("The people strategy stands only once the Management Team has agreed it").
3. Nothing is carried from the strategy into pay, benefits or well-being programmes until it is agreed; once agreed it is available to pay and reward decisions in Talent retention and to benefits and well-being programmes in Organizational well-being ("The agreed people strategy is carried into pay, benefits and well-being programmes").
4. The strategy holds no personal data and names no person ("The people strategy names no person and decides no team's hiring").
5. The strategy decides no team's hiring: it informs the teams and binds none, and each team's hiring decisions remain that team's own (same scenario; steward survey Human Resources 15).
6. The Management Team's consensus is the only approval of the strategy (steward survey Human Resources 15; "The people strategy stands only once the Management Team has agreed it").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No corporate themes and goals are set to follow | `mgmt.not-ready.corporate-themes-not-set` | No people strategy is drafted as following them (guarantee 1) | Waits for Strategy to set the themes and goals |
| The agreed strategy is asked for, or is to be carried forward, and the Management Team has not agreed a strategy | `mgmt.not-ready.people-strategy-not-agreed` | Nothing is carried into pay, benefits or well-being programmes (guarantee 3) | Takes the drafted strategy to the Management Team's consensus decision |
| *Proposed.* The people strategy is asked for and none has been drafted or agreed | `mgmt.not-found.people-strategy-not-set` | Nothing is returned as a people strategy | Has the strategy drafted |
| *Proposed.* The Management Team does not reach consensus on the drafted strategy | `mgmt.declined.consensus-not-reached` (raised by consensus decision-making, passed on) | The strategy does not stand as agreed (guarantee 2) | Follows the route for the Management Team's own deadlocks; Open: whether the people strategy is weighty enough for the CEO or the CTO to decide (entry, Exceptions) |
| *Proposed.* What the strategy must hold is asked for | `mgmt.undecided.people-strategy-content-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open question 1) |

## Rules enforced

No catalog policy or invariant covers the people strategy. Recorded statements that show in this contract:

- People strategy for the company as a whole sits in Talent acquisition (Management domain map): guarantee 1.
- The Management Team makes its own collective decisions by consensus (Management domain map, Team Management): precondition 2 and guarantee 2. Settled by steward survey Human Resources 15.
- "Personal data stays inside this domain" (Management domain map, Human Resources): guarantee 4, since the strategy leaves Human Resources for the Management Team's decision.
- "Hiring decisions stay with the teams" (Management domain map, Human Resources); `pt:catalog/policy/team-selects-its-own-members`: guarantee 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: what is carried into pay and reward decisions (guarantee 3) never moves pay outside the published rates; that is upheld in the [pay and reward decisions contract](pay-and-reward-decisions.md).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| People strategy | requires | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | The strategy follows the corporate themes and goals (precondition 1; graph: "source of the corporate themes and goals the people strategy follows") |
| People strategy | precedes | Workforce planning (`mgmt:capability/workforce-planning`) | The strategy is drafted at stage 3 and the workforce plan at stage 4; no source says the plan depends on the strategy |
| People strategy | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The drafted strategy goes to the Management Team's agreement (stage 5) |
| People strategy | precedes | Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | The agreed strategy is carried into pay and reward decisions (stage 6; graph: "the strategy carried into pay and reward decisions"). Pay and reward decisions do not depend on a strategy existing |
| People strategy | precedes | Benefits programme design (`mgmt:capability/benefits-programme-design`) | The agreed strategy is carried into benefits and well-being programmes (stage 6; graph: "the strategy carried into benefits and well-being programmes") |

## Links

- Capability entry: [`../capabilities/people-strategy.md`](../capabilities/people-strategy.md)
- Specification: [`../specifications/people-strategy.feature`](../specifications/people-strategy.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md); none in a catalog for the strategy itself
- Decisions: Management domain map, Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?" and "How are the Management Team's own deadlocks resolved?"
- Cross-domain contracts it relies on: none. No context-map row carries the corporate themes and goals from Strategy to Talent acquisition, or the drafted strategy to Consensus decisions & escalation, so none could be written (open question 1).

## Open questions

1. Two hand-overs cross a domain boundary with no context-map row: the corporate themes and goals from Strategy to Talent acquisition, and the drafted strategy from Talent acquisition to Consensus decisions & escalation with the decision back. Reported, not invented.
2. Settled by steward survey Human Resources 15: precondition 2 and guarantees 2 and 6 rest on that decision.
3. What the strategy holds (entry, open question 1): the Outputs table names it by kind only.
4. Whether the portfolio's team capacity needs and the teams' staffing intentions are inputs to the strategy or only to the workforce plan; the journey takes them in before both (stages 1 and 2). Funding envelopes are an input to neither (steward survey Human Resources 15).
5. Whether the agreed strategy leaves Human Resources at all (to the teams, to Business Support), and by which row (entry, open questions 3 and 8). How far it reaches a team is settled (steward survey Human Resources 15: it informs the teams and binds none; guarantee 5), so `mgmt.undecided.people-strategy-reach-over-teams` is no longer used here (second open register, Confirmation 16, 10 December 2026).
