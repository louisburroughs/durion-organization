---
id: mgmt:catalog/capability/tmlu-procedure-stewardship
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/tmlu-procedure-stewardship]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Employment & separation; Team Management; Decisions from review, "Who owns the TMLU procedures?"; open question 2)
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Employment & separation; section 3, Business Support Team and Governance)
  - ontologies/business-support/domain-models/context-map.md (Management Team, TMLU facilitation)
  - ontologies/technical/domain-models/journey-map.md (tech:journey/first-tmlu-agreement, stage 4)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/termination-tmlu-custody)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065)
---

# TMLU procedure stewardship

Maintains the TMLU procedures and holds the original TMLUs for cases that lead to termination.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) A member's TMLU itself is negotiated, agreed and recorded in the member's own team, in Responsibilities & TMLUs; Business Support's TMLU facilitation supports the process and holds no TMLU record. The termination decision that draws on an original sits in Employment & separation.

## Roles

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`; safekeeping of the original TMLUs for termination cases); Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`; use of the procedures in the Management Team's own TMLUs and hand-over of originals for termination cases, added to stage 2 of `mgmt:journey/termination-tmlu-custody` by open register 2, mgmt2-065).
- On the other side: the TMLU facilitator (Business Support Team) receives the procedures; each team's TMLU steward keeps the team's own records.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can draft procedure updates for approval; holding confidential originals is rule-based custody with restricted access.

## Starts when

- The TMLU procedures are to be set or changed; or
- a team records a TMLU and needs the procedures in force (in `tech:journey/first-tmlu-agreement`, stage 4, "Recording of the TMLU"); or
- Employment & separation opens a case that may lead to termination and the original TMLU is needed (trigger of `mgmt:journey/termination-tmlu-custody`).

## Ends when

- The TMLU procedures in force are known to those who use them; or
- the original TMLU is held in Governance and available to the termination decision.

In `tech:journey/first-tmlu-agreement` the outcome is the team's: the member's first TMLU is agreed by the team and held in the team's own TMLU records. Nothing of it passes to Governance.

## Exceptions

Settled by the sources:

- A newly agreed TMLU that is in no termination case is kept by the team; Governance holds no original and no copy of it ([policy](../policies/tmlu-procedures-and-originals-sit-in-governance.md), point 4).
- A drafted change to the procedures is not in force until the Management Team has agreed it and it is published through Operating procedure documentation (Strategy & Governance 3).
- The content of an original is supplied to Employment & separation for the termination case and to nobody else (context-map row; the only row that carries originals).
- Until the full procedures are published, interim TMLU procedures are issued in Governance now; TMLUs may be negotiated and facilitated meanwhile, and facilitation is not blocked (Strategy & Governance 4).
- Under the interim procedures, a negotiated TMLU becomes agreed when the member and the colleagues affected agree it and the team confirms it by consensus. A facilitation that ends without agreement ends as one, with conflict coaching as the next step. In a team being rebuilt, the formed members hold the team's side, and TMLUs are agreed before hiring returns to the team (Strategy & Governance 4).

Settled by open register 2 (10 December 2026, mgmt2-065, Board answer 10):

- **A Management Team member's original** passes to Governance by the same route as the other teams: only when a termination case opens, at stage 2 of `mgmt:journey/termination-tmlu-custody`, in one hand-over from `mgmt:capability/member-tmlu-record-keeping` (Responsibilities & TMLUs) on the row "Responsibilities & TMLUs -> Governance: the original Management TMLU record when a termination case opens (the team keeps a copy)". The team keeps a copy and records only the fact of the hand-over. Governance is a subdomain of the Management Team, not a team: the Management Team keeps both the copy and the original.
- **The record is never kept by the person it concerns.** Where the member whose employment is ending holds the governance role, the person newly covering that role collects and stores the original. Who covers the role is a role question and stays open.
- A Technical Team member's original passes the same way (Technical Team Management 10; Management context map, row Technical Team -> Governance).
- **Every team keeps its own originals** (Confirmation 2 of the second open register, The Board, 10 December 2026): an original comes to Governance only when a termination case starts, from the member's team, and the person covering the governance role stores it; Product Teams and Business Support follow the same rule. `mgmt.undecided.original-tmlu-custody-transfer` is no longer raised.
- **No routine request for an original** (The Board, second confirmation cycle, C-01; Q-036): the member is told when a termination case starts; Employment & separation then tells the team, in its own message and without the grounds, that the original is to be handed to Governance. a follow-up is made from Governance only if the original does not arrive, after the member has been told, naming no grounds.
- **The team keeps a marked copy** (Q-033): marked as a copy, with the fact and date of the hand-over; Governance holds the original only, and a copy is never taken in its place.
- **The procedures are published once and sent to each consumer** (Q-050, Q-051 option B): TMLU facilitation, Business Support's Responsibilities & TMLUs and the Management Team's Responsibilities & TMLUs receive the one event.

