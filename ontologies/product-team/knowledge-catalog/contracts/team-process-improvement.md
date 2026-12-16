---
id: pt:catalog/contract/team-process-improvement
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/team-process-improvement
graph_nodes: [pt:capability/team-process-improvement]
sources:
  - pt:catalog/capability/team-process-improvement
  - pt:catalog/specification/team-process-improvement
  - pt:catalog/capability/consensus-decision-making
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/team-decision-record
  - pt:catalog/contract/responsibility-allocation
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 13)
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Team process improvement: capability contract

Promises the Product Team's members that a review of how the team works, or a problem a member raises, is turned into a proposed process change; that a change stands only when the team has agreed it by consensus; and that an agreed change is recorded, its effect on who does what is passed to Responsibilities & TMLUs, and it is available to show at a kaizen and gemba walk. It sits in **Project management** (Product Team, Management domain). Written for `bss:journey/kaizen-gemba-walk`, stage 1; the uses in `pt:journey/team-process-improvement` (stages 1 to 4) are covered because the same capability carries them. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What prompts a look at how the team works | A review point, or a problem a member raised with a process (home journey trigger) | The team's members; Work coordinator | Open: whether a review may concern a member's work (open question 2) | to propose a change |
| *Proposed.* A lesson the team decided to adopt from a walk | An improvement another team showed, which the team decided by consensus to adopt | Project management (`pt:capability/cross-team-improvement-sharing`), after Consensus decisions & escalation (walk journey stage 4; *Proposed* route) | no | when the change starts from a walk |
| The team's decision on a proposed change | That the team agreed the change by consensus, or did not | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | no | to record a change as agreed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed process change | A change to one of the team's own processes, with what prompted it; may be drafted with AI help; changes nothing | The members; Consensus facilitator, for the team's decision | no |
| The agreed process change | The change the team agreed by consensus | Consensus decisions & escalation (Team decision record, to record it); Responsibilities & TMLUs, for any part that alters who does what; Project management (Cross-team improvement sharing, to show at a walk) | no |

## Preconditions

1. Something prompts the change: a review point, a problem a member raised, or a lesson the team decided to adopt from a walk (home journey trigger; specification, scenario "A change to how the team works stands only when the team has agreed it by consensus", Given).
2. To record a change as agreed: the team has agreed it by consensus; a pattern, an AI draft or one person's view is not that agreement (`pt:catalog/capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`; scenarios 1 and 2).
3. The change concerns the Product Team's own processes ("Each team improves its own processes", domain map, Decisions from review; scenario 5).

## Guarantees

1. A pattern, a review or a change an AI agent drafted is put to the members only as a proposal and changes nothing in how the team works (scenario "A pattern or an AI draft is not an agreed change"; graph mode reason).
2. A process change stands only once the team has agreed it by consensus, with the Consensus facilitator facilitating; no vote or tie-breaker settles it, and until then how the team works is unchanged (scenario 1; graph relation and contributing role; `pt:catalog/invariant/consensus-not-voting`).
3. An agreed change is passed to Team decision record to be recorded, and any part of it that alters who does what is passed to Responsibilities & TMLUs; this capability changes no member's responsibilities itself (scenario 3; graph relation to Responsibilities & TMLUs; `pt:journey/team-process-improvement`, stages 2 and 3).
4. An agreed change is available to Cross-team improvement sharing for the kaizen and gemba walks; this capability runs no walk (scenario 4; domain map, Decisions from review; `bss:journey/kaizen-gemba-walk`, stage 1).
5. It changes no other team's processes, and no one outside the team approves the team's own process change (scenario 5; domain map, Decisions from review, "Each team improves its own processes ... There is no central quality function").
6. An agreed change made available to show at a walk carries no coaching content (scenario "No coaching content is passed on to show at a walk"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; steward survey, Management 13).

## Error behaviour

