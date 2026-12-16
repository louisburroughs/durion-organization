---
id: mgmt:catalog/contract/member-tmlu-record-keeping
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-064)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-001)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-050)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-29, P-44, R-17, R-41, mgmt3-061)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-043, mgmt4-050)
---

# Member TMLU record keeping: capability contract

Promises a Management Team member and the team that an agreed TMLU is held in the team's own records as the member's current TMLU, that its content never leaves those records, and that retention and legal holds are carried out. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the TMLU is agreed | What the member and the team have agreed as the member's commitments | Responsibilities & TMLUs (`mgmt:capability/member-tmlu-agreement`), same subdomain | yes | for a recording |
| That the person is a member of the Management Team | A fact | Membership & hiring, same domain | yes | always |
| The retention schedule and a legal hold | How long a record is kept; that a hold covers or no longer covers it | *Proposed:* Records management & retention, Business Support Team. Open: no context-map row | yes | for retention and holds |
| *Proposed.* The TMLU procedures | Procedures a record follows; content not recorded | Governance (`mgmt:capability/tmlu-procedure-stewardship`). The context-map row Governance -> Responsibilities & TMLUs carries them (Q-050); this capability consumes no event from it | no | conditional |
| That a termination case has opened | Employment & separation's notice that a case under the TMLU procedures concerning the member has started and that the original TMLU is to be handed to Governance. It comes when the case starts, after the member has been told; it is its own message, apart from any departure notice, and never states the grounds. Governance sends no routine request; it follows up only if the original does not arrive (second confirmation cycle, Q-036; The Board, C-01) | Employment & separation | yes | for the original |

## Outputs

| Output | Kind of fact | To | Personal data |
| --- | --- | --- | --- |
| The agreed TMLU as the member's current TMLU | The content, in the team's own records | Responsibilities & TMLUs | yes; never leaves the team's records |
| The facts of a record: that a TMLU exists, its status and dates, whether it is closed, its retention status, any legal hold, and commitment facts (capacity and availability) | Facts about a record, never its content (open register mgmt2-064). The commitment facts are read by Commitment matching (Project management) and Responsibility coverage review (Responsibilities & TMLUs) (third open register mgmt3-061, option B) | Management Team responsibilities steward; work coordinator (Project management) | yes |
| That a legal hold is applied or lifted; that a record is disposed of | A fact | Responsibilities & TMLUs | yes |
| The original, for a termination case | The original Management TMLU record | Governance, the Management Team's own subdomain where it keeps the original (`mgmt:journey/termination-tmlu-custody`, stage 2), only when a termination case has opened; the context-map row "Responsibilities & TMLUs -> Governance" carries it (open register mgmt2-065) | yes |
| That the original was handed over | Only the fact and date of the hand-over; the team keeps a copy in its own TMLU records, marked as a copy (Q-033) | Responsibilities & TMLUs | yes |

## Preconditions

1. Management Team members have TMLUs, agreed by consensus, with this record-keeping capability in Responsibilities & TMLUs (steward survey decision, Coaching & Advice 13; domain map, open question 2, resolved 7 December 2026). **Met** (second confirmation cycle, Q-001, 10 December 2026).
2. The person is a member of the Management Team.
3. For a disposal: the period the retention schedule sets has passed, no legal hold covers the record, and a person has approved it.
4. For a hand-over of the original: a termination case concerning the member has opened, and Employment & separation has told the team so after telling the member (`mgmt:journey/termination-tmlu-custody`, stage 1; open register mgmt2-065; second confirmation cycle, Q-036 and The Board, C-01).

## Guarantees

