---
id: pt:catalog/contract/cross-team-improvement-sharing
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/cross-team-improvement-sharing
graph_nodes: [pt:capability/cross-team-improvement-sharing]
sources:
  - pt:catalog/capability/cross-team-improvement-sharing
  - pt:catalog/specification/cross-team-improvement-sharing
  - pt:catalog/contract/team-process-improvement
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/capability/innovation-sharing
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 13)
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Cross-team improvement sharing: capability contract

Promises the Product Team's members that, at the kaizen and gemba walks Business Support organizes, the team offers to show only process changes it has agreed; that what it brings back from other teams is captured and put to the team's own decision on what to adopt; and that no lesson changes how the team works, and no other team's choice binds it, until the team itself agrees. It sits in **Project management** (Product Team, Management domain). Written for `bss:journey/kaizen-gemba-walk`, stage 3; the use in `pt:journey/team-process-improvement` (stage 4) is covered because the same capability carries it. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed process change | A change to how the team works that the team agreed by consensus | Project management (`pt:capability/team-process-improvement`, guarantee 4) | no | to offer something to show |
| A walk organized for the teams | That a walk is due, and its plan | Team & individual coaching, Business Support Team (`bss:capability/kaizen-and-gemba-walk-organization`; context-map row "Kaizen and gemba walks for sharing process improvements between teams", Two-way) | no | to take part |
| Another team's improvement seen at a walk | A process improvement another team showed | The walk (Team & individual coaching, Business Support Team; the other teams' Project management) | *Proposed:* Open (open question 2) | to bring a lesson back |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| An improvement offered to show | An agreed process change the team offers at a walk, *Proposed:* with material an AI agent may help prepare | Team & individual coaching, Business Support Team (Improvement walk host), by the context-map row above | *Proposed:* Open (open question 2) |
| A lesson brought back from a walk | What the team saw of another team's improvement, captured for the team | Consensus decisions & escalation (Consensus facilitator), for the team's decision on what to adopt | no |

## Preconditions

1. To offer something to show: the team has agreed the process change by consensus (`pt:catalog/contract/team-process-improvement`, guarantee 2; scenario "The team shows only process changes it has agreed").
2. To take part: a walk has been organized in Team & individual coaching (domain map, Decisions from review; scenario "The team takes part in walks and organizes none").
3. What is offered is a process improvement, not a product or technical innovation (graph relation to Local innovation; scenario "Product and technical innovations go to Innovation sharing, not to a walk").
4. *Proposed.* What may be shown is defined where the real work touches customer data, personal data or confidential product material. Open: nothing defines it (open question 2).

## Guarantees

1. Only process changes the team has agreed by consensus are offered as the team's improvements (scenario 1).
2. The team organizes no walk; walks are organized in Team & individual coaching (scenario 2; domain map, Decisions from review).
3. A lesson brought back is put to the team's own decision on what to adopt, by consensus, and changes nothing in how the team works until then (scenario 3; walk journey stage 4; `pt:catalog/invariant/consensus-not-voting`).
4. The team's decision on what to adopt binds no other team, and no other team or central quality function decides it for the team (scenario 4; walk journey outcome and stage 4 gap; domain map, "There is no central quality function").
5. A product or technical innovation is not shared as a process improvement; it is pointed to Innovation sharing (scenario 5; graph relation to Local innovation).
6. An agreed change is offered to show without a further consensus decision; a lesson the team adopts is adopted by the team's consensus, which is that agreement (scenario "Offering to show an agreed change needs no further consensus"; steward survey, Management 6).
7. Coaching content offered for a walk is declined by the team's side and never shown (scenario "The team declines coaching content offered for a walk"; steward survey, Management 13).

## Error behaviour

