---
id: mgmt:catalog/contract/cross-team-improvement-sharing
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/cross-team-improvement-sharing
graph_nodes: [mgmt:capability/cross-team-improvement-sharing]
sources:
  - mgmt:catalog/capability/cross-team-improvement-sharing
  - mgmt:catalog/specification/cross-team-improvement-sharing
  - mgmt:catalog/capability/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-037)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9, 10)
---

# Cross-team improvement sharing: capability contract

Promises the Management Team and the other teams that only an improvement the Management Team agreed, has in use and decided by consensus to show is shown at a kaizen and gemba walk, never with confidential content, that an improvement taken back from a walk changes nothing in how the team works until the team adopts it by consensus, and that what the team shows binds no other team. It sits in **Project management** (Management Team, Team Management). In `bss:journey/team-process-improvement` it is used at stage 4. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| An agreed improvement in use | An improvement to how the Management Team works that the team agreed and has in use | Project management (`mgmt:capability/team-process-improvement`, same subdomain; `mgmt:journey/mgmt-process-improvement`, stages 2 to 4) | *Proposed:* Open (open question 3) | to show an improvement |
| The team's decision to show | That the team has decided by consensus to show the improvement (steward survey decision, Team Management 4) | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`), same domain | no | to show an improvement |
| The walk | That a kaizen and gemba walk is organized, and when. A team's offer or request starts one; a walk is optional (steward survey decision, Coaching & Advice 9) | Team & individual coaching, Business Support Team (`bss:capability/kaizen-and-gemba-walk-organization`; Improvement walk host), over the context-map row "Kaizen and gemba walks for sharing process improvements between teams" | no | to take back at a walk |
| An improvement another team showed | A process improvement another team showed at the walk | Team & individual coaching, Business Support Team, over the same row (`bss:journey/kaizen-gemba-walk`, stage 3) | *Proposed:* Open (open question 3) | when the team takes one back |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The improvement offered | The Management Team's agreed improvement, prepared to be shown at a walk, with the team's statement that it is in use; "in use" is part of the offer, not a separate record (steward survey decision, Coaching & Advice 10). The offer starts a walk (Coaching & Advice 9) | Team & individual coaching, Business Support Team (Improvement walk host), over the row | *Proposed:* Open (open question 3) |
| An improvement taken back | Another team's improvement brought back to the Management Team as a candidate for its own decision; never an adopted change | Project management (`mgmt:capability/team-process-improvement`), and through it the team's consensus decision (Consensus decisions & escalation) | *Proposed:* Open (open question 3) |
| *Proposed.* The team's shared and received improvements | Which improvements the team showed and which it took back, from which walk | Project management; the team's members | no |

## Preconditions

1. To show an improvement: the Management Team has agreed it and it is in use in the team ("An agreed improvement in use is shown at a kaizen and gemba walk", Given; `mgmt:journey/mgmt-process-improvement`, outcome; made true by `mgmt:capability/team-process-improvement` and `mgmt:capability/consensus-decision-making`).
2. To take an improvement back: a walk was organized in Team & individual coaching (made true by `bss:capability/kaizen-and-gemba-walk-organization`; domain map, Decisions from review). To offer one, no walk need be organized first: the team's offer starts one (steward survey decision, Coaching & Advice 9).
3. To take an improvement back: another team showed it at a walk ("An improvement taken back from a walk changes nothing until the team adopts it", Given).
4. To show an improvement: the team has decided by consensus to show it ("An improvement the team has not decided to show is not shown"; steward survey decision, Team Management 4; made true by `mgmt:capability/consensus-decision-making`).

## Guarantees

