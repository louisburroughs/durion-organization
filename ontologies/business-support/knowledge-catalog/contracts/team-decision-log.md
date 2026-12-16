---
id: bss:catalog/contract/team-decision-log
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/team-decision-log
graph_nodes: [bss:capability/team-decision-log]
sources:
  - bss:catalog/capability/team-decision-log
  - bss:catalog/specification/team-decision-log
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
---

# Team decision log: capability contract

Promises the members of the Business Support Team that what the log shows as a decision is a decision the team reached by consensus, in wording the consensus steward confirmed, recorded in the same act as the consensus, and that they can find it; and promises Records management & retention that the team carries out the retention schedule and any legal hold on its decision record. It sits in **Consensus decisions & escalation** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision | What the team decided by consensus, and on which matter | Consensus decisions & escalation (Consensus decision-making) | depends on the decision; none for a decision to open a vacancy. Held in Consensus decisions & escalation, the team's own records | always |
| The confirmation of the wording | That the named role has confirmed the drafted entry (steward survey, Team Management 4) | Business Support consensus steward | no | always, before the entry stands |
| The retention schedule | How long the decision record is kept. Open: no period is recorded | Records management & retention, Data Management & Security. Open: no context-map row carries it | no | for disposal |
| A legal hold | That a hold covers the decision record, or has been lifted | Records management & retention | no | when a hold is placed or lifted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The decision entry | The decision and its status, in confirmed wording. Open: which statuses exist | The members of the team; the subdomain that raised the matter (in the hiring journey, Membership & hiring) | depends on the decision |
| *Proposed.* That the decision record was disposed of, or is kept under a hold | The state of the record under the retention schedule | Consensus decisions & escalation. Open: whether Records management & retention is told | no |

## Preconditions

1. The team has reached consensus on the matter (specification, "A decision the team reached by consensus is recorded"; made true by `bss:capability/consensus-decision-making`).
2. The consensus steward has confirmed the wording of the drafted entry (same scenario; graph, mode reason; steward survey, Team Management 4). Needed for the entry to stand; drafting comes before it.

## Guarantees

1. A decision the team reached by consensus is held in the log with its status, in the confirmed wording, and the members can find it ("A decision the team reached by consensus is recorded").
2. A drafted entry whose wording the consensus steward has not confirmed is not shown as the team's record ("A decision entry does not stand until its wording is confirmed").
3. A matter the team has not reached consensus on is never shown as a decision of the team ("A matter without consensus is not recorded as a decision").
4. The decision record is not disposed of while a legal hold covers it; the team carries out the hold on the record it keeps ("A legal hold suspends disposal of the decision record").
5. Recording a consensus and its entry in the log are one act: there is no second recording of the same decision ("Recording a consensus and its log entry are one act"; steward survey, Team Management 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An entry is asked for and the team has not reached consensus on the matter | `bss.not-ready.no-consensus-decision-to-record` | Nothing is recorded as a decision (guarantee 3) | Take the matter to the team's consensus decision |
| A drafted entry is asked to stand and the consensus steward has not confirmed its wording | `bss.not-ready.decision-entry-not-confirmed` | The draft is not the team's record (guarantee 2) | Have the consensus steward confirm the wording |
| *Proposed.* The wording of a draft is not accepted | `bss.declined.decision-entry-wording-not-accepted` | The draft does not stand | Correct the draft and propose it again |
| *Proposed.* A decision is looked for and the log holds no entry for it | `bss.not-found.team-decision-not-recorded` | Nothing is returned as a decision | Check with Consensus decision-making whether the team has decided the matter |
| Disposal is asked for and a legal hold covers the record | `bss.declined.records-under-legal-hold` | The record is kept (guarantee 4) | Wait for Records management & retention to lift the hold |
| *Proposed.* Disposal is asked for and the retention schedule sets no period for the decision record | `bss.undecided.decision-record-retention-period` | The record is kept | Stops and raises the open question with Records management & retention |
| *Proposed.* A recorded decision is to be revisited, changed or given another status | `bss.undecided.decision-status-and-revisiting` | Open: the recorded entry stays as it is | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (point 1, as far as the Business Support domain map and the operating model extend it to this team): precondition 1 and guarantee 3.
- Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?": guarantee 4. No catalog entry states this rule yet.

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`bss:capability/consensus-decision-making`) | triggers | Team decision log | Precondition 1 (only a decision the team reached by consensus is recorded) holds because the consensus sets off the entry: recording a consensus and its log entry are one act (guarantee 5; steward survey, Team Management 4). Same edge as the graph and `bss:catalog/contract/consensus-decision-making`; replaces the earlier `requires` row from this capability |
| Team decision log | precedes | Vacancy definition (`bss:capability/vacancy-definition`) | Stage 2 before stage 3. Mere order: the vacancy rests on the consensus decision, not on its entry in the log |

## Links

- Capability entry: [`../capabilities/team-decision-log.md`](../capabilities/team-decision-log.md)
- Specification: [`../specifications/team-decision-log.feature`](../specifications/team-decision-log.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?", "Who may request a legal hold?" and "How far do legal holds and the retention schedule reach?".
- Cross-domain contracts it relies on: none exists. No context-map row links Records management & retention to Consensus decisions & escalation.

## Open questions

1. No context-map row carries the retention schedule or a legal hold from Records management & retention to Consensus decisions & escalation, so no cross-domain contract was written and the tool design has no event.
2. Which statuses a decision has, and how a recorded decision is revisited, changed or replaced.
3. Settled; no longer open: the named role, the consensus steward, confirms the wording (steward survey, Team Management 4).
4. No retention period is recorded for the decision record.
5. Settled; no longer open: recording the outcome in Consensus decision-making and the entry here are one act (guarantee 5; steward survey, Team Management 4). The graph holds the `triggers` edge from Consensus decision-making; the earlier `requires` edge is gone.
6. Whether a decision that names a person is logged, and how personal data in the log is limited.
7. Whether Records management & retention is told that a record was disposed of or kept under a hold.
