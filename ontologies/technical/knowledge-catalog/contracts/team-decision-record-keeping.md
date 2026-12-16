---
id: tech:catalog/contract/team-decision-record-keeping
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/team-decision-record-keeping
graph_nodes: [tech:capability/team-decision-record-keeping]
sources:
  - tech:catalog/capability/team-decision-record-keeping
  - tech:catalog/specification/team-decision-record-keeping
  - tech:catalog/contract/research-agenda-setting
  - mgmt:catalog/contract/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
---

# Team decision record keeping: capability contract

Promises the members of the Technical Team that what the team's decision record shows as a decision of the team is a decision the team reached by consensus, and that they can find it; and promises Records management & retention that the team carries out the retention schedule and any legal hold on the decision record it keeps. It sits in **Consensus decisions & escalation** (Technical Team, Team Management domain). `tech:journey/research-agenda-cycle` uses it at stage 4. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision | What the Technical Team decided by consensus, and on which matter; in this journey, that the agenda draft is agreed as the research agenda | Consensus decisions & escalation (`tech:capability/consensus-decision-making`; the slot's contract, output of a decision) | depends on the decision; none for a research agenda. Held in Consensus decisions & escalation | always, to record a decision |
| *Proposed.* The review afterwards | That the Consensus facilitator has reviewed entries recorded since the last review. Open: what follows a wrong entry (open question 2) | Consensus facilitator (`tech:role/consensus-facilitator`, candidate) | no | after each entry (graph, mode reason) |
| The retention schedule | How long the decision record is kept and when it may be disposed of. No period is set | Records management & retention (Business Support Team). No context-map row (open question 5) | no | for disposal |
| A legal hold, or its lifting | That a hold covers the decision record, or no longer does | Records management & retention (Business Support Team). *Proposed:* No context-map row (open question 5) | *Proposed:* Open: a hold may name whose records it covers | when a hold is issued or lifted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The decision entry | A decision of the team, on which matter, as recorded. *Proposed:* Open: whether it carries a status (open question 4) | The members of the Technical Team (Consensus decisions & escalation). *Proposed:* Open: to Technology research & experiments, which holds the agreed research agenda; no context-map row (open question 6) | depends on the decision |
| *Proposed.* That the decision record is held, kept or disposed of | That a legal hold is applied or lifted on the decision record, or that a record has been disposed of | Consensus decisions & escalation. Confirmation to Records management & retention is Open (open question 5) | Open |

## Preconditions

1. For recording a decision of the team: the Technical Team has reached consensus on the matter (scenario "The team's agreement of the research agenda is recorded"; made true by `tech:capability/consensus-decision-making`, whose governing slot contract gives guarantee 1; `pt:catalog/invariant/consensus-not-voting`, point 1).
2. For disposal: the period the retention schedule sets for the record has passed, and no legal hold covers it (scenario "A legal hold suspends disposal of the decision record"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, point 2).

## Guarantees

1. A decision the Technical Team reached by consensus is held in the team's decision record and the members can find it ("The team's agreement of the research agenda is recorded"; graph description).
2. A matter the team has not reached consensus on is never shown as a decision of the team; the capability decides nothing and records no vote, majority or member's position ("A matter without consensus is not recorded as a decision"; `pt:catalog/invariant/consensus-not-voting`, points 1 and 3).
3. An escalation's outcome on a hiring decision is not shown as a decision of the team ("An escalation's outcome on a hiring decision is not recorded as the team's decision"; common consensus contract, guarantee 8; decision of 5 December 2026).
4. The decision record is not disposed of while a legal hold covers it ("A legal hold suspends disposal of the decision record"; Technical domain map, Decisions from review, "How far do legal holds and the retention schedule reach?").
5. The decision record is not disposed of before the retention schedule allows it; where the schedule sets no period, the record is kept (same decision; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, points 1 and 2). No scenario.
6. The team carries out the retention schedule and any legal hold on its decision record; it sets neither (same policy, point 2). No scenario.
7. *Proposed.* Each entry an AI agent records is reviewed afterwards by the Consensus facilitator (graph, mode reason; candidate). No scenario: whether an entry stands before review is open (open question 1).

