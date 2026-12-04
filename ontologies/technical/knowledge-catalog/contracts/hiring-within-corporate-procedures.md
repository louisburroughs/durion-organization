---
id: tech:catalog/contract/hiring-within-corporate-procedures
status: draft
steward: TBD
version: 0.1.0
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
---

# Hiring within corporate procedures: capability contract

Promises the Technical Team that a hire it has selected goes forward only with a confirmed budget and the Membership coordinator's approval, and promises the Management Team that only a person the team has selected is handed over for employment. It sits in **Membership & hiring** (Technical Team, Team Management domain) and is used at stage 1 of `mgmt:journey/new-hire-employment` and at stages 2 and 7 of `tech:journey/member-hiring`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The staffing need | That the team needs a new member, and for which skills | Membership & hiring (Staffing needs planning) | no | always |
| The team's operating budget | The budget the cost of the hire is set against | Team budget & profit-share allocation (graph, "confirmation of budget for the hire") | no | always |
| The team's selection | The selected person's identity | Membership & hiring (Member selection); held there, the team's own records | yes | for the hand-over |
| The published role the person was selected for | Which published role | Talent acquisition, Management Team. No context-map row carries it to this subdomain (open question 1) | no | for the hand-over |
| The hiring procedures | The corporate procedures a team hires within; content Open | Talent acquisition, Management Team (graph, "the corporate hiring procedures"). No context-map row (open question 1) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The confirmation of budget for the hire | That the budget for the hire is confirmed | Membership & hiring; the Membership coordinator | no |
| The selected hire, handed over for employment | The selected person's identity and the published role the person was selected for. What else is handed over is Open | Talent acquisition, Management Team (New-hire intake). No context-map row (open question 1) | yes; held in Membership & hiring until hand-over, then in Human Resources |
| That the hire has not proceeded | A fact about the hire, with the reason by kind | The team | no |

## Preconditions

1. The Technical Team has identified a staffing need (specification, "The budget for the hire is confirmed"; made true by `tech:capability/staffing-needs-planning`).
2. The team has an operating budget (same scenario; made true by `tech:capability/operating-budget-planning`).
3. The team has selected the person by consensus (specification, "The selected hire is handed over for employment"; made true by `tech:capability/member-selection`). Needed for the hand-over only.
4. The person was selected for a published role (same scenario; made true by `mgmt:capability/role-and-pay-frameworks`; `mgmt:catalog/policy/published-roles-and-base-pay`). Needed for the hand-over only.
5. The hiring procedures the team hires within are published (`mgmt:capability/hiring-procedures`; `mgmt:catalog/policy/hiring-within-corporate-procedures`, point 2). They are not yet defined: see Error behaviour.

## Guarantees

1. The confirmation of budget for the hire is recorded for the team ("The budget for the hire is confirmed").
2. A selected hire is handed over to the Management Team for employment once the budget for the hire is confirmed and the Membership coordinator has approved the hand-over ("The selected hire is handed over for employment"). That the budget confirmation is a condition is *Proposed* (entry, open question 4).
3. Without the Membership coordinator's approval no hire is handed over ("No hire proceeds without the Membership coordinator's approval").
4. Nobody is handed over whom the team has not selected; this capability never chooses, weighs or replaces the person ("Nobody is handed over whom the team has not selected").
5. It never makes the offer of employment and never employs the person: the offer and the employment agreement are handled in the Management Team ("The team's side of hiring neither makes the offer nor employs the person").
6. After hand-over, the Management Team approves the hire against specific published conditions of employment only and does not otherwise substitute its judgment for the team's (`mgmt:catalog/policy/hire-approval-on-published-conditions`). This is promised by New-hire intake, not by this capability; its scenarios are in the Management Team's intake specification, which is worded for a Product Team (open question 3).

## Error behaviour