Codes with the prefix `pt` are in the Product Team's [`errors.md`](errors.md). All codes below are new with this contract. The earlier row for `pt.undecided.what-team-shows-at-walk` was removed by the steward survey decision Management 6 (7 December 2026): offering to show an agreed change needs no consensus of its own.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is offered to show and the team has not agreed it | `pt.not-ready.process-change-not-agreed-to-show` | Nothing is offered (guarantee 1) | Take the change through Team process improvement and the team's consensus first |
| The team is to take part and no walk has been organized | `pt.not-ready.no-walk-organized` | Nothing is offered or captured (guarantee 2) | Offer the improvement to show; the walk is organized in Team & individual coaching |
| A lesson brought back is to change how the team works without the team's decision | `pt.declined.walk-lesson-not-adopted-by-team` | How the team works is unchanged (guarantee 3) | Put the lesson to the team's consensus decision |
| The capability is asked to organize a walk, to decide what another team adopts, to have its adoption decided outside the team, or to share a product or technical innovation | `pt.declined.outside-cross-team-improvement-sharing` | Nothing of these is done (guarantees 2, 4 and 5) | Team & individual coaching for a walk; the other team; Consensus decision-making; Innovation sharing |
| Material offered for a walk holds coaching content | `pt.declined.coaching-content-not-shown-at-walk` (steward survey, Management 13) | Nothing of it is shown (guarantee 7) | Remove the coaching content; it stays behind the confidentiality wall |
| *Proposed.* Material to show touches customer data, personal data or confidential product material, and what may be shown is not defined | `pt.undecided.walk-material-confidentiality` | Nothing of it is shown | Stop and raise the open question (open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 1, guarantees 1 and 3.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches what the team keeps of the walks; no period is set.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 7 (steward survey, Management 13).
- Guarantee 6 rests on the steward survey decision Management 6; no policy states it yet.
- Domain map, Decisions from review ("Each team improves its own processes ... There is no central quality function"; walks organized in Team & individual coaching): guarantees 2 and 4; no catalog rule entry.

## Related capabilities

Edges to capabilities of `bss:journey/kaizen-gemba-walk` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/cross-team-improvement-sharing` | requires | `pt:capability/team-process-improvement` | Precondition 1: the team offers only process changes it agreed there |
| `pt:capability/cross-team-improvement-sharing` | triggers | `bss:capability/kaizen-and-gemba-walk-organization` | A team's offer or request starts a walk, and only what a team offers here reaches a walk (Business Support steward survey, Coaching & Advice 9 and 10). Replaces the earlier `requires`; precondition 2 (the team takes part only in a walk organized there) still holds for taking part |
| `pt:capability/cross-team-improvement-sharing` | precedes | `pt:capability/consensus-decision-making` | Stage 3 before stage 4: a lesson brought back goes to the team's decision on what to adopt (guarantee 3). Not `triggers`: no source says every lesson must be decided |
| `pt:capability/cross-team-improvement-sharing` | parallel_with | `bss:capability/cross-team-improvement-sharing` | Same stage; each team takes part for itself |
| `pt:capability/cross-team-improvement-sharing` | parallel_with | `tech:capability/cross-team-improvement-sharing` | Same stage; same reason |
| `pt:capability/cross-team-improvement-sharing` | parallel_with | `mgmt:capability/cross-team-improvement-sharing` | Same stage; same reason |

## Links

- Capability entry: [`../capabilities/cross-team-improvement-sharing.md`](../capabilities/cross-team-improvement-sharing.md)
- Specification: [`../specifications/cross-team-improvement-sharing.feature`](../specifications/cross-team-improvement-sharing.feature)
- Rules: [Consensus, never voting](../invariants/consensus-not-voting.md); [Retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review: "Who measures and improves the company's own processes, and is there a company-wide quality system?"; "Who organizes the kaizen and gemba walks through which teams share process improvements?".
- Capability contracts it follows or feeds: [`team-process-improvement.md`](team-process-improvement.md), [`consensus-decision-making.md`](consensus-decision-making.md).
- Cross-domain contracts it relies on: none exists yet for the row "Kaizen and gemba walks for sharing process improvements between teams" (Project management and Team & individual coaching, Two-way). Business Support's side organizes the walks and owns what the row mainly exposes; none was written here (open question 3).

## Open questions

1. Settled; no longer open: any agreed change may be offered to show without a further consensus (guarantee 6; steward survey, Management 6).
2. What may be shown at a walk when the real work touches customer data, personal data or confidential product material, and which Business Support security or privacy policy governs it. Settled for coaching content: never shown (guarantee 7; steward survey, Management 13).
3. No cross-domain contract for the walk row; which side writes it.
4. Whether taking part in a walk is expected of every team or is the team's choice.
5. Where what the team brings back is kept, and for how long.
