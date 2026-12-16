---
id: pt:catalog/contract/technical-team-member-selection
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/technical-team-member-selection
graph_nodes: [pt:capability/technical-team-member-selection]
sources:
  - pt:catalog/capability/technical-team-member-selection
  - pt:catalog/specification/technical-team-member-selection
  - pt:catalog/policy/team-selects-members-from-the-technical-team
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-selects-its-own-members
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-037, tech4-070, tech4-071)
---

# Technical Team member selection: capability contract

Promises the team that the choice of a member from the Technical Team is its own, made by consensus among the people the Technical Team has made available; and promises the Technical Team that a member moves only on the team's selection, never on availability alone. It sits in **Membership & hiring** (Product Team, Management domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Members available for selection | Who the Technical Team has made available for transfer. What else the team is told of each person is Open (open question 3) | Advancement & transfer pathways, Technical Team (context map, "members available for selection"; `tech:capability/transfer-candidate-availability`) | yes; held in Advancement & transfer pathways. What the team may keep is Open | always |
| *Proposed.* The membership need | What the team lacks and what a new member is needed for | Membership & hiring (`pt:capability/membership-need-identification`) | no | Open: the journey's trigger is "the team needs a member"; whether a stated need is a condition is not recorded (open question 1) |
| The team's consensus decision on the people available | The selected person's identity, or that the matter is undecided | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | yes; held in Membership & hiring | always |
| The Management Team's input on an escalated selection | The Management Team's decision on a selection the team escalated; input only, as on any hiring decision (pt4-037; K-03) | Consensus decisions & escalation (`pt:capability/deadlock-escalation`) | depends on the matter | when the selection was escalated |
| That the selected member has declined the move | Only that the member has declined; no reasons (tech4-071) | Advancement & transfer pathways, Technical Team (Talent pathway steward) | yes | when the member declines |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The team's selection | The selected person's identity, and which team selected the person | Advancement & transfer pathways, Technical Team (Talent pathway steward; `tech:capability/member-transfer-handover`). *Proposed:* No context-map row carries it (open question 2) | yes; held in Membership & hiring, and in Advancement & transfer pathways |
| No selection | That nobody was selected | The team | no |

## Preconditions

1. The Technical Team has made at least one member available for selection (specification, scenarios 1, 3 and 4; made true by `tech:capability/transfer-candidate-availability`; context map, "members available for selection").
2. To tell the Technical Team of a selection: the team has reached consensus on one of the people made available (scenario "The team selects a member from those the Technical Team makes available"; made true by `pt:capability/consensus-decision-making`).

No vacancy, published role, budget result or approval is a precondition here: none is recorded for a transfer. Whether any should be is open question 1.

## Guarantees

