---
id: mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/talent-acquisition
  to: tech:subdomain/membership-hiring
  carries: "The selected hire, by the Product Team's route; approval, decline or the selected person's withdrawal back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/talent-acquisition
  - tech:subdomain/membership-hiring
  - mgmt:capability/new-hire-intake
sources:
  - "ontologies/technical/domain-models/context-map.md (Management Team: Membership & hiring, \"The selected hire, by the Product Team's route; approval, decline or the selected person's withdrawal back, from Talent acquisition\", Two-way; conflict A7)"
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Technical Team and Talent acquisition, \"The team's selected hire, handed over by the team\")"
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-057, mgmt3-058, conflict A7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - mgmt:catalog/capability/new-hire-intake
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires
  - mgmt:catalog/policy/hire-approval-on-published-conditions
---

# Talent acquisition to the Technical Team's Membership & hiring, hire outcomes: cross-domain contract

Tells the Technical Team, for a hire it selected and handed over itself, how intake ended: the hire was approved against the published conditions of employment, it was declined on a published condition that is not met, or the selected person withdrew. It follows the Business Support pattern ([`talent-acquisition-to-bss-membership-hiring-hire-outcomes`](talent-acquisition-to-bss-membership-hiring-hire-outcomes.md)): the same three event ids, only the receiver changed (third open register, conflict A7 and mgmt3-058; Human Resources 8: every team's hire, the Technical Team's included, comes back by the same route). It carries only the outcomes. The selected hire going to intake is the Technical Team's to expose, and the employee handed back on the first day travels on its own row. A placement (a person Talent acquisition places in the Technical Team) is not a hire the team selected and is not covered here.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Technical Team | Talent acquisition | The team's selected hire, handed over by the team (the Product Team's route); approval, decline or the selected person's withdrawal back | Two-way |

Technical map, row "Membership & hiring | The selected hire, by the Product Team's route; approval, decline or the selected person's withdrawal back, from Talent acquisition | Two-way"; the Management mirror is the Technical Team row to Talent acquisition ("The team's selected hire, handed over by the team ...").

## Owner

Talent acquisition (Human Resources, Management Team) owns the meaning of the hire approval, the decline and the withdrawal notice. Membership & hiring (Team Management, Technical Team) is its customer and owns what the team does next. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/new-hire-intake` (operations `approve-hire`, `decline-hire`, `record-withdrawal`). Receiving capability, named in A7: `tech:capability/hiring-within-corporate-procedures` (its `consumes` entries are in hiring-within-corporate-procedures.yaml).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The hire approval | That the selected person meets every published condition tested so far, on condition that eligibility is verified (`mgmt:event/new-hire-intake/hire-approved`, from `approve-hire`) | yes; held in Talent acquisition | After the checks the published conditions call for |
| The decline and the condition it rests on | Which published condition is not met; never the findings of a check (`mgmt:event/new-hire-intake/hire-declined-on-condition`, from `decline-hire`) | yes; held in Talent acquisition | When a published condition is reported as not met |
| That the selected person withdrew | The fact only: no reason and no other personal data (`mgmt:event/new-hire-intake/selected-person-withdrew`, from `record-withdrawal`) | yes; held in Talent acquisition | When the person withdraws or declines the offer before employment starts |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Membership & hiring for the outcomes | The selected hire reaching intake is the team's side of the row; its event is the Technical Team's to name | | |

## Permitted interactions

Kind of interface: a service (the outcome of taking on the person the team selected). The approval is limited to published conditions by a recorded decision; it is not a routine approval gate on the team's choice.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Talent acquisition | Tell the team that the hire is approved, declined on a named published condition, or that the person withdrew | Pass the findings of a check, the reason for a withdrawal or any other fact about the person; put another candidate in the person's place; tell the team what to do next |
| Membership & hiring (Technical Team) | Decide in the team whether to reopen selection or close the vacancy | Treat the message as part of that decision's grounds beyond the fact it carries |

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
| The selected person withdraws before employment starts | `mgmt.withdrawn.selected-person-withdrew` | The team decides whether to reopen selection or close the vacancy; the message is not part of that decision |
| No condition has been published to test against | `mgmt.undecided.conditions-not-defined` | No hire is approved until the conditions are published (mgmt3-064 option A); the team waits |

## Links

- Capability contract on the Management side: [new-hire-intake](new-hire-intake.md). Technical Team: its hiring within corporate procedures contract (`tech-team-management`).
- Same pattern: [`talent-acquisition-to-bss-membership-hiring-hire-outcomes`](talent-acquisition-to-bss-membership-hiring-hire-outcomes.md), [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md).
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md)

## Open questions

1. What the team is told beyond the condition when a hire is declined (background-check entry, open question 9).
