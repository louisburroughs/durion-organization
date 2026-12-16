---
id: mgmt:catalog/contract/team-process-improvement
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-process-improvement
graph_nodes: [mgmt:capability/team-process-improvement]
sources:
  - mgmt:catalog/capability/team-process-improvement
  - mgmt:catalog/specification/team-process-improvement
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/team-work-planning
  - mgmt:catalog/capability/own-deadlock-handling
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085)
---

# Team process improvement: capability contract

Promises the Management Team's members that what shows how the team could work better (a measurement, a problem, or an improvement another team showed at a kaizen and gemba walk) becomes only a proposed change, that a change to how the team works stands only once the team has adopted it by consensus, and that an adopted change is passed on to be planned and made available to share at a walk. It sits in **Project management** (Management Team, Team Management). Written for `bss:journey/kaizen-gemba-walk`, stage 1; the uses in `mgmt:journey/mgmt-process-improvement` (stages 1 and 2) are covered because the same capability carries them. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* Measurements of how the team works | How the Management Team's own processes perform; what is measured is Open (open question 1) | Project management (`mgmt:journey/mgmt-process-improvement`, stage 1) | Open (open question 2) | when the change starts from measurement |
| A problem in how the team works | What prompted a look at how the team works (`mgmt:journey/mgmt-process-improvement`, trigger) | The team's members | no | when the change starts from it |
| An improvement seen at a walk | A process improvement another team showed at a kaizen and gemba walk | Project management (`mgmt:capability/cross-team-improvement-sharing`) | no | when the change starts from a walk |
| The team's decision on the proposed change | That the team adopted the change by consensus, or reached no decision | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`; `mgmt:catalog/contract/common-consensus-decision-making`, guarantees 1 and 3) | no | always, before a change is recorded as adopted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed process change | A change to one of the team's own processes, with what prompted it, as a matter for the team to decide; may be drafted with AI help; changes nothing | Consensus decisions & escalation (Management Team consensus facilitator) | no |
| The adopted process change | A process change the team adopted, and the work needed to put it into the team's work | Project management (Team work planning; Management Team work coordinator) | no |
| The team's process changes | The changes the team adopted and whether each is in use | Project management (Cross-team improvement sharing, to show at a walk); the team's members | no |

## Preconditions

1. To propose a change: something prompts it: a measurement of the team's processes, a problem in how the team works, or an improvement another team showed at a walk (`mgmt:journey/mgmt-process-improvement`, trigger and stage 1; scenarios "A process change the Management Team adopts by consensus is carried out" and "An improvement seen at a kaizen and gemba walk is taken up only by the team's own decision"; made true by the team's own measurement or by `mgmt:capability/cross-team-improvement-sharing`).
2. To record a change as the team's: the team has adopted it by consensus (scenario "A process change the Management Team adopts by consensus is carried out", When; made true in `mgmt:capability/consensus-decision-making`, `mgmt:catalog/contract/common-consensus-decision-making` guarantee 1).
3. The change concerns the Management Team's own working processes (domain map, Decisions from review, "Each team improves its own processes"; scenario "The Management Team improves only its own processes").
4. *Proposed.* To measure: measures for the team's own processes are defined. Open: none is (entry, open question 1).

## Guarantees

1. A measurement, a proposal or a draft made with AI help changes nothing in how the team works; neither one member's say, an AI agent's output, a vote nor a tie-breaker adopts a change ("A measurement or an AI draft changes nothing until the team adopts it"; graph mode reason; `pt:catalog/invariant/consensus-not-voting`).
2. A process change is the team's only once the team has adopted it by consensus, with the Management Team consensus facilitator facilitating; the work to put it into the team's work is then passed to Team work planning, and this capability changes no work plan itself ("A process change the Management Team adopts by consensus is carried out"; graph edge to Consensus decisions & escalation and contributing role; `mgmt:journey/mgmt-process-improvement`, stages 2 and 3).
3. An improvement another team showed at a walk is, for the Management Team, a proposed change only; it is not adopted by being shown ("An improvement seen at a kaizen and gemba walk is taken up only by the team's own decision"; `bss:journey/kaizen-gemba-walk`, outcome and stage 4).
4. An adopted process change is available to Cross-team improvement sharing to show at a kaizen and gemba walk; this capability runs no walk ("An adopted process change is available to share at a kaizen and gemba walk"; domain map, Decisions from review on the walks; `bss:journey/kaizen-gemba-walk`, stage 1). Which adopted changes are shown at a walk is the team's own decision by consensus; a process touching reserved authority may be shown, but confidential content (personnel, investor, legal or deal matters) never is (Team Management 4, B3).
5. The capability neither adopts nor approves a change to another team's processes, and is no central quality function; it allocates no responsibility ("The Management Team improves only its own processes"; domain map, Decisions from review, "There is no central quality function"; domain map, Responsibilities & TMLUs).

## Error behaviour

