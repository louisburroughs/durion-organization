---
id: mgmt:catalog/capability/member-tmlu-record-keeping
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/member-tmlu-record-keeping]
sources:
  - ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review, "Who owns the TMLU procedures?", "How far do legal holds and the retention schedule reach?"; open question 2)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/member-tmlu-agreement
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - tech:catalog/capability/tmlu-record-keeping
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-035)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 26)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-064)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-001)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-043)
---

# Member TMLU record keeping

Keeping the Management Team's own Team Member Letter of Understanding (TMLU) records current and held in the team, and carrying out the retention schedule and any legal hold on them. Candidate capability added by The Board's confirmation of open register item bss-035 (9 December 2026), with the other three teams' TMLU record keeping as its model.

Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13), a record-keeping capability sitting in Responsibilities & TMLUs. The earlier condition of ratification is met and `mgmt.undecided.management-tmlu-not-ratified` is no longer raised here (second confirmation cycle, Q-001, 10 December 2026).

## Where it sits

Subdomain **Responsibilities & TMLUs** (`mgmt:subdomain/responsibilities-tmlus`), in the Management Team's **Team Management** domain. A subdomain says where the responsibility lives; it does not act.

The graph relates the capability to Governance ("the TMLU procedures and termination-case originals") and to Records management & retention, Business Support Team ("the retention and legal-hold rules the team carries out on the records it keeps"), as the other teams' versions do. Business Support's TMLU facilitation serves the team's Responsibilities & TMLUs with advice only and holds no record (open register bss-065; `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 26).

