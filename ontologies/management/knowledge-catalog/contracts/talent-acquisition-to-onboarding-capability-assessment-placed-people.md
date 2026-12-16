---
id: mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/talent-acquisition
  to: tech:subdomain/onboarding-capability-assessment
  carries: "New hires and developing employees placed in the Technical Team"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/talent-acquisition
  - tech:subdomain/onboarding-capability-assessment
  - mgmt:capability/technical-team-placement
sources:
  - ontologies/management/domain-models/context-map.md (Other Durion teams, Technical Team and Talent acquisition)
  - ontologies/technical/domain-models/context-map.md (Management Team, Onboarding & capability assessment)
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent acquisition)
  - ontologies/technical/domain-models/domain-map.md (Talent Development, Onboarding & capability assessment)
  - mgmt:catalog/capability/technical-team-placement
  - mgmt:catalog/specification/technical-team-placement
  - mgmt:catalog/contract/technical-team-placement
  - tech:catalog/contract/new-hire-onboarding
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-049)
---

# Talent acquisition to Onboarding & capability assessment, placed people: cross-domain contract

Promises the Technical Team that a person passed to it as placed has been placed by a role holder's decision in Talent acquisition, is an employee of Durion, and comes with whether the person is a new hire or a developing employee.

## Context-map link realized

The two maps word the link differently; both are quoted and neither is chosen (open question 1).

- Management context map, "Other Durion teams" (`ontologies/management/domain-models/context-map.md`): Technical Team | Talent acquisition | "New hires and developing employees placed in the Technical Team" | Out to the team.
- Technical context map, "Management Team" (`ontologies/technical/domain-models/context-map.md`): Onboarding & capability assessment | "new hires placed" | Into the Technical Team.

The Management map names the Technical Team and no subdomain; the receiving subdomain is taken from the Technical map.

## Owner

Talent acquisition subdomain, Human Resources domain, Management Team. It owns the meaning of a placement in the Technical Team. Onboarding & capability assessment (Talent Development domain, Technical Team) is its customer and owns what follows: welcoming the placed person and assessing their capabilities (Technical domain map). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/technical-team-placement`. Receiving capability: `tech:capability/new-hire-onboarding` (its contract's input "The proposed placement in the Technical Team" and precondition 2).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The placement | That the person is placed in the Technical Team; held in Talent acquisition | yes | When a role holder has decided the placement (placement contract, guarantees 3 and 4) |
| The kind of placement | Whether the person is a new hire or a developing employee | yes | With the placement |
| *Proposed.* Further facts about the placed person | Open (placement entry, open question 3) | yes | Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as flowing back on this row | The row is one-way, out to the team | no | Before onboarding the Technical Team admits the person by consensus (Talent Development 7); no selection is needed (Human Resources 8). The admission travels inside the Technical Team (Technical context-map.md line 104), and a decline on its own row (line 317) |

A decline of the placement by the Technical Team (admission is by the team's consensus) returns to Talent acquisition, not to Employment & separation: the placement is an uncompleted placement and the role holder decides again. The decline carries a team-level reason and no comparison of people, and no hand-over takes place on a declined placement (point 1; placement contract, guarantee 9).

Advancement and transfer outcomes come back on a different row (Technical Team to Talent retention) and are not part of this contract.

## Permitted interactions

Kind of interface: an agreed message from the Management Team to the Technical Team. It is not an approval gate in either direction. A placed person becomes a member only once the Technical Team admits the person by consensus, with no comparison, recorded in Placed person admission (Talent Development 7; conflict 7; L1); a decline returns to Talent acquisition (L2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Talent acquisition | Place a new hire or a developing employee in the Technical Team and pass the placed person on | Pass on a person on prepared options alone, with no role holder's decision; pass the employment record across: it stays inside Human Resources |
| Onboarding & capability assessment (Technical Team) | Receive a placed person the Technical Team has admitted by consensus, welcome them and assess their capabilities | Make, change or end the person's employment or placement (new-hire onboarding contract, guarantee 6; [only the Management Team ends employment](../invariants/only-management-ends-employment.md)) |
| Either side | | Treat the placement as a pay and reward decision: those sit in Talent retention |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Placement in the Technical Team | Management | No Technical Team selection is needed; the team admits by consensus (Talent Development 7) |
| Developing employee | Management | Used in both domain maps; not defined further |
| New hire | none | Used in both maps and both journeys; the Management glossary has "New employee" and "Selected hire" only. Reported as a missing term |
| Employment record | Management | Stays in Employment & separation; never crosses this link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The Technical Team asks about a placement and none is recorded for the person | `mgmt.not-found.no-placement-recorded` | Onboarding does not start on a placement; the Technical Team asks whether one has been decided |
| *Proposed.* A person was to be passed on and no role holder has decided the placement | `mgmt.not-ready.placement-not-decided` | The Technical Team waits; nothing is passed on |
| The Technical Team declines the placement | none new: the placement stays uncompleted (`mgmt.not-ready.placement-not-decided` if a hand-over is asked for) | The role holder decides again; no applicant record, no Technical journey for the person |
| The person arrives by placement without the Technical Team's own selection, or by the team's selection without a placement | none: settled (steward survey Human Resources 8; conflict 7). A placed person is admitted by the Technical Team's consensus, not selected; a hire the Technical Team selected itself is taken on by the Product Team's route and no placement is made | The role holder decides the placement and the Technical Team admits by consensus; a decline is given to Talent acquisition from Placed person admission (`tech:capability/placed-person-admission`, L1) and a further ask into the same team states what has changed (L2) |
| *Proposed.* The placement is withdrawn, or the person leaves, before or after the person is passed on | `mgmt.withdrawn.placement-withdrawn` before the hand-over; `tech.withdrawn.person-left-during-onboarding` after it | Open on both sides |

## Links

- Capability contracts on each side: Talent acquisition: [`technical-team-placement`](technical-team-placement.md). Onboarding & capability assessment: [`new-hire-onboarding`](../../../technical/knowledge-catalog/contracts/new-hire-onboarding.md) (written by the Technical Team).
- Specifications: [`../specifications/technical-team-placement.feature`](../specifications/technical-team-placement.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, 5 December 2026 (placement and onboarding are journeys separate from hiring). Steward survey Human Resources 8 and 9; conflict 7; open point 1; leftovers L1 and L2.

## Open questions

1. The Technical context map words the row "new hires placed" and leaves out developing employees; the Management context map and both domain maps include them. Both wordings are quoted; which stands is for the steward. This contract covers both kinds, as the Management row and the Technical new-hire onboarding contract do.
2. Settled (steward survey Human Resources 8; conflict 7; open register mgmt-049): the Technical Team's own selection is not needed for a placed person; it admits by consensus, and a decline returns to Talent acquisition (L1, L2).
3. Which facts about the placed person cross, given "personal data stays inside this domain" (Human Resources) and the Technical Team keeping no personnel records.
4. `tech-talent-development` agrees the Technical side as stated (approval round 6). Open question 1 stays for `context-map-cartographer`; the Technical side covers both kinds (Talent Development 7; new-hire-onboarding contract).
