---
id: tech:catalog/contract/cross-team-improvement-sharing
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/cross-team-improvement-sharing
graph_nodes: [tech:capability/cross-team-improvement-sharing]
sources:
  - tech:catalog/capability/cross-team-improvement-sharing
  - tech:catalog/specification/cross-team-improvement-sharing
  - tech:catalog/contract/team-process-improvement
  - tech:catalog/capability/consensus-decision-making
  - mgmt:catalog/capability/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
---

# Cross-team improvement sharing: capability contract

Promises the Technical Team's members, and the teams it walks with, that the Technical Team shows at a kaizen and gemba walk only process changes it has agreed, that what other teams show is brought back to the team as a lesson and adopted only by the team's own consensus, and that this capability neither runs a walk nor changes another team's processes. It sits in **Project management** (Technical Team, Team Management domain). Written for `bss:journey/kaizen-gemba-walk`, stage 3; the uses in `tech:journey/team-process-improvement` and `tech:journey/talent-practice-review` (stage 4 of each) are covered because the same capability carries them. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned walk | That a kaizen and gemba walk has been planned, and its plan | Team & individual coaching, Business Support (`bss:capability/kaizen-and-gemba-walk-organization`; Improvement walk host) | no | always |
| The agreed process change | A change to how the Technical Team works that the team agreed by consensus, and that the team says is in use; "in use" is part of the offer, not a separate record (Coaching & Advice 10) | Project management (`tech:capability/team-process-improvement`, guarantee 4) | no; *Proposed:* Open whether material about it may concern a member (open question 4) | to show an improvement |
| An improvement another team showed | A process improvement another team showed at the walk | The other team's own Project management, through the walk (Team & individual coaching) | no | to bring a lesson back |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The Technical Team's improvements shown | The agreed process changes the team shows at the walk, as its own | The walk, in Team & individual coaching (Improvement walk host); the other teams taking part | no |
| A lesson from another team's walk | An improvement another team showed, brought back as input; changes nothing by itself | Project management (`tech:capability/team-process-improvement`) first, which puts any change to the team's consensus in Consensus decisions & escalation (Team Management 13) | no |

## Preconditions

1. A kaizen and gemba walk has been planned in Business Support's Kaizen and gemba walk organization (Technical domain map, Decisions from review, "Who organizes the kaizen and gemba walks"; `bss:journey/kaizen-gemba-walk` stage 2 before stage 3; scenario "The walk is organized and hosted by the Business Support Team").
2. To show an improvement: the Technical Team has agreed the process change by consensus and Team process improvement has made it available (`tech:catalog/contract/team-process-improvement` guarantee 4; scenario "Only a process change the team has agreed is shown at a walk").
3. What is shown concerns the Technical Team's own working processes ("Each team improves its own processes", Technical domain map; scenario "No other team's processes are changed here").
4. *Proposed.* What may not be shown (material about individual members, or sensitive practice) is defined. Open: nothing defines it (open question 4).

## Guarantees

1. Only a process change the Technical Team has agreed is shown as its improvement; a proposed change it has not agreed is not ("Only a process change the team has agreed is shown at a walk").
2. An improvement another team showed is brought back as a lesson from another team's walk for the team's own Team process improvement; it changes nothing in how the Technical Team works until the team agrees a change by consensus ("An improvement another team showed is brought back, not adopted"; `bss:journey/kaizen-gemba-walk` stage 4 gap; `pt:catalog/invariant/consensus-not-voting`).
3. *Proposed.* Material an AI agent prepared is shown or kept as the team's lesson only once the Work coordinator has taken it up; no AI agent shows or brings back an improvement with no person present ("Material an AI agent prepared is not shown or brought back on its own"; graph mode and mode reason).
4. This capability neither schedules nor hosts a walk, and judges no walk; with no planned walk, nothing is shown through it ("The walk is organized and hosted by the Business Support Team"; Technical domain map, Decisions from review).
5. It never changes another team's processes and never adopts anything on another team's behalf ("No other team's processes are changed here"; Technical domain map, "Each team improves its own processes. ... There is no central quality function.").
6. At a walk the Technical Team shows what it chooses to offer; it is never required to show an improvement ("The team shows only what it chooses to offer"; Team Management 13).
7. A lesson brought back goes first to Team process improvement, never straight to a consensus decision; Team process improvement puts any change to the team's consensus ("An improvement another team showed is brought back, not adopted"; Team Management 13).
8. Only a process change the team offers reaches a walk, and the offer says the change is in use; a change the team has agreed but not offered, or offered without saying it is in use, is not shown ("Only an offered process change that is in use reaches a walk"; Coaching & Advice 10).

