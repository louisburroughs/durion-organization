---
id: mgmt:catalog/capability/member-tmlu-record-keeping
status: draft
steward: TBD
version: 0.1.0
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
---

# Member TMLU record keeping

Keeping the Management Team's own Team Member Letter of Understanding (TMLU) records current and held in the team, and carrying out the retention schedule and any legal hold on them. Candidate capability added by The Board's confirmation of open register item bss-035 (9 December 2026), with the other three teams' TMLU record keeping as its model.

**Conditional.** Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13), a record-keeping capability sitting in Responsibilities & TMLUs. Whether the proposal that members have TMLUs is ratified stays open in the domain map (open question 2); until it is, nothing is recorded as established practice (see [Member TMLU agreement](member-tmlu-agreement.md), Exceptions). Nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Responsibilities & TMLUs** (`mgmt:subdomain/responsibilities-tmlus`), in the Management Team's **Team Management** domain. A subdomain says where the responsibility lives; it does not act.

The graph relates the capability to Governance ("the TMLU procedures and termination-case originals") and to Records management & retention, Business Support Team ("the retention and legal-hold rules the team carries out on the records it keeps"), as the other teams' versions do. Business Support's TMLU facilitation serves the team's Responsibilities & TMLUs with advice only and holds no record (open register bss-065; `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 26).

- **Accountable:** Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`), who is also accountable for [Member TMLU agreement](member-tmlu-agreement.md).
- **Contributing:** Governance rules steward (`mgmt:role/governance-rules-steward`), for the original in a termination case.
- The member whose TMLU it is and the affected colleagues act in person; the graph has no role for a member as such.

## How it is done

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
- **Originals for termination cases are Governance's** (`mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`, point 4); the team keeps its own record.
- **Retention and legal holds reach these records and the team carries them out** (Management domain map, Decisions from review, "How far do legal holds and the retention schedule reach?").
- **A disposal is approved by a person** before it takes effect (secondary mode).
- **No individual TMLU is ever recorded in this repository.**

Not settled; each is an open question below.

## Rules it depends on

- [The TMLU procedures, and the original TMLUs for termination cases, sit in Governance](../policies/tmlu-procedures-and-originals-sit-in-governance.md) (Management Team, draft).
- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft); for the Management Team the rule rests on the domain map.
- [TMLU facilitation holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support, draft).

## Used by

`mgmt:journey/mgmt-member-tmlu` (record stage, a candidate journey) and `bss:journey/tmlu-establishment-for-new-member` (stage 4, which names the missing Management record keeping as its gap). The graph edges are listed in the apply notes.

## Specification

[`../specifications/member-tmlu-record-keeping.feature`](../specifications/member-tmlu-record-keeping.feature)

## Contract

[`../contracts/member-tmlu-record-keeping.md`](../contracts/member-tmlu-record-keeping.md) (draft)

## Personal data

A member's TMLU and its earlier versions are personal to the member and confidential to the team: held in the team's own TMLU records in Responsibilities & TMLUs; none is stored in this repository.

## Open questions

1. **Ratification.** Whether Management Team members have TMLUs (domain map, open question 2). Everything here waits on it.
2. **Retention period.** How long a TMLU record is kept and from when the period runs; the retention schedule has no catalog entry.
3. **Context-map rows.** None carries the retention schedule or a legal hold to Responsibilities & TMLUs, or the TMLU procedures from Governance to it (Member TMLU agreement, open question 4).
4. **AI access.** Whether an AI agent may read TMLU records for analysis is not decided.
5. **Who reads.** The member, the affected colleagues and whoever holds the record (as decided for the Technical Team; not recorded for the Management Team).
6. **Original for a termination case.** How custody is handed to Governance (`mgmt:journey/termination-tmlu-custody`, stage 2, gap).
7. **Law.** Which law applies to a TMLU as an employment record: none is stated (US federal and the states involved, not listed; Canada by province); the RAG holds no source.
8. **Role question, parked:** who holds the responsibilities steward role (domain map, open question 7).
