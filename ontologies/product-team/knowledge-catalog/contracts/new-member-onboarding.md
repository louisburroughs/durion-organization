---
id: pt:catalog/contract/new-member-onboarding
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/new-member-onboarding
graph_nodes: [pt:capability/new-member-onboarding]
sources:
  - pt:catalog/capability/new-member-onboarding
  - pt:catalog/specification/new-member-onboarding
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/policy/team-selects-its-own-members
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
---

# New member onboarding: capability contract

Promises the team that a person who joins it is brought into the team, its product and its ways of working and is passed on to negotiate their first commitments, and promises the new member that onboarding sets none of those commitments and holds none of their TMLU. It sits in **Membership & hiring** (Product Team, Management domain). In `mgmt:journey/new-hire-employment` (stage 9) it receives the employee that New-hire intake hands back. The grouping of inputs and outputs below is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The employee, handed back to the team | That the person the team selected is employed by Durion and is a member of the team. Open: which further facts come with it (entry, open question 1) | Talent acquisition, Management Team (`mgmt:catalog/contract/new-hire-intake`, Outputs; cross-domain contract, Exposed) | yes; held in Human Resources, and in Membership & hiring as the team's own record that the member has joined | when the member was hired (this journey) |
| *Proposed.* That the member's devices and accounts are set up | A fact about the member's working access | Open: Workplace technology support (Management Team) in the graph; no context-map row carries it to the team | yes; held where the set-up is done | Open (entry, open question 4) |
| *Proposed.* Onboarding training and materials | How to onboard a member; current released materials | People-practice training & materials, Business Support Team (context map, "people-practice training") | no | when the team asks for training or picks up the materials. Open for onboarding (entry, open question 5) |
| *Proposed.* The single-holder responsibility a successor is to take up | Which responsibility is held by one member only | Open: Product succession & continuity in the graph; no context-map row carries it | yes; the team's own record | when the member joins as a successor |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The new member, introduced | That the member has been introduced to the team, its product and its ways of working | Membership & hiring (the team's own record) | yes; held in Membership & hiring |
| The new member, passed on to negotiate first commitments | That a new member has joined and their first TMLU negotiation is due; never the content of a TMLU | Responsibilities & TMLUs (context map, "new members") | yes; held in the team's own records |

## Preconditions

1. For a member who was hired: New-hire intake has handed the person back to the team as an employee (`mgmt:catalog/contract/new-hire-intake`, guarantee 6; scenario "An employee handed back to the team is brought into the team"; made true by `mgmt:capability/new-hire-intake`).
2. The person is the one the team selected (`pt:catalog/policy/team-selects-its-own-members`; made true by `pt:capability/member-selection-and-hiring`; same scenario, first Given).

Whether set-up of devices and accounts is a precondition is Open (entry, open question 4); the journeys order it before onboarding but no source makes it a condition.

## Guarantees

1. A new member received by the team is introduced to the team, its product and its ways of working (scenario "An employee handed back to the team is brought into the team").
2. The new member is passed on to Responsibilities & TMLUs to negotiate their first commitments: the first TMLU negotiation is scheduled and the new member is among the members available to hold the team's responsibilities (scenario "The new member goes on to negotiate their first commitments").
3. Onboarding never sets a commitment of the new member, and never holds the content of a TMLU; the TMLU is kept only in the team's own TMLU records (scenario "Onboarding does not set the new member's commitments").
4. Where the new member joins as a successor for a responsibility held by one member only, the Continuity steward takes part in bringing the successor up to speed on it (scenario "A successor member is brought up to speed on a responsibility held by one member only").
5. Onboarding never employs the person, never tests them against a condition of employment, and never ends their employment (capability entry, Exceptions; no scenario, see Open questions).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hired person has not been handed back to the team as an employee | `pt.not-ready.employee-not-handed-back` | The person is not received as a new member | Wait for the hand-back from New-hire intake (Management Team) |
| *Proposed.* An introduction or a passing-on is asked for a person whose joining the team has not been recorded | `pt.not-ready.member-arrival-not-recorded` | Nothing is recorded | Record that the member has joined, then start again |
| A commitment of the member, or the content of a TMLU, is offered to onboarding to set or to hold | `pt.not-permitted.tmlu-content-not-held-here` | Nothing is set or held | Take it to TMLU negotiation; the TMLU is kept in the team's own TMLU records |
| *Proposed.* The new member has been handed back and their devices and accounts are not set up | `pt.undecided.member-joined-without-working-access` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The end of onboarding is to be stated and no rule says when the member knows enough | `pt.undecided.onboarding-end-not-defined` | The introduction may be recorded; that onboarding has ended is not stated | Stops and raises the open question (entry, open question 3) |
| The hand-back does not come because intake could not finish | intake's own code, passed on (`mgmt:catalog/contract/new-hire-intake`, Error behaviour) | See that contract | See that contract |

