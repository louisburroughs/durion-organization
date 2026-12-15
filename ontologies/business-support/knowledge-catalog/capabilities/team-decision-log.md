---
id: bss:catalog/capability/team-decision-log
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/team-decision-log]
sources:
  - "ontologies/business-support/domain-models/domain-map.md (Team Management; Records management & retention; Decisions from review: who may request a legal hold; how far legal holds and the retention schedule reach)"
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
---

# Team decision log

Recording the team's collective decisions and their status so members can find and revisit them. It is the Business Support Team's own record of what it has decided by consensus.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Business Support Team's **Team Management** domain: "Making the team's own collective decisions by consensus. Unresolved issues go first to consensus facilitation by a Coaching & Advice member who steps outside the debate and helps the team reach consensus (Business Support carries no message between sides), then to the Management Team for a decision, which returns to the team on a hiring decision." (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Records management & retention, in Data Management & Security: "the retention rules and legal holds the team carries out on its decision record".

## Roles

- **Accountable:** Business Support consensus steward (`bss:role/bss-consensus-steward`), described there as convening the team's consensus decisions and "keeping their record ... without authority over members".
- **Contributing:** none recorded for this capability. The Records manager (`bss:role/records-manager`) holds the retention schedule and places and lifts legal holds.

The steward is accountable for the record being kept, not for the content of any decision. The decisions belong to the members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI drafts each entry from the meeting; a member confirms the wording, since the log is what the team is held to." The member who confirms is the named role, the consensus steward (candidate), and recording the consensus and its log entry are one act (steward survey, Team Management 4, 7 December 2026).

## Starts when

The team has reached a collective decision by consensus (Consensus decision-making, `bss:capability/consensus-decision-making`). In `bss:journey/member-hiring` this is stage 3, "Consensus on opening a vacancy, and definition of the vacancy": the decision to open a vacancy is recorded.

## Ends when

The decision and its status are in the log, in wording a member has confirmed, and members can find it. The record is then kept under the retention schedule until it may be disposed of.

## Exceptions

Settled by the sources:

- **No consensus.** A matter the team has not reached consensus on is not recorded as a decision of the team (domain map, Consensus decisions & escalation; operating model, "Consensus, not voting").
- **Wording not confirmed.** A drafted entry does not stand as the team's record until the consensus steward has confirmed its wording (graph, mode reason; steward survey, Team Management 4).
- **Legal hold.** The retention schedule and legal holds reach "the records each team keeps itself"; "whoever holds the record carries out the rule" (domain map, Decisions from review). The decision record is not disposed of while a hold covers it.

Not settled; each is an open question:

- Which statuses a decision can have, and how a recorded decision is revisited or replaced.
- How long the decision record is kept.
- Whether a decision that names a person (for example the selection of a candidate) is recorded here, and with what.

## Rules it depends on

No new rule is written for this capability.

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team; for the Business Support Team the same rule rests on the domain map ("Making the team's own collective decisions by consensus") and the operating model ("Teams must reach consensus on collective decisions").
- Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?" and "Who may request a legal hold?". No catalog entry states these yet; they belong to Records management & retention (Data Management & Security). See the glossary terms *Retention schedule* and *Legal hold*.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 3, Consensus on opening a vacancy, and definition of the vacancy.
- `bss:journey/consensus-decision`, stage 4, Recording of the decision.
- `bss:journey/unresolved-issue-escalation`, stage 4, Recording and application of the resolution.
- `bss:journey/capacity-and-staffing-review`, stage 3, Consensus on the response.
- `bss:journey/operating-budget-cycle`, stage 2, Consensus on the budget.
- `bss:journey/profit-share-allocation`, stage 4, Recording of the allocation decision.
- `bss:journey/team-process-improvement`, stage 2, Consensus on the process change.
- `bss:journey/team-records-retention-and-hold`, stage 2, Identification of the affected team records.
- `bss:journey/new-service-introduction` and `bss:journey/service-change-or-retirement`, stage 2; `bss:journey/consensus-facilitation`, stage 5.

Only the first has been taken through these phases.

## Specification

[`../specifications/team-decision-log.feature`](../specifications/team-decision-log.feature)

## Contract

[`../contracts/team-decision-log.md`](../contracts/team-decision-log.md) (draft)

## Personal data

Whether an entry holds personal data depends on the decision. The decision to open a vacancy names no person. The log is the team's own record, held in Consensus decisions & escalation; nothing from it is stored in this repository. A member's position on a matter is not part of the entry: the log records what the team decided.

## Open questions

1. **Statuses and revisiting.** The graph says decisions are recorded with "their status" so members can "revisit them". No source names the statuses, or says how a decision is revisited, changed or replaced, and whether that needs a new consensus decision.
2. Settled; no longer open: a named role confirms the record's wording, here the consensus steward (candidate); the consensus itself is the team's (steward survey, Team Management 4, 7 December 2026).
3. **Retention period.** The retention schedule reaches the team's decision record, but no period for it is recorded, and the schedule's content is not in the repository.
4. **No context-map row carries the retention schedule or a legal hold** from Records management & retention to Consensus decisions & escalation; the links the context map now records for Consensus decisions & escalation (the code of conduct and conflict-of-interest rule from Governance; the team's own failed hiring consensus to Consensus facilitation & escalation support; its own hiring decisions escalated to the Management Team) do not include one.
5. Settled; no longer open: recording a consensus in Consensus decision-making and its entry in this log are one act (steward survey, Team Management 4, 7 December 2026). The same question for the Product Team is that team's.
6. **Decisions that name a person.** `bss:journey/member-hiring` uses this log at stage 3 only, not at stage 6 (selection). Whether a selection is logged, and how personal data in the log is limited, is not recorded.
7. **Matters left undecided or escalated.** Whether the log also shows that a matter is undecided, or was taken to the Management Team, is not recorded (`bss:journey/unresolved-issue-escalation` uses the log for the resolution).
8. **Other teams.** A Business Support journey notes that "where other teams record decisions is not modelled"; the Product Team graph holds a candidate `pt:capability/team-decision-record`.
9. **Role question, parked:** who holds the Business Support consensus steward role is a role question for the Management domain map's open questions.