1. Nothing is recorded as a member's TMLU before the member and the team have agreed it ("Nothing is recorded as a member's TMLU before it is agreed").
2. An agreed TMLU is held in the team's own TMLU records; Business Support holds none ("An agreed TMLU is held in the team's own TMLU records").
3. The content stays in the team's own records; only a fact about a record leaves it ("The content of a TMLU stays in the team's own records").
4. A record under a legal hold is not disposed of; a record is not disposed of before the retention schedule allows ("A legal hold suspends the disposal of TMLU records"; "A TMLU record is not disposed of before the retention schedule allows it").
5. A disposal takes effect only after a person approves it ("A disposal is approved by a person before it takes effect").
6. An original passes to Governance only when a termination case opens, at stage 2 of `mgmt:journey/termination-tmlu-custody`, by the same route as the other teams' originals; the team keeps a copy and records only the fact of the hand-over ("Custody of the original passes to Governance only when a termination case opens"; open register mgmt2-065). Governance is a subdomain of the Management Team, not a team: both the copy and the original stay with the Management Team. Where the member whose employment is ending holds the governance role, the person newly covering that role collects and stores the original; the record is never kept by the person it concerns (Board answer 10). Who covers the role: The Board's role answer R-41 (third open register, pt3-081) applies to every team, the Management Team included (fourth open register tech4-043 (a), settled): when the holder of the role keeping TMLU originals is the member concerned, the Corporate secretary covers; if one person holds both roles, the Management Team names another member by consensus. Nobody keeps the record of their own TMLU.
   The copy (second confirmation cycle, Q-033, 10 December 2026): it is kept in the team's own TMLU records in Responsibilities & TMLUs, marked as a copy, and the record shows the fact and date of the hand-over; it is never sent elsewhere; it is never offered in place of the original, and a termination case never rests on it (`termination-decision` guarantee 5; `mgmt.not-ready.original-tmlu-not-obtained`). The copy is kept exactly as long as the TMLU record it belongs to, under the same schedule and hold check, and disposed of together with it ("The copy of an original is disposed of with its record"; third open register P-44, mgmt3-085, The Board, 10 December 2026).
7. The record of a member who leaves is closed and its content passes to no other team ("The TMLU of a member who leaves the team is closed").
8. No AI agent changes a record's content or reads it without a person (the capability's candidate mode). An AI agent reads only the facts of a record (that a TMLU exists, its status and dates, whether it is closed, its retention status, any legal hold, and commitment facts: capacity and availability), never its content, only with a person accountable, and only to prepare a disposal list a person approves or a commitment match; every other operation is closed to AI agents (open register mgmt2-064; mirrors Business Support, Team Management 8). The access grant lists exactly these facts.
9. A TMLU record is kept for three years after the member leaves or a new TMLU replaces it, and is then disposed of with a person's approval, unless a legal hold applies ("A TMLU record is kept three years after it closes or is replaced"; third open register P-29, mgmt3-073, The Board, 10 December 2026; draft, needs evidence: no law on a TMLU as an employment record is in the RAG, open question 6).
10. Every Management Team member may read every member's TMLU content, inside the team's own records; nobody outside the team may ("Every Management Team member may read every member's TMLU"; The Board's role answer R-17, mgmt3-094, 10 December 2026, The Board's own choice). An AI agent still reads only the facts of guarantee 8 (open register mgmt2-064). Safeguards (The Board, K-09, 10 December 2026): a member reads only for the team's own work, every read is logged, no AI agent reads the content and no copy of the content is made. Settled.

## Error behaviour

New codes are listed in the run's notes for `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person is not a member of the Management Team | `mgmt.not-ready.tmlu-person-not-a-management-team-member` (exists) | Nothing is recorded | Waits until the person is a member |
| The member and the team have not agreed the TMLU | `mgmt.not-ready.member-tmlu-not-agreed-by-team` (new) | Nothing is recorded (guarantee 1) | Returns to the agreement |
| The content is asked for outside the team's records | `mgmt.not-permitted.member-tmlu-content-stays-in-team-records` (exists) | No content is given | Reads the fact only |
| *Proposed.* A record is asked for and none exists | `mgmt.not-found.member-tmlu-record-not-found` (new) | Nothing changes | Checks the member |
| A disposal is asked for while a hold covers the record | `mgmt.declined.member-tmlu-records-under-legal-hold` (new) | The record is kept (guarantee 4) | Waits until the hold is lifted |
| A disposal is asked for before the retention period has passed | `mgmt.declined.member-tmlu-record-retention-not-ended` (new, third open register P-29) | The record is kept (guarantees 4 and 9) | Waits until three years have passed since the member left or a new TMLU replaced the record |
| The original is to be handed over and no termination case concerning the member has opened | `mgmt.declined.original-tmlu-for-termination-cases-only` (exists) | Nothing passes to Governance; the record stays in the team's records (guarantee 6) | Keeps the record in the team's own TMLU records |
| An AI agent asks for the content of a record, or for a fact outside the agreed list or purpose | `mgmt.not-permitted.member-tmlu-content-stays-in-team-records` (exists) | No content is given (guarantee 8) | Reads the listed facts only, with a person accountable |

