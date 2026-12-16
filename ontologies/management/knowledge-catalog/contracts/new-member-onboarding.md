---
id: mgmt:catalog/contract/new-member-onboarding
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/new-member-onboarding
graph_nodes: [mgmt:capability/new-member-onboarding]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-069)
  - mgmt:catalog/capability/new-member-onboarding
  - mgmt:catalog/specification/new-member-onboarding
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes
  - tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
---

# New member onboarding: capability contract

Promises a newly employed Management Team member that the team brings them into its own work, decisions and ways of working, and promises the rest of the corporation that onboarding in the team never employs, pays or equips the person. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The employee, handed to the team | That the person the team selected is employed by Durion and is a member of the team | Talent acquisition (New-hire intake), over the context-map row Talent acquisition -> Membership & hiring, under `talent-acquisition-to-mgmt-membership-hiring-hire-outcomes`; held in Human Resources | yes | always |
| The responsibilities the new member takes on | Which of the team's responsibilities the member is to carry | Responsibilities & TMLUs; Management Team responsibilities steward | yes (ties responsibilities to a person); held in Responsibilities & TMLUs | always; allocation follows onboarding (`mgmt:journey/mgmt-new-member-onboarding`, stage 1 before stage 2) |
| The team's planned work | The team's work items and members' commitments | Project management; Management Team work coordinator | no | always |
| *Proposed.* That the joiner's devices and accounts are set up | A fact about the joiner's set-up | Workplace technology & support (Joiner and leaver setup) | yes | Open: whether onboarding waits for it |
| Onboarding training and materials | How to onboard a new member | People-practice training & materials, Business Support Team | no | when the team chooses to use them |
| The hand-over from the Technical Team | The member's skills and remaining development needs, with the member taking part; read by `read-onboarding-context` (fourth open register tech4-069). Event `tech:event/member-transfer-handover/hand-over-made-to-receiving-team`, under the cross-domain contract `tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over` (fifth open register tech5-045; C51 settled) | Advancement & transfer pathways, Technical Team (`tech:capability/member-transfer-handover`) | yes | only for a Technical Team member moving into the Management Team, after the team's consensus selection and the member's consent (K-26, C-29) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* That onboarding has started | A fact about the member's onboarding | Membership & hiring; the contributing roles | yes; held in Membership & hiring |
| *Proposed.* That onboarding is complete | That the member can carry their responsibilities. Open: who judges it | Membership & hiring; Responsibilities & TMLUs (*Proposed*: `mgmt:journey/mgmt-member-hiring`, stage 8, follows) | yes; held in Membership & hiring |

## Preconditions

1. The person has been employed by Durion and handed to the team as an employee (specification, "Onboarding starts only for a person who is employed"; made true by `mgmt:capability/new-hire-intake`, guarantee 6).
2. The person is one the Management Team selected for itself (specification, first scenario; `mgmt:capability/team-hiring-within-procedures`).

## Guarantees

1. The new member is introduced to the team's planned work and to how the team decides and works, and learns which responsibilities they are to take on ("A newly employed member is brought into the Management Team's work").
2. Onboarding does not start for a person who has not been handed to the team as an employee ("Onboarding starts only for a person who is employed").
3. Onboarding never employs, pays or equips the member: devices and accounts are set up in Workplace technology & support, and employment, pay and benefits are handled in Human Resources ("Onboarding in the team does not employ or equip the member").
4. Business Support's onboarding materials support the team's own onboarding and are never a condition of it ("Business Support's onboarding materials help the team and do not gate it").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Onboarding is asked for a person not yet handed to the team as an employee | `mgmt.not-ready.member-not-employed` | Onboarding does not start | Wait for the hand-over from new-hire intake |
| *Proposed.* Completion is to be recorded and no rule says who judges that the member can carry their responsibilities, or the member cannot carry them | `mgmt.undecided.onboarding-completion-not-defined` | Open | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The member leaves, or employment eligibility is not verified, while onboarding is under way | the Human Resources contract's own code, passed on (`mgmt.withdrawn.selected-person-withdrew`, `mgmt.declined.published-condition-not-met`) | Open | Open (entry, Exceptions) |

The row for `mgmt.undecided.management-tmlu-not-ratified` was removed with no replacement (second confirmation cycle, Q-001, 10 December 2026): Management Team members have TMLUs (Coaching & Advice 13), agreed in [Member TMLU agreement](member-tmlu-agreement.md), not here.

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 3; onboarding does not decide whether the employment continues.
- No policy or invariant about onboarding exists; guarantees 1, 2 and 4 rest on the accepted entry and specification.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New member onboarding | requires | New-hire intake (`mgmt:capability/new-hire-intake`) | Precondition 1: the person is handed to the team as an employee by intake (`mgmt:journey/new-hire-employment`, stage 9) |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | precedes | New member onboarding | Stage 8 before stage 9 of `mgmt:journey/new-hire-employment`; not a precondition, since whether onboarding waits for it is open |

Team hiring within procedures comes earlier in the same journey (stage 1); the order is already carried by intake's edges. Responsibility allocation and the Business Support materials capability belong to `mgmt:journey/mgmt-member-hiring`, not to this journey.

## Links

- Capability entry: [`../capabilities/new-member-onboarding.md`](../capabilities/new-member-onboarding.md)
- Specification: [`../specifications/new-member-onboarding.feature`](../specifications/new-member-onboarding.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "How do the Management, Business Support and Technical Teams run themselves?"; "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: [`talent-acquisition-to-mgmt-membership-hiring-hire-outcomes`](talent-acquisition-to-mgmt-membership-hiring-hire-outcomes.md) (the hire handed over); [`advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`](../../../technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md) (a Technical member's hand-over, Inputs row 6).

## Open questions

1. No context-map row carries, to the Management Team's Membership & hiring: the joiner's set-up from Workplace technology & support; onboarding materials from Business Support's People-practice training & materials. No cross-domain contract was written and the tool design has no event.
2. Who judges completion, and what follows when the member cannot carry the responsibilities (entry, open question 1).
3. *Settled by the journey:* onboarding (stage 1 of `mgmt:journey/mgmt-new-member-onboarding`) before allocation (stage 2).
4. From when the new member takes part in the team's consensus decisions.
5. Whether onboarding waits for the joiner's devices and accounts.