A person who leaves, or whose employment does not hold, after onboarding has started has no code: no source says what onboarding does (entry, Exceptions).

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 3, the second Outputs row and the third error row.
- `pt:catalog/policy/team-selects-its-own-members`: precondition 2, and guarantee 5 (employment is not delegated to the team; point 5).
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 5 (the approval is intake's; the team does not test the person again).
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/new-member-onboarding` | requires | `mgmt:capability/new-hire-intake` | Precondition 1 holds only because intake handed the employee back (employment journey, stage 9; intake contract, guarantee 6) |
| `mgmt:capability/joiner-and-leaver-setup` | precedes | `pt:capability/new-member-onboarding` | Stage 8 before stage 9 of the employment journey, and stage 1 before stage 2 of the integration journey; order only, not a condition |
| `pt:capability/new-member-onboarding` | precedes | `pt:capability/tmlu-negotiation` | Integration journey, stage 2 before stage 4; context map, "new members". Outside this journey; reported because guarantee 2 rests on it |
| `pt:capability/new-member-onboarding` | precedes | `pt:capability/responsibility-allocation` | Integration journey, stage 2 before stage 4; the allocation contract's input "The members available to hold them" names new members from Membership & hiring. Outside this journey |

`pt:capability/new-member-onboarding` requires `pt:capability/member-selection-and-hiring` only through intake (precondition 2), so no separate edge is reported.

## Links

- Capability entry: [`../capabilities/new-member-onboarding.md`](../capabilities/new-member-onboarding.md)
- Specification: [`../specifications/new-member-onboarding.feature`](../specifications/new-member-onboarding.feature)
- Rules: [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md), [`hire-approval-on-published-conditions`](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved"; Decisions from review, "Can the Management Team decline to employ a person the team has selected?" and "Who makes the offer to the person the team has selected?" (4 December 2026).
- Cross-domain contracts it relies on (written by the owning teams): [`talent-acquisition-to-membership-hiring-procedures-and-hires`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md) (the employee, handed back); [`people-practice-training-materials-to-membership-hiring-training`](../../../business-support/knowledge-catalog/contracts/people-practice-training-materials-to-membership-hiring-training.md) (covers hiring and interviewing only so far).
- [Responsibility allocation contract](responsibility-allocation.md): receives the new member among "the members available to hold them".

## Open questions

1. What the team receives at the hand-back beyond the fact of employment (entry, open question 1). The cross-domain contract lists the hand-back under Exposed with the note that neither context-map row names it.
2. When a person counts as a member of the team (intake entry, open question 7): precondition 1 uses the hand-back.
3. When onboarding has ended (entry, open question 3): guarantee 1 promises the introduction, not a level of knowledge.
4. No context-map row carries the state of the member's devices and accounts to Membership & hiring, or a single-holder responsibility from Product succession & continuity; both inputs are marked Open and no cross-domain contract was written.
5. The link to Responsibilities & TMLUs is inside one domain (the Product Team's Management domain), where subdomains may share a model, so no cross-domain contract is written for "new members".
6. Guarantee 5 has no scenario in the specification.
7. Members who arrive by transfer, exchange or a team rebuild: precondition 1 does not apply to them and what stands in its place is not recorded.
8. What AI may read and keep when it delivers product and process learning (the candidate secondary mode) is undecided.