The row for `mgmt.undecided.management-tmlu-not-ratified` was removed with no replacement (second confirmation cycle, Q-001, 10 December 2026).

The row for `mgmt.undecided.member-tmlu-record-retention-period` was removed: The Board set the period (third open register, P-29, mgmt3-073, 10 December 2026; guarantee 9); a disposal asked for too early raises `mgmt.declined.member-tmlu-record-retention-not-ended` instead.

## Rules enforced

- `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`: guarantee 6.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the rule rests for the Management Team on the domain map): guarantees 2 and 3.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantee 2.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Member TMLU agreement (`mgmt:capability/member-tmlu-agreement`) | precedes | Member TMLU record keeping | The agreement is recorded after it is reached (stage order only) |
| Commitment matching (`mgmt:capability/commitment-matching`) | requires | Member TMLU record keeping | Reads commitment facts, never content (third open register mgmt3-061) |
| Responsibility coverage review (`mgmt:capability/responsibility-coverage-review`) | requires | Member TMLU record keeping | Reads commitment facts, never content (third open register mgmt3-061) |
| Termination decision (`mgmt:capability/termination-decision`) | triggers | Member TMLU record keeping | Hand-over of the original when a termination case opens (open register mgmt2-065) |

## Links

- Capability entry: [`../capabilities/member-tmlu-record-keeping.md`](../capabilities/member-tmlu-record-keeping.md)
- Specification: [`../specifications/member-tmlu-record-keeping.feature`](../specifications/member-tmlu-record-keeping.feature)
- The same capability in other teams: [Technical](../../../technical/knowledge-catalog/contracts/tmlu-record-keeping.md)
- Cross-domain contracts it relies on: none exists; no context-map row carries the retention schedule or a legal hold to Responsibilities & TMLUs. The row "Responsibilities & TMLUs -> Governance" (open register mgmt2-065) is between two subdomains of the Management Team's own domains; no contract is written for it here.

## Open questions

1. *Settled (Coaching & Advice 13; second confirmation cycle, Q-001, 10 December 2026):* Management Team members have TMLUs; precondition 1 is met.
2. *Settled (third open register P-29, mgmt3-073; P-44, mgmt3-085; The Board, 10 December 2026):* three years after the member leaves or a new TMLU replaces the record (guarantee 9); the copy of an original goes with its record (guarantee 6). Both rest on evidence still to be gathered.
3. No context-map row for the schedule or a hold (entry, open question 3). The procedures' row is drawn (Q-050); this capability consumes no event from it.
4. *Settled (open register mgmt2-064, 10 December 2026):* an AI agent reads facts only, never content (guarantee 8).
5. *Settled (open register mgmt2-065, amended by Board answer 10, 10 December 2026):* custody passes at stage 2 of `mgmt:journey/termination-tmlu-custody` when a termination case opens; the team keeps a copy (guarantee 6). Confirmed on 10 December 2026 (second open register, Confirmation 2): each team keeps its own originals; Governance receives an original only when a termination case starts, from the member's team, and the person covering the governance role stores it. Who covers the governance role: R-41 (the Corporate secretary; another member named by consensus if one person holds both roles), settled for every team (fourth open register tech4-043 (a)). The copy is kept as guarantee 6 says (Q-033), as long as its record (P-44). The start of a case reaches the team as Employment & separation's own notice, after the member has been told; Governance sends no routine request (Q-036; The Board, C-01).
6. Law on a TMLU as an employment record: none is stated.
