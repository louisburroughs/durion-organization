---
id: bss:catalog/contract/tmlu-record-keeping
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-record-keeping
graph_nodes: [bss:capability/tmlu-record-keeping]
sources:
  - bss:catalog/capability/tmlu-record-keeping
  - bss:catalog/specification/tmlu-record-keeping
  - bss:catalog/contract/tmlu-negotiation
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-060)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 2 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033, Q-038)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01, C-05)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-09, P-44, R-12, bss3-015)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-05)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-20)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-17, R-07)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-043)
---

# TMLU record keeping: capability contract

Promises the Business Support Team and each of its members that a negotiated TMLU is held in the team's own TMLU records and nowhere else, that only a fact about a record leaves them, and that the records are kept, held and disposed of as the retention schedule and any legal hold require. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). In `bss:journey/new-member-onboarding` it is used at stage 5 (stage 4 before the needs stage was inserted; open register 2, bss2-001). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The negotiated commitments | What the member and the rest of the team have negotiated as the member's commitments | Responsibilities & TMLUs (`bss:capability/tmlu-negotiation`, its first output) | yes; held in the team's own TMLU records | when a first or revised TMLU is recorded |
| That the team has agreed the TMLU | That the team agreed a first TMLU by consensus (steward survey, Team Management 5), or the member and the team agreed a renegotiated one by consensus (open register, bss-118). Conflict 20 applies to the other teams, not here (The Board, answer 8; open register 2, tech2-017) | Consensus decisions & escalation, same domain | yes | when a first or revised TMLU is recorded |
| Evidence of delivered work | Which matched work a member delivered, for the member's TMLU review | Project management (`bss:capability/work-to-commitment-matching`, `bss:capability/progress-tracking`; steward survey, Team Management 8) | yes | when a TMLU review asks |
| That the member has left the team | That the person is no longer, or will no longer be, a member of the Business Support Team; never the reason | Membership & hiring (Business Support membership coordinator), same domain; *Proposed:* for a departure the team did not start, Open | yes | when a record is to be closed |
| The retention schedule | How long a TMLU record is kept and when it is disposed of: 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the Business Support TMLU record keeper's role, unless a legal hold applies; the marked copy of an original follows the record (The Board, P-20, option A, fourth open register, "as the Management Team", P-29; P-44; marked "needs evidence") | Records management & retention, Data Management & Security (graph relation), which carries the period in the retention schedule. No context-map row (open question 1) | no | when disposal is asked for |
| A legal hold, or its lifting | That a legal hold covers TMLU records the team keeps, or no longer does | Records management & retention (graph relation; `bss:journey/team-records-retention-and-hold`, stage 1). No context-map row (open question 1) | Open: a hold may name whose records it covers | when a hold is placed or lifted |
| *Proposed.* The TMLU procedures | The procedures a TMLU record follows; content not recorded | Governance, Management Team, on `mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures` (read in TMLU negotiation; Q-051 B; bss3-012). Content not in a catalog (open question 4) | no | Open |
| That a termination case concerning the member has started | That a termination case under the TMLU procedures concerning a Business Support Team member has started and that the original of the member's TMLU is to be handed to Governance; never the grounds. Its own message, separate from the departure notice, so a case that ends without termination produces no departure notice | Employment & separation, Management Team (`mgmt:journey/termination-tmlu-custody`), when the case starts and after the member has been told that it has started (The Board, C-01 A; open register 2 confirm-apply, Q-036). Governance sends no routine request; it follows up only if the original does not arrive. On the row "Employment & separation to Responsibilities & TMLUs" and `mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice`, as `mgmt:event/termination-decision/case-start-notified` (third open register, bss3-015) | yes | when a termination case starts (open register 2, confirmation point 2) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The member's current TMLU, as recorded | The content of the member's TMLU | Responsibilities & TMLUs only (the team's own TMLU records; Business Support TMLU record keeper). Who else in the team may read it is Open (open question 3) | yes; never leaves the team's own TMLU records |
| A fact about a record | That a member has, or no longer has, a current TMLU in the team, and when it was last recorded; never its content | Roles of the team that need it (Business Support work coordinator, Business Support membership coordinator) | yes |
| The members' commitment facts, for matching | Facts about members' commitments only: capacity, availability and the names of the team responsibilities the member holds or covers; never the content of a TMLU, what was committed or how well (steward survey, Team Management 8; The Board, P-09, 10 December 2026) | Project management (`bss:capability/work-to-commitment-matching`; graph, "Current members' commitments from the team's TMLU records") | yes |
| That a record is held, kept or disposed of | That a legal hold is applied or lifted on the team's TMLU records, or that a record has been disposed of | Responsibilities & TMLUs. Confirmation to Records management & retention is Open (open question 9) | Open |
| The original of the member's TMLU, for a termination case | The original TMLU record of the member concerned, handed over only once a termination case has started | Governance, Management Team (`mgmt:capability/tmlu-procedure-stewardship`, which records custody), where the person covering the governance role stores it (open register 2, confirmation point 2). Context-map row "Responsibilities & TMLUs | The original TMLU of a member when a termination case concerning the member starts, to Governance" (Management Team table) | yes |
| That the original was handed over | A fact about the record: that its original went to Governance for a termination case, and when; never its content | Responsibilities & TMLUs (Business Support TMLU record keeper) | yes |
| The copy of the original | A copy of the original handed to Governance, marked as a copy, with the fact and date of the hand-over (guarantee 11) | Responsibilities & TMLUs only (the team's own TMLU records); never sent elsewhere | yes; never leaves the team's own TMLU records |

## Preconditions

1. For recording a TMLU: the person is a member of the Business Support Team, and the member and the rest of the team have negotiated the commitments, the team has agreed a first TMLU by consensus, or the member and the team a renegotiated one, and it is passed on to be recorded ("A new member's negotiated first TMLU is recorded in the team's own TMLU records", Given; "A TMLU the team has not agreed by consensus is not recorded"; made true by `bss:capability/tmlu-negotiation`, guarantees 1, 6 and 10 of its contract; steward survey, Team Management 5; open register, bss-118; The Board, answer 8: Conflict 20 applies to the other teams).
2. For closing a record: the member has left, or is leaving, the team (`bss:journey/member-resignation`, stage 4; `bss:journey/member-departure-other-separation`, stage 3). No scenario: what closing does is Open (open question 6).
3. For disposal: 3 years have passed since the member left the team or a new TMLU replaced the record (The Board, P-20, fourth open register; marked "needs evidence"), the holder of the Business Support TMLU record keeper's role has approved the disposal (P-20), and no legal hold covers it ("A TMLU record is not disposed of before the retention schedule allows it"; "A legal hold suspends the disposal of TMLU records"; the schedule and holds are carried in Records management & retention).
4. For handing over an original: a termination case concerning the member has started, and Employment & separation has told the team so after telling the member (open register 2, confirmation point 2; The Board, C-01 A; Q-036). Scenario "The original goes to Governance when a termination case starts".

## Guarantees

1. Negotiated commitments passed on for recording are held as the member's current TMLU in the Business Support Team's own TMLU records; TMLU facilitation holds no record of them ("A new member's negotiated first TMLU is recorded in the team's own TMLU records"; `bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`, points 1 and 3).
2. *Proposed:* The content of a TMLU does not leave the team's own TMLU records: another capability learns only a fact about the record ("The content of a TMLU stays in the team's own TMLU records"; same policy, point 4, *Proposed* there). The one exception is the original for a termination case (guarantee 10).
3. A TMLU record a legal hold covers is not disposed of while the hold applies ("A legal hold suspends the disposal of TMLU records"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
4. A TMLU record is kept for 3 years after the member leaves the team or a new TMLU replaces it, and is not disposed of before then; it is then disposed of with the approval of the Business Support TMLU record keeper's role, unless a legal hold applies; the marked copy of an original is kept and disposed of with it (guarantee 11). A revision starts the period for the version it replaces; the current version's period starts only when it is itself replaced or the member leaves, and a revision never restarts the period of versions already replaced (The Board, P-17, option A, fifth open register) ("A TMLU record is not disposed of before the retention schedule allows it"; "A TMLU record is disposed of three years after the member leaves or it is replaced"; same policy; The Board, P-20, option A, fourth open register, the same period as P-29 sets for the Management Team; marked "needs evidence": no employment-record or contract-claim law of the states where members work has been checked, E-02).
5. The team carries the retention schedule and any legal hold out on its TMLU records and sets neither (same policy, point 2: "The holder carries the rule out"). No scenario.
6. A legal hold Records management & retention places or lifts is recorded as applied to, or lifted from, the team's TMLU records with no approval of the team or of a role in it; the team cannot withhold it ("A legal hold needs no approval in the team"; steward survey, Coaching & Advice 12).
7. No individual TMLU, and nothing of its content, is recorded in this repository (graph description). No scenario.
8. Work-to-commitment matching receives only facts about members' commitments (capacity, availability and the names of the team responsibilities the member holds or covers; names only, never what was committed or how well), never the content of a TMLU ("Matching receives commitment facts only"; steward survey, Team Management 8; The Board, P-09, 10 December 2026, marked "needs evidence"). An AI agent proposing matches reads them only through `read-commitment-facts`, under an access grant limited to that operation and recorded in Identity & access management (open register 2, bss2-060).
9. Evidence of delivered work is received by the Business Support TMLU record keeper and kept with the team's own TMLU records, for the member's TMLU review (steward survey, Team Management 8; no scenario).
10. The team keeps the originals of its members' TMLUs. It hands the original of a member's TMLU to Governance only when a termination case concerning that member has started, and never before; the person covering the governance role stores it (open register 2, confirmation point 2: each team keeps its own originals, and Business Support follows the same rule as the Management Team). The hand-over is recorded as a fact about the record ("The original goes to Governance when a termination case starts"; "The original stays in the team while no termination case has started"). The team learns that a case has started from Employment & separation's own notice, which names no grounds; Governance sends no routine request (The Board, C-01 A; Q-036).
11. When the team hands an original to Governance it keeps a copy in its own TMLU records in Responsibilities & TMLUs. The copy is marked as a copy, the record shows the fact and date of the hand-over, and the copy is never sent elsewhere (guarantee 2). A termination case never rests on the copy, and the copy is never offered in place of the original (open register 2 confirm-apply, Q-033, consented in round 2 and confirmed by The Board; "The team keeps a marked copy of an original handed to Governance"). The copy is kept exactly as long as the team's TMLU record it belongs to, under the same schedule and hold check, and is disposed of together with it (The Board, P-44, 10 December 2026).
12. Nobody keeps the record of their own TMLU. When the holder of the Business Support TMLU record keeper's role is the member a record concerns, another member keeps that record; when the holder of the role keeping TMLU originals is the member concerned, the Corporate secretary (`mgmt:role/corporate-secretary`) covers, and if one person holds both roles, the team names another member by consensus (R-41, applied to every team by the fourth open register, tech4-043; R-12). The team still keeps its own TMLU records, and the Management Team holds originals only for termination cases (guarantee 10). Scenario "Nobody keeps the record of their own TMLU".

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A TMLU is to be recorded for a person who is not a member of the Business Support Team | `bss.not-ready.own-tmlu-record-person-not-a-team-member` | Nothing is recorded | Wait until the person has been handed to the team as its member |
| A TMLU is to be recorded and no negotiated commitments have been passed on from TMLU negotiation | `bss.not-ready.own-tmlu-commitments-not-passed-on` | Nothing is recorded as the member's TMLU; a current TMLU stands | Have the commitments negotiated (TMLU negotiation), then start again |
| A TMLU is to be recorded and the team (for a renegotiation, the member and the team) has not agreed it by consensus | `bss.declined.own-consensus-not-reached` (exists) | Nothing is recorded as the member's TMLU; a current TMLU stands (precondition 1) | Reach consensus in Consensus decisions & escalation; for a TMLU that cannot be agreed, see TMLU negotiation (facilitation by a Coaching & Advice member, then the Management Team for a decision; The Board, E-0 to E-3). A Management Team decision never stands in for the member's own agreement (K-05) |
| *Proposed.* A record is asked for, closed, held or disposed of, and the team keeps no TMLU record for that member | `bss.not-found.own-tmlu-record-not-found` | Nothing changes | Check which member is meant; a member with no recorded TMLU has no record |
| *Proposed.* The content of a member's TMLU is asked for outside the team's own TMLU records | `bss.not-permitted.own-tmlu-content-stays-in-team-records` (exists) | No content is given; a fact about the record may be read (guarantee 2) | Read the fact only; originals for termination cases are Governance's |
| *Proposed.* The content of a member's TMLU is asked for by another member of the team, and no rule says who in the team may see it | `bss.undecided.own-tmlu-record-access-within-the-team` | Open | Stop and raise the open question (open question 3) |
| A record is to be closed and the member has not left, and is not leaving, the team | `bss.not-ready.own-member-departure-not-known` | The record stays current | For a resignation, have it received in Membership & hiring; otherwise wait until the team is told |
| *Proposed.* A record is to be closed for a member who transfers, or it must be known what closing does | `bss.undecided.own-tmlu-record-closing` | Open; the record is kept in the team and nothing of it passes on | Stop and raise the open question (open question 6) |
| Disposal is asked for and a legal hold covers the record | `bss.declined.records-under-legal-hold` (exists) | The record is kept | Wait for Records management & retention to lift the hold |
| Disposal is asked for and the retention period has not passed | `bss.not-ready.retention-period-not-passed` (exists) | The record is kept | Wait |
| Disposal is asked for and the holder of the TMLU record keeper's role has not approved it, or holds the role and is the member the record concerns | `bss.not-permitted.own-tmlu-record-disposal-not-approved` | The record is kept | Have the disposal approved by the holder of the record keeper's role; for the keeper's own record, by the member who covers it (guarantee 12) |
| The original is asked for and no termination case concerning the member has started | `bss.not-permitted.own-tmlu-content-stays-in-team-records` (exists) | The original stays in the team; nothing of its content is given (guarantees 2 and 10) | Ask again only once a termination case has started; until then a fact about the record may be read |
| Project management asks, for matching, for the content of a member's TMLU rather than commitment facts | `bss.not-permitted.own-tmlu-content-stays-in-team-records` (exists) | Only commitment facts are given (guarantee 8) | Use the commitment facts (capacity, availability, names of responsibilities held or covered; P-09) |

## Rules enforced

- `bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`: guarantees 1, 2 and 7, the Personal data columns and the content error row.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantee 1.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantees 3 to 5 and precondition 3.
- The TMLU procedures sit in Governance (Management domain map, Decisions from review, "Who owns the TMLU procedures?"); not in a catalog. Would show as what a record holds and how agreement is shown; Open until they are.

Guarantee 6 rests on the steward survey, Coaching & Advice 12 (7 December 2026); the graph's mode reason, which still asks for a role holder's approval of a hold, states the old position. Guarantees 8 and 9 and precondition 1's consensus rest on the steward survey, Team Management 5 and 8 (7 December 2026). Guarantee 10 and precondition 4 rest on The Board's confirmation of 10 December 2026 (open register 2, confirmation point 2) and, for who tells the team, on The Board's answer C-01 A with the round-3 wording of Q-036 (10 December 2026). Guarantee 11 rests on the round-2 consent to Q-033, confirmed by The Board on 10 December 2026 (`BOARD-ANSWERS.md`). Guarantee 4 and precondition 3 rest on The Board's P-20 (option A, fourth open register, 11 December 2026; marked "needs evidence"); guarantee 12 on R-41 as applied to every team by tech4-043 (fourth open register) and on R-12. `bss.undecided.own-tmlu-record-retention-period` is no longer raised here (P-20). `bss.undecided.own-tmlu-agreement-before-recording`, `bss.undecided.own-tmlu-commitments-for-matching` and `bss.not-ready.own-tmlu-legal-hold-not-approved` are no longer used here, and neither is `bss.undecided.own-original-tmlu-custody` (settled by point 2; retired under point 16).

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding`, and the edge to Governance's custody of originals (open register 2 confirm-apply, Q-038).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-negotiation` | precedes | `bss:capability/tmlu-record-keeping` | Precondition 1: the negotiated commitments are passed on to be recorded (TMLU negotiation contract, guarantee 1 and first output; both in stage 5). Not `requires`: precondition 1 holds for recording only, and this capability is used for closing, holds and disposal without a negotiation |
| `bss:capability/tmlu-record-keeping` | precedes | `mgmt:capability/tmlu-procedure-stewardship` | Precondition 4 and guarantee 10. Condition: "Only when a termination case concerning the member starts: the team hands the original before Governance records custody"; from `bss:operation/tmlu-record-keeping/hand-over-tmlu-original`, then `mgmt:operation/tmlu-procedure-stewardship/record-original-custody` (Q-038; the same props text as the Product Team and Technical edges). In the Business Support graph |

The edge `bss:capability/work-to-commitment-matching` requires `bss:capability/tmlu-record-keeping` is reported in the matching contract, whose precondition it is (matching draws on "Current members' commitments from the team's TMLU records", graph); it is not repeated here as `precedes`. No edge to `bss:capability/tmlu-needs-identification` (stage 3) or `bss:capability/tmlu-commitment-negotiation-support` (stage 5): TMLU facilitation holds no record and passes none here.

## Links

- Capability entry: [`../capabilities/tmlu-record-keeping.md`](../capabilities/tmlu-record-keeping.md)
- Specification: [`../specifications/tmlu-record-keeping.feature`](../specifications/tmlu-record-keeping.feature)
- Rules: [`business-support-team-keeps-its-own-tmlu-records`](../policies/business-support-team-keeps-its-own-tmlu-records.md); [`retention-schedule-and-legal-holds-reach-everything`](../policies/retention-schedule-and-legal-holds-reach-everything.md); [`tmlu-facilitation-holds-no-tmlu-record`](../policies/tmlu-facilitation-holds-no-tmlu-record.md)
- Decisions: Business Support domain map, Decisions from review: "Who keeps TMLU records?"; "How far do legal holds and the retention schedule reach?"; "Who may request a legal hold?". Management domain map, Decisions from review: "Who owns the TMLU procedures?".
- Capability contracts it follows: [`tmlu-negotiation.md`](tmlu-negotiation.md).
- Cross-domain contracts it relies on: [`employment-separation-to-bss-responsibilities-tmlus-case-start-notice`](../../../management/knowledge-catalog/contracts/employment-separation-to-bss-responsibilities-tmlus-case-start-notice.md) (Management catalog), for the case notice in (bss3-015). None yet for the original out to Governance, though its row exists; no row links the team's own Responsibilities & TMLUs with Records management & retention (open question 1).

## Open questions

1. No context-map row carries the retention schedule or a legal hold to the team's own Responsibilities & TMLUs or a confirmation back; those rows of the tables above rest on the graph relations, the journeys and the recorded decisions only. The original out to Governance has a row (CONFIRMATIONS point 2). The notice that a termination case has started, from Employment & separation, has its own row and contract (Q-036; C-01 A; bss3-015). The TMLU procedures reach Responsibilities & TMLUs on Governance's contract (Q-051 B; bss3-012); they are read in TMLU negotiation, not here.
2. Settled in part: a TMLU record is kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the record keeper's role, unless a legal hold applies (The Board, P-20, option A, fourth open register; marked "needs evidence"). Settled since: A revision starts the period for the version it replaces; the current version's period starts only when it is itself replaced or the member leaves, and a revision never restarts the period of versions already replaced (The Board, P-17, option A, fifth open register). Still open: which state or provincial law might require longer (E-02, parked). `bss.undecided.own-tmlu-record-retention-period` is no longer raised here.
3. Who in the team may see the content of a member's TMLU, and whether an AI agent may read TMLU content at all. (An AI agent proposing matches reads commitment facts only: guarantee 8; open register 2, bss2-060.)
4. What the TMLU procedures require of a record.
5. Settled; no longer open: the team agrees a first TMLU by consensus (steward survey, Team Management 5, 7 December 2026), and the member and the team agree a renegotiation after a held review by consensus (open register, bss-118), before it is recorded. Conflict 20 applies to the other teams, not to the Business Support Team's own records (The Board, answer 8, 10 December 2026; open register 2, tech2-017).
6. What closing a record does, and what becomes of the record of a member who transfers.
7. Settled; no longer open: the team keeps its originals and hands an original to Governance only when a termination case concerning the member starts; the person covering the governance role stores it (guarantee 10; open register 2, confirmation point 2). Employment & separation tells the team that the case has started, after telling the member, in its own message with no grounds, and Governance sends no routine request (The Board, C-01 A; Q-036). The team keeps a marked copy (guarantee 11; Q-033), kept as long as the record it belongs to (The Board, P-44, 10 December 2026).
8. Settled; no longer open: Project management reads commitment facts only (capacity, availability), never TMLU content (steward survey, Team Management 8, 7 December 2026); Data Management & Security's agreement that an AI agent proposing matches reads only these facts, under a grant limited to `read-commitment-facts` and recorded in Identity & access management, is recorded as Business Support's decision (open register 2, bss2-060). Settled since: the facts are capacity, availability and the names of the team responsibilities the member holds or covers (The Board, P-09, 10 December 2026; bss3-056). P-09 widens the list bss2-060 covered; Data Management & Security is to confirm its agreement, and whether any state privacy law where members work limits reading them is not checked ("needs evidence").
9. How the team confirms a hold or a disposal to Records management & retention, and how it learns a hold is lifted.
10. Settled; no longer open: a legal hold needs no approval in the team and cannot be withheld (steward survey, Coaching & Advice 12, 7 December 2026).
11. Guarantees 5, 7 and 9 and precondition 2 have no scenario.
12. Settled; no longer open (K-05, third open register): where a TMLU the team could not agree is escalated, the Management Team's decision cannot stand in for the member's own agreement; the TMLU is not agreed, and so not recorded, until the member agrees.
13. Employment-record law for a TMLU: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source on TMLUs as records.
