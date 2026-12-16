---
id: tech:catalog/contract/hiring-within-corporate-procedures
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/hiring-within-corporate-procedures
graph_nodes: [tech:capability/hiring-within-corporate-procedures]
sources:
  - tech:catalog/capability/hiring-within-corporate-procedures
  - tech:catalog/specification/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/new-hire-intake
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes
---

# Hiring within corporate procedures: capability contract

Promises the Technical Team that the person it has selected, and nobody else, is handed over for employment, and only with the Membership coordinator's approval of the hand-over; and promises the Management Team that only a person the team has selected by consensus is handed over. It sits in **Membership & hiring** (Technical Team, Team Management domain) and is used at stage 1 of `mgmt:journey/new-hire-employment` and at stage 7 of `tech:journey/member-hiring`. It fills the slot Hiring within corporate procedures (common) (`mgmt:capability/common-hiring-within-corporate-procedures`), whose contract is the common version. The grouping of inputs and outputs is *Proposed*.

There is no budget confirmation in this contract (decision of 5 December 2026, Management domain map, Decisions from review): the budget check is the team's own check at stage 2 of the journey, a check and not an approval, and it is not part of this capability. See Preconditions.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's selection | The selected person's identity, as the team's consensus decision | Membership & hiring (Member selection); held there, the team's own records | yes | always |
| The published role the person was selected for | Which published role | Talent acquisition, Management Team. No context-map row carries it to this subdomain (open question 1) | no | always |
| The hiring procedures | The corporate procedures a team hires within; *Proposed:* content Open | Talent acquisition, Management Team (graph, "the corporate hiring procedures"). No context-map row (open question 1) | no | always |

The staffing need and the team's operating budget are no longer inputs: they served the budget confirmation, which was removed by the decision of 5 December 2026.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The selected hire, handed over for employment | The selected person's identity and the published role the person was selected for. *Proposed:* What else is handed over is Open | Talent acquisition, Management Team (New-hire intake), on the two-way context-map row (mgmt3-057); cross-domain contract `talent-acquisition-to-tech-membership-hiring-hire-outcomes` | yes; held in Membership & hiring until hand-over, then in Human Resources |
| That the hire has not proceeded | A fact about the hire, with the reason by kind | The team | no |

The confirmation of budget for the hire is no longer an output (decision of 5 December 2026).

## Preconditions

1. Removed by the decision of 5 December 2026 (there is no budget confirmation, so the staffing need is no precondition of this capability; the need is stated at stage 1 of the journey, in Staffing needs planning). The number is kept so that references to the preconditions below still hold.
2. Removed by the decision of 5 December 2026 (there is no budget confirmation, so the team's operating budget is no precondition of this capability; the team's own budget check sits at stage 2 of the journey, in Operating budget planning). The number is kept.
3. The team has selected the person by consensus (specification, "The selected hire is handed over for employment"; made true by `tech:capability/member-selection` and `tech:capability/consensus-decision-making`).
4. The person was selected for a published role (same scenario; made true by `mgmt:capability/role-and-pay-frameworks`; `mgmt:catalog/policy/published-roles-and-base-pay`).
5. The hiring procedures the team hires within are published (`mgmt:capability/hiring-procedures`; `mgmt:catalog/policy/hiring-within-corporate-procedures`, point 2). They are not yet defined: see Error behaviour.

There is no budget condition on the hand-over: the budget check is the team's own check at stage 2, and nobody confirms or approves the budget for a hire (decision of 5 December 2026, Management domain map, Decisions from review; common entry, differences 2 and 4). The result of that check binds where the vacancy is opened (stage 3: the vacancy cannot be opened until the hire fits the existing budget), not here.

## Guarantees

