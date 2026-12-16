---
id: mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/talent-acquisition
  to: bss:subdomain/membership-hiring
  carries: "The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/talent-acquisition
  - bss:subdomain/membership-hiring
  - mgmt:capability/new-hire-intake
sources:
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Business Support Team and Talent acquisition, \"The outcome of a hire the team handed over\", out to the team)"
  - "ontologies/business-support/domain-models/context-map.md (Management Team: Membership & hiring, \"The outcome of a hire the team handed over\", into Business Support)"
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-057, mgmt3-058, conflict A7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - mgmt:catalog/capability/new-hire-intake
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires
  - mgmt:catalog/policy/hire-approval-on-published-conditions
---

# Talent acquisition to Business Support's Membership & hiring, hire outcomes: cross-domain contract

Tells the Business Support Team, for a hire it selected and handed over itself, how intake ended: the hire was approved against the published conditions of employment, it was declined on a published condition that is not met, or the selected person withdrew. It is the Business Support copy of the Product Team contract [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md), with the same three event ids and only the receiver changed (third open register, mgmt3-058 option (c); Human Resources 8: every team's hire takes the same route). The employee handed back on the first day travels on its own row and is not part of this contract.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Business Support Team | Talent acquisition | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring (Q-104; Board answer C-06) | Out to the team |

Mirrored in the Business Support map (Management Team: Membership & hiring, "The outcome of a hire the team handed over ... from Talent acquisition", into Business Support).

## Owner

Talent acquisition (Human Resources, Management Team) owns the meaning of the hire approval, the decline and the withdrawal notice. Membership & hiring (Team Management, Business Support Team) is its customer and owns what the team does next. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/new-hire-intake` (operations `approve-hire`, `decline-hire`, `record-withdrawal`). Receiving operation, named by `bss-team-management`: `bss:operation/hiring-under-corporate-procedures/record-hire-outcome` (its three `consumes` entries are written, bss3-013).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The hire approval | That the selected person meets every published condition tested so far, on condition that eligibility is verified (`mgmt:event/new-hire-intake/hire-approved`, from `approve-hire`) | yes; held in Talent acquisition | After the checks the published conditions call for |
| The decline and the condition it rests on | Which published condition is not met; never the findings of a check (`mgmt:event/new-hire-intake/hire-declined-on-condition`, from `decline-hire`) | yes; held in Talent acquisition | When a published condition is reported as not met |
| That the selected person withdrew | The fact only: no reason and no other personal data (`mgmt:event/new-hire-intake/selected-person-withdrew`, from `record-withdrawal`) | yes; held in Talent acquisition | When the person withdraws or declines the offer before employment starts |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Membership & hiring on this link | The selected hire reaches intake on its own row ("The team's selected hire, handed over by the team only") | | |

## Permitted interactions

Kind of interface: a service (the outcome of taking on the person the team selected). The approval is limited to published conditions by a recorded decision; it is not a routine approval gate on the team's choice.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Talent acquisition | Tell the team that the hire is approved, declined on a named published condition, or that the person withdrew | Pass the findings of a check, the reason for a withdrawal or any other fact about the person; put another candidate in the person's place; tell the team what to do next |
| Membership & hiring (Business Support Team) | Decide in the team whether to reopen selection or close the vacancy | Treat the message as part of that decision's grounds beyond the fact it carries |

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

- Capability contract on the Management side: [new-hire-intake](new-hire-intake.md). Business Support: [`hiring-under-corporate-procedures`](../../../business-support/knowledge-catalog/contracts/hiring-under-corporate-procedures.md).
- Same pattern: [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md) (Product Teams), [`talent-acquisition-to-tech-membership-hiring-hire-outcomes`](talent-acquisition-to-tech-membership-hiring-hire-outcomes.md) (Technical Team).
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md)

## Open questions

1. What the team is told beyond the condition when a hire is declined (background-check entry, open question 9).
2. The event entries in `new-hire-intake.yaml` name one counterpart each; the same three ids are emitted once per receiving team's contract (mgmt3-050 (a): ids never change; tooling reads the emitters from the operations files).