Codes with the prefix `tech` are new and proposed with this contract; the Technical Team has no `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No staffing need has been identified | `tech.not-ready.staffing-need-not-identified` | No budget is confirmed and nothing is prepared | Take the need to Staffing needs planning |
| The team has no operating budget to set the hire against | `tech.not-ready.operating-budget-missing` | No budget is confirmed for the hire | Set the team's operating budget (Operating budget planning) |
| The budget for the hire has not been confirmed | `tech.not-ready.hire-budget-not-confirmed` | No hire is handed over | Ask the Team budget steward for the confirmation |
| The team has not selected a person | `tech.not-ready.member-not-selected` | No hire is handed over | Return to Member selection |
| The Membership coordinator has not approved the hand-over | `tech.not-ready.hand-over-not-approved` | No hire is handed over | Put the prepared hand-over to the Membership coordinator |
| The role is not a published one | `mgmt.not-found.role-not-published` | No hire is handed over | Stop; whether a team may request a role is Open (Management Team) |
| The budget does not cover the hire | `tech.undecided.hire-not-within-budget` | Open: no rule says whether the hire stops, is deferred or goes to a funding request | Stop and raise the open question (entry, open question 3) |
| The hire does not fit corporate personnel and budget procedures | `tech.undecided.hire-outside-corporate-procedures` | Open: the procedures are not defined | Stop and raise the open question (entry, open question 2) |
| No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stop and raise the open question |

Passed back from the Management Team after hand-over, defined in `mgmt:catalog/contract/new-hire-intake`: `mgmt.declined.published-condition-not-met` and `mgmt.withdrawn.selected-person-withdrew`. What this capability does when either comes back is Open.

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: preconditions 3 and 5, guarantee 4 and the last two error rows.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 4.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 5 (point 7, the offer) and guarantee 6.
- `mgmt:catalog/invariant/only-management-ends-employment`: the limit of the team's side; guarantee 5.

No rule in a catalog stands behind guarantees 1 to 3; they rest on the journey stages and the graph's mode reason, which are candidates.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/hiring-within-corporate-procedures` | requires | `tech:capability/member-selection` | Precondition 3: the hand-over carries the team's selection (`tech:journey/member-hiring`, stage 6 before stage 7) |
| `tech:capability/hiring-within-corporate-procedures` | requires | `tech:capability/operating-budget-planning` | Precondition 2: the budget the hire is confirmed against (`tech:journey/member-hiring`, stage 2) |
| `tech:capability/hiring-within-corporate-procedures` | requires | `mgmt:capability/hiring-procedures` | Precondition 5: the procedures hired within are kept there |
| `tech:capability/staffing-needs-planning` | precedes | `tech:capability/hiring-within-corporate-procedures` | `tech:journey/member-hiring`, stage 1 before stage 2 |
| `mgmt:capability/new-hire-intake` | requires | `tech:capability/hiring-within-corporate-procedures` | For a Technical Team hire, intake starts only when the team passes on the person it has selected (`mgmt:journey/new-hire-employment`, stage 1). The other teams' hiring capabilities are alternative sources of the same precondition |

## Links

- Capability entry: [`../capabilities/hiring-within-corporate-procedures.md`](../capabilities/hiring-within-corporate-procedures.md)
- Specification: [`../specifications/hiring-within-corporate-procedures.feature`](../specifications/hiring-within-corporate-procedures.feature)
- Rules: [hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md), [published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review (4 December 2026): "Does new-hire intake approve the hire a team has selected?"; "Who makes the offer to the person a team has selected: the team or the Management Team?". Technical Team domain map, Decisions from review: "How does the Technical Team run itself?"
- Cross-domain contracts it relies on: none exists for this team. `mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires` covers Product Teams only, and no context-map row carries the Technical Team's hand-over, so none was written (open question 1). The Product Team counterpart is [`member-selection-and-hiring`](../../../product-team/knowledge-catalog/contracts/member-selection-and-hiring.md).

## Open questions

1. No context-map row links the Technical Team's Membership & hiring and Talent acquisition for hiring procedures and conditions in, the selected hire out, or the hire approval and the employee back. The inputs and outputs marked above rest on the graph and the journey maps only.
2. Corporate personnel and budget procedures are not defined, so a hire that does not fit them has no outcome; nor has a hire the budget does not cover.
3. Whether the published conditions of employment and the checks apply to the Technical Team's own hires as to a Product Team's (Management domain map, open question 8, fifth item), and whether the intake specification's scenarios, worded for a Product Team, hold for this team.
4. What the Membership coordinator's approval covers, and on what grounds it may be withheld. *Proposed:* that the hand-over reflects the team's selection, the published role and the confirmed budget; never the choice of person.
5. What the team hands over beyond the selected person's identity and the published role; what it is told about the offer and its answer; what it does when a hire is declined at intake or the selected person withdraws.
6. Whether the Team budget steward's confirmation is a result of Operating budget planning or a step of this capability: the journey lists both capabilities at stage 2. The hand-over inside the Team Management domain needs no cross-domain contract (the domain's subdomains may share a model).
7. Sourcing of candidates and the use of recruiting partners is not in this contract (entry, open question 9).
8. Which hiring rules are law: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province.