Not settled; each is an open question:

- The content of the interim procedures beyond the points above.
- A case does not lead to termination after all: what happens to the original held in Governance.
- A procedure changes while a negotiation is under way.

## Rules it depends on

- [The TMLU procedures, and the original TMLUs for termination cases, sit in Governance](../policies/tmlu-procedures-and-originals-sit-in-governance.md) (Management Team, draft).
- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft; the Technical domain map states the same for its team).
- [TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): the case an original is held for.
- The retention schedule and legal holds reach "the records each team keeps itself" and everything Durion holds (Management domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"); The rules are set in Records management & retention (Business Support Team): [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team).

## Used by

- `tech:journey/first-tmlu-agreement`, stage 4, "Recording of the TMLU".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/termination-tmlu-custody` (stages 2 and 3), `mgmt:journey/termination` (2), `mgmt:journey/operating-rule-revision` (2), `mgmt:journey/mgmt-member-tmlu` (3); `bss:journey/new-team-self-management-start` (2), `bss:journey/tmlu-procedure-change-rollout` (1), `bss:journey/tmlu-review-cycle` (1); `pt:journey/tmlu-agreement` (4).

## Specification

[`../specifications/tmlu-procedure-stewardship.feature`](../specifications/tmlu-procedure-stewardship.feature)

## Contract

[`../contracts/tmlu-procedure-stewardship.md`](../contracts/tmlu-procedure-stewardship.md) (draft)

## Open questions

1. What stage 4 of `tech:journey/first-tmlu-agreement` asks of this capability. The sources support only that the record follows the procedures in force and that nothing passes to Governance; whether a first TMLU is also reported, registered or checked in Governance is not recorded. For the steward: it changes the journey's stage and this specification's outcome.
2. The content of the TMLU procedures beyond what Strategy & Governance 4 sets for the interim procedures. The operating model's proposals are evidence only.
3. Settled on 7 December 2026 (Strategy & Governance 3): the Management Team agrees a change, and it is in force when Operating procedure documentation publishes it. Whether the teams also ratify the full procedures ("acceptance procedures to be ratified", operating model) is not recorded.
4. *Settled* (open register 2, mgmt2-065; Technical Team Management 10; Confirmation 2, 10 December 2026): for every team's members, custody passes from the member's own team only when a termination case starts. Still open: what "a case that leads to termination" covers (Product Team policy, open question 1).
5. No context-map row carries the procedures to the Product Team's Responsibilities & TMLUs, or an original to Governance from a Product Team or Business Support. The Technical row exists; Business Support's Responsibilities & TMLUs receives the procedures on row 339 (Q-051 option B); the Management row "Governance | Responsibilities & TMLUs | The TMLU procedures in force and their changes" is agreed by Governance (Q-050) and is the cartographer's to draw; the Management row "Responsibilities & TMLUs -> Governance" is decided (mgmt2-065), and the rows from a Product Team's and Business Support's TMLU record keeping follow from Confirmation 2; all are the cartographer's to draw.
6. *Resolved* (Management domain map, open question 2, 7 December 2026): Management Team members have TMLUs, kept in `mgmt:capability/member-tmlu-record-keeping`.
7. How long an original is kept in Governance and when it is disposed of; the retention schedule sets no period that is recorded.
8. Outside evidence is missing on a TMLU as an employment record (US federal and the states involved, not listed; Canada by province). No law is stated here.
