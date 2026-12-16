---
id: pt:catalog/contract/team-decision-record
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/team-decision-record
graph_nodes: [pt:capability/team-decision-record]
sources:
  - pt:catalog/capability/team-decision-record
  - pt:catalog/specification/team-decision-record
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 20)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-055)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-048)
---

# Team decision record: capability contract

Promises the members of a Product Team that what the team decision record shows as a decision is a decision the team reached by consensus, in wording confirmed as stating what the members agreed, and that they can find it; and promises Records management & retention that the team carries out the retention schedule and any legal hold on the decision record it keeps. It sits in **Consensus decisions & escalation** (Product Team, Management domain). `pt:journey/bonus-structure-and-payout` uses it at stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision | What the team decided by consensus, and on which matter | Consensus decisions & escalation (Consensus decision-making) | depends on the decision; none for a bonus structure. Held in Consensus decisions & escalation, the team's own records | always |
| A received decision that binds the team | A decision taken outside the team that binds it, such as a declared emergency's binding decision, with its sender | The deciding body, for example the Management Team through Emergency referral and response (steward survey, Management 7) | depends on the decision | when one is received |
| The confirmation of the wording | That the drafted entry states what the members agreed. Open: who confirms (open question 3) | *Proposed:* The team's members; Consensus facilitator | no | always, before the entry stands |
| The retention schedule | How long the decision record is kept. Open: no period is recorded | Records management & retention (Business Support Team, Data Management & Security). Open: no context-map row carries it | no | for disposal |
| A legal hold | That a hold covers the decision record, or has been lifted | Records management & retention (Business Support Team) | no | when a hold is placed or lifted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The decision entry | The decision, in confirmed wording, with a stable id others can link to; a received decision is marked as received, with its sender (steward survey, Management 7). Open: whether it carries a status | The members of the team; the subdomain that raised the matter (in the bonus journey, Profit participation allocation); Marketing, which reads the team's consensus on a launch and on a product brand (steward survey, Go-to-Market 10 and 12); Product engineering, whose architecture decision records link to it as the business-decision record (Go-to-Market 20); the Technical Team's `tech:capability/research-method-piloting`, which reads the hosting team's acceptance or refusal of a pilot invitation (open register 2, tech2-048; which context-map row carries it is open, question 11) | depends on the decision; none for a bonus structure and split |
| *Proposed.* That the decision record was disposed of, or is kept under a hold | The state of the record under the retention schedule | Consensus decisions & escalation. Open: whether Records management & retention is told | no |

## Preconditions

1. The team has reached consensus on the matter (specification, "A decision the team reached by consensus is recorded"; made true by `pt:capability/consensus-decision-making`, guarantee 1 of its contract), or the decision was received from outside the team and binds it (scenario "A received decision that binds the team is recorded"; steward survey, Management 7).
2. The wording of the drafted entry has been confirmed as stating what the members agreed (same scenario; graph, mode reason). Needed for the entry to stand; drafting comes before it.

## Guarantees

