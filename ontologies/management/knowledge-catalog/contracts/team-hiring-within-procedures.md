---
id: mgmt:catalog/contract/team-hiring-within-procedures
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/team-hiring-within-procedures
graph_nodes: [mgmt:capability/team-hiring-within-procedures]
sources:
  - mgmt:catalog/capability/team-hiring-within-procedures
  - mgmt:catalog/specification/team-hiring-within-procedures
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/new-hire-intake
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Team hiring within procedures: capability contract

Promises the Management Team that the person it selected for itself, and nobody else, is handed over for employment within corporate personnel and budget procedures; and promises Talent acquisition that a Management Team hire reaches intake only on the team's selection by consensus, for a published role. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's selection | The selected person's identity, as the team's consensus decision | Membership & hiring (Member selection); the decision is made in Consensus decisions & escalation. Held in Membership & hiring | yes | always, for the hand-over |
| The published role the person was selected for | Which published role | Talent acquisition (Role and pay frameworks) | no | always |
| The hiring procedures | The corporate procedures a team hires within; content Open | Talent acquisition | no | always; Open while none is published |
| The budget confirmation | That the hire fits the Management Team's own operating budget (fits / does not fit) | Team budget & profit-share allocation; Management Team budget steward | no | always. Open: what "fits" means |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The selected hire, handed over for employment | The selected person's identity and the published role the person was selected for. Open: what else is handed over | Talent acquisition (New-hire intake); held in Membership & hiring until hand-over, then in Human Resources | yes |
| The budget confirmation, recorded | That the hire fits the team budget | Membership & hiring | no |

## Preconditions

1. The Management Team has selected the person by consensus (specification, "The Management Team's selected member is handed over for employment"; made true by `mgmt:capability/member-selection` and `mgmt:capability/consensus-decision-making`).
2. The person was selected for a published role (specification, "The new member is hired into a published role at its published base pay"; made true by `mgmt:capability/role-and-pay-frameworks`).
3. The Management Team budget steward has confirmed that the hire fits the team budget (specification, first scenario; `mgmt:journey/mgmt-member-hiring`, stage 2). Needed for the hand-over only; recording the confirmation is part of this capability.

## Guarantees

1. The person the team selected by consensus is handed over to Talent acquisition for employment, and the choice of person remains the team's ("The Management Team's selected member is handed over for employment").
2. Without a selection by consensus, nobody is handed over ("Nobody is handed over without a selection by consensus").
3. The hand-over never employs the person and carries no offer: the offer and the hire approval sit in Talent acquisition and the employment agreement in Employment & separation ("The hand-over does not itself employ the person").
4. The hand-over names the published role, and no base pay other than its published rate is put forward ("The new member is hired into a published role at its published base pay").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for and the team has not selected a person by consensus | `mgmt.not-ready.own-member-not-selected` | Nobody is handed over | Take the selection to the team's consensus decision. Open: what the team does when it cannot reach consensus on a member |
| A hand-over is asked for and the fit with the team budget is not confirmed | `mgmt.not-ready.team-budget-fit-not-confirmed` | Nobody is handed over | Ask the Management Team budget steward for the confirmation |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | Nobody is handed over | See the role and pay frameworks contract |
| The hire does not fit the team budget, the hiring procedures or a published role and rate | `mgmt.undecided.hire-outside-procedures-budget-or-rate` | Open | Stops and raises the open question (entry, open question 4) |
| No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stops and raises the open question |
| The role to be filled is a C-level role | `mgmt.undecided.own-hire-c-level-role` | Open: the board sets the C-level roles; how that joins the team's own hiring is not modelled | Stops and raises the open question (entry, open question 3) |
| The people who would receive, approve or make the offer for the hire belong to the team that selected the person | `mgmt.undecided.own-hire-conflict-of-interest` | Open: no rule says how Governance's conflict-of-interest rule applies | Stops and raises the open question (entry, open question 2) |
| After hand-over, a published condition is not met, or the selected person withdraws | the intake contract's own code, passed on (`mgmt.declined.published-condition-not-met`, `mgmt.withdrawn.selected-person-withdrew`) | See the [new-hire intake contract](new-hire-intake.md) | Open: what the team does with its vacancy |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: preconditions 2 and 3, guarantee 1, and the procedure errors.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2 and guarantee 4.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 3 (the approval is intake's, on published conditions only).
- `pt:catalog/invariant/consensus-not-voting` (points 1 and 2, as far as the sources extend them to every team; entry, Rules): precondition 1 and guarantee 2.
- `mgmt:catalog/invariant/only-management-ends-employment`: the employment that follows is not one this capability can end.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team hiring within procedures | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 2: the hand-over names a published role |
| New-hire intake (`mgmt:capability/new-hire-intake`) | requires | Team hiring within procedures | For a Management Team hire, intake's precondition 1 (a team passes on the person it has selected) holds only through this hand-over (`mgmt:journey/new-hire-employment`, stage 1) |

Edges to Member selection, Consensus decision-making and Operating budget planning belong to `mgmt:journey/mgmt-member-hiring`, which has not been taken through these phases; they are noted in the preconditions only.

## Links

- Capability entry: [`../capabilities/team-hiring-within-procedures.md`](../capabilities/team-hiring-within-procedures.md)
- Specification: [`../specifications/team-hiring-within-procedures.feature`](../specifications/team-hiring-within-procedures.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review: "How do the Management, Business Support and Technical Teams run themselves?"; "Does new-hire intake approve the hire a team has selected?"; "Who makes the offer to the person a team has selected" (4 December 2026); "Who sets the C-level roles?"
- Cross-domain contracts it relies on: none exists. [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md) covers Product Teams only.

## Open questions

1. No context-map row carries the selected hire from Membership & hiring (Team Management) to Talent acquisition (Human Resources), so no cross-domain contract was written and the tool design has no event.
2. No context-map row carries the budget confirmation from Team budget & profit-share allocation; both subdomains are in Team Management, where a model may be shared.
3. Whether the offer for a Management Team hire is made in Talent acquisition, as the decision of 4 December 2026 reads, or by a member, as the graph's mode reason reads (entry, open question 1). Guarantee 3 follows the decision.
4. Whether the budget confirmation is a condition of the hand-over (precondition 3) rests on a candidate journey stage only, not on a recorded decision.
5. What the team does when a hire is declined at intake, the person withdraws, or the team changes its selection after hand-over.