- **Accountable:** Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`), who is also accountable for [Member TMLU agreement](member-tmlu-agreement.md).
- **Contributing:** Governance rules steward (`mgmt:role/governance-rules-steward`), for the original in a termination case.
- The member whose TMLU it is and the affected colleagues act in person; the graph has no role for a member as such.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Decided by The Board on 9 December 2026 (bss-035): mode **deterministic**, with secondary mode **ai-led-human-approved**; provider **in-house**. Storing, versioning, access, retention and legal hold are rule-driven. The secondary mode covers the one step where AI leads: preparing, from the retention schedule, the list of records that may be disposed of, which a person approves before anything is disposed of. The record holds the agreements the member and the team reached, in the team's own records; other capabilities learn only a fact about a record.

## Starts when

The team has agreed a member's TMLU (first, revised or reviewed; [Member TMLU agreement](member-tmlu-agreement.md)); or a member leaves the team's membership; or a record reaches the end of its retention period; or a legal hold is issued or lifted.

## Ends when

The team's TMLU records are current: an agreed TMLU is held as the member's current TMLU, a member who has left has no current TMLU in the team, and records are kept, held or disposed of as Records management & retention requires.

## Exceptions

Settled by a source:

- **The record is the team's.** "Teams keep their own records otherwise" (Management domain map, Responsibilities confirmed in review). Business Support's facilitation holds none.
- **Nothing is recorded as a member's TMLU before it is agreed** between the member and the team ([Member TMLU agreement](member-tmlu-agreement.md), guarantee 2).
- **The content stays in the team's own records.** Only a fact about a record leaves it.
- **Originals for termination cases are kept in Governance** (`mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`, point 4). Decided 10 December 2026 (open register mgmt2-065, amended by Board answer 10): custody of the original passes to Governance only when a termination case opens, at stage 2 of `mgmt:journey/termination-tmlu-custody`, by the same route as the other teams'; the team keeps a copy and records only the fact of the hand-over. Governance is a subdomain of the Management Team, not a team, so the Management Team keeps both. Where the member whose employment is ending holds the governance role, the person newly covering that role collects and stores the original; the record is never kept by the person it concerns.
- **The team's copy of a handed-over original** (second confirmation cycle, Q-033, 10 December 2026): kept in the team's own TMLU records, marked as a copy, with the fact and date of the hand-over; never sent elsewhere and never offered in place of the original; a termination case never rests on it. It is kept exactly as long as its record, under the same schedule and hold check, and disposed of with it (The Board, third open register P-44, mgmt3-085, 10 December 2026).
- **Retention period** (The Board, third open register P-29, mgmt3-073, 10 December 2026; draft, needs evidence): a TMLU record is kept three years after the member leaves or a new TMLU replaces it, then disposed of with a person's approval, unless a legal hold applies.
- **Every Management Team member may read every member's TMLU content** (The Board's role answer R-17, mgmt3-094, 10 December 2026, its own choice), inside the team's own records; an AI agent still reads facts only. Safeguards (The Board, K-09, 10 December 2026): a member reads only for the team's own work, every read is logged, no AI agent reads the content and no copy is made. Confirmed; the personal-data point is settled by these safeguards.
- **The start of a termination case** reaches the team as Employment & separation's own notice, after the member has been told and apart from any departure notice; it names no grounds, and Governance sends no routine request (Q-036; The Board, C-01).
- **An AI agent reads facts only** (open register mgmt2-064, 10 December 2026): that a TMLU exists, its status and dates, whether it is closed, its retention status, any legal hold, and commitment facts (capacity and availability); never the content, only with a person accountable, and only to prepare a disposal list a person approves or a commitment match. Every other operation is closed to AI agents. Mirrors Business Support's decision for its own records (Team Management 8).
- **Retention and legal holds reach these records and the team carries them out** (Management domain map, Decisions from review, "How far do legal holds and the retention schedule reach?").
- **A disposal is approved by a person** before it takes effect (secondary mode).
- **No individual TMLU is ever recorded in this repository.**

Not settled; each is an open question below.

## Rules it depends on

- [The TMLU procedures, and the original TMLUs for termination cases, sit in Governance](../policies/tmlu-procedures-and-originals-sit-in-governance.md) (Management Team, draft).
- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft); for the Management Team the rule rests on the domain map.
- [TMLU facilitation holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support, draft).

## Used by

`mgmt:journey/mgmt-member-tmlu` (record stage, a candidate journey) and `bss:journey/tmlu-establishment-for-new-member` (stage 4, which names the missing Management record keeping as its gap). By open register mgmt2-065 also `mgmt:journey/termination-tmlu-custody`, stage 2, "Transfer of the original from the team", alongside the other teams' record keeping. The graph edges are listed in the apply notes.

## Specification

[`../specifications/member-tmlu-record-keeping.feature`](../specifications/member-tmlu-record-keeping.feature)

## Contract

[`../contracts/member-tmlu-record-keeping.md`](../contracts/member-tmlu-record-keeping.md) (draft)

## Personal data

A member's TMLU and its earlier versions are personal to the member and confidential to the team: held in the team's own TMLU records in Responsibilities & TMLUs; none is stored in this repository.

## Open questions

1. *Settled (Coaching & Advice 13; second confirmation cycle, Q-001, 10 December 2026):* Management Team members have TMLUs.
2. *Settled (P-29 and P-44, The Board, 10 December 2026):* see Exceptions. The retention schedule still has no catalog entry, and no law on a TMLU as an employment record is in the RAG (US federal and the states involved, which are not listed; Canada by province).
3. **Context-map rows.** None carries the retention schedule or a legal hold to Responsibilities & TMLUs. The row from Governance bringing the TMLU procedures waits for `mgmt-strategy-governance`'s agreement (Q-050; Member TMLU agreement, open question 4); the operations here consume no event.
4. *Settled (open register mgmt2-064, 10 December 2026):* an AI agent reads the facts of a record only, never its content (Exceptions).
5. *Settled (The Board's role answer R-17, mgmt3-094, 10 December 2026):* every Management Team member may read every member's TMLU content. Confirmed with safeguards (K-09): reads only for the team's work, every read logged, no AI agent reads the content, no copies.
6. *Settled (open register mgmt2-065, amended by Board answer 10, 10 December 2026):* see Exceptions. Who covers the governance role: R-41 (pt3-081) names the Corporate secretary, or another member the team names by consensus if one person holds both roles. *Settled (fourth open register tech4-043 (a)):* R-41 applies to every team, the Management Team included; nobody keeps the record of their own TMLU.
7. **Law.** Which law applies to a TMLU as an employment record: none is stated (US federal and the states involved, not listed; Canada by province); the RAG holds no source.
8. **Role question, parked:** who holds the responsibilities steward role (domain map, open question 7).
