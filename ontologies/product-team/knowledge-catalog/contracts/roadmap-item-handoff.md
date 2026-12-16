---
id: pt:catalog/contract/roadmap-item-handoff
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/roadmap-item-handoff
graph_nodes: [pt:capability/roadmap-item-handoff]
sources:
  - pt:catalog/capability/roadmap-item-handoff
  - pt:catalog/specification/roadmap-item-handoff
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/team-decision-record
  - pt:catalog/contract/work-planning
  - pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-55)
---

# Roadmap item handoff: capability contract

Promises a Product Team, and Project management in particular, that only items of the roadmap the team agreed by consensus are handed on to be planned, each confirmed by the Roadmap steward as saying what the team meant, and that handing off changes no roadmap and plans no work. Written for `pt:journey/roadmap-cycle`, stage 8 ("Handoff of roadmap items to planning"). It sits in **Product roadmap & improvement** (Product Team, Product Evolution). The roles named are accepted (approval round 4a); the name "drafted roadmap item" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed roadmap | The order of improvements the team agreed by consensus | Product roadmap & improvement (`pt:catalog/contract/roadmap-prioritization`, output "The agreed roadmap"; the decision is held in the team decision record) | no | always |
| The confirmation or the decline | That the Roadmap steward confirms a drafted item says what the team meant; *Proposed:* or declines it | Roadmap steward | no | always, before an item is handed on |
| The intended result | The measurable result the item is meant to achieve, in five parts: one named measure and its source; its baseline at hand-off; the target; when it is checked; and no personal data (aggregates only) (third open register P-55, pt3-060, 10 December 2026; draft) | Product roadmap & improvement (Roadmap steward; Product Evolution 18) | no (aggregates only, P-55) | always, before an item is handed on |
| A binding date | The date by which an imposed change must be in place, where it has one | The source of the imposed change (the Management Team's standards or cross-team change, the Technical Team's model provider watch), through Roadmap prioritization (Product Evolution 3) | no | when the item is an imposed change that is not a declared mandatory change |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted roadmap item | An agreed improvement written up as an item to plan, not yet confirmed | Roadmap steward, to confirm or decline | no |
| Roadmap items | Agreed improvements, defined and confirmed, each with its measurable intended result and, for an imposed change, any binding date, to be planned into work | Project management; Work coordinator (row "roadmap items"; [cross-domain contract](product-roadmap-improvement-to-project-management-roadmap-items.md)) | *Proposed:* no (*Proposed*: an item names an improvement, not a customer or a member) |
| The intended result | What the item is meant to achieve, for the later review | Improvement outcome review (same subdomain; Product Evolution 18) | no |

What a defined item holds beyond its intended result and any binding date is Open (open question 1).

## Preconditions

1. The team has agreed its roadmap by consensus, and the item to be defined is in it (scenarios "Confirmed roadmap items are handed to Project management" and "Only items of the agreed roadmap are handed on"; made true by `pt:capability/roadmap-prioritization`, guarantee 1 of its contract; `pt:catalog/invariant/consensus-not-voting`).
2. *Proposed.* To confirm or decline: a drafted roadmap item exists (scenarios "A drafted roadmap item is not handed on until it is confirmed" and "A declined drafted item is not handed on").
3. *Proposed.* To hand on: the Roadmap steward has confirmed the item (scenario "A drafted roadmap item is not handed on until it is confirmed"; graph mode reason).
4. To hand on: the item states a measurable intended result (scenario "An item is handed on only with a measurable intended result"; Product Evolution 18), in the five parts P-55 sets (scenario "An intended result states its five parts"; third open register P-55).

## Guarantees

1. Once confirmed, roadmap items are handed to Project management to be planned into work ("Confirmed roadmap items are handed to Project management"; context map, "Roadmap items are planned into work").
2. *Proposed.* A drafted item that is not confirmed, or that the Roadmap steward declined, is never handed on ("A drafted roadmap item is not handed on until it is confirmed"; "A declined drafted item is not handed on").
3. Nothing that is not in the agreed roadmap is handed on as a roadmap item ("Only items of the agreed roadmap are handed on").
4. Handing off adds, drops, reorders or changes the meaning of nothing in the agreed roadmap ("Handing off changes no roadmap and plans no work"; invariant; context map, "The roadmap is a collective decision").
5. Handing off plans no work and matches no work to a member; that sits in Project management ("Handing off changes no roadmap and plans no work"; domain map, Project management; `pt:catalog/contract/work-planning`).

6. Every item handed on states a measurable intended result, which Improvement outcome review later compares against ("An item is handed on only with a measurable intended result"; Product Evolution 18). It names one measure and its source, the baseline at hand-off, the target and when it is checked, and holds no personal data ("An intended result states its five parts"; P-55).
7. An imposed change that is not a declared mandatory change is handed on here as a roadmap item with any binding date it carries; a declared mandatory change goes to Mandatory change planning instead ("An imposed change is handed on with its binding date"; Product Evolution 3).