1. The person the team reaches consensus on, among those the Technical Team has made available, is the team's selection, and the Technical Team is told so that the transfer hand-over can start (scenario "The team selects a member from those the Technical Team makes available").
2. Nobody the Technical Team has not made available is selected through this capability (scenario "Only a person the Technical Team has made available is selected").
3. Without consensus nobody is selected, nobody moves and the matter stays undecided inside the team (scenario "Nobody is selected without consensus").
4. A member made available stays in the Technical Team unless a team selects them; availability alone decides nothing (scenario "A member made available stays in the Technical Team until a team selects them"). The same counts-and-consent view served to Product portfolio management, for forming a new team's first members or rebuilding a team that has lost most of its people, never replaces a running team's own selection here (open register 2, Q-126, `pt-management`'s condition; The Board's answer C-29, 10 December 2026). No scenario.
5. Selection is not the transfer: the hand-over is handled in the Technical Team, with the member, and the person is brought into the team through New member onboarding (scenario "Selection is not the transfer itself"). The capability promises nothing about the member's role, pay or employment record.
6. *Proposed.* The selection is made by the members; a summary of skills and needs, whoever or whatever prepared it, never decides (capability entry, How it is done; no scenario).
7. The selected member moves only with the member's own agreement, and may withdraw before the move takes effect; the agreed move is reported to Advancement outcome intake in Talent retention, which records the role after the move (Management steward survey, Human Resources 10). This capability does not report it itself: the Technical Team reports "advancement & transfer outcomes" to Talent retention (open question 2). No scenario.
8. Selecting a Technical Team member is a hiring decision: an escalated selection returns to the team with the Management Team's input, and no hand-over follows until the team reaches consensus (K-03, K-04); the member must also consent (C-29) (scenario "An escalated selection returns to the team with the Management Team's input"; fourth open register, pt4-037, 11 December 2026).
9. If the selected member declines the move, the team is told only that, with no reasons; the selection ends, nobody moves, and the team may select someone else. If the member consents but objects to part of the hand-over and the team says it cannot go ahead without what was left out, that is the team's own decision about its selection, taken by its consensus (scenario "A selected member declines the move"; fourth open register, tech4-071, with `pt-management`'s addition).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The Technical Team has made no member available for selection | `pt.not-ready.no-member-available-for-selection` | Nobody is selected | Wait for the Technical Team to make members available, or use the team's own Member selection and hiring |
| The team wants a person the Technical Team has not made available | `pt.not-permitted.person-not-made-available-for-transfer` | That person is not selected here (guarantee 2) | Take it up with the Technical Team (Advancement & transfer pathways); what follows is not recorded |
| The team does not reach consensus on any of the people available | `pt.declined.consensus-not-reached` | Nobody is selected and nobody moves (guarantee 3) | Keep working on it, ask Business Support for consensus facilitation, then escalate to the Management Team, whose decision is input that returns the selection to the team (`pt:catalog/invariant/consensus-not-voting`, point 3; guarantee 8; pt4-037) |
| The Technical Team is to be told of a selection and the team has not selected a person by consensus | `pt.not-ready.transfer-member-not-selected` | The Technical Team is told of no selection; nobody moves (guarantees 3 and 4) | Take the selection to the team's consensus decision |
| *Proposed.* The selection depends on a point the transfer procedure would settle (a vacancy or published role, the team's budget, a member selected by two teams or withdrawn) | `pt.undecided.transfer-selection-procedure` | Open: how a team selects a member from the Technical Team is not defined | Stop and raise the open question (Product Team domain map, open question 3) |

## Rules enforced

- `pt:catalog/policy/team-selects-members-from-the-technical-team`: guarantees 1, 2 and 4, and precondition 1.
- `pt:catalog/policy/team-selects-its-own-members`: guarantees 1 and 8.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 3, precondition 2 and the third and fourth error rows.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5 (a selection changes nobody's employment).

## Related capabilities

All in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/technical-team-member-selection` | requires | `tech:capability/transfer-candidate-availability` | Precondition 1: the people selected from are those that capability made available |
| `pt:capability/technical-team-member-selection` | requires | `pt:capability/consensus-decision-making` | Precondition 2 and guarantee 1: the selection is that capability's decision (`pt:journey/technical-team-member-selection`, stage 2) |
| `pt:capability/technical-team-member-selection` | precedes | `tech:capability/member-transfer-handover` | Guarantee 5: the hand-over follows the selection (`pt:journey/technical-team-member-selection`, stage 3; `tech:journey/transfer-to-product-team`, stages 3 and 4) |
| `pt:capability/technical-team-member-selection` | precedes | `pt:capability/new-member-onboarding` | Guarantee 5: the person is brought into the team after the transfer |
| `pt:capability/technical-team-member-selection` | precedes | `mgmt:capability/advancement-outcome-intake` | The receiving team's selection comes before the transfer outcome is reported and taken in (`tech:journey/transfer-to-product-team`, stages 3 and 7; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`). Order only: intake does not test the selection |
| `pt:capability/team-rebuild-cooperation` | precedes | `pt:capability/technical-team-member-selection` | Stage 1 before stage 5 of `bss:journey/new-team-hiring-readiness`; mere order |
| `pt:capability/technical-team-member-selection` | precedes | `tech:capability/advancement-and-transfer-reporting` | Open (guarantee 7 says the Technical Team reports the outcome) |

Not reported: an edge to `pt:capability/member-selection-and-hiring`. The two share stage 5 of `bss:journey/new-team-hiring-readiness` as different ways of gaining a member; no source orders them or makes one depend on the other.

## Links

- Capability entry: [`../capabilities/technical-team-member-selection.md`](../capabilities/technical-team-member-selection.md)
- Specification: [`../specifications/technical-team-member-selection.feature`](../specifications/technical-team-member-selection.feature)
- Rules: [`../policies/team-selects-members-from-the-technical-team.md`](../policies/team-selects-members-from-the-technical-team.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Technical Team domain map, Decisions from review, "Who decides a transfer?"; Product Team domain map, "What the team decides, and what is reserved".
- Cross-domain contracts it relies on (written by the Technical Team): [`advancement-transfer-pathways-to-membership-hiring-members-available-for-selection`](../../../technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md); [`advancement-transfer-pathways-to-membership-hiring-member-hand-over`](../../../technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-membership-hiring-member-hand-over.md).

## Open questions

1. How a team selects a member from the Technical Team: set in outline by The Board (P-48, pt3-053, third open register, 10 December 2026, draft): one short hiring procedure following the decided hiring stages, with a transfer annex; a Technical Team member is selected by consensus on the same job-related criteria as an outside hire, and the Technical Team's hand-over and readiness finding come first. US state and Canadian provincial law on selection criteria is not checked. Still open, as the annex is not written: whether a stated need, a vacancy, a published role or the team's own budget check is a condition; what happens when two teams select the same member or availability is withdrawn.
2. The two-way row with Advancement & transfer pathways is widened (tech4-070, fourth open register): it now carries, for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29); its contract `advancement-transfer-pathways-to-membership-hiring-member-hand-over` is written by the Technical Team. Whether the same row carries the team's selection itself back to the Technical Team is not stated. Nor does one carry the agreed move to the Management Team from the Product Team (the Technical Team reports "advancement & transfer outcomes" to Talent retention).
3. What the team is told about each person made available, what it may keep and for how long. No source is in the RAG for the handling of an employee's development information in an internal transfer (US federal law first, then the states involved, not listed; Canada differs by province).
4. Settled (fourth open register, pt4-037, 11 December 2026): selecting a Technical Team member is a hiring decision. An escalated selection returns to the team with the Management Team's input, and no hand-over follows until the team reaches consensus (K-03, K-04); the member must also consent (C-29). Guarantee 8.
5. Whether the transfer changes the member's role or pay, and how the change of team is recorded (gaps in the Technical Team and Management journey maps).
6. What AI may do in summarizing or comparing the people available: no rule is in a catalog. Guarantee 6 has no scenario.
7. Who decides in a new team with too few members to reach consensus (gap on stage 5 of `bss:journey/new-team-hiring-readiness`).
