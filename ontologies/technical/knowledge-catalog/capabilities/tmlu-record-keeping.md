---
id: tech:catalog/capability/tmlu-record-keeping
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/tmlu-record-keeping]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - tech:catalog/capability/tmlu-negotiation
  - tech:catalog/contract/tmlu-negotiation
  - tech:catalog/capability/membership-change-handling
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-24)
---

# TMLU record keeping

Keeping the Technical Team's own Team Member Letter of Understanding (TMLU) records current and accessible to the team, and carrying out the retention schedule and any legal hold on them. In *Transferring a member to a Product Team* it is used when the Technical Team's membership and responsibilities are adjusted after a Product Team has selected the member.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Technical Team's **Team Management** domain ("negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Governance, Management Team: "the TMLU procedures and termination-case originals".
- Records management & retention, Business Support Team: "the retention and legal-hold rules the team carries out on the records it keeps".

Neither has a context-map row to the Technical Team (Open questions 1). The Technical context map says the five Team Management subdomains have no recorded links inside the team.

## Roles

- **Accountable:** TMLU steward (`tech:role/tmlu-steward`): "keeping the Technical Team's TMLU records and the cycle of negotiating, recording and reviewing each member's TMLU" (graph).
- **Contributing:** none in the graph.
- **In `tech:journey/transfer-to-product-team`, stage 4:** Membership coordinator (`tech:role/membership-coordinator`) and TMLU steward.
- **On the other sides:** Records manager (`bss:role/records-manager`), who sets the retention rule or the hold (`tech:journey/team-records-retention-and-hold`, stage 1); Governance rules steward (`mgmt:role/governance-rules-steward`), for the original in a termination case (`mgmt:journey/termination-tmlu-custody`, stage 2).

The member whose TMLU is kept is a Technical Team member; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Storing, versioning, access control, retention and legal hold on confidential records are rule-driven and need no case-by-case judgement."

The rules that would drive it (who in the team may see what, the TMLU procedures) are not recorded yet (Open questions 3 and 4); the retention period is a draft (P-24, Rules).

## Starts when

One of, from the journeys that use it:

- The team has agreed a member's first TMLU (`tech:journey/first-tmlu-agreement`, stage 4, "Recording of the TMLU").
- The team has agreed a revised TMLU (`tech:journey/tmlu-review-cycle`, stage 4; `tech:journey/tmlu-commitment-shortfall`, stage 4; `tech:journey/long-absence-cover`, stage 4).
- A member leaves the team's membership. In `tech:journey/transfer-to-product-team` (stage 4, "Adjustment of Technical Team membership and responsibilities") that is after a Product Team has selected the member and the hand-over has been made; `tech:journey/membership-adjustment-after-transfer` names the stage "Closure of the member's Technical Team TMLU record" (stage 4), and `tech:journey/member-resignation` "Closure of the member's TMLU record" (stage 5).
- A TMLU record reaches the end of its retention period, or a legal hold is issued (`tech:journey/team-records-retention-and-hold`, trigger).

## Ends when

The team's TMLU records are current: an agreed TMLU is held as the member's TMLU, a member who has left has no current TMLU in the team, and the records are kept, held or disposed of as Records management & retention requires (`tech:journey/team-records-retention-and-hold`, outcome).

*Proposed:* "closed" as the word for the record of a member who has left the team's membership; it is the journeys' word, and no source says what closing does to the record.

## Exceptions

Settled by a source:

- **The record is the team's.** "The team keeps its own TMLU records" (Technical domain map); "Each team keeps its own. The Management Team holds the original copy for cases that lead to termination" (Business Support domain map, Decisions from review, "Who keeps TMLU records?"). Business Support's TMLU facilitation holds none ([TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md)).
- **Nothing is recorded as a member's TMLU before it is agreed.** Nothing stands as the member's TMLU on the negotiation alone ([TMLU negotiation contract](../contracts/tmlu-negotiation.md), guarantee 2). The agreement is that of those affected (the member and affected colleagues); whole-team consensus is kept for a dispute (Technical decisions from the steward survey, Team Management 1). "Affected" is the member and the colleagues the TMLU affects; the team sets who they are in its own practice. Without that agreement nothing is recorded; the matter then goes to facilitation (Business Support's Coaching & Advice), then escalation (conflict 20).
- **First TMLUs before the procedures are in force.** The team may agree and record first TMLUs now; a TMLU agreed now stands and is reviewed against the procedures at its next review (Team Management 9).
- **Retention and legal holds reach these records, and the team carries them out.** "Everything Durion holds: ... and the records each team keeps itself. Records management & retention sets the rules and whoever holds the record carries them out" (Technical domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"). A legal hold on the team's TMLU records needs no approval from the TMLU steward (Business Support decisions from the steward survey, Coaching & Advice 12).
- **How long a record is kept** (draft). A TMLU record is kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the TMLU steward, unless a legal hold applies; the marked copy of an original follows it (P-44) (The Board, P-24, option A, fifth open register, 11 December 2026: the same rule as Business Support's P-20 A). Marked "needs evidence": the 3 years names no jurisdiction, and no state or provincial employment-record law has been checked.
- **Originals for termination cases are Governance's.** "Governance, which also holds the original TMLUs for termination cases" (Management domain map, Decisions from review, "Who owns the TMLU procedures?"). Custody of an original passes to Governance only when a termination case opens, and the team keeps a copy (Team Management 10). Until then each team keeps its own originals; the original is sent from the member's team and the person covering the governance role stores it (open register 2, confirmation 2).
- **No AI agent reads TMLU content for gap and dependency analysis.** Only the member, the affected colleagues and whoever holds the record read a TMLU (Talent Development other 12), so the operating model's "restricted AI access for gap/dependency analysis" gets no content (open register 2, confirmation 16, on that reading).
- **The TMLU procedures reach the team directly.** Governance records them in the Management catalog and tells the team's Responsibilities & TMLUs (and Business Support) directly; it has no part in a first TMLU (Team Management 10).
- **A transfer out closes the TMLU.** When a member transfers out, the Technical Team TMLU ends and its record stays closed in Responsibilities & TMLUs; the receiving team negotiates a new one; closing finishes before the outcome is reported (Talent Development 4).
- **Who reads a TMLU.** Only the member, the affected colleagues and whoever holds the TMLU record in Responsibilities & TMLUs (Talent Development other 12; the role is parked, Management open question 7).
- **No individual TMLU is ever recorded in this repository.**

Not settled; each is an open question:

- Whether each revision restarts the retention period for the earlier version (P-24 sets 3 years).
- How the team confirms to Records management that it has carried out a hold or a disposal (`tech:journey/team-records-retention-and-hold`, stage 4, gap).

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team catalog). The Technical domain map states the same for this team; whether the Technical Team gets its own entry, or one entry serves every team, is parked (Open questions 9).
- [TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support catalog).
- The retention schedule and legal holds: recorded decision "How far do legal holds and the retention schedule reach?" (Technical, Management and Business Support domain maps, Decisions from review). No catalog entry exists; the rules are set in Records management & retention (Business Support Team).
- The TMLU procedures, in Governance (Management domain map); no catalog entry yet.

The operating model ("Maintain the agreement in a controlled record"; "confidential personnel records, and restricted AI access for gap/dependency analysis") is evidence, not policy.

## Used by

- `tech:journey/transfer-to-product-team`, "Transferring a member to a Product Team", stage 4, Adjustment of Technical Team membership and responsibilities.
- Other journeys in the graphs, not taken through phase 5 yet: `tech:journey/transfer-to-business-support` (4), `tech:journey/first-tmlu-agreement` (stage 4), `tech:journey/tmlu-review-cycle` (4), `tech:journey/tmlu-commitment-shortfall` (4), `tech:journey/member-resignation` (5), `tech:journey/membership-adjustment-after-transfer` (4), `tech:journey/long-absence-cover` (4), `tech:journey/team-records-retention-and-hold` (2 and 3); Business Support's `bss:journey/tmlu-establishment-for-new-member` (4) and `bss:journey/legal-hold` (4); the Management Team's `mgmt:journey/termination-tmlu-custody` (2). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/tmlu-record-keeping.feature`](../specifications/tmlu-record-keeping.feature)

## Contract

[`../contracts/tmlu-record-keeping.md`](../contracts/tmlu-record-keeping.md) (draft)

## Personal data

A member's TMLU and every earlier version of it are personal to the member and confidential to the team. They are held in the team's own TMLU records, in Responsibilities & TMLUs; none is stored in this repository, and no individual TMLU is ever recorded here. Other capabilities learn only a fact about a record (for example that a member has a current TMLU), never its content.

## Open questions

1. **No context-map row links Responsibilities & TMLUs (Technical Team) with Records management & retention** (the retention schedule and legal-hold notices in, any confirmation back) **or with Governance** for the TMLU procedures coming in. The row for an original out for a termination case now exists in the Technical context map ("The original TMLU when a termination case opens (the team keeps a copy)"). The graph relates the capability to both; the Business Support context map's rows for the Technical Team do not include Records management & retention, and the Management context map carries originals only between Governance and Employment & separation.
2. **How long a TMLU record is kept.** *Settled in part (P-24, fifth open register):* 3 years after the member leaves or a new TMLU replaces it (Rules). Still open: whether each revision restarts the period for the earlier version. The retention schedule has no catalog entry.
3. *Closed (Talent Development other 12; open register 2, confirmation 16):* only the member, the affected colleagues and whoever holds the record read a TMLU; an AI agent gets no content for gap and dependency analysis. The Board confirmed this reading (second confirmation cycle, 10 December 2026, C-04).
4. **What the TMLU procedures require of a record** (what it holds, how agreement is shown, whether versions are kept). They sit in Governance and are not in a catalog.
5. **Closing on a transfer.** Settled (Talent Development 4): the record stays closed in the Technical Team, the receiving team negotiates a new TMLU without it (`tech:journey/transfer-to-product-team`, stage 5), and closing comes before the outcome report. What closing does on a resignation is not stated.
6. *Closed (Team Management 10; open register 2, confirmations 2 and 16):* only when a termination case opens, the original is sent from the team to Governance, where the person covering the governance role stores it, and the team keeps a copy (tool design operation `hand-over-tmlu-original`, a Proposal kept by The Board's answer C-05). Second confirmation cycle (10 December 2026): the team learns of the case from Employment & separation, in its own message after the member has been told, with no routine request from Governance (C-01, Q-036); the copy is marked as a copy with the fact and date of the hand-over, never sent elsewhere or offered in place of the original (Q-033). The copy is kept exactly as long as the TMLU record it belongs to, under the same schedule and hold check, and disposed of together with it (P-44, 10 December 2026; draft). Left as work, not a decision: what "the original" is where the team's record is the only one, and the form of the hand-over, for a cross-domain contract.
7. **How the team confirms a hold or a disposal** to Records management, and how the team learns that a hold is lifted.
8. **What "current" requires** when a member's responsibilities change before the TMLU is revised, and how a temporary revision during a long absence (`tech:journey/long-absence-cover`, stage 4) is kept apart from the standing TMLU.
9. **Whether "the team keeps its own TMLU records" gets a Technical Team catalog entry**, or one entry for every team in the Management catalog.
10. **Which law applies to a TMLU as an employment record**, including how long it must be kept and a member's right to see it: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
11. **Role question, parked:** who holds the TMLU steward role is a role question for the Management domain map's open questions.
