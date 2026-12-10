---
id: mgmt:catalog/contract/workforce-planning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/workforce-planning
graph_nodes: [mgmt:capability/workforce-planning]
sources:
  - mgmt:catalog/capability/workforce-planning
  - mgmt:catalog/specification/workforce-planning
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# Workforce planning: capability contract

Promises the Management Team a workforce plan for the company as a whole, stated in numbers and kinds of roles and drawn from the portfolio's team capacity needs, that stands only once the team has agreed it by consensus, is cut where it does not fit (the gap going to Capital planning), and is carried into the role frameworks, the hiring procedures and collective measures only once agreed. Promises every team that the plan informs it and binds none (steward survey Human Resources 15).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Team capacity needs | The capacity the product and Product Team plans call for (context map: "Team capacity needs") | Product portfolio management | no | always |
| The signal of a collective measure | That a product retirement, sale, team change or company restructuring means many people will leave at once (steward survey Human Resources 3) | Product portfolio management; Strategy. No context-map row carries it to Talent acquisition | no | when a measure is signalled |
| The people strategy | The people strategy for the company as a whole. Open: how the plan is drawn from it | Talent acquisition (People strategy) | no | Open |
| The teams' own staffing intentions | What each team intends for its own membership; never a request for approval. Open: how it is gathered and in what form (entry, open question 1) | Membership & hiring in each team. No context-map row carries it | no | Open |
| That the Management Team has agreed the plan | A recorded decision of the Management Team | Consensus decisions & escalation (Management Team) | no | before anything is carried into frameworks, procedures or collective measures |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft workforce plan | Numbers and kinds of roles the company as a whole will need | Consensus decisions & escalation (Management Team), for the team's agreement, the only approval (steward survey Human Resources 15) | no |
| The gap left by a plan cut to fit | What the cut plan leaves out (steward survey Human Resources 15) | Capital planning. No context-map row carries it | no |
| The sized collective measure | A measure sized in aggregate, in numbers and kinds of roles; no person named (steward survey Human Resources 3) | Collective separation measures (Employment & separation) | no |
| The changes the agreed plan calls for in roles and procedures | A reason to set or revise the role and pay frameworks or the hiring procedures | Talent acquisition (Role and pay frameworks; Hiring procedures) | no |
| The part of the agreed plan that leads to collective measures | Roles and numbers; never who is affected (entry, open question 7) | Employment & separation | no |
| The agreed workforce plan, to be read | The workforce plan. Open: who may read it (entry, open question 8) | Open | no |

No input or output is about a named person. The plan is of roles; the people who hold them are in the employment record, in Employment & separation.

## Preconditions

1. The team capacity needs have been supplied from Product portfolio management (Management context map, "Product portfolio management to Talent acquisition: Team capacity needs"; specification, "A workforce plan is drafted for the company as a whole").
2. For sizing a collective measure: the signal of the measure has reached workforce planning (steward survey Human Resources 3; "The signal of a collective measure is sized in aggregate"). The funding envelopes are not a precondition (steward survey Human Resources 15).
3. For putting a plan to the Management Team: a draft exists; no role holder's approval is needed first (steward survey Human Resources 15; "The Management Team's consensus is the only approval of the plan").
4. For carrying a plan forward: the Management Team has agreed it (`mgmt:capability/consensus-decision-making`; journey stage 5; specification, "An agreed plan is carried into the role frameworks and hiring procedures").

## Guarantees

