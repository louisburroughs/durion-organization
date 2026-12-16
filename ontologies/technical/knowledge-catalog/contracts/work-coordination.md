---
id: tech:catalog/contract/work-coordination
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/work-coordination
graph_nodes: [tech:capability/work-coordination]
sources:
  - tech:catalog/capability/work-coordination
  - tech:catalog/specification/work-coordination
  - tech:catalog/contract/team-work-planning
  - tech:catalog/contract/progress-tracking
  - tech:catalog/contract/team-decision-record-keeping
  - tech:catalog/contract/emergency-referral-and-response
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-065)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Work coordination: capability contract

Promises the Technical Team's members that the dependencies and hand-offs between pieces of the team's planned work across its domains are watched and the Work coordinator is prompted without anyone acting on each prompt, that a prompt changes nothing, that a clash between domains is settled only by the members, and that a recorded team decision or a binding emergency decision is carried into the coordination of the team's work without being changed. It sits in **Project management** (Technical Team, Team Management domain). Written for `tech:journey/team-work-planning-cycle`, stage 5; the uses in `tech:journey/team-consensus-decision` (stage 5) and `tech:journey/emergency-referral-and-response` (stage 3) are covered because the same capability carries them. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's work plan | The team's own work across its domains, chosen and ordered, with the dependencies between pieces of planned work | Project management (`tech:capability/team-work-planning`) | *Proposed:* Open: whether the plan names members (team work planning, open question 5) | always |
| *Proposed.* The progress of the team's work | How the planned work stands, with work not known shown as such (`tech:catalog/contract/progress-tracking`, guarantees 1 and 2) | Project management (`tech:capability/progress-tracking`) | no where it names no member (as there) | always (*Proposed:* what the watching reads) |
| A clash between domains | That two or more pieces of planned work in different domains cannot both be done as planned | Project management (found in watching) or a member | no | when one is found |
| The members' agreed priorities | What the members have agreed comes first in a clash | The members whose work is affected, by their agreement; whole-team consensus in Consensus decisions & escalation only for a dispute (Team Management 1; open register tech-065) | no | to record a clash as settled |
| A recorded team decision | A decision the team reached by consensus, as held in the team's decision record (`tech:catalog/contract/team-decision-record-keeping`, guarantee 1) | Consensus decisions & escalation | *Proposed:* Open | in `tech:journey/team-consensus-decision`, stage 5 |
| A binding emergency decision | What Enterprise risk decided and that it binds the Technical Team, as recorded in the team (`tech:catalog/contract/emergency-referral-and-response`, output "The record of a binding decision carried out") | Consensus decisions & escalation | *Proposed:* Open | in `tech:journey/emergency-referral-and-response`, stage 3 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A coordination prompt | That a dependency is due or at risk, or a hand-off is ready or late; changes nothing | Work coordinator (`tech:role/work-coordinator`); the members whose work it concerns | Open: whether a prompt names a member (open question 4) |
| *Proposed.* The dependencies and hand-offs, and whether each was met | The coordination record of the team's planned work | Project management; the Work coordinator; the team's members | Open (as the plan) |
| A clash put to the members | The clash, with any options an AI agent drafted | The members whose work is affected; Consensus facilitator (`tech:role/consensus-facilitator`) only where the clash becomes a dispute (Team Management 1) | no |
| The agreed priorities, as recorded | What the members agreed for the clash; fed into Team work planning directly, with no further consensus (Team Management 1) | Project management (`tech:capability/team-work-planning`) | no |
| A dependency that cannot be met in time | That a dependency the plan counts on cannot be met in time, for replanning | Project management (`tech:capability/team-work-planning`), which replans and reports a remaining gap to Team risk reporting (Team Management 14) | no |

## Preconditions