Codes with the prefix `pt` are in the Product Team's [`errors.md`](errors.md). Marked (exists) where the code is already defined; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be proposed and nothing prompts it | `pt.not-ready.nothing-to-improve-from` | Nothing is proposed | Give what prompted the look at how the team works, then start again |
| A change is to be recorded as agreed and the team has not reached consensus on it | `pt.not-ready.no-consensus-decision-to-record` (exists) | Nothing is recorded as agreed; how the team works is unchanged (guarantee 2) | Take the proposed change to the team's consensus decision |
| The team tried and did not reach consensus | `pt.declined.consensus-not-reached` (exists) | The change is not the team's (guarantee 2) | As that code says: keep working, ask Business Support for coaching, or escalate an unresolved issue |
| A vote or tie-breaker is proposed to settle the change | `pt.declined.vote-or-tie-breaker` (exists) | The change is not decided | Return to seeking consensus |
| An agreed change is to be passed on or read and none is recorded | `pt.not-found.process-change-not-found` | Nothing is passed on | Check which change is meant, or take it to the team's agreement first |
| The capability is asked to change another team's processes, to change a member's responsibilities itself, to have its change approved outside the team, or to run a walk | `pt.declined.outside-team-process-improvement` | Nothing of these changes (guarantees 3, 4 and 5) | The team that owns the process; Responsibilities & TMLUs; Cross-team improvement sharing and the walks Business Support organizes |
| *Proposed.* A review would look at, or an AI agent would read, an individual member's work | `pt.undecided.process-review-names-member` | Nothing about a member is read or recorded on an assumption | Stop and raise the open question (entry, open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantee 2, the consensus and vote codes.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches the process changes the team keeps; no period is set (entry, open question 6).
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6 (steward survey, Management 13).
- Precondition 2 is a precondition, not an ordering: a process change binds the team (steward survey, Management 6).
- "Each team improves its own processes ... There is no central quality function" (domain map, Decisions from review); no catalog rule entry. Shows as precondition 3 and guarantee 5.

Guarantee 1 rests on the graph's mode reason, which is a candidate.

## Related capabilities

Edges to capabilities of `bss:journey/kaizen-gemba-walk` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/cross-team-improvement-sharing` | requires | `pt:capability/team-process-improvement` | The team shows at a walk only process changes it has agreed; they come from here (guarantee 4; walk journey "hands from" Project management's team process improvement) |
| `pt:capability/team-process-improvement` | parallel_with | `bss:capability/kaizen-and-gemba-walk-organization` | Both at stage 1, "Collection of improvements to show": the team supplies its changes while the walk host collects them |
| `pt:capability/team-process-improvement` | parallel_with | `bss:capability/team-process-improvement` | Same stage; each team improves its own processes (domain maps, Decisions from review) |
| `pt:capability/team-process-improvement` | parallel_with | `tech:capability/team-process-improvement` | Same stage; same reason |
| `pt:capability/team-process-improvement` | parallel_with | `mgmt:capability/team-process-improvement` | Same stage; same reason |
| `pt:capability/team-process-improvement` | requires | `pt:capability/consensus-decision-making` | Precondition 2: a process change binds the team, so the team's consensus is a precondition (Product Team steward survey, Management 6, 7 December 2026; now in the graph) |

Not reported: `pt:capability/team-process-improvement` triggers Team decision record and Responsibility allocation (guarantee 3); they belong to `pt:journey/team-process-improvement`, not taken through this run. A lesson adopted at stage 4 coming back here starts a new cycle and is not an edge of this journey.

## Links

- Capability entry: [`../capabilities/team-process-improvement.md`](../capabilities/team-process-improvement.md)
- Specification: [`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)
- Rules: [Consensus, never voting](../invariants/consensus-not-voting.md); [Retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review: "Who measures and improves the company's own processes, and is there a company-wide quality system?"; "Who organizes the kaizen and gemba walks through which teams share process improvements?".
- Capability contracts it hands to: [`team-decision-record.md`](team-decision-record.md), [`responsibility-allocation.md`](responsibility-allocation.md), [`cross-team-improvement-sharing.md`](cross-team-improvement-sharing.md).
- Cross-domain contracts it relies on: none. Everything it hands over stays inside the Management domain.

## Open questions

1. Settled; no longer open: every agreed process change may be offered to show at a walk without a further consensus (steward survey, Management 6).
2. Whether a review may concern an individual member's work, and what an AI agent may read.
3. How often the team reviews how it works.
4. Whether "no change needed" is a recorded outcome.
5. Where the process changes are kept, and for how long.