It promises nothing about the content of a decision, or that the agreed research agenda reaches Team work planning.

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); all of them are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is to be recorded and the team has not reached consensus on the matter | `tech.not-ready.no-consensus-decision-to-record` | Nothing is recorded as a decision (guarantee 2) | Take the matter to the team's consensus decision (Consensus decision-making) |
| *Proposed.* An escalation's outcome, a binding emergency decision or other outcome the team did not reach by consensus is to be recorded, and no rule says whether or how it is kept in the record (except a hiring decision's outcome, guarantee 3) | `tech.undecided.non-team-outcome-in-decision-record` | Nothing is recorded as a decision of the team | Stop and raise the open question (open question 3) |
| *Proposed.* A decision is looked for and the record holds no entry for it | `tech.not-found.team-decision-not-recorded` | Nothing is returned as a decision | Check with Consensus decision-making whether the team has decided the matter |
| *Proposed.* A recorded decision is to be changed, replaced or corrected, including after the review finds it wrong | `tech.undecided.decision-revisiting` | The recorded entry stays as it is | Stop and raise the open question (open questions 2 and 4) |
| *Proposed.* The record is to be read by someone, inside or outside the team, and no rule says who may read it | `tech.undecided.decision-record-access` | Nothing is given | Stop and raise the open question (open question 7) |
| Disposal is asked for and a legal hold covers the record | `tech.declined.decision-record-under-legal-hold` | The record is kept (guarantee 4) | Wait for Records management & retention to lift the hold |
| Disposal is asked for and the retention period has not passed | `tech.not-ready.decision-record-retention-period-not-passed` | The record is kept (guarantee 5) | Wait |
| *Proposed.* Disposal is asked for and the retention schedule sets no period for the decision record | `tech.undecided.decision-record-retention-period` | The record is kept (guarantee 5) | Stop and raise the open question with Records management & retention |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (points 1 and 3): precondition 1, guarantee 2.
- `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 8 (decision of 5 December 2026): guarantee 3.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` (points 1 and 2) and the Technical domain map's decision "How far do legal holds and the retention schedule reach?": precondition 2, guarantees 4 to 6.

Guarantee 7 rests on the graph's candidate mode reason only.

## Related capabilities

Edges to other capabilities of `tech:journey/research-agenda-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/team-decision-record-keeping` | requires | `tech:capability/consensus-decision-making` | Precondition 1: a decision is recorded only because the team reached it by consensus (both at stage 4) |
| `tech:capability/team-decision-record-keeping` | precedes | `tech:capability/team-work-planning` | Stage 4 before stage 5; `tech:journey/team-consensus-decision` stages 4 and 5 put recording before carrying the decision out in team plans. Mere order: no source says planning rests on the entry |

No edge to `tech:capability/research-agenda-setting`: it needs the team's consensus, not the recorded entry (its contract, precondition 3).

## Links

- Capability entry: [`../capabilities/team-decision-record-keeping.md`](../capabilities/team-decision-record-keeping.md)
- Specification: [`../specifications/team-decision-record-keeping.feature`](../specifications/team-decision-record-keeping.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Decisions from review, "How far do legal holds and the retention schedule reach?" and "Where does a hiring decision go when the team cannot reach consensus on it?"; Management domain map, Decisions from review, 5 December 2026.
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Consensus decisions & escalation with Records management & retention or with Technology research & experiments.

## Open questions

1. Whether an entry an AI agent records stands as the team's record before the review, or members confirm its wording first as in the Product and Management Teams.
2. What the review afterwards does with an entry that does not state what the team decided.
3. Whether outcomes the team did not reach itself (an escalation's outcome on other matters, a binding emergency decision) are kept in the record, and how they are marked apart. *Narrowed (E-2, E-3, 10 December 2026):* the Management Team's decision is recorded as such by the Consensus facilitator in Escalation to Management and binds the team except on a hiring decision; whether this record also keeps it is still open.
4. How a recorded decision is revisited, changed or replaced, and whether an entry carries a status.
5. No context-map row carries the retention schedule or a legal hold to Consensus decisions & escalation, or a confirmation back; no retention period is set.
6. No context-map row carries the recorded decision to Technology research & experiments.
7. Who may read the record, inside the team and outside it; and whether a declared interest or a standing-aside is recorded (`tech:journey/conflict-of-interest-declaration`, stage 2).
8. Whether the outcome of Consensus decision-making and the entry here are one act or two.
9. Guarantees 5 and 7, and the retention part of guarantee 6, have no scenario.