1. The Technical Team has a work plan (made true by `tech:capability/team-work-planning`; specification, Background).
2. A dependency or hand-off to be watched, prompted or recorded as met is between pieces of planned work in the team's work plan (specification, Background; *Proposed:* coordination works only on what the plan holds).
3. To record a clash as settled: the members whose work is affected have agreed the priorities; an AI draft or a single person's view is not that agreement ("A clash between the team's domains is resolved only by the members"; graph mode reason). Their agreement is enough; whole-team consensus is needed only for a dispute (Team Management 1; open register tech-065).
4. To carry out a team decision: the decision was reached by consensus and is held in the team's decision record (`tech:journey/team-consensus-decision`, stage 4 before stage 5; `tech:catalog/contract/team-decision-record-keeping`, guarantee 1; "A recorded team decision is carried into the coordination of the team's work").
5. To carry out a binding emergency decision: the Management Team has declared an emergency and made known a binding decision that binds the Technical Team (`tech:catalog/contract/emergency-referral-and-response`, precondition 4; "A binding emergency decision is carried out across the team's domains").

## Guarantees

1. *Proposed.* The dependencies and hand-offs of the team's planned work are watched and the Work coordinator is prompted when one is due, at risk, ready or late, without anyone acting on each prompt ("Dependencies and hand-offs in the team's plan are watched and prompted"; graph mode reason, secondary mode).
2. *Proposed.* A dependency or hand-off is recorded as met only when a person holding the Work coordinator role records it, never on a prompt alone (same scenario; journey outcome "dependencies met"; graph mode, AI-assisted).
3. A prompt, and coordination as a whole, changes no work plan, no agreed priority, no commitment match, no allocation and no TMLU; a change to the plan is made in Team work planning ("A prompt changes nothing in the team's plan").
4. A clash between domains is put to the members, with any options an AI agent drafted, and no priority is recorded as agreed until the members have agreed it ("A clash between the team's domains is resolved only by the members"; graph mode reason).
5. The dependencies and hand-offs that a recorded team decision or a binding emergency decision creates across the team's domains are recorded for coordination, and coordination does not change the decision ("A recorded team decision is carried into the coordination of the team's work"; "A binding emergency decision is carried out across the team's domains").
6. *Proposed.* Coordination carries no hand-off between domains itself; what crosses goes on the context-map row between the subdomains concerned (Technical context map, design principle 4, "Between domains, only agreed messages cross"; *Proposed*; no scenario).
7. A clash is settled by the agreement of the members whose work is affected, and the priorities they agree feed Team work planning directly; it goes to the whole team's consensus only when it becomes a dispute ("A clash needs the agreement of the members affected, not the whole team"; Team Management 1; open register tech-065).
8. A dependency that cannot be met in time is passed to Team work planning, where the team replans; a gap that replanning does not close is reported to Team risk reporting. Coordination itself changes nothing in the plan ("A dependency that cannot be met in time is replanned"; Team Management 14; guarantee 3).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); `mgmt` codes in the Management Team's. `tech.not-found.no-work-plan-yet`, `tech.not-found.team-decision-not-recorded`, `tech.not-found.declared-emergency-not-known` and `mgmt.undecided.emergency-binding-decision-scope` exist; the other five are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Coordination is asked for and the team has no work plan | `tech.not-found.no-work-plan-yet` | Nothing is watched or recorded | Plan the team's work first (Team work planning) |
| *Proposed.* A dependency or hand-off is to be prompted or recorded and it is not between pieces of planned work in the plan | `tech.not-found.work-dependency-not-in-plan` | Nothing is prompted or recorded for it | Have the work planned in Team work planning, or check which dependency is meant |
| A clash is to be recorded as settled and the members have not agreed the priorities (only a draft or one person's view exists) | `tech.not-ready.priority-clash-not-agreed-by-members` | No priority is recorded as agreed (guarantee 4) | Put the clash to the members |
| *Proposed.* A team decision is to be carried out and the team's decision record holds no entry for it | `tech.not-found.team-decision-not-recorded` | Nothing is recorded for coordination | Check with Consensus decision-making whether the team has decided the matter |
| *Proposed.* A binding decision is to be carried out and no declared emergency is known for it | `tech.not-found.declared-emergency-not-known` | Nothing is coordinated as binding | Check with Enterprise risk which emergency is meant |
| *Proposed.* A binding decision would override priorities the team agreed by consensus | `mgmt.undecided.emergency-binding-decision-scope` | Nothing is recorded as carried out on an assumption | Stop and raise the open question (open question 3) |
| Coordination is asked to change the plan, settle a clash itself, match work to a commitment, allocate a responsibility, change a TMLU, reopen a decision or carry a hand-off itself | `tech.declined.outside-work-coordination` | Nothing of these changes (guarantees 3, 5 and 6) | Team work planning for the plan; the members for a clash; Commitment matching, Responsibility allocation, TMLU negotiation and TMLU review for those; the context-map row for a hand-off |

How a clash is agreed and what follows an unmet dependency are decided (guarantees 7 and 8), so neither raises a code: `tech.undecided.priority-clash-agreement-route-not-defined` and `tech.undecided.unmet-dependency-follow-up-not-defined` are no longer used here (open register 2, confirmation 16).

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- The team coordinates its own work (Technical domain map, Project management); no catalog rule entry. Shows as the capability as a whole.
- `mgmt:catalog/capability/common-consensus-decision-making` (the slot's files govern consensus for the Technical Team): shows in guarantee 7, for a clash that becomes a dispute (Team Management 1).
- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: precondition 5; a binding decision comes from Enterprise risk, never from the team.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches the coordination record the team keeps (open question 6); no period is set.

Guarantees 1 and 2 rest on the graph's mode and mode reason, which are candidates. Guarantee 6 rests on a context-map design principle and is *Proposed*.

## Related capabilities

Edges to capabilities of `tech:journey/team-work-planning-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/work-coordination` | requires | `tech:capability/team-work-planning` | Precondition 1: coordination works only on the dependencies in the team's work plan, which Team work planning produces (stages 1 and 2) |
| `tech:capability/consensus-decision-making` | precedes | `tech:capability/work-coordination` | Stage 4 ("Team agreement of the plan") before stage 5. Order only. The cycle's plan needs the team's consensus; a replanning within the cycle needs the agreement of the members whose commitments change (open register tech-065) |
| `tech:capability/work-coordination` | precedes | `tech:capability/progress-tracking` | Stage 5 before stage 6. Order only: tracking rests on the work plan, not on coordination; *Proposed:* coordination reads tracking's output, so the two then run side by side |

Not reported: an edge to `tech:capability/commitment-matching` or `tech:capability/responsibility-allocation` (stage 3): no source says coordination rests on the matches or the allocation. No `triggers` edge to Consensus decision-making for a clash: a clash goes to the team's consensus only as a dispute (Team Management 1), which is not every clash. An unmet dependency goes to Team work planning for replanning (Team Management 14, guarantee 8); whether that is drawn as a `triggers` edge is for the graph (see the confirm-apply notes).

## Links

- Capability entry: [`../capabilities/work-coordination.md`](../capabilities/work-coordination.md)
- Specification: [`../specifications/work-coordination.feature`](../specifications/work-coordination.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md); [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md); [Retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "How far do legal holds and the retention schedule reach?".
- Capability contracts it follows or hands to: [`team-work-planning.md`](team-work-planning.md), [`progress-tracking.md`](progress-tracking.md), [`team-decision-record-keeping.md`](team-decision-record-keeping.md), [`emergency-referral-and-response.md`](emergency-referral-and-response.md).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row carries prompts or agreed priorities from Project management to the team's other domains (open question 5).

## Open questions

1. *Closed (Team Management 1; open register tech-065; open register 2, confirmation 16):* a clash is settled by the agreement of the members whose work is affected; whole-team consensus only for a dispute (guarantee 7).
2. *Closed (Team Management 14; open register 2, confirmation 16):* the team replans in Team work planning and reports a remaining gap to Team risk reporting (guarantee 8).
3. Whether a binding emergency decision may override priorities the team agreed by consensus (`mgmt.undecided.emergency-binding-decision-scope`).
4. Whether a prompt names a member, and what an AI agent may read to watch dependencies.
5. No context-map row carries prompts or agreed priorities from Project management to the team's other domains.
6. Where the coordination record is kept, and for how long.
7. Guarantee 6 has no scenario.
