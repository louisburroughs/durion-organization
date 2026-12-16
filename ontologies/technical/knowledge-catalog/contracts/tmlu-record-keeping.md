---
id: tech:catalog/contract/tmlu-record-keeping
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/tmlu-record-keeping
graph_nodes: [tech:capability/tmlu-record-keeping]
sources:
  - tech:catalog/capability/tmlu-record-keeping
  - tech:catalog/specification/tmlu-record-keeping
  - tech:catalog/contract/tmlu-negotiation
  - tech:catalog/contract/membership-change-handling
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01, C-05)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033, Q-038)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-24)
---

# TMLU record keeping: capability contract

Promises the Technical Team and each of its members that an agreed TMLU is held in the team's own TMLU records and nowhere else, that nothing is recorded as a member's TMLU before the team has agreed it, and that the records are kept, held and disposed of as the retention schedule and any legal hold require. It sits in **Responsibilities & TMLUs** (Technical Team, Team Management domain). In `tech:journey/transfer-to-product-team` (stage 5) it is where the record of a member selected by a Product Team is dealt with once the member leaves the team's membership. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed TMLU | What has been negotiated as the member's commitments, and that those affected (the member and affected colleagues) have agreed it; no whole-team consensus is needed unless there is a dispute (Team Management 1) | Responsibilities & TMLUs (`tech:capability/tmlu-negotiation`); a dispute goes to Consensus decisions & escalation | yes; held in the team's own TMLU records | when a first or revised TMLU is recorded; a first TMLU may be recorded now, before the TMLU procedures are in force (Team Management 9) |
| That the member has left the team's membership | That the member is no longer, or will no longer be, a member of the Technical Team | Membership & hiring (`tech:capability/membership-change-handling`). No context-map row inside the team carries it | yes | when a record is to be closed |
| The retention schedule | How long a TMLU record is kept and when it is disposed of: 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the TMLU steward, unless a legal hold applies; the marked copy of an original follows it (P-44) (The Board, P-24, option A, fifth open register, 11 December 2026, the same rule as Business Support's P-20 A; draft; marked "needs evidence": the 3 years names no jurisdiction, and no state or provincial employment-record law is checked) | Records management & retention, Business Support Team, which carries the period in the retention schedule. No context-map row (open question 1) | no | when disposal is asked for |
| A legal hold, or its lifting | That a legal hold covers TMLU records the team keeps, or no longer does | Records management & retention, Business Support Team. *Proposed:* No context-map row (open question 1) | *Proposed:* Open: a hold may name whose records it covers | when a hold is issued or lifted |
| The TMLU procedures | The procedures a TMLU record follows | Governance, Management Team, which records them in the Management catalog and tells the team's Responsibilities & TMLUs directly (Team Management 10). Not yet in a catalog (open question 4); Technical context map row "TMLU procedures and their changes" | no | when in force; a TMLU agreed before then stands (Team Management 9) |
| That a termination case has opened | That a case under the TMLU procedures concerning the member has started and that the original TMLU is to be handed to Governance; never the grounds | Employment & separation, Management Team, in its own message, separate from the departure notice, sent when the case starts and after the member has been told that it has started (second confirmation cycle, 10 December 2026: The Board's answer C-01 and the agreed wording of Q-036). No routine request comes from Governance; it follows up only if the original does not arrive. Technical context map, Management Team row "Notice from Employment & separation that a termination case ... has started"; contract `mgmt:catalog/contract/employment-separation-to-tech-responsibilities-tmlus-case-start-notice` | yes | when a termination case opens |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The member's current TMLU, as recorded | The content of the TMLU the team agreed | Responsibilities & TMLUs only (the team's own TMLU records). Only the member, the affected colleagues and whoever holds the TMLU record in Responsibilities & TMLUs read it (Talent Development other 12; the role is parked, Management open question 7) | yes; never leaves the team's own records |
| That the TMLU is closed on transfer | That a member who transfers out no longer has a Technical Team TMLU, and that the record stays closed in the team; never its content | Advancement & transfer pathways (`tech:capability/advancement-and-transfer-reporting`), before the outcome is reported (Talent Development 4). No context-map row inside the team carries it yet | yes |
| A fact about a record | That a member has, or has no longer, a current TMLU in the team, and when it was last agreed; never its content | *Proposed:* Roles of the Technical Team that need it (Work coordinator, Consensus facilitator, Membership coordinator) | yes |
| *Proposed.* That a record is held, kept or disposed of | That a legal hold is applied or lifted on the team's TMLU records, or that a record has been disposed of | Responsibilities & TMLUs. Confirmation to Records management & retention is Open (open question 7) | Open |
| The original TMLU, in a termination case | Custody of the original of the member's TMLU; the team keeps a copy | Governance, Management Team (`mgmt:capability/tmlu-procedure-stewardship`, operation `record-original-custody`), only when a termination case opens, sent by the member's own team; the person covering the governance role stores it (Team Management 10; open register 2, confirmation 2; second confirmation cycle, Q-038). Technical context map, Management Team, row "The original TMLU when a termination case opens (the team keeps a copy)" | yes |
| The team's copy of a handed-over original | A copy of the original, marked as a copy, and the fact and date of the hand-over | Responsibilities & TMLUs only (the team's own TMLU records); never sent elsewhere and never offered in place of the original (second confirmation cycle, Q-033) | yes |

## Preconditions

1. For recording a TMLU: the person is a member of the Technical Team, and those affected (the member and affected colleagues) have agreed the TMLU ("An agreed TMLU is held in the team's own TMLU records"; "Nothing is recorded as a member's TMLU before the team has agreed it"; made true by `tech:capability/tmlu-negotiation`, guarantees 1 and 2). Whole-team consensus in `tech:capability/consensus-decision-making` is needed only for a dispute (Team Management 1). No TMLU procedures need be in force for a first TMLU (Team Management 9).
2. For closing a record: the member has left, or will leave, the team's membership (made true by `tech:capability/membership-change-handling`, guarantee 3 of its contract; `tech:journey/transfer-to-product-team`, stage 5). On a transfer out, closing ends the member's Technical Team TMLU and the record stays closed in the team (Talent Development 4; guarantee 9).
3. For disposal: 3 years have passed since the member left the team or a new TMLU replaced the record (P-24, draft, "needs evidence"), the TMLU steward has approved the disposal (P-24), and no legal hold covers it ("A TMLU record is not disposed of before the retention schedule allows it"; "A legal hold suspends the disposal of TMLU records"; rules set in Records management & retention).

## Guarantees

1. A TMLU the team has agreed is held in the Technical Team's own TMLU records as the member's current TMLU; Business Support holds no TMLU record ("An agreed TMLU is held in the team's own TMLU records"; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 1; `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).
2. Nothing is recorded as a member's TMLU that those affected have not agreed; a current TMLU stands until an agreed one replaces it ("Nothing is recorded as a member's TMLU before the team has agreed it"; Team Management 1).
3. The content of a TMLU does not leave the team's own TMLU records: another capability learns only a fact about the record ("The content of a TMLU stays in the team's own records"; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, points 2 and 4). The one exception: custody of the original passes to Governance only when a termination case opens, and the team keeps a copy (same policy, point 3; "Custody of the original passes to Governance when a termination case opens"; "No original passes to Governance without a termination case"; Team Management 10). The team keeps its own originals until then; the original is sent from the team, and the person covering the governance role stores it (open register 2, confirmation 2).
4. A TMLU record a legal hold covers is not disposed of while the hold applies ("A legal hold suspends the disposal of TMLU records"; Technical domain map, Decisions from review, "How far do legal holds and the retention schedule reach?").
5. A TMLU record is kept for 3 years after the member leaves the team or a new TMLU replaces it, and is not disposed of before then; it is then disposed of with the approval of the TMLU steward, unless a legal hold applies; the marked copy of an original is kept and disposed of with it ("A TMLU record is not disposed of before the retention schedule allows it"; same decision; The Board, P-24, option A, fifth open register, 11 December 2026; draft; marked "needs evidence").
6. The team itself carries out the retention schedule and any legal hold on its TMLU records; it sets neither ("whoever holds the record carries them out", same decision). A legal hold on the team's TMLU records needs no approval from the TMLU steward: Records management & retention sets the hold rules and the holder carries them out (Coaching & Advice 12; "A legal hold needs no TMLU steward's approval").
7. Only the member, the affected colleagues and whoever holds the TMLU record in Responsibilities & TMLUs read the content of a member's TMLU; no other member of the team reads it (Talent Development other 12; the role is parked, Management open question 7). An AI agent reading TMLU records for the team's gap and dependency analysis is none of these readers, so no content is given to it ("No AI agent reads TMLU content for gap and dependency analysis"; open register 2, confirmation 16, on the reading of Talent Development other 12).
8. A first TMLU agreed and recorded before the TMLU procedures are in force stands, and is reviewed against them at its next review in TMLU review ("A first TMLU is recorded before the TMLU procedures are in force"; Team Management 9).
9. When a member transfers out, the member's Technical Team TMLU ends and its record stays closed in Responsibilities & TMLUs; nothing of it passes to the receiving team, which negotiates a new TMLU with the member; closing finishes before the transfer outcome is reported, and Advancement and transfer reporting is told only that the TMLU is closed (Talent Development 4).
10. When the team hands an original to Governance, it keeps a copy in its own TMLU records in Responsibilities & TMLUs, marked as a copy, with the fact and date of the hand-over; Governance holds the original only. The copy is never sent elsewhere and never offered in place of the original, and a termination case never rests on it (second confirmation cycle, 10 December 2026, Q-033; `mgmt:catalog/contract/termination-decision` guarantee 5). The copy is kept exactly as long as the team's TMLU record it belongs to, under the same schedule and hold check, and is disposed of together with it (The Board, P-44, 10 December 2026, `open-register-3/FINAL-SET.md` section 4; draft). How long that record is kept is still open (open question 2).
11. The team learns that a termination case has started from Employment & separation, in its own message, only after the member has been told; the notice states no grounds. No routine request for the original comes from Governance, which follows up only if the original does not arrive (second confirmation cycle, C-01 and Q-036).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). `tech.not-ready.person-not-a-team-member` exists there; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A TMLU is to be recorded for a person who is not a member of the Technical Team | `tech.not-ready.person-not-a-team-member` | Nothing is recorded | Wait until the person has joined the team as a member |
| Negotiated commitments are to be recorded as a member's TMLU and those affected have not agreed the TMLU | `tech.not-ready.tmlu-not-agreed-by-team` | Nothing is recorded as the member's TMLU; a current TMLU stands | Have the member and affected colleagues agree it; without agreement nothing is recorded, and a dispute goes to the team's consensus, then facilitation, then escalation (conflict 20) |
| *Proposed.* A record is asked for, closed, held or disposed of, and the team keeps no TMLU record for that member | `tech.not-found.tmlu-record-not-found` | Nothing changes | Check which member is meant; a member with no agreed TMLU has no record |
| The content of a member's TMLU is asked for outside the team's own TMLU records | `tech.not-permitted.tmlu-content-stays-in-the-team` | Nothing of the content is given | Ask for a fact about the record only; originals for termination cases are Governance's |
| The content of a member's TMLU is asked for by a member of the team who is neither the member nor an affected colleague, and does not hold the TMLU record | `tech.not-permitted.tmlu-content-stays-in-the-team` (open register 2, tech2-034) | Nothing of the content is given (guarantee 7) | Ask for a fact about the record only (Talent Development other 12) |
| The content of a member's TMLU is asked for by an AI agent for gap and dependency analysis | `tech.not-permitted.tmlu-content-stays-in-the-team` (open register 2, confirmation 16; replaces `tech.undecided.tmlu-record-access-within-the-team`) | Nothing of the content is given (guarantee 7) | Ask for a fact about the record only (Talent Development other 12) |
| A record is to be closed and the member has not left, and is not leaving, the team's membership | `tech.not-ready.membership-change-not-recorded` | The record stays current | Have the membership change recorded first (Membership change handling) |
| The record of a member who has transferred out is asked to move to the receiving team | `tech.not-permitted.tmlu-content-stays-in-the-team` | Nothing passes; the record stays closed in the team (guarantee 9) | The receiving team negotiates a new TMLU with the member (Talent Development 4) |
| Disposal is asked for and a legal hold covers the record | `tech.declined.tmlu-records-under-legal-hold` | The record is kept | Wait for Records management & retention to lift the hold |
| Disposal is asked for and the retention period has not passed | `tech.not-ready.tmlu-retention-period-not-passed` | The record is kept | Wait |
| The original is asked for by Governance and no termination case has opened | `tech.not-permitted.tmlu-content-stays-in-the-team` | Nothing passes; the record stays in the team (guarantee 3) | Custody passes only when a termination case opens (Team Management 10) |

When a termination case has opened, the original is handed over from the team and raises no code: custody passes to Governance, the person covering the governance role stores it, and the team keeps a copy (guarantee 3; Team Management 10; open register 2, confirmation 2). `tech.undecided.original-tmlu-custody` is no longer used here (confirmation 16).

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the Technical domain map states the same for this team): guarantees 1 and 3, the Personal data columns and the content error row.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantee 1.
- The decision "How far do legal holds and the retention schedule reach?" (Technical domain map, Decisions from review): guarantees 4 to 6 and precondition 3; no policy or invariant in a catalog states it yet, and the schedule itself is not in a catalog.
- The TMLU procedures sit in Governance (Management domain map, Decisions from review); not in a catalog. Would show as what a record holds and how agreement is shown; Open until they are.

## Related capabilities

Edges to capabilities of `tech:journey/transfer-to-product-team`, and the edge Talent Development 4 implies.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/membership-change-handling` | precedes | `tech:capability/tmlu-record-keeping` | Precondition 2: the record of a member who transfers is dealt with once the member leaves the team's membership (both in stage 5; `tech:journey/membership-adjustment-after-transfer`, stages 2 and 4; the Membership change handling entry lists closing the TMLU record as a capability that follows). Not `requires`: precondition 2 holds for closing a record only, and this capability is used in `tech:journey/first-tmlu-agreement` without it |
| `tech:capability/tmlu-record-keeping` | precedes | `mgmt:capability/tmlu-procedure-stewardship` | Only when a termination case concerning the member starts: the team hands the original (`tech:operation/tmlu-record-keeping/hand-over-tmlu-original`, a draft Proposal) before Governance records custody (`mgmt:operation/tmlu-procedure-stewardship/record-original-custody`). Basis: open-register-2 CONFIRMATIONS.md (2); second confirmation cycle, Q-038 (one props text in the three teams' graphs) |
| `tech:capability/tmlu-record-keeping` | precedes | `tech:capability/advancement-and-transfer-reporting` | Guarantee 9: closing the TMLU of a member who transfers out finishes before the outcome is reported (Talent Development 4) |

No edge to `tech:capability/responsibility-cover-planning` beyond sharing stage 5, and none to `pt:capability/tmlu-negotiation` (stage 6): the Product Team's negotiation does not draw on the Technical Team's record, which stays closed in the team (Talent Development 4).

## Links

- Capability entry: [`../capabilities/tmlu-record-keeping.md`](../capabilities/tmlu-record-keeping.md)
- Specification: [`../specifications/tmlu-record-keeping.feature`](../specifications/tmlu-record-keeping.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md); [TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md)
- Decisions: Technical domain map, Decisions from review: "How far do legal holds and the retention schedule reach?"; "Who decides a transfer?". Management domain map, Decisions from review: "Who owns the TMLU procedures?". Business Support domain map, Decisions from review: "Who keeps TMLU records?".
- Capability contracts it follows: [`tmlu-negotiation.md`](tmlu-negotiation.md), [`membership-change-handling.md`](membership-change-handling.md).
- Cross-domain contracts it relies on: [`responsibilities-tmlus-to-governance-original-tmlu.md`](responsibilities-tmlus-to-governance-original-tmlu.md) (the original out to Governance; fourth open register, tech4-022). No context-map row links Responsibilities & TMLUs (Technical Team) with Records management & retention or with Membership & hiring (open question 1).

## Open questions

1. No context-map row carries the retention schedule or a legal hold to Responsibilities & TMLUs (Technical Team), any confirmation back, or the membership change from Membership & hiring. (The row for an original out to Governance now exists: "The original TMLU when a termination case opens (the team keeps a copy)".) Every such input above rests on the graph relations, the journeys and the recorded decisions only.
2. How long a TMLU record is kept, from when the period runs, and whether earlier versions follow it. *Settled in part (The Board, P-24, option A, fifth open register, 11 December 2026):* 3 years after the member leaves or a new TMLU replaces it, then disposed of with the TMLU steward's approval, unless a legal hold applies; the marked copy follows (guarantee 5; draft, "needs evidence"). `tech.undecided.tmlu-record-retention-period` is no longer raised here. Still open: whether each revision restarts the period for the earlier version, and which state or provincial law might require longer (E-03 keeps the states parked).
3. *Closed (Talent Development other 12; open register 2, confirmation 16):* only the member, the affected colleagues and whoever holds the record read a TMLU, so an AI agent gets no content for gap and dependency analysis (the operating model's proposal is evidence only). The Board confirmed this reading (second confirmation cycle, 10 December 2026, C-04): AI agents are not allowed readers and `tech.undecided.tmlu-record-access-within-the-team` stays retired.
4. What the TMLU procedures require of a record. Not in a catalog yet; Governance records them in the Management catalog and tells the team directly (Team Management 10).
5. Settled for a transfer (Talent Development 4): the TMLU ends, the record stays closed in the team and closing comes before the outcome report (guarantee 9). What closing does on a resignation is not stated.
6. *Closed (Team Management 10; open register 2, confirmations 2 and 16):* custody passes only when a termination case opens, from the team to Governance, where the person covering the governance role stores it; the team keeps a copy. The context-map row exists; the form and channel of the hand-over are work for a cross-domain contract, not an undecided point. The team learns of the case from Employment & separation, after the member (C-01, Q-036), and keeps a marked copy (guarantee 10, Q-033); `hand-over-tmlu-original` stays a draft Proposal (C-05). Who covers the role keeping originals when its holder is the member concerned: the Corporate secretary, or, if one person holds both roles, another member the team names by consensus (R-41; *settled for every team*, fourth open register, tech4-043, 11 December 2026: nobody keeps the record of their own TMLU). The copy's retention follows the record (P-44). The cross-domain contract for the hand-over is written (tech4-022).
7. How the team confirms a hold or a disposal to Records management & retention, and how it learns a hold is lifted (journey gap).
8. The retention schedule part of guarantee 6 has no scenario.
9. Employment-record law for a TMLU (how long it must be kept, a member's right to see it): none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