1. The plan states the numbers and kinds of roles the company as a whole will need ("A workforce plan is drafted for the company as a whole").
2. The plan names no person, and what is passed on from it is of roles and numbers ("A workforce plan is drafted for the company as a whole"; "A plan that leads to collective measures is passed to Employment & separation").
3. A plan that does not fit is cut until it fits, and the gap is passed to Capital planning; the plan reopens no funding envelope ("A plan that does not fit is cut and the gap goes to Capital planning"; steward survey Human Resources 15).
4. The plan stands only once the Management Team agrees it by consensus, which is its only approval ("The Management Team's consensus is the only approval of the plan"; steward survey Human Resources 15).
5. The plan informs the teams and binds none: it opens no vacancy, selects no person and approves or declines no team's intention ("The plan does not decide a team's hiring"; steward survey Human Resources 15).
6. Only a plan the Management Team has agreed is carried forward, and the changes it calls for are passed on as a reason to set or revise the role and pay frameworks and the hiring procedures ("An agreed plan is carried into the role frameworks and hiring procedures").
7. Where the agreed plan leads to collective measures, that part has passed to Employment & separation ("A plan that leads to collective measures is passed to Employment & separation").
8. A signalled collective measure is sized here in aggregate and passed to Collective separation measures with no person named; who is affected is named there, not here ("The signal of a collective measure is sized in aggregate"; steward survey Human Resources 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team capacity needs have not been supplied | `mgmt.not-ready.workforce-plan-inputs-missing` | No plan is drafted | Asks Product portfolio management for the team capacity needs |
| The teams' staffing intentions are needed and no way of gathering them is decided | `mgmt.undecided.staffing-intentions-collection` | The plan is drafted without them, or not at all: Open. Nothing is asked of a team as an approval | Stops and raises the open question (entry, open question 1) |
| The Management Team does not reach consensus on the plan | `mgmt.declined.consensus-not-reached` | The plan is not agreed and nothing is carried forward. Open: whether the Management Team's deadlock route applies | See [consensus decision-making](common-consensus-decision-making.md) |
| Carrying forward is asked for a plan the Management Team has not agreed | `mgmt.not-ready.workforce-plan-not-agreed` | Nothing is passed to the frameworks, the procedures or Employment & separation | Waits for the team's agreement |
| The workforce plan is asked for and none has been agreed | `mgmt.not-found.workforce-plan-not-made` | Nothing is returned as the plan; a draft is never returned as the agreed plan | Open: what a team relies on meanwhile |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: guarantee 5 (point 1, the team decides) and guarantee 6 (point 2, the procedures and frameworks are corporate).
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 6; a role the plan calls for becomes one a team may hire into only when it is published.
- `pt:catalog/policy/team-selects-its-own-members`: guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Workforce planning | requires | Capital allocation (`mgmt:capability/capital-allocation`) | Was: the plan must fit the funding envelopes. Steward survey Human Resources 15 removes the envelopes as an input, so this edge is to be removed (listed for the graph in the knock-on notes) |
| Investment case management (`mgmt:capability/investment-case-management`) | precedes | Workforce planning | Journey stage 1 before stage 4. Which Product portfolio management capability supplies the team capacity needs is not stated (open question 2) |
| Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | precedes | Workforce planning | Journey stage 1 before stage 4 |
| Membership needs assessment (`mgmt:capability/membership-needs-assessment`) | precedes | Workforce planning | Journey stage 2 before stage 4; how intentions are gathered is open, so no `requires` |
| Member selection and hiring (`pt:capability/member-selection-and-hiring`) | precedes | Workforce planning | As above |
| Staffing needs identification (`bss:capability/staffing-needs-identification`) | precedes | Workforce planning | As above |
| Staffing needs planning (`tech:capability/staffing-needs-planning`) | precedes | Workforce planning | As above |
| People strategy (`mgmt:capability/people-strategy`) | precedes | Workforce planning | Journey stage 3 before stage 4; no source says the plan is produced from the strategy |
| Workforce planning | triggers | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The approved draft is put to the Management Team for its agreement (journey stage 5) |
| Workforce planning | precedes | Team decision recording (`mgmt:capability/team-decision-recording`) | Journey stage 4 before stage 5 |
| Workforce planning | triggers | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | "A workforce plan ... calls for roles or rates to be set or revised" (trigger of `mgmt:journey/role-and-pay-framework-publication`; that contract's Inputs) |
| Workforce planning | triggers | Hiring procedures (`mgmt:capability/hiring-procedures`) | The capability "adjusts the role frameworks and hiring procedures to match" (graph description) |
| Workforce planning | triggers | Collective separation measures (`mgmt:capability/collective-separation-measures`) | "Destination of the plan where it leads to collective measures" (graph); the journey leads to `collective-separation` |
| Workforce planning | precedes | Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | Journey stage 4 before stage 6 |
| Workforce planning | precedes | Benefits programme design (`mgmt:capability/benefits-programme-design`) | Journey stage 4 before stage 6 |

## Links

- Capability entry: [`../capabilities/workforce-planning.md`](../capabilities/workforce-planning.md)
- Specification: [`../specifications/workforce-planning.feature`](../specifications/workforce-planning.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?"
- Cross-domain contracts it relies on: [`product-portfolio-management-to-talent-acquisition-team-capacity-needs`](product-portfolio-management-to-talent-acquisition-team-capacity-needs.md) (draft; owned on the Product portfolio management side) for the row Product portfolio management to Talent acquisition, "Team capacity needs". Its event `mgmt:event/venture-establishment/team-capacity-needs-stated` is consumed by `propose-workforce-plan`, not by vacancy design (Q-050, second confirmation cycle, 10 December 2026).

## Open questions

1. Hand-overs with no context-map row: the gap of a cut plan to Capital planning; the signal of a collective measure from Product portfolio management and Strategy; the teams' staffing intentions from each team's Membership & hiring; the agreed plan to the Business Support and Technical Teams, to the Management Team's own Membership & hiring and to Workplace technology & support (whose planning journeys use this capability). No cross-domain contract was written and the tool design has no event. The hand-overs to Role and pay frameworks, Hiring procedures and Employment & separation stay inside Human Resources, where subdomains may share a model.
2. Which Product portfolio management capability supplies the team capacity needs: for a new venture it is venture establishment (`hand-over-team-capacity-needs`; Q-050); for an existing product it is not stated (the journey uses Investment case management at stage 1, whose description is the message to capital planning, not to Talent acquisition; cross-domain contract, open question 1).
3. This capability both puts the plan to the Management Team and waits for its agreement before carrying it forward, so the pair is reported as `triggers`, not as a two-way `requires` (entry, open questions 4 and 5).
4. Guarantee 3 rests on steward survey Human Resources 15. What the plan must fit, once envelopes are not its input, is not stated by the decision.
5. What the plan holds, its horizon and cycle, and who may read it (entry, open questions 6 and 8).
6. Settled by steward survey Human Resources 3 (guarantee 8): identifying who is affected sits in Collective separation measures; no row here is personal data.
