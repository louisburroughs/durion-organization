---
id: tech:catalog/contract/placed-person-admission
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/placed-person-admission
graph_nodes: [tech:capability/placed-person-admission]
sources:
  - tech:catalog/capability/placed-person-admission
  - tech:catalog/specification/placed-person-admission
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management, open point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-070)
  - ontologies/management/domain-models/reviews/open-register/register-technical.md (tech-019)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-068)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-29)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-041, tech5-042)
---

# Placed person admission: capability contract

Promises the Technical Team that the outcome of its consensus on a placed person is recorded and passed on, and only after the team has decided. Promises the Management Team that a decline reaches Technical team placement with a team-level reason, and that the team's record limits the asking and not the person. It sits in **Membership & hiring** (Technical Team, Team Management domain) and is used at stage 3 of `tech:journey/graduate-and-developing-employee-placement`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The placement | That Talent acquisition has placed a person with the Technical Team | Talent acquisition, Management Team (`mgmt:capability/technical-team-placement`; Technical context map, Membership & hiring) | yes | always |
| The team's decision | That the team has decided by consensus to admit or to decline the person | Consensus decisions & escalation (`tech:capability/consensus-decision-making`) | yes | always |
| The team-level reason | Why the team declines, stated without comparing people | The team, through the Membership coordinator | yes | for a decline |
| The record's statement on a further ask | Whether the team would consider another ask, and what would have to change | The team, through the Membership coordinator | no | for a decline |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The admission | That the person is admitted to the team | Onboarding & capability assessment (`tech:capability/graduate-intake`) and Responsibilities & TMLUs (first TMLU agreement) | yes |
| The decline | That the team declines the placed person, with the team-level reason, whether another ask would be considered and what would have to change | Talent acquisition, Management Team (`mgmt:capability/technical-team-placement`), as an uncompleted placement | yes |

## Preconditions

1. Talent acquisition has placed the person with the Technical Team.
2. The team has decided by consensus to admit or to decline the person (scenario "Nothing is recorded before the team has decided").
3. For a decline, a team-level reason is given, with a statement of whether another ask would be considered and what would have to change.
4. For a further ask of a person the team has declined: it states what has changed against the record. This is a precondition on Talent acquisition (`mgmt:capability/technical-team-placement`); the team receiving a further ask treats it as a new admission consensus.

## Guarantees

1. An admission or a decline is recorded only after the team has decided by consensus; no outcome is recorded or passed on with no person present, *Proposed:* and AI never consents for a member.
2. A decline is given to Technical team placement as an uncompleted placement, with a team-level reason and no comparison of people.
3. A decline record holds the reason, whether the team would consider another ask, what would have to change, and the date. It holds no count of declines and no profile of the person.
4. A decline starts no onboarding and no development plan, and the person is not marked unfit.
5. An admission is handed on to graduate intake or onboarding and to first TMLU agreement, as today.
6. A further ask for the same person into the same team is a new admission consensus, not an appeal.
7. The capability limits the asking, not the person. There is no waiting period before a further ask: the ask must state what changed, and a new assessment counts as a change (The Board, P-73, 10 December 2026; draft). For a person declined at placement, a readiness finding cannot exist, because a readiness review is made only on a Technical Team member (readiness review, precondition 3). The change a further ask states is a new assessment of the person made outside the Technical Team, or any other change measured against what the decline record says would have to change (fourth open register, tech4-068).
8. A decline record is kept 2 years from the decline, or until 1 year after employment ends if later, then disposed of (The Board, P-74, 10 December 2026; draft; evidence still needed). A legal hold overrides this: the record is kept, unchanged, until the hold is lifted, then disposed of at the later of the hold's end and the P-74 date (The Board, P-29, fourth open register; draft; the agent flags that it needs evidence). No scenario yet for the period; a scenario for the hold is in the specification.

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); the first three were new with this contract (leftovers pass); the last two were added in the fourth open register.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An admission or a decline is to be recorded and no placement has been made | `tech.not-ready.placement-not-received` | Nothing is recorded | Wait for Talent acquisition's placement |
| An admission or a decline is to be recorded and the team has not decided by consensus | `tech.not-ready.admission-consensus-not-reached` | Nothing is recorded and nobody is handed on | Reach the decision through Consensus decision-making first |
| A decline is to be recorded without a team-level reason, or with a comparison of people | `tech.not-ready.decline-reason-not-team-level` | The decline is not recorded | State a team-level reason that compares no people |
| A decline record is to be disposed of while a legal hold covers it | *Proposed:* `tech.declined.decline-record-under-legal-hold` (Proposed, fourth open register; P-29) | The record is kept, unchanged (guarantee 8) | Wait until Records management & retention lifts the hold |
| A decline record is to be disposed of before its keeping period has passed | *Proposed:* `tech.not-ready.decline-record-retention-period-not-passed` (Proposed, fourth open register; P-74) | The record is kept (guarantee 8) | Dispose of it at the later of 2 years from the decline and 1 year after employment ends, or the hold's end |

## Rules enforced

None in the catalog. Guarantees rest on the recorded decisions of 9 December 2026 (leftovers L1 and L2) and on the Technical decisions from the steward survey (Team Management, open point 1).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/placed-person-admission` | requires | `tech:capability/consensus-decision-making` | Precondition 2: the decision is reached through it |
| `tech:capability/placed-person-admission` | precedes | `tech:capability/graduate-intake` | Guarantee 5: after an admission only |
| `tech:capability/placed-person-admission` | triggers | `mgmt:capability/technical-team-placement` | Guarantee 2: a decline returns an uncompleted placement |
| `mgmt:capability/technical-team-placement` | precedes | `tech:capability/placed-person-admission` | Precondition 1 |

## Links

- Capability entry: [`../capabilities/placed-person-admission.md`](../capabilities/placed-person-admission.md)
- Specification: [`../specifications/placed-person-admission.feature`](../specifications/placed-person-admission.feature)
- Decisions: leftovers `OUTCOME.md`, L1 and L2; Technical decisions from the steward survey, Team Management, open point 1.
- Cross-domain contracts it relies on: [`membership-hiring-to-talent-acquisition-declined-placement.md`](membership-hiring-to-talent-acquisition-declined-placement.md) (draft; written under open register tech-019).

## Open questions

1. *Closed (P-74):* how long decline records are kept (guarantee 8). *Closed (tech5-042, part 1, fifth open register, 11 December 2026):* disposal is confirmed by the existing output of `dispose-decline-record` ("That a decline record has been disposed of", no personal data); no new event. *Settled (tech5-042, part 2):* the end-of-employment fact the P-74 date needs (date and person reference only, no reason) is sent by Employment & separation, only for a person the Technical Team declined, not for every leaver. Its context-map row is in the Technical context map (Management Team table, Membership & hiring); its event id is not named.
2. *Closed (open register tech-019):* the decline's crossing to Talent acquisition has its own cross-domain contract (see Links).
3. *Closed (P-73):* no waiting period before a further ask (guarantee 7).
4. *Closed (tech5-041, fifth open register, 11 December 2026):* Team Management keeps the decline record in this capability (`tech:capability/placed-person-admission`); Talent Development keeps no copy. Which system holds it is the realization (build, open register tech-070), not decided.
5. Law on keeping a decline record: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