1. A decision the team reached by consensus is held in the team decision record, in the confirmed wording, and the members can find it ("A decision the team reached by consensus is recorded"). The consensus outcome is the entry: it enters the record as part of Consensus decision-making, with no separate recording act after consensus (conflict 8, `OUTCOME.md`, answer A).
2. *Proposed.* A drafted entry whose wording has not been confirmed is not shown as the team's record ("A decision entry does not stand until its wording is confirmed").
3. A matter the team has not reached consensus on is never shown as a decision of the team ("A matter without consensus is not recorded as a decision"). The capability decides nothing, and records no vote, majority or member's position.
4. The decision record is not disposed of while a legal hold covers it; the team carries out the hold on the record it keeps ("A legal hold suspends disposal of the decision record").
5. The record holds every decision that binds the team, including those it received (such as a declared emergency's binding decision), each with a stable id others can link to; a received decision is marked as received and is not shown as the team's own consensus ("A received decision that binds the team is recorded"; steward survey, Management 7).
6. A recorded decision is reopened only by the team's consensus; until then the entry stands as recorded ("A recorded decision is reopened only by consensus"; steward survey, Management 7).
7. For a bonus decision the record holds only the bonus structure and the split, never a member's allocation; per-member allocations are kept in Profit participation allocation's own record, which sends them to Payroll & benefits (scenario "The record holds the bonus structure and the split, never a member's allocation"; steward survey, Finance 4).
8. The team's consensus on a launch (go or no-go) and on a product brand is held here, and Marketing can read it; a product brand stands as the team's once that consensus is recorded (scenario "A launch or product brand decision is readable by Marketing"; steward survey, Go-to-Market 10 and 12).
9. The record is the business-decision record an architecture decision record links to: each entry's stable id is in a form a check can resolve (steward survey, Go-to-Market 20). No scenario.
10. The team's acceptance or refusal of a Technical Team pilot invitation is held here, reached by the team's consensus in `pt:capability/consensus-decision-making`, with no gate and no obligation; `tech:capability/research-method-piloting` reads the accept or decline from this record (open register, tech-055; open register 2, tech2-048). No scenario.

It promises nothing about whether the recorded decision fits the corporate rules for bonuses, which this capability does not check (capability entry, Rules it depends on).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An entry is asked for and the team has not reached consensus on the matter | `pt.not-ready.no-consensus-decision-to-record` | Nothing is recorded as a decision (guarantee 3) | Take the matter to the team's consensus decision (`pt:capability/consensus-decision-making`) |
| *Proposed.* A drafted entry is asked to stand and its wording has not been confirmed | `pt.not-ready.decision-entry-not-confirmed` | The draft is not the team's record (guarantee 2) | Have the wording confirmed |
| *Proposed.* The wording of a draft is not accepted | `pt.declined.decision-entry-wording-not-accepted` | The draft does not stand | Correct the draft and propose it again |
| A decision is looked for and the record holds no entry for it | `pt.not-found.team-decision-not-recorded` | Nothing is returned as a decision | Check with Consensus decision-making whether the team has decided the matter |
| An entry would state the bonus allocation of a named member | `pt.not-permitted.member-allocation-not-in-decision-record` | The allocation is not recorded here; the structure and the split can still be recorded (guarantee 7) | Keep the allocation in Profit participation allocation's own record (steward survey, Finance 4) |
| Disposal is asked for and a legal hold covers the record | `pt.declined.records-under-legal-hold` | The record is kept (guarantee 4) | Wait for Records management & retention to lift the hold |
| *Proposed.* Disposal is asked for and the retention schedule sets no period for the decision record | `pt.undecided.decision-record-retention-period` | The record is kept | Stops and raises the open question with Records management & retention |
| A recorded decision is to be reopened, changed or replaced and the team has not reached consensus to reopen it | `pt.not-ready.no-consensus-decision-to-record` | The recorded entry stays as it is (guarantee 6) | Take the reopening to the team's consensus decision (steward survey, Management 7) |

The earlier row for `pt.undecided.decision-revisiting` was removed by the steward survey decision Management 7 (7 December 2026): a decision is reopened only by consensus.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (points 1 and 3): precondition 1 and guarantee 3.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` (Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"): guarantee 4.

## Related capabilities

Edges to capabilities of `pt:journey/bonus-structure-and-payout` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team decision record | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | Precondition 1: only a decision the team reached by consensus is recorded (both at stage 3) |
| Team decision record | precedes | Bonus payout (`mgmt:capability/bonus-payout`) | Stage 3 before stage 4. Mere order: no source says payout rests on the entry in the record (open question 8) |

## Links

- Capability entry: [`../capabilities/team-decision-record.md`](../capabilities/team-decision-record.md)
- Specification: [`../specifications/team-decision-record.feature`](../specifications/team-decision-record.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"; Management domain row "Consensus decisions & escalation".
- Cross-domain contracts it relies on: none exists. No context-map row links Records management & retention to Consensus decisions & escalation, or Consensus decisions & escalation to Profit participation allocation.

## Open questions

1. No context-map row carries the retention schedule or a legal hold from Records management & retention to Consensus decisions & escalation, and none carries a recorded decision to Profit participation allocation, so no cross-domain contract was written and the tool design has no event.
2. Settled in part: a recorded decision is reopened only by the team's consensus (guarantee 6; steward survey, Management 7). Still open: whether an entry carries a status, and how a replaced entry points to its successor.
3. Who confirms the wording: one member, the Consensus facilitator or every member. The tool design names the capability's candidate owner as approver.
4. No retention period is recorded for the decision record.
5. Settled: the record holds only the bonus structure and the split; allocations stay in Profit participation allocation (guarantee 7; steward survey, Finance 4).
6. Settled (conflict 8, `OUTCOME.md`, answer A, 9 December 2026): recording the outcome and the entry here are one act, as in the Management Team (Team Management 1). This capability stays, because it also holds received decisions that are no consensus act (guarantee 5; steward survey, Management 7). The Management Team keeps `mgmt:capability/team-decision-recording`, narrowed; the edge from `consensus-decision-making` is for the Management domain agent.
7. Whether Records management & retention is told that a record was disposed of or kept under a hold.
8. Settled: Bonus payout relies on the allocations Profit participation allocation sends from its own record, not on this record (steward survey, Finance 4).
9. Whether the record shows a declared personal stake or a member standing aside (journey gap at stage 3; the conflict-of-interest rule's content is not in a catalog).
10. Whether an undecided, escalated or returned matter is shown, and whether an entry states the limit set by the Management Team that a decision was taken within. Settled for what comes back (The Board, E-2, third open register, 10 December 2026, superseding Strategy & Governance 6 and pt2-039 here): the Management Team's decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team; either way it is the Management Team's decision, recorded as such by Deadlock escalation, and not recorded here as the team's decision. Whether an entry may point to it is still open.
11. Which context-map row carries the team's accept or decline of a pilot invitation to Practitioner research methods (Technical Team): the nearest existing row is Knowledge acquisition & practitioner research to Practitioner research methods ("method pilots run in the team's research"), which starts in another subdomain (open register 2, tech2-048; for `context-map-cartographer`).
