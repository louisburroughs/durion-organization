---
id: mgmt:catalog/contract/team-hiring-within-procedures
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-057, R-33)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-054)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-021, bss5-055)
  - mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes
---

# Team hiring within procedures: capability contract

Promises the Management Team that the person it selected for itself, and nobody else, is handed over for employment within corporate personnel and budget procedures; and promises Talent acquisition that a Management Team hire reaches intake only on the team's selection by consensus, for a published role. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's selection | The selected person's identity, as the team's consensus decision | Membership & hiring (Member selection); the decision is made in Consensus decisions & escalation. Held in Membership & hiring | yes | always, for the hand-over |
| The published role the person was selected for | Which published role | Talent acquisition (Role and pay frameworks) | no | always |
| *Proposed.* The hiring procedures | The corporate procedures a team hires within; content Open | Talent acquisition | no | always; Open while none is published |
| The outcome at intake | That the hire was approved, declined, or that the selected person withdrew (the fact only, no reason), by the events `mgmt:event/new-hire-intake/hire-approved`, `hire-declined-on-condition` and `selected-person-withdrew`, consumed at `hand-over-selected-member` (third open register mgmt3-057, option (a), 10 December 2026), under the cross-domain contract `talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` (mgmt4-054) | Talent acquisition (New-hire intake), on the widened row "approval, decline or the selected person's withdrawal" | yes | after hand-over |

No budget fact is an input: the row "The budget confirmation" was removed by the decision of 5 December 2026 (there is no budget confirmation; see Preconditions).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A request to find recruiting partners, with the hiring need; or a request for help engaging a chosen partner | That the team wants outside help to fill a hiring need and what it needs filled; or the partner it has chosen (a business, not a person). No candidate data (guarantee 6) | Recruiting partner sourcing, Business Support Team, on the two-way row of bss5-055 (Recruiting partner sourcing; no cross-domain contract yet) | no |
| The selected hire, handed over for employment | The selected person's identity and the published role the person was selected for. Open: what else is handed over | Talent acquisition (New-hire intake); held in Membership & hiring until hand-over, then in Human Resources | yes |

No budget fact is an output: the row "The budget confirmation, recorded" was removed by the same decision.

## Preconditions