Codes with the prefix `mgmt` are in the Management Team's [`errors.md`](errors.md). `mgmt.declined.consensus-not-reached`, `mgmt.declined.vote-or-tie-breaker` and `mgmt.undecided.executive-outcome-carrying-out` exist; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be proposed and nothing prompts it (no measurement, problem or improvement from a walk is given) | `mgmt.not-ready.nothing-to-improve-from` | Nothing is proposed | Give what prompted the look at how the team works, then start again |
| A change is to be recorded as the team's and the team has not yet decided on it | `mgmt.not-ready.process-change-not-adopted` | Nothing is recorded; the way of working stays as it is (guarantee 1) | Put the proposal to the team's consensus decision |
| The team has not reached consensus on the change | `mgmt.declined.consensus-not-reached` (exists) | The change is not the team's and is not carried out (guarantee 2) | Keep working on it, or follow the Management Team's own deadlock route, as that code says |
| A change is to be put into effect on one member's say, an AI agent's output or because another team showed it at a walk | `mgmt.declined.process-change-not-adopted-by-team` | Nothing changes (guarantees 1 and 3) | Put the proposal to the team's consensus decision |
| A vote or tie-breaker is proposed to settle the change | `mgmt.declined.vote-or-tie-breaker` (exists) | The change is not decided | Return to seeking consensus |
| The capability is asked to adopt or approve a change to another team's processes, to change the work plan itself, to allocate a responsibility or to run a walk | `mgmt.declined.outside-team-process-improvement` | Nothing of these changes (guarantees 2, 4 and 5) | The team that owns the process; Team work planning; Responsibilities & TMLUs; Team & individual coaching (Business Support) for the walk |
| *Proposed.* The team's process changes are asked for and none is recorded | `mgmt.not-found.process-change-not-found` | Nothing changes | Propose a change, or ask again after the team has adopted one |
| *Proposed.* The team's processes are to be measured and no measures for them are defined | `mgmt.undecided.own-process-measures-not-defined` | Nothing is measured on an assumed measure | Stop and raise the open question (entry, open question 1) |
| *Proposed.* A process measure would show which member did which work | `mgmt.undecided.process-measure-names-member` | No measure naming a member is read | Stop and raise the open question (entry, open question 2) |
| *Proposed.* The CEO's or the CTO's direction on a deadlocked process change is to be carried out as it stands (code narrowed, open register mgmt-038) | `mgmt.undecided.executive-outcome-carrying-out` (exists) | Nothing is recorded as adopted on the outcome alone | Return the matter to the team, which must reach consensus (direction only, mgmt-085) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: a change is adopted by consensus only (precondition 2, guarantees 1 and 2, the vote code).
- `mgmt:catalog/contract/common-consensus-decision-making` (guarantees 1 to 3): a matter is the team's only by consensus; a matter without consensus stays undecided.

Precondition 3 and guarantee 5 rest on the domain maps' Decisions from review, not on a catalog entry (entry, open question 5). Guarantee 1 rests on the accepted specification.

## Related capabilities

Edges to capabilities of `bss:journey/kaizen-gemba-walk` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/team-process-improvement` | precedes | `mgmt:capability/cross-team-improvement-sharing` | Stage 1 before stage 3: the team's adopted changes are what it shows (guarantee 4). Not `requires`: sharing also takes up other teams' improvements |
| `mgmt:capability/team-process-improvement` | parallel_with | `bss:capability/kaizen-and-gemba-walk-organization` | Both at stage 1: the walk host collects what the teams offer to show; the walk is organized there, not here (guarantee 4; domain map, Decisions from review) |
| `mgmt:capability/team-process-improvement` | parallel_with | `bss:capability/team-process-improvement` | Same stage; each team improves its own processes (domain maps, Decisions from review) |
| `mgmt:capability/team-process-improvement` | parallel_with | `tech:capability/team-process-improvement` | Same stage; each team improves its own processes |
| `mgmt:capability/team-process-improvement` | parallel_with | `pt:capability/team-process-improvement` | Same stage; each team improves its own processes |
| `mgmt:capability/team-process-improvement` | requires | `mgmt:capability/consensus-decision-making` | Precondition 2 holds only because the team's consensus produced the decision; the journey uses consensus at stage 4, each team's decision on what to adopt |

Not reported: a `triggers` edge to `mgmt:capability/team-work-planning` (guarantee 2) belongs to `mgmt:journey/mgmt-process-improvement`, which was not taken through this run; Team work planning is not used in this journey.

## Links

- Capability entry: [`../capabilities/team-process-improvement.md`](../capabilities/team-process-improvement.md)
- Specification: [`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)
- Rules: [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Consensus decision-making (common)](common-consensus-decision-making.md)
- Decisions: Management domain map, Decisions from review: "Who measures and improves the company's own processes, and is there a company-wide quality system?"; "Who organizes the kaizen and gemba walks through which teams share process improvements?"; "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?"; "How are the Management Team's own deadlocks resolved?".
- Capability contracts it hands to: [`team-work-planning.md`](team-work-planning.md).
- Cross-domain contracts it relies on: none. The context-map row "Kaizen and gemba walks for sharing process improvements between teams" (Business Support Team, two-way, with Project management) is carried by Cross-team improvement sharing, not by this capability.

## Open questions

1. What the Management Team's processes are measured by, and how often.
2. Whether a measure may show an individual member's work, and what an AI agent may read to measure.
3. *Settled (mgmt-085):* a process change fits no subject, so the CEO's or the CTO's answer is direction and the team must reach consensus.
4. *Settled (steward survey decision, Coaching & Advice 10):* only changes the team offers through Cross-team improvement sharing reach a walk, once the team says the change is in use; the walk host does not read this capability's list.
5. Precondition 3 and guarantee 5 rest on no catalog rule entry.
6. Whether "no change needed" is a recorded outcome.
