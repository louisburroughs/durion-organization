---
id: mgmt:catalog/contract/member-tmlu-record-keeping
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/member-tmlu-record-keeping
graph_nodes: [mgmt:capability/member-tmlu-record-keeping]
sources:
  - mgmt:catalog/capability/member-tmlu-record-keeping
  - mgmt:catalog/specification/member-tmlu-record-keeping
  - mgmt:catalog/contract/member-tmlu-agreement
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - tech:catalog/contract/tmlu-record-keeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-035)
---

# Member TMLU record keeping: capability contract

Promises a Management Team member and the team that, if the proposal that members have TMLUs is ratified, an agreed TMLU is held in the team's own records as the member's current TMLU, that its content never leaves those records, and that retention and legal holds are carried out. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the TMLU is agreed | What the member and the team have agreed as the member's commitments | Responsibilities & TMLUs (`mgmt:capability/member-tmlu-agreement`), same subdomain | yes | for a recording |
| That the person is a member of the Management Team | A fact | Membership & hiring, same domain | yes | always |
| The retention schedule and a legal hold | How long a record is kept; that a hold covers or no longer covers it | Records management & retention, Business Support Team. Open: no context-map row | yes | for retention and holds |
| The TMLU procedures | Procedures a record follows; content not recorded | Governance (`mgmt:capability/tmlu-procedure-stewardship`). Open: no context-map row | no | conditional |
| That a termination case has opened | A fact | Employment & separation | yes | for the original |

## Outputs

| Output | Kind of fact | To | Personal data |
| --- | --- | --- | --- |
| The agreed TMLU as the member's current TMLU | The content, in the team's own records | Responsibilities & TMLUs | yes; never leaves the team's records |
| That a member has, or no longer has, a current TMLU, and when it was last agreed | A fact about a record, never its content | Management Team responsibilities steward; work coordinator (Project management) | yes |
| That a legal hold is applied or lifted; that a record is disposed of | A fact | Responsibilities & TMLUs | yes |
| The original, for a termination case | The original TMLU | Governance (`mgmt:journey/termination-tmlu-custody`, stage 2), only when a termination case has opened. Open: how it is handed over | yes |

## Preconditions

1. The proposal that Management Team members have TMLUs is ratified (domain map, open question 2). **Not true today.**
2. The person is a member of the Management Team.
3. For a disposal: the period the retention schedule sets has passed, no legal hold covers the record, and a person has approved it.

## Guarantees

1. Nothing is recorded as a member's TMLU before the member and the team have agreed it ("Nothing is recorded as a member's TMLU before it is agreed").
2. An agreed TMLU is held in the team's own TMLU records; Business Support holds none ("An agreed TMLU is held in the team's own TMLU records").
3. The content stays in the team's own records; only a fact about a record leaves it ("The content of a TMLU stays in the team's own records").
4. A record under a legal hold is not disposed of; a record is not disposed of before the retention schedule allows ("A legal hold suspends the disposal of TMLU records"; "A TMLU record is not disposed of before the retention schedule allows it").
5. A disposal takes effect only after a person approves it ("A disposal is approved by a person before it takes effect").
6. An original passes to Governance only when a termination case opens, and the team keeps its own record ("Custody of the original passes to Governance only when a termination case opens").
7. The record of a member who leaves is closed and its content passes to no other team ("The TMLU of a member who leaves the team is closed").
8. No AI agent changes a record's content or reads it without a person (the capability's candidate mode).

## Error behaviour

New codes are listed in the run's notes for `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A record is asked for and the proposal is not ratified | `mgmt.undecided.management-tmlu-not-ratified` (exists) | Nothing is recorded | Stops and raises the open question |
| The person is not a member of the Management Team | `mgmt.not-ready.tmlu-person-not-a-management-team-member` (exists) | Nothing is recorded | Waits until the person is a member |
| The member and the team have not agreed the TMLU | `mgmt.not-ready.member-tmlu-not-agreed-by-team` (new) | Nothing is recorded (guarantee 1) | Returns to the agreement |
| The content is asked for outside the team's records | `mgmt.not-permitted.member-tmlu-content-stays-in-team-records` (exists) | No content is given | Reads the fact only |
| A record is asked for and none exists | `mgmt.not-found.member-tmlu-record-not-found` (new) | Nothing changes | Checks the member |
| A disposal is asked for while a hold covers the record | `mgmt.declined.member-tmlu-records-under-legal-hold` (new) | The record is kept (guarantee 4) | Waits until the hold is lifted |
| A disposal is asked for and no retention period is set | `mgmt.undecided.member-tmlu-record-retention-period` (new) | The record is kept | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`: guarantee 6.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the rule rests for the Management Team on the domain map): guarantees 2 and 3.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantee 2.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Member TMLU agreement (`mgmt:capability/member-tmlu-agreement`) | precedes | Member TMLU record keeping | The agreement is recorded after it is reached (stage order only) |

## Links

- Capability entry: [`../capabilities/member-tmlu-record-keeping.md`](../capabilities/member-tmlu-record-keeping.md)
- Specification: [`../specifications/member-tmlu-record-keeping.feature`](../specifications/member-tmlu-record-keeping.feature)
- The same capability in other teams: [Technical](../../../technical/knowledge-catalog/contracts/tmlu-record-keeping.md)
- Cross-domain contracts it relies on: none exists; no context-map row carries the retention schedule or a legal hold to Responsibilities & TMLUs.

## Open questions

1. Ratification of Management Team TMLUs (entry, open question 1).
2. The retention period and its start (entry, open question 2).
3. No context-map row for the schedule, a hold or the TMLU procedures (entry, open question 3).
4. Whether an AI agent may read the records (entry, open question 4).
5. How custody of the original passes to Governance (entry, open question 6).
6. Law on a TMLU as an employment record: none is stated.
