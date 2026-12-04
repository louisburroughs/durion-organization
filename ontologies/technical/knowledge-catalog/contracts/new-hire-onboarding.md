---
id: tech:catalog/contract/new-hire-onboarding
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/new-hire-onboarding
graph_nodes: [tech:capability/new-hire-onboarding]
sources:
  - tech:catalog/capability/new-hire-onboarding
  - tech:catalog/specification/new-hire-onboarding
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# New-hire onboarding: capability contract

Promises a new hire or developing employee placed in the Technical Team, and the Management Team that placed them, that the person is welcomed, works in the team's non-production lab environment and passes on to capability assessment, and that onboarding changes nothing about the person's employment.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The employee, handed to the team | That the person is employed by Durion and handed to the Technical Team for onboarding. Open: which further facts are handed over (entry, open question 3) | Talent acquisition (Management Team); held there | yes | always |
| The placement in the Technical Team | That the person is placed in the Technical Team, and whether as a new hire or as a developing employee | Talent acquisition (Management Team); held there | yes | always. Open: whether the team's own selection is also needed (entry, open question 1) |
| That devices and accounts are provided | A fact about the person's equipment and access | Workplace technology support (Management Team); access from the Business Support Team | yes | Open (entry, open question 5) |
| A lab environment for the person | That a tools-development sandbox is ready | Tools-development sandboxes (Technical Team) | no | always |
| Onboarding materials | Published training and materials for onboarding new members | People-practice training and materials (Business Support Team) | no | Open: the Technical journey map uses them; no rule requires them |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The onboarded person | That the person has been welcomed and works in the lab environment | Onboarding & capability assessment (capability assessment; the Capability assessor role); held in Onboarding & capability assessment. Open: what is held and where (entry, open question 4) | yes |
| The end of onboarding, for mentor assignment | That onboarding has ended for the person | Talent pathway steward (graph: "Mentor assignment at the end of onboarding") | yes |
| The onboarded person, for first responsibilities and TMLU | Open: no context-map row carries it (entry, open question 6) | Responsibilities & TMLUs (Technical Team) | yes |

## Preconditions

1. The person is an employee of Durion and has been handed to the team (`mgmt:capability/new-hire-intake`, its contract's guarantee 6; `mgmt:journey/new-hire-employment`, stage 9). A developing employee is already employed.
2. The person is placed in the Technical Team (`mgmt:capability/technical-team-placement`; context-map row "new hires placed"). Open: whether the team's own selection is also needed (entry, open question 1).
3. A lab environment is ready for the person (`tech:capability/sandbox-provisioning`; `tech:journey/new-hire-onboarding-and-assessment`, stage 3).

## Guarantees

1. A new hire handed to the team is welcomed into the Technical Team ("A new hire handed to the Technical Team is welcomed and works in its lab environment").
2. The person works in the Technical Team's lab environment (same scenario).
3. A developing employee placed in the Technical Team is welcomed and set to work in the same way ("A developing employee placed in the Technical Team is welcomed in the same way").
4. The lab environment is the team's own non-production tools-development sandboxes, and onboarding never gives the person work in production ("Onboarding gives no work in production").
5. When the welcome and the introduction to the lab environment are complete, the person passes on to capability assessment ("An onboarded person passes on to capability assessment").
6. Onboarding never makes, changes or ends the person's employment or placement; both remain as the Management Team set them ("Onboarding leaves the person's employment with the Management Team").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Onboarding is asked for a person who has not been handed to the team as an employee | `tech.not-ready.person-not-handed-over` | Onboarding does not start | Waits for the hand-over from Talent acquisition (`mgmt:catalog/contract/new-hire-intake`, guarantee 6) |
| The person arrives by placement without the team's own selection, or by the team's selection without a placement, and no rule says which is needed | `tech.undecided.placement-or-own-selection` | Open | Stops and raises the open question (entry, open question 1) |
| No lab environment is ready for the person | `tech.not-ready.lab-environment-not-available` | The person is not recorded as working in the lab environment | Asks for a sandbox (`tech:capability/sandbox-provisioning`) and tries again |
| The person is handed over before devices and accounts are provided | `tech.undecided.devices-or-access-not-provided` | Open: whether onboarding waits | Stops and raises the open question (entry, open question 5) |
| The person leaves, or the placement ends, before onboarding ends | `tech.withdrawn.person-left-during-onboarding` | Open; guarantee 6 still holds: onboarding does not end the employment | Open (entry, Exceptions) |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 1 (the person arrives as an employee taken on under it).
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6.
- "The Technical Team runs nothing in production" (Technical domain map; no catalog entry yet): guarantee 4.

## Related capabilities

Edges to other capabilities of `mgmt:journey/new-hire-employment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire onboarding | requires | New-hire intake (`mgmt:capability/new-hire-intake`) | Precondition 1 holds only because intake hands the person back to the team as an employee (its guarantee 6; journey stage 9) |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | precedes | New-hire onboarding | Order only: provision of devices and accounts is stage 8, the hand-over for onboarding stage 9; the Technical journey has the same order (stages 2 and 3) |
| Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`) | precedes | New-hire onboarding | As above |
| Access provisioning (`bss:capability/access-provisioning`) | precedes | New-hire onboarding | As above |

Outside this journey, and so not reported as edges: Technical Team placement (`mgmt:capability/technical-team-placement`, precondition 2), Sandbox provisioning (`tech:capability/sandbox-provisioning`, precondition 3) and Capability assessment (`tech:capability/capability-assessment`, guarantee 5).

## Links

- Capability entry: [`../capabilities/new-hire-onboarding.md`](../capabilities/new-hire-onboarding.md)
- Specification: [`../specifications/new-hire-onboarding.feature`](../specifications/new-hire-onboarding.feature)
- Rules: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Technical domain map, scope decision "Production operations" and Decisions from review, "Lab environments"
- Cross-domain contracts it relies on: none exists. The context-map row "new hires placed" (Talent acquisition, Management Team, into Onboarding & capability assessment) has no cross-domain contract; Talent acquisition owns what is exposed, so it is the Management Team's to write. The capability contract on the other side is [`new-hire-intake`](../../../management/knowledge-catalog/contracts/new-hire-intake.md).

## Open questions

1. Placement or own selection (entry, open question 1): precondition 2 cannot be checked fully until it is decided.
2. When onboarding ends (entry, open question 2): guarantee 5 follows the capability's description and the Technical journey's stages; the Onboarding guide role's description reaches further.
3. What is handed over about the person, and what the Technical Team may hold (entry, open questions 3 and 4). `mgmt:catalog/contract/new-hire-intake` names its output "The employee, handed back to the team" for Membership & hiring (Product Team) only; nothing names the Technical Team's receiving subdomain there.
4. Three hand-overs have no context-map row (entry, open question 6): the lab environment, the onboarding materials and the pass to Responsibilities & TMLUs.
5. The mode is AI-assisted with a deterministic secondary mode; which steps are scripted is not recorded, so the contract promises none.
