---
id: pt:catalog/contract/tmlu-record-keeping
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/tmlu-record-keeping
graph_nodes: [pt:capability/tmlu-record-keeping]
sources:
  - pt:catalog/capability/tmlu-record-keeping
  - pt:catalog/specification/tmlu-record-keeping
  - pt:catalog/contract/tmlu-negotiation
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 2 and 16)
  - ontologies/management/domain-models/decisions-steward-survey.md (mgmt2-065; second-register confirmation 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033, Q-038)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01)
---

# TMLU record keeping: capability contract

Promises a Product Team and each of its members that a negotiated TMLU is held in the team's own TMLU records and nowhere else, that only a fact about a record leaves them, and that the records are kept, held and disposed of as the retention schedule and any legal hold require. It sits in **Responsibilities & TMLUs** (Product Team, Management domain). `pt:journey/tmlu-agreement` and `bss:journey/tmlu-establishment-for-new-member` use it at stage 4. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The negotiated commitments | What the member and the team have negotiated as the member's TMLU | Responsibilities & TMLUs (`pt:capability/tmlu-negotiation`; for a revision, TMLU review) | yes; held in the team's own TMLU records | when a first or revised TMLU is recorded |
| That the team has agreed the TMLU | That the team agreed the negotiated TMLU by consensus and the member agreed to it as a party; the member does not count when the team consents on its side (steward survey, Management 8; P-27; K-24) | Consensus decisions & escalation (`pt:journey/tmlu-agreement`, stage 3) | yes | always, before a first or revised TMLU is recorded |
| That the negotiation was facilitated | That Business Support's TMLU facilitation supported the negotiation of a first TMLU | Responsibilities & TMLUs (TMLU negotiation, which asked for the facilitation) | no content of a TMLU | when a first TMLU was facilitated |
| The retention schedule | How long a TMLU record is kept and when it is disposed of | Records management & retention, Business Support Team (graph relation). No context-map row (open question 1); no period is recorded (open question 2) | no | when disposal is asked for |
| A legal hold, or its lifting | That a legal hold covers TMLU records the team keeps, or no longer does | Records management & retention (graph relation; `pt:journey/tmlu-record-retention`, stage 2). No context-map row (open question 1) | Open: a hold may name whose records it covers | when a hold is placed or lifted |
| *Proposed.* The TMLU procedures | The procedures a TMLU record follows; content not recorded | Governance, Management Team (`pt:journey/tmlu-agreement`, stage 4). No context-map row to Responsibilities & TMLUs (open question 4) | no | Open |
| Notice that a termination case has started | That a case under the TMLU procedures concerning the member has started and that the original TMLU is to be handed to Governance; never the grounds (stage 2 of `mgmt:journey/termination-tmlu-custody`) | Employment & separation, Management Team, when the case starts and after the member has been told that it has started; its own message and its own context-map row into Responsibilities & TMLUs, separate from the departure notice (Q-036; The Board's answer C-01, 10 December 2026; the row is drawn by the cartographer) | yes | when a termination case concerning the member starts |
| Governance's follow-up | That the original has not arrived and is still needed; sent only if it does not arrive, never as a routine request, and only after the member has been told the case has started | Governance, Management Team, under the existing `not-held` row of `mgmt:capability/tmlu-procedure-stewardship` (Q-036; C-01) | yes | only if the original does not arrive |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The member's current TMLU, as recorded | The content of the member's TMLU | Responsibilities & TMLUs only (the team's own TMLU records; TMLU steward). Who else in the team may read it is Open (open question 3) | yes; never leaves the team's own TMLU records |
| A fact about a record | That a member has, or does not have, a current TMLU in the team, and when it was last recorded; never its content | *Proposed:* Roles of the team that need it (Work coordinator, Membership coordinator, Consensus facilitator) | yes |
| That a facilitated first TMLU has been recorded | The fact only that the first TMLU whose negotiation it facilitated has been recorded; never its content (steward survey, Management 9) | TMLU facilitation, Business Support Team (context map, "TMLU negotiation & reviews") | yes (that a named member's first TMLU is recorded); no content |
| *Proposed.* That a record is held, kept or disposed of | That a legal hold is applied or lifted on the team's TMLU records, or that a record has been disposed of | Responsibilities & TMLUs. Confirmation to Records management & retention is Open (open question 1) | Open |
| The original TMLU, for a termination case | The member's original TMLU record | Governance, Management Team, only when a termination case concerning the member starts; the person covering the governance role stores it, never the person it concerns (second-register confirmation 2). On the context-map row to Governance ([cross-domain contract](responsibilities-tmlus-to-governance-original-tmlu.md)) | yes |
| That the original was handed over | The fact and the date of the hand-over of the original to Governance for a termination case | Responsibilities & TMLUs (the team's own records) | yes |
| The team's copy of the original | A copy of the original, marked as a copy, kept in the team's own TMLU records; never sent elsewhere and never offered in place of the original (Q-033) | Responsibilities & TMLUs only (the team's own TMLU records) | yes; never leaves the team's own TMLU records |

## Preconditions

1. For recording a TMLU: the person is a member of the Product Team, and the member and the team have negotiated the commitments and passed them on to be recorded ("A member's negotiated TMLU is recorded in the team's own TMLU records", Given; made true by `pt:capability/tmlu-negotiation`, whose contract passes "what the member and the team have negotiated as the member's TMLU" to Responsibilities & TMLUs).
2. For disposal: the period the retention schedule sets for the record has passed, and no legal hold covers it ("A TMLU record is not disposed of before the retention schedule allows it"; "A legal hold suspends the disposal of TMLU records"; the rules are set in Records management & retention).
3. For recording a first or revised TMLU: the team has agreed it by consensus and the member has agreed to it as a party (scenario "A TMLU is recorded only after the team's consensus"; made true by `pt:capability/consensus-decision-making`; steward survey, Management 8).
4. For handing over the original: a termination case concerning the member has started, and Employment & separation has told the team so, after the member was told (second-register confirmation 2: "Governance receives an original only when a termination case starts, from the member's team"; Q-036; The Board's answer C-01; steward survey, Management 15: the team is never told before the member; scenario "The original goes to Governance only when a termination case starts").

## Guarantees

1. Negotiated commitments passed on for recording are held as the member's current TMLU in the Product Team's own TMLU records; no other team holds a record of them ("A member's negotiated TMLU is recorded in the team's own TMLU records"; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, points 1 and 2).
2. The content of a TMLU does not leave the team's own TMLU records: another capability learns only a fact about the record ("The content of a TMLU stays in the team's own TMLU records"; same policy, point 4, *Proposed* there). The original for a termination case is the Management Team's to hold (same policy, point 3); it passes as guarantee 9 states.
3. A TMLU record a legal hold covers is not disposed of while the hold applies ("A legal hold suspends the disposal of TMLU records"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
4. A TMLU record is not disposed of before the retention schedule allows it; where the schedule sets no period, the record is kept ("A TMLU record is not disposed of before the retention schedule allows it"; same policy).
5. The team carries the retention schedule and any legal hold out on its TMLU records and sets neither; applying a legal hold needs no approval from the TMLU steward (Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"; Business Support steward survey, Coaching & Advice 12). No scenario.
6. No individual TMLU, and nothing of its content, is recorded in this repository (`pt:catalog/policy/team-keeps-its-own-tmlu-records`). No scenario.
7. A TMLU is recorded only after the team's consensus on it (precondition 3; scenario "A TMLU is recorded only after the team's consensus"; steward survey, Management 8).
8. When a first TMLU whose negotiation Business Support facilitated is recorded, TMLU facilitation is told the fact only, never the content (scenario "Business Support's TMLU facilitation is told only that a facilitated first TMLU was recorded"; steward survey, Management 9).
9. The team keeps its own originals. An original leaves the team's TMLU records only to Governance (Management Team), only when a termination case concerning the member starts, and the person covering the governance role stores it, never the person it concerns; the team records the fact and date of the hand-over (scenario "The original goes to Governance only when a termination case starts"; second-register confirmation 2; `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`).
10. The team keeps a copy of an original it hands to Governance, in its own TMLU records, marked as a copy; the copy is never sent elsewhere and never offered in place of the original, and a termination case never rests on it (scenario "The team keeps a marked copy of an original it hands over"; Q-033; `mgmt:capability/termination-decision`, guarantee 5). The copy is kept exactly as long as the team's TMLU record it belongs to, under the same schedule and legal-hold check, and is disposed of together with it (P-44, The Board, third open register, 10 December 2026, draft; the record's own period is still Records management & retention's policy content, open question 2).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A TMLU is to be recorded for a person who is not a member of the team | `pt.not-ready.tmlu-record-person-not-a-team-member` | Nothing is recorded | Wait until the person has joined the team |
| A TMLU is to be recorded and no negotiated commitments have been passed on | `pt.not-ready.tmlu-commitments-not-passed-on` | Nothing is recorded as the member's TMLU; a current TMLU stands | Have the commitments negotiated (TMLU negotiation), then start again |
| A TMLU is to be recorded and the team has not agreed it by consensus | `pt.not-ready.no-consensus-decision-to-record` (exists) | Nothing is recorded as the member's TMLU; a current TMLU stands (guarantee 7) | Take the negotiated TMLU to the team's consensus decision and the member's agreement as a party (steward survey, Management 8; P-27) |
| *Proposed.* It matters what the TMLU procedures require of a record | `pt.undecided.tmlu-procedures-undefined` (exists) | Open | Stop and raise the open question (open question 4) |
| A record is asked for, held or disposed of, and the team keeps no TMLU record for that member | `pt.not-found.tmlu-record-not-found` | Nothing changes | Check which member is meant |
| The content of a member's TMLU is asked for outside the team's own TMLU records | `pt.not-permitted.tmlu-content-stays-in-team` (exists) | No content is given; a fact about the record may be read (guarantee 2) | Read the fact only; originals for termination cases are Governance's |
| *Proposed.* The content is asked for by another member of the team, and no rule says who in the team may see it | `pt.undecided.tmlu-record-access-within-the-team` | Open | Stop and raise the open question (open question 3) |
| Disposal is asked for and a legal hold covers the record | `pt.declined.tmlu-record-under-legal-hold` | The record is kept | Wait for Records management & retention to lift the hold |
| Disposal is asked for and the retention period has not passed | `pt.not-ready.tmlu-retention-period-not-passed` | The record is kept | Wait |
| *Proposed.* Disposal is asked for and the retention schedule sets no period for TMLU records | `pt.undecided.tmlu-record-retention-period` | The record is kept | Stop and raise the open question with Records management & retention (open question 2) |
| *Proposed.* The member leaves, is removed from, or transfers out of the team and something is to be done with the record | `pt.undecided.tmlu-record-on-member-leaving` | Open; the record is kept in the team and nothing of it passes on | Stop and raise the open question (open question 6) |
| The original is asked for outside a termination case, or by anyone other than Governance | `pt.not-permitted.tmlu-content-stays-in-team` (exists) | Nothing leaves the team's TMLU records (guarantee 9) | Originals pass to Governance only when a termination case concerning the member starts |
| The team's copy of an original is asked for outside the team's TMLU records, or offered in place of the original | `pt.not-permitted.tmlu-content-stays-in-team` (exists) | The copy stays in the team's TMLU records (guarantee 10) | Hand the original to Governance; the copy is never a substitute |

The earlier row for `pt.undecided.original-tmlu-custody` was removed on 10 December 2026: Governance receives an original only when a termination case starts, from the member's team, and the person covering the governance role stores it (second-register confirmations 2 and 16).

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantees 1, 2 and 6, the Personal data columns and the content error row.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantees 3 to 5 and precondition 2.
- `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`: the second sentence of guarantee 2, and guarantee 9 with precondition 4 (as carried by second-register confirmation 2, and by Q-036 for the notice); the procedures' content is not recorded, so nothing else shows yet. Guarantee 10 rests on Q-033 (consent round 2, confirmed by The Board on 10 December 2026); no policy states it yet.

## Related capabilities

Edges to capabilities of `bss:journey/tmlu-establishment-for-new-member` and `pt:journey/tmlu-agreement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/tmlu-negotiation` | precedes | `pt:capability/tmlu-record-keeping` | Precondition 1: the negotiated commitments are passed on to be recorded (stage 3 before stage 4 in the Business Support journey; stage 2 before stage 4 in `pt:journey/tmlu-agreement`). Not `requires`: precondition 1 holds for recording only; holds and disposal need no negotiation |
| `pt:capability/tmlu-record-keeping` | requires | `pt:capability/consensus-decision-making` | Precondition 3: a TMLU is recorded only after the team's consensus (steward survey, Management 8). Replaces the graph's `precedes` edge from Consensus decision-making; now in the graph |
| `pt:capability/tmlu-record-keeping` | triggers | `bss:capability/tmlu-commitment-negotiation-support` | Guarantee 8: the fact-only event that a facilitated first TMLU was recorded (steward survey, Management 9). Now in the graph |
| `pt:capability/tmlu-record-keeping` | precedes | `mgmt:capability/tmlu-procedure-stewardship` | Guarantee 9; condition "Only when a termination case concerning the member starts: the team hands the original before Governance records custody"; from `pt:operation/tmlu-record-keeping/hand-over-tmlu-original` to `mgmt:operation/tmlu-procedure-stewardship/record-original-custody` (Q-038, with the same props text in the Business Support and Technical graphs). Now in the graph |

No other edge to `mgmt:capability/tmlu-procedure-stewardship` (same stage of `pt:journey/tmlu-agreement`): the procedures' content is not recorded. The edge above is for the hand-over of the original at stage 2 of `mgmt:journey/termination-tmlu-custody` only; the Governance capability is `tmlu-procedure-stewardship`, not `termination-decision` (Q-038). No edge to the Business Support facilitation capabilities: they hold and pass no record.

## Links

- Capability entry: [`../capabilities/tmlu-record-keeping.md`](../capabilities/tmlu-record-keeping.md)
- Specification: [`../specifications/tmlu-record-keeping.feature`](../specifications/tmlu-record-keeping.feature)
- Rules: [`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md); [`tmlu-procedures-and-originals-sit-in-governance`](../../../management/knowledge-catalog/policies/tmlu-procedures-and-originals-sit-in-governance.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?". Management domain map, Decisions from review, "Who owns the TMLU procedures?".
- Capability contracts it follows: [`tmlu-negotiation.md`](tmlu-negotiation.md).
- Cross-domain contracts it relies on: [`responsibilities-tmlus-to-governance-original-tmlu.md`](responsibilities-tmlus-to-governance-original-tmlu.md) (the original out to Governance; fourth open register, pt4-029) and, on the Management side, `mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice` (the case-start notice in). None for Records management & retention: no context-map row links it with Responsibilities & TMLUs (open question 1). The row "TMLU negotiation & reviews" (Business Support Team) is the facilitation service, which holds no record.

## Open questions

1. No context-map row carries the retention schedule or a legal hold to Responsibilities & TMLUs, a confirmation back, or the TMLU procedures in. The original out to Governance has a row and now its contract and event (`pt:event/tmlu-record-keeping/tmlu-original-handed-over`, a Proposed id; pt4-029, fourth open register), and the notice that a termination case has started has its own row and Management contract (event `mgmt:event/termination-decision/case-start-notified`; pt3-013, mgmt3-015).
2. How long a TMLU record is kept, from when the period runs, and whether earlier versions follow it. Precondition 2 cannot be checked until the schedule sets a period.
3. Who in the team may see the content of a member's TMLU, and whether an AI agent may read TMLU records at all.
4. What the TMLU procedures require of a record.
5. Settled; no longer open: the team agrees a TMLU by consensus, with the member as a decider, before it is recorded (precondition 3; steward survey, Management 8). Still open: `bss:journey/tmlu-establishment-for-new-member` has no consensus stage before recording (listed for the graph).
6. What becomes of the record of a member who leaves, is removed or transfers.
7. Settled (second-register confirmation 2): each team keeps its own originals; Governance receives an original only when a termination case starts, from the member's team, and the person covering the governance role stores it (guarantee 9). Settled in the second confirmation cycle (10 December 2026): the team keeps a copy, marked as a copy (guarantee 10; Q-033); Employment & separation tells the team that a case has started, after the member has been told, in its own message, and Governance sends no routine request, following up only if the original does not arrive (Q-036; The Board's answer C-01). Settled (third open register, 10 December 2026): the Corporate secretary covers the role keeping TMLU originals when its holder is the member concerned; if one person holds both roles, the team names another member by consensus (R-41); the copy is kept as long as the record it belongs to and disposed of with it (P-44; guarantee 10).
8. Settled; no longer open: applying a legal hold needs no approval from the TMLU steward (guarantee 5; Business Support steward survey, Coaching & Advice 12).
9. Guarantees 5 and 6 have no scenario.
10. Employment-record law for a TMLU: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