1. An agreed improvement in use, offered for a walk, is shown to the other teams there ("An agreed improvement in use is shown at a kaizen and gemba walk"; `mgmt:journey/mgmt-process-improvement`, stage 4 and outcome).
2. An improvement taken back changes nothing in how the Management Team works until the team adopts it by consensus; no vote or tie-breaker adopts it; it is passed on as a candidate, never as an adopted change ("An improvement taken back from a walk changes nothing until the team adopts it"; `pt:catalog/invariant/consensus-not-voting`; `bss:journey/kaizen-gemba-walk`, stage 4).
3. What the Management Team shows binds no other team: each team decides for itself what to adopt, and a shown improvement is not a standard a team must accept ("What the Management Team shows binds no other team"; domain map, Decisions from review; CLAUDE.md, context-map design rules).
4. No central quality function decides or approves what is shared or adopted ("No central quality function approves what is shared or adopted"; domain map, Decisions from review).
5. *Proposed.* AI only prepares and summarizes (AI may send invitations and settle logistics for a walk a person set up, on Business Support's side; Coaching & Advice 9); showing, observing and talking with other teams are people's work, and no AI output decides what is shown or adopted (graph mode reason, candidate; no scenario).
6. Only an improvement the team decided by consensus to show is shown ("An improvement the team has not decided to show is not shown"; steward survey decision, Team Management 4).
7. A process may be shown, including one that touches reserved authority, but no personnel, investor, legal or deal content is ever shown ("A process touching reserved authority may be shown without its confidential content"; same decision).
8. Only an improvement the team offers here reaches a walk, and the offer states that it is in use; nothing else of the team's process changes is read for a walk ("An offered improvement states that it is in use and starts a walk"; steward survey decision, Coaching & Advice 10).
9. A walk is optional: the team may decline one, and its offer or request starts one (steward survey decision, Coaching & Advice 9; "The team may decline a walk").

## Error behaviour

All codes below are new with this contract, except where marked (exists).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An improvement is offered for a walk and the team has not agreed it or does not have it in use | `mgmt.not-ready.improvement-to-show-not-in-use` | Nothing is shown (precondition 1) | Take it through the team's process improvement and consensus first |
| An improvement is to be taken back and no walk took place | `mgmt.not-ready.no-kaizen-gemba-walk-organized` | Nothing is taken back (precondition 2) | Offer an improvement or ask Team & individual coaching (Business Support) for a walk |
| An improvement taken back is to be put into effect on one member's say or an AI agent's output | `mgmt.declined.improvement-taken-back-not-adopted-by-team` | The way the team works stays as it is (guarantee 2) | Put it to the team's consensus decision |
| The team has not reached consensus on adopting an improvement taken back | `mgmt.declined.consensus-not-reached` (exists) | It is not adopted (guarantee 2) | As that code says |
| A vote or tie-breaker is proposed to adopt an improvement taken back | `mgmt.declined.vote-or-tie-breaker` (exists) | It is not adopted (guarantee 2) | Return to seeking consensus |
| A shown improvement is asked to bind another team, or to be approved by a central quality function | `mgmt.declined.shared-improvement-binds-no-other-team` | Nothing binds the other team (guarantees 3 and 4) | The other team decides for itself; a binding rule goes to Standards |
| *Proposed.* The team's shared or received improvements are asked for and none is recorded | `mgmt.not-found.shared-improvement-not-found` | Nothing changes | Ask again after a walk |
| An improvement is offered for a walk and the team has not decided by consensus to show it | `mgmt.declined.consensus-not-reached` (exists) | Nothing is shown (guarantee 6) | Put the showing to the team's consensus decision |
| What would be shown holds personnel, investor, legal or deal content | `mgmt.not-permitted.confidential-content-in-shared-improvement` (new; open register mgmt-037) | Nothing confidential is shown (guarantee 7) | Remove the confidential content, then offer the process again |
| *Proposed.* An improvement or a walk summary would show an individual member's work | `mgmt.undecided.shared-improvement-shows-member-work` | Open; nothing showing a member's work is shared | Stop and raise the open question (open question 3) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; extended to the Management Team by its domain map): guarantee 2 and the vote code.
- No policy states the Decisions from review rows on process improvement and the walks; guarantees 3 and 4 rest on them directly.

## Related capabilities

Edges to capabilities of `bss:journey/team-process-improvement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/cross-team-improvement-sharing` | triggers | `bss:capability/kaizen-and-gemba-walk-organization` | The team's offer starts a walk organized in Team & individual coaching (guarantees 8 and 9; steward survey decisions, Coaching & Advice 9 and 10). Replaces `requires`; the graph edge is for the steward |
| `mgmt:capability/cross-team-improvement-sharing` | parallel_with | `bss:capability/cross-team-improvement-sharing` | Same stage 4; each team shares its own improvements and takes up others' at the same walk (domain map, Decisions from review) |
| `mgmt:capability/cross-team-improvement-sharing` | requires | `mgmt:capability/consensus-decision-making` | The team decides by consensus which of its improvements are shown (steward survey decision, Team Management 4; guarantee 6). Outside this journey's edges, kept here because the graph holds it |

Outside this journey: `mgmt:capability/cross-team-improvement-sharing` requires `mgmt:capability/team-process-improvement` (precondition 1) and triggers it with an improvement taken back; not reported as edges here, because the Management capability is not used in this journey.

## Links

- Capability entry: [`../capabilities/cross-team-improvement-sharing.md`](../capabilities/cross-team-improvement-sharing.md)
- Specification: [`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team)
- Decisions: Management domain map, Decisions from review: "Who measures and improves the company's own processes, and is there a company-wide quality system?"; "Who organizes the kaizen and gemba walks through which teams share process improvements?"; "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?"
- Capability contracts it follows or feeds: [`common-consensus-decision-making.md`](common-consensus-decision-making.md) (the slot that governs the Management Team's consensus decision-making). [`team-process-improvement.md`](team-process-improvement.md)
- The same capability in other teams: Business Support's and the Technical Team's Cross-team improvement sharing (no contract yet when this was written).
- Cross-domain contracts it relies on: none exists for the row "Kaizen and gemba walks for sharing process improvements between teams" (Project management with Team & individual coaching). The walk is organized in Team & individual coaching, so that side owns what is exposed (open question 6).

## Open questions

1. *Settled (steward survey decision, Team Management 4):* the team by consensus; guarantee 6.
2. *Settled (same decision):* guarantee 7. The error code for confidential content in what would be shown is named (`mgmt.not-permitted.confidential-content-in-shared-improvement`, open register mgmt-037) and is defined in errors.md by the Management steward.
3. Whether what is shown or taken back may show an individual member's work.
4. Settled: Team process improvement has an entry and contract.
5. The graph relates the capability to Project management in each other team; no context-map row carries anything between them directly.
6. No cross-domain contract exists for the walk row; it is Team & individual coaching's to write.
7. Guarantee 5 has no scenario.