1. Removed by the decision of 5 December 2026 (there is no budget confirmation, so none is recorded). The number is kept so that references to the guarantees below still hold.
2. *Proposed.* A selected hire is handed over to the Management Team for employment once the Membership coordinator has approved the hand-over ("The selected hire is handed over for employment"). The approval is of the hand-over, never of a budget: no role confirms or approves the budget for a hire (decision of 5 December 2026).
3. *Proposed.* Without the Membership coordinator's approval no hire is handed over ("No hire proceeds without the Membership coordinator's approval").
4. Nobody is handed over whom the team has not selected; this capability never chooses, weighs or replaces the person ("Nobody is handed over whom the team has not selected"). The outcome of consensus facilitation and escalation is not the team's selection, so nobody is handed over on it alone ("Nobody is handed over on the outcome of an escalation alone"; decision of 5 December 2026, Management domain map, Decisions from review).
5. It never makes the offer of employment and never employs the person: the offer and the employment agreement are handled in the Management Team ("The team's side of hiring neither makes the offer nor employs the person").
6. After hand-over, the Management Team approves the hire against specific published conditions of employment only and does not otherwise substitute its judgment for the team's (`mgmt:catalog/policy/hire-approval-on-published-conditions`). This is promised by New-hire intake, not by this capability; its scenarios are in the Management Team's intake specification, which is worded for a Product Team (open question 3).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). The four codes that only served the budget confirmation (no staffing need identified, no operating budget, budget for the hire not confirmed, budget does not cover the hire) were removed with the decision of 5 December 2026.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not selected a person by consensus | `tech.not-ready.member-not-selected` | No hire is handed over | Take the selection to the team's consensus decision (Member selection). A selection the team cannot reach by consensus goes to Business Support's consensus facilitation first, then to escalation to the Management Team (Governance) (decision of 5 December 2026). The outcome of that route cannot be handed over as the team's selection: it only returns the matter to the team, which must first reach consensus on a candidate itself (guarantee 4). Settled (K-04): with no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need (The Board, 10 December 2026) |
| *Proposed.* The Membership coordinator has not approved the hand-over | `tech.not-ready.hand-over-not-approved` | No hire is handed over | Put the prepared hand-over to the Membership coordinator |
| The role is not a published one | `mgmt.not-found.role-not-published` | No hire is handed over | *Proposed:* Stop; whether a team may request a role is Open (Management Team) |
| *Proposed.* No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stop and raise the open question |
| The selected hire is declined at intake on a published condition of employment | `mgmt.declined.published-condition-not-met` (the Management Team's code) | Nobody is employed from this hand-over | Return to the selection among the remaining candidates; if none is left, return to sourcing (Product Team steward survey, Management 2; the Product Team's route, which every team's hire takes, Management steward survey, Human Resources 8) |
| The selected person withdraws | `mgmt.withdrawn.selected-person-withdrew` (the Management Team's code) | Nobody is employed from this hand-over | As for a decline at intake |

Corporate personnel and budget procedures bind at intake only once published as conditions of employment, so a hire that "does not fit corporate procedures" is a decline on a published condition; `tech.undecided.hire-outside-corporate-procedures` is withdrawn with the Product Team's code (Management 2).

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: preconditions 3 and 5, guarantee 4 and the last two error rows.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 4.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 5 (point 7, the offer) and guarantee 6.
- `mgmt:catalog/invariant/only-management-ends-employment`: the limit of the team's side; guarantee 5.

No rule in a catalog stands behind guarantees 2 and 3 (the Membership coordinator's approval of the hand-over); they rest on the graph's mode reason, which is a candidate. The common version leaves this approval out as a difference that is not decided (common entry, difference 3).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/hiring-within-corporate-procedures` | requires | `tech:capability/member-selection` | Precondition 3: the hand-over carries the team's selection (`tech:journey/member-hiring`, stage 6 before stage 7) |
| `tech:capability/hiring-within-corporate-procedures` | requires | `mgmt:capability/hiring-procedures` | Precondition 5: the procedures hired within are kept there |
| `mgmt:capability/new-hire-intake` | requires | `tech:capability/hiring-within-corporate-procedures` | For a Technical Team hire, intake starts only when the team passes on the person it has selected (`mgmt:journey/new-hire-employment`, stage 1). The other teams' hiring capabilities are alternative sources of the same precondition |

Removed with the decision of 5 December 2026, because they rested on the budget confirmation at stage 2: this capability `requires` `tech:capability/operating-budget-planning`, and `tech:capability/staffing-needs-planning` `precedes` this capability. The graph may still carry these two edges; it is not edited here.

## Links

- Capability entry: [`../capabilities/hiring-within-corporate-procedures.md`](../capabilities/hiring-within-corporate-procedures.md)
- Specification: [`../specifications/hiring-within-corporate-procedures.feature`](../specifications/hiring-within-corporate-procedures.feature)
- Common version (the slot this capability fills): [`common-hiring-within-corporate-procedures`](../../../management/knowledge-catalog/contracts/common-hiring-within-corporate-procedures.md)
- Rules: [hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md), [published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review (4 December 2026): "Does new-hire intake approve the hire a team has selected?"; "Who makes the offer to the person a team has selected: the team or the Management Team?"; (5 December 2026): "Is a budget confirmation a condition of opening a vacancy or of handing a selected hire over?"; "When a team other than a Product Team cannot reach consensus on a hiring decision (to open the vacancy, or to select a candidate), where does it go?"; "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?". Technical Team domain map, Decisions from review: "How does the Technical Team run itself?"
- Cross-domain contracts it relies on: [`talent-acquisition-to-tech-membership-hiring-hire-outcomes`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-tech-membership-hiring-hire-outcomes.md) (Management Team, draft), for the selected hire out and the approval, decline or withdrawal back. The Product Team counterpart is [`member-selection-and-hiring`](../../../product-team/knowledge-catalog/contracts/member-selection-and-hiring.md).

## Open questions

1. No context-map row carries the published role and the hiring procedures and conditions into the Technical Team's Membership & hiring; those inputs rest on the graph and the journey maps only. The selected hire out and the approval, decline or withdrawal back cross on the two-way row (mgmt3-057) under `talent-acquisition-to-tech-membership-hiring-hire-outcomes`.
2. *Settled (Product Team steward survey, Management 2; Management steward survey, Human Resources 8):* corporate procedures bind at intake only once published as conditions; a decline at intake or a withdrawal returns to selection, then to sourcing if no candidate is left. Their content is still not defined. Also settled; no longer open: a hire the team's budget does not cover. The vacancy cannot be opened until the hire fits the existing budget, so no such hire reaches the hand-over (decision of 5 December 2026); what the team does after a result of "does not fit" is a question of the budget check, not of this contract.
3. Whether the published conditions of employment and the checks apply to the Technical Team's own hires as to a Product Team's (Management domain map, open question 8, fifth item), and whether the intake specification's scenarios, worded for a Product Team, hold for this team.
4. What the Membership coordinator's approval covers, and on what grounds it may be withheld. *Proposed:* that the hand-over reflects the team's selection and the published role; never the choice of person, and never the budget (decision of 5 December 2026: no role confirms or approves the budget for a hire). Whether the approval stays at all is not decided: the common version leaves it out (common entry, difference 3).
5. What the team hands over beyond the selected person's identity and the published role, and what it is told about the offer and its answer. What it does when a hire is declined at intake or the selected person withdraws is settled (Management 2; Error behaviour).
6. Settled; no longer open: there is no Team budget steward's confirmation, as a result of Operating budget planning or as a step of this capability (decision of 5 December 2026: the budget check is the team's own, a check and not an approval). The number is kept so that references to the questions below still hold.
7. Sourcing of candidates and the use of recruiting partners is not in this contract (entry, open question 9).
8. Which hiring rules are law: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province.
