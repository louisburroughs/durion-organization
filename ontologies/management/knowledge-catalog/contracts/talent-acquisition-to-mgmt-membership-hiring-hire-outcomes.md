---
id: mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/talent-acquisition
  to: mgmt:subdomain/membership-hiring
  carries: "The hire handed over on the first day; approval, decline or the selected person's withdrawal"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/talent-acquisition
  - mgmt:subdomain/membership-hiring
  - mgmt:capability/new-hire-intake
  - mgmt:capability/team-hiring-within-procedures
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Talent acquisition to Membership & hiring, "The hire handed over on the first day; approval, decline or the selected person's withdrawal")
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-054)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (mgmt4-054)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-057, mgmt3-058, conflict A7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - mgmt:catalog/capability/new-hire-intake
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes
  - mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes
  - mgmt:catalog/policy/hire-approval-on-published-conditions
---

# Talent acquisition to the Management Team's Membership & hiring, hire outcomes: cross-domain contract

Tells the Management Team, for a hire it selected and handed over itself, how intake ended: the hire was approved against the published conditions of employment, it was declined on a published condition that is not met, or the selected person withdrew. Human Resources and Team Management are separate domains of the Management Team, so only agreed messages cross between them. This contract is the Management copy of the Business Support and Technical hire-outcome contracts, with the same three event ids and only the receiver changed (fourth open register, mgmt4-054, settled by consent; third open register, mgmt3-057; Human Resources 8: every team's hire takes the same route). The employee handed over on the first day is on the same context-map row but is not part of this contract.

## Context-map link realized

| From | To | What flows | Basis |
| --- | --- | --- | --- |
| Talent acquisition (Human Resources) | Membership & hiring (Team Management) | The hire handed over on the first day; approval, decline or the selected person's withdrawal | Open register decision mgmt-096; open register 3, mgmt3-057 |

Both subdomains are in the Management Team, so the row appears in the Management context map only (section 1).

## Owner

Talent acquisition (Human Resources, Management Team) owns the meaning of the hire approval, the decline and the withdrawal notice. Membership & hiring (Team Management, Management Team) is its customer and owns what the team does next. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/new-hire-intake` (operations `approve-hire`, `decline-hire`, `record-withdrawal`). Receiving operation (mgmt4-054): `mgmt:operation/team-hiring-within-procedures/hand-over-selected-member` in `mgmt:capability/team-hiring-within-procedures`; its three `consumes` entries are Team Management's to add.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The hire approval | That the selected person meets every published condition tested so far, on condition that eligibility is verified (`mgmt:event/new-hire-intake/hire-approved`, from `approve-hire`) | yes; held in Talent acquisition | After the checks the published conditions call for |
| The decline and the condition it rests on | Which published condition is not met; never the findings of a check (`mgmt:event/new-hire-intake/hire-declined-on-condition`, from `decline-hire`) | yes; held in Talent acquisition | When a published condition is reported as not met |
| That the selected person withdrew | The fact only: no reason and no other personal data (`mgmt:event/new-hire-intake/selected-person-withdrew`, from `record-withdrawal`) | yes; held in Talent acquisition | When the person withdraws or declines the offer before employment starts |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Membership & hiring on this link | The selected hire reaches intake on its own route (the Product Team's route, Human Resources 8) | | |

## Permitted interactions

Kind of interface: a service (the outcome of taking on the person the team selected). The approval is limited to published conditions by a recorded decision; it is not a routine approval gate on the team's choice.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Talent acquisition | Tell the team that the hire is approved, declined on a named published condition, or that the person withdrew | Pass the findings of a check, the reason for a withdrawal or any other fact about the person; put another candidate in the person's place; tell the team what to do next |
| Membership & hiring (Management Team) | Decide in the team, by consensus, whether to reopen selection or close the vacancy | Treat the message as part of that decision's grounds beyond the fact it carries |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Hire approval | Management | Never weighs the team's choice |
| Published conditions of employment | Management | List not yet defined |
| Selected hire | Management | Paired with Selection (of a member) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A published condition of employment is not met | `mgmt.declined.published-condition-not-met` | The team decides in its own Membership & hiring what to do with its vacancy |
| The selected person withdraws before employment starts | `mgmt.withdrawn.selected-person-withdrew` | The team decides whether to reopen selection or close the vacancy; the message is not part of that decision (Q-104) |
| No condition has been published to test against | `mgmt.undecided.conditions-not-defined` | No hire is approved until the conditions are published (mgmt3-064 option A); the team waits |

## Links

- Capability contract on the sending side: [new-hire-intake](new-hire-intake.md). Receiving side: [team-hiring-within-procedures](team-hiring-within-procedures.md) (`mgmt-team-management`).
- Same pattern: [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md) (Product Teams), [`talent-acquisition-to-bss-membership-hiring-hire-outcomes`](talent-acquisition-to-bss-membership-hiring-hire-outcomes.md) (Business Support Team), [`talent-acquisition-to-tech-membership-hiring-hire-outcomes`](talent-acquisition-to-tech-membership-hiring-hire-outcomes.md) (Technical Team).
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md)

## Open questions

1. What the team is told beyond the condition when a hire is declined (background-check entry, open question 9).
2. A `triggers` edge `mgmt:capability/new-hire-intake` → `mgmt:capability/team-hiring-within-procedures` is drawn only if the steward also adds the Business Support and Technical ones (mgmt4-054).
3. The event entries in `new-hire-intake.yaml` name one counterpart each; the same three ids are emitted once per receiving team's contract (mgmt3-050 (a): ids never change).