It promises nothing about what else an item holds, or what becomes of items already handed on when a new order is agreed (open questions 1 and 2).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new and proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Items are to be defined or handed on and the team has not reached consensus on the roadmap (precondition 1) | `pt.not-ready.roadmap-order-not-agreed` (exists) | Nothing is handed on (guarantee 3) | Take the prioritization proposal to the team's consensus decision |
| Items are to be defined and the product has no agreed roadmap | `pt.not-found.roadmap-not-found` (exists) | Nothing is drafted or handed on | Have a roadmap prioritized and agreed |
| An improvement not in the agreed roadmap is put forward to be handed on (precondition 1) | `pt.declined.item-not-in-agreed-roadmap` | It is not handed on (guarantee 3) | Take it to Roadmap prioritization |
| *Proposed.* A drafted item is to be confirmed or declined and none exists (precondition 2) | `pt.not-found.roadmap-item-draft-not-found` | Nothing is confirmed or declined | Have the item drafted |
| *Proposed.* A drafted item is to be handed on before it is confirmed (precondition 3) | `pt.not-ready.roadmap-item-not-confirmed` | It is not handed on (guarantee 2) | Put the draft to the Roadmap steward |
| *Proposed.* The Roadmap steward declined the drafted item | `pt.declined.roadmap-item-draft-not-accepted` | The draft does not stand and is not handed on (guarantee 2). What else follows is Open (open question 3) | Change the draft and propose it again |
| Defining an item is used to add, drop, reorder or change the meaning of anything in the agreed roadmap | `pt.not-permitted.handoff-changes-no-roadmap` | The agreed roadmap is unchanged (guarantee 4) | Take the change to Roadmap prioritization and the team's consensus decision |
| *Proposed.* Handed-on roadmap items are looked for and none exist | `pt.not-found.roadmap-item-not-found` | Nothing is returned | Have the items defined and handed on |
| An item is to be handed on and states no measurable intended result, or one that lacks any of P-55's five parts (precondition 4) | `pt.not-ready.intended-result-not-stated` (exists; meaning to widen, P-55) | It is not handed on (guarantee 6) | Have the Roadmap steward state the intended result in its five parts |
| A declared mandatory change is put forward to be handed on as a roadmap item | `pt.declined.declared-mandatory-change-not-a-roadmap-item` (Product Evolution 3) | It is not handed on here (guarantee 7) | Take it to Mandatory change planning |
| *Proposed.* It must be said what else a defined item holds | `pt.undecided.roadmap-item-content-not-defined` | Open; no content beyond the intended result and any binding date is required on an assumption | Stop and raise the open question (open question 1) |
| *Proposed.* The team agrees a new order after items were handed on, and it must be said what becomes of them | `pt.undecided.handed-off-item-after-new-order` | Open; no handed-on item or planned work is dropped on an assumption | Stop and raise the open question (open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 1, guarantees 3 and 4, and the `not-permitted` row.
- Guarantee 5 rests on the domain map's wording of Project management, not on a catalog rule. Guarantee 2 and precondition 3 rest on the graph's candidate mode.

## Related capabilities

Edges in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/roadmap-item-handoff` | requires | `pt:capability/roadmap-prioritization` | Precondition 1: the agreed roadmap is that capability's output (its contract, guarantee 1) |
| `pt:capability/team-decision-record` | precedes | `pt:capability/roadmap-item-handoff` | Stage 7 before stage 8. Mere order: the agreed roadmap reaches this capability through Roadmap prioritization |
| `pt:capability/work-planning` | requires | `pt:capability/roadmap-item-handoff` | Work planning's precondition 1 and input "The roadmap items to plan" are this capability's output |
| `pt:capability/roadmap-item-handoff` | precedes | `pt:capability/feedback-loop-closure` | Stage 8 before stage 9. Mere order: no source shows closing the loop uses the handed-on items |
| `pt:capability/roadmap-item-handoff` | precedes | `pt:capability/catalog-change-control` | Product Team journey map, Delivering a product feature. Stage 1 before stage 2; order only |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/roadmap-item-handoff` | Product launch coordination contract; journey stage 1. Its precondition 1: what is released and when comes only from a confirmed, handed-on roadmap item |
| `pt:capability/improvement-outcome-review` | requires | `pt:capability/roadmap-item-handoff` | Product Evolution 18. Every roadmap item states a measurable intended result when handed on; the review compares against it |

## Links

- Capability entry: [`../capabilities/roadmap-item-handoff.md`](../capabilities/roadmap-item-handoff.md)
- Specification: [`../specifications/roadmap-item-handoff.feature`](../specifications/roadmap-item-handoff.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: decisions from the steward survey, Product Evolution 3 and 18; third open register P-55 (pt3-060)
- Capability contracts it meets: [`roadmap-prioritization.md`](roadmap-prioritization.md); [`work-planning.md`](work-planning.md).
- Cross-domain contracts: [`product-roadmap-improvement-to-project-management-roadmap-items.md`](product-roadmap-improvement-to-project-management-roadmap-items.md) (written with this contract; Product roadmap & improvement owns it).

## Open questions

For the steward:

1. **What a defined roadmap item holds** beyond its measurable intended result (settled, Product Evolution 18) and, for an imposed change, its binding date (settled, Product Evolution 3) (glossary, "Roadmap item"). *Settled (third open register P-55, pt3-060, 10 December 2026):* the form of the intended result is five parts (one named measure and its source, baseline at hand-off, target, when it is checked, no personal data).

Parked:

2. What becomes of items already handed on, and of work planned from them, when the team agrees a new order.
3. What follows when a drafted item cannot be made to say what the team meant: whether it goes back to the team's consensus.
4. Whether a scope question found while defining an item is taken to Scope change initiation, and whether the item is held meanwhile.
5. What the stages that "update the roadmap" with this capability mean (`pt:journey/product-scope-change`, 6; `pt:journey/compliant-path-redesign`, 5).