1. The Management Team has selected the person by consensus (specification, "The Management Team's selected member is handed over for employment"; made true by `mgmt:capability/member-selection` and `mgmt:capability/consensus-decision-making`). The earlier alternative "or, for the CEO or CTO founder role, the board has selected the person" is removed: a founder is not hired (Board answer 1, open register mgmt2-011). A successor CEO or CTO is chosen and appointed by the board, not selected by the team, and joins through the usual new-hire intake (Confirmation 1 of the second open register, 10 December 2026); Board reporting (Governance), not this capability, passes the appointee to intake (second confirmation cycle, Q-018, 10 December 2026).
2. The person was selected for a published role (specification, "The new member is hired into a published role at its published base pay"; made true by `mgmt:capability/role-and-pay-frameworks`).
3. Removed by the decision of 5 December 2026 (it required the Management Team budget steward's confirmation that the hire fits the team budget). The number is kept so that references still hold.

There is no budget condition on the hand-over: the budget check is the team's own check at stage 2 (`mgmt:capability/operating-budget-planning`), and nobody confirms or approves the budget for a hire (decision of 5 December 2026, Management domain map, Decisions from review; common entry, difference 2). The result of that check binds at the opening of the vacancy (stage 3), not here.

## Guarantees

1. The person the team selected by consensus is handed over to Talent acquisition for employment, and the choice of person remains the team's ("The Management Team's selected member is handed over for employment").
2. Without a selection by consensus, nobody is handed over ("Nobody is handed over without a selection by consensus"). What the CEO or the CTO decides on the team's deadlock, after Business Support's coaching, is direction to the team and not its selection, so nobody is handed over on it alone ("Nobody is handed over on the outcome of an escalation alone"; decision of 5 December 2026, Management domain map, Decisions from review).
3. The hand-over never employs the person and carries no offer: the offer and the hire approval sit in Talent acquisition and the employment agreement in Employment & separation ("The hand-over does not itself employ the person").
4. The hand-over names the published role, and no base pay other than its published rate is put forward ("The new member is hired into a published role at its published base pay").
5. A founder is not hired: no hand-over is made on the team's consensus for the CEO or CTO role. When a founder leaves, the Management Team's hiring journey assists the board: the team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints the successor (Governance); the appointee then joins through the usual new-hire intake ("A founder is not hired; the board appoints a successor CEO or CTO"; Team Management 14 as corrected by Board answer 1, open register mgmt2-011, and Confirmation 1 of 10 December 2026). Any other C-suite role is handed over as for any member, on the team's selection by consensus, within the role the board has set ("Another C-suite role is hired as for any member").
6. When the team wants outside help to fill a hiring need, it may ask Business Support's Recruiting partner sourcing to find recruiting partners, or to help engage a partner it has chosen. The request carries the hiring need, or the chosen partner (a business), never candidate data; what comes back is advice only and binds nobody; Procurement's supplier risk result stays the one that counts; and whether the purchase is a team or a corporate purchase follows mgmt5-005 (the team's own purchase, paid through Team purchase payment) (fifth open register bss5-055, option A; X11). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for and the team has not selected a person by consensus | `mgmt.not-ready.own-member-not-selected` | Nobody is handed over | Take the selection to the team's consensus decision. Settled; no longer open: a selection the team cannot reach by consensus goes to Business Support's coaching and then to the CEO or the CTO (Consensus decision-making (common) contract, guarantee 8; decision of 5 December 2026). What the CEO or the CTO decides cannot be handed over as the team's selection: it only returns the matter to the team, as direction, and the team must first reach consensus on a person itself (guarantee 2). If the team still cannot agree after the CEO's or the CTO's direction, the matter goes to the board of directors, whose answer on a hiring decision is direction; nobody is handed over until the team agrees, and the team may withdraw the need (D-02, E-1, mgmt5-021) |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | Nobody is handed over | See the role and pay frameworks contract |
| *Proposed.* The hire does not fit the hiring procedures or a published role and rate | `mgmt.undecided.hire-outside-procedures-budget-or-rate` | Open: the procedures are not defined | Stops and raises the open question (entry, open question 4). Fit with the team's own budget is not tested here (no budget condition on the hand-over) |
| *Proposed.* No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stops and raises the open question |
| *Proposed.* The people who would receive, approve or make the offer for the hire belong to the team that selected the person | `mgmt.undecided.own-hire-conflict-of-interest` | Open: no rule says how Governance's conflict-of-interest rule applies | Stops and raises the open question (entry, open question 2) |
| After hand-over, a published condition is not met, or the selected person withdraws | the intake contract's own code, passed on (`mgmt.declined.published-condition-not-met`, `mgmt.withdrawn.selected-person-withdrew`); the fact reaches Membership & hiring as intake's event (input "The outcome at intake"; mgmt3-057) | See the [new-hire intake contract](new-hire-intake.md) | *Proposed:* Open: what the team does with its vacancy (open question 5) |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 2, guarantee 1, and the procedure errors.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2 and guarantee 4.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 3 (the approval is intake's, on published conditions only).
- `pt:catalog/invariant/consensus-not-voting` (points 1 and 2, as far as the sources extend them to every team; entry, Rules): precondition 1 and guarantee 2.
- `mgmt:catalog/invariant/only-management-ends-employment`: the employment that follows is not one this capability can end.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team hiring within procedures | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 2: the hand-over names a published role |
| New-hire intake (`mgmt:capability/new-hire-intake`) | requires | Team hiring within procedures | For a Management Team hire, intake's precondition 1 (a team passes on the person it has selected) holds only through this hand-over (`mgmt:journey/new-hire-employment`, stage 1) |

Edges to Member selection and Consensus decision-making belong to `mgmt:journey/mgmt-member-hiring`, which has not been taken through these phases; they are noted in the preconditions only. No edge to Operating budget planning is implied: the hand-over has no budget condition (decision of 5 December 2026).

## Links

- Capability entry: [`../capabilities/team-hiring-within-procedures.md`](../capabilities/team-hiring-within-procedures.md)
- Specification: [`../specifications/team-hiring-within-procedures.feature`](../specifications/team-hiring-within-procedures.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review: "How do the Management, Business Support and Technical Teams run themselves?"; "Does new-hire intake approve the hire a team has selected?"; "Who makes the offer to the person a team has selected" (4 December 2026); "Who sets the C-level roles?"; "Is a budget confirmation a condition of opening a vacancy or of handing a selected hire over?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026); "How are the Management Team's own deadlocks resolved?"
- Common version: [`common-hiring-within-corporate-procedures`](common-hiring-within-corporate-procedures.md), the slot this capability fills.
- Cross-domain contracts it relies on: [`talent-acquisition-to-mgmt-membership-hiring-hire-outcomes`](talent-acquisition-to-mgmt-membership-hiring-hire-outcomes.md) (the outcome at intake; fourth open register mgmt4-054; `hand-over-selected-member` consumes its three events). No contract carries the hand-over itself to Talent acquisition; [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md) covers Product Teams only.

## Open questions

1. No context-map row carries the selected hire from Membership & hiring (Team Management) to Talent acquisition (Human Resources), so no cross-domain contract was written and the tool design has no event.
2. Settled; no longer open: there is no budget confirmation, so no row is needed to carry one (decision of 5 December 2026, Management domain map).
3. *Settled (decision of 4 December 2026; accepted specification):* the offer is made in Talent acquisition on the team's selection (guarantee 3). The graph's mode reason still says a member carries the offer; that is a mode point for the tool designs.
4. Settled; no longer open: no budget confirmation is a condition of the hand-over (decision of 5 December 2026, Management domain map; precondition 3 removed).
5. What the team does when a hire is declined at intake, the person withdraws, or the team changes its selection after hand-over. *Partly settled (third open register mgmt3-057, 10 December 2026):* the approval, the decline and the withdrawal reach the team's Membership & hiring from new-hire intake, as for the other teams; what the team then does is still not recorded. Settled (mgmt4-054): `talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` carries it.
6. Settled (steward survey decision, Team Management 14, as corrected by Board answer 1, open register mgmt2-011): a C-level role no longer stops the hand-over, and a founder is not hired (guarantee 5); the row for `mgmt.undecided.own-hire-c-level-role` was removed. Confirmed on 10 December 2026 (second open register, Confirmation 1): the steps that assist are stating the need, describing the role, and screening and proposing candidates; the team gives its view by consensus; the hand-over to the board is the team's proposal of candidates with its view, and the board chooses and appoints (Governance); the appointee joins through the usual new-hire intake. To be checked against the founding documents once they are in the RAG. *Settled (second confirmation cycle, Q-018 and Q-019, 10 December 2026):* Board reporting passes the appointee to new-hire intake (`mgmt:capability/board-reporting` `precedes` `mgmt:capability/new-hire-intake`, only for a successor CEO or CTO appointed by the board, on the drawn row Governance to Talent acquisition); this capability does not. The team's budget check takes part as information in the team's view to the board, not a gate; a result of "does not fit" is stated in the view and does not bind the board's choice; the role is described through Vacancy definition and the team opens no vacancy on its own consensus; the role description and the stated need go to the board with the team's proposal (the `board-reporting` input "A matter for the board's approval"). *Answered (The Board's role answer R-33, mgmt3-111, 10 December 2026):* the board sets the base pay of a successor CEO or CTO at appointment, on a proposal benchmarked to the South Carolina market, and the Corporate secretary records it; that sits outside this capability.