## Error behaviour

Codes with the prefix `tech` are in the Technical Team's [`errors.md`](errors.md). `tech.not-found.process-change-not-found` exists; the other three are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An improvement is to be shown, or a lesson brought back, and no kaizen and gemba walk has been planned | `tech.not-ready.no-walk-planned` | Nothing is shown or brought back (guarantee 4) | Offer the improvement to the Improvement walk host (Business Support, Kaizen and gemba walk organization) and wait for a walk |
| An improvement is to be shown and no agreed process change of the team is recorded for it | `tech.not-found.process-change-not-found` | Nothing is shown (guarantee 1) | Check which change is meant, or take it to the team's agreement first (Team process improvement) |
| *Proposed.* Material to be shown, or a lesson to be kept, concerns individual members or a practice that may be sensitive, and no rule says whether it may be shared | `tech.undecided.improvement-sharing-limits-not-defined` | Nothing of that material is shown or kept on an assumption | Stop and raise the open question (open question 4) |
| The capability is asked to organize, host or judge a walk, to adopt an improvement for the team, to change another team's processes, or to show a change the team has not agreed | `tech.declined.outside-cross-team-improvement-sharing` | Nothing of these happens (guarantees 1, 2, 4 and 5) | Kaizen and gemba walk organization (Business Support) for the walk; the team's consensus for adoption; the team that owns the process; Team process improvement for a change not yet agreed |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- "Each team improves its own processes. Teams share improvements with each other through kaizen and gemba walks. There is no central quality function." (Technical domain map, Decisions from review); no catalog rule entry. Shows as precondition 3 and guarantees 2 and 5.
- `mgmt:catalog/capability/common-consensus-decision-making` and `pt:catalog/invariant/consensus-not-voting`: guarantee 2 (adoption only by the team's consensus).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches the material shown and the lessons brought back that the team keeps; no period is set (entry, open question 6).

Guarantee 3 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `bss:journey/kaizen-gemba-walk` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/cross-team-improvement-sharing` | triggers | `bss:capability/kaizen-and-gemba-walk-organization` | A team's offer starts a walk, which Coaching & Advice organizes (Technical domain map, Decisions from review, "Who organizes the kaizen and gemba walks"; Business Support steward survey, Coaching & Advice 9 and 10, as in `bss:catalog/contract/kaizen-and-gemba-walk-organization`). Replaces the earlier `requires`: a walk is optional |
| `tech:capability/cross-team-improvement-sharing` | requires | `tech:capability/team-process-improvement` | Precondition 2: only an agreed change Team process improvement made available is shown (its guarantee 4; journey stage 1) |
| `tech:capability/cross-team-improvement-sharing` | parallel_with | `pt:capability/cross-team-improvement-sharing` | Same stage 3; each team's own side of the walk (graph relations; "Each team improves its own processes") |
| `tech:capability/cross-team-improvement-sharing` | parallel_with | `mgmt:capability/cross-team-improvement-sharing` | As above |
| `tech:capability/cross-team-improvement-sharing` | parallel_with | `bss:capability/cross-team-improvement-sharing` | As above |
| `tech:capability/cross-team-improvement-sharing` | triggers | `tech:capability/team-process-improvement` | Guarantee 7: a lesson brought back goes first to Team process improvement (Team Management 13); the consensus follows from Team process improvement, not from the walk |

## Links

- Capability entry: [`../capabilities/cross-team-improvement-sharing.md`](../capabilities/cross-team-improvement-sharing.md)
- Specification: [`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md); [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Decisions from review: "Who measures and improves the company's own processes, and is there a company-wide quality system?"; "Who organizes the kaizen and gemba walks through which teams share process improvements?".
- Capability contract it takes from: [`team-process-improvement.md`](team-process-improvement.md).
- Cross-domain contracts it relies on: none exists. The context-map row "Kaizen and gemba walks for sharing process improvements between teams" (Project management, Two-way, with Team & individual coaching) has no cross-domain contract yet (open question 5).

## Open questions

1. How often walks happen (journey stage 1 gap).
2. What form a walk takes for a remote US workforce (journey stage 2 gap).
3. *Closed (Team Management 13, 7 December 2026):* the team shows only what it chooses to offer (guarantee 6).
4. What may not be shown: material about individual members, or practice that is sensitive for a product or another team.
5. No cross-domain contract for the two-way walks row; which side writes it is not decided, so no event is designed.
6. Where the material shown and the lessons brought back are kept, and for how long.
