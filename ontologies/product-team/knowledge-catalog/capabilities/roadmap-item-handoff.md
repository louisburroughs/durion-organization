---
id: pt:catalog/capability/roadmap-item-handoff
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/roadmap-item-handoff]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/team-decision-record
  - pt:catalog/contract/work-planning
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18)
---

# Roadmap item handoff

Turning agreed roadmap items into defined items the team can plan into work (graph description). In the journey *Agreeing the product roadmap* (`pt:journey/roadmap-cycle`) it is stage 8, "Handoff of roadmap items to planning", beside Work planning: the journey's outcome is "an agreed, ordered roadmap ... with its items handed to project management".

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product roadmap & improvement** (`pt:subdomain/product-roadmap-improvement`), in the Product Team's **Product Evolution** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Project management** (Product Team, Management domain), "destination of roadmap items to plan". The context map carries it: "Product roadmap & improvement | Project management | roadmap items | Roadmap items are planned into work". The link crosses a domain boundary inside the team, so only an agreed message crosses: [`product-roadmap-improvement-to-project-management-roadmap-items`](../contracts/product-roadmap-improvement-to-project-management-roadmap-items.md) (written with this entry).

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Roadmap steward (`pt:role/roadmap-steward`), "without authority over members or the final decision".
- **Contributing:** Work coordinator (`pt:role/work-coordinator`): "Translation of handed-off roadmap items into planned work".
- **In `pt:journey/roadmap-cycle`, stage 8:** Roadmap steward and Work coordinator.

## How it is done

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can draft defined items from agreed roadmap entries; a role holder confirms each item says what the team meant."

*Proposed* (shape only): a **drafted roadmap item** (an item as drafted, not yet confirmed) and a **roadmap item** (glossary: "One improvement in the team's agreed roadmap, handed on from Product roadmap & improvement to Project management to be planned into work"), which is handed on only once the Roadmap steward has confirmed it.

## Starts when

- The team has agreed its roadmap by consensus and recorded the decision (`pt:journey/roadmap-cycle`, stage 7, Consensus decision-making and Team decision record), and its items are to be planned (stage 8).
- Other journeys bring the capability in at their first or last stage: the team's roadmap changes or a planning period begins (`pt:journey/work-planning-cycle`, 1; `pt:journey/feature-delivery`, 1), a release is to be launched (`pt:journey/product-launch`, 1), a behaviour change goes through the catalog first (`pt:journey/catalog-first-behavior-change`, 1), a scope change, an imposed change or a compliant alternative updates the roadmap (`pt:journey/product-scope-change`, 6; `pt:journey/external-change-into-roadmap`, 5; `pt:journey/compliant-path-redesign`, 5), and the intended result of an item is stated (`pt:journey/improvement-outcome-review`, 1). These were read for triggers only.

## Ends when

- The Roadmap steward has confirmed each defined item and the items have been handed to Project management, where Work planning takes them up (`pt:catalog/contract/work-planning`, precondition 1, input "The roadmap items to plan").
- Or the Roadmap steward has declined a drafted item: it is not handed on.

## Exceptions

Settled by the sources:

- **Only agreed items are handed on.** An item is in the roadmap only once the team has agreed it by consensus ([Consensus, never voting](../invariants/consensus-not-voting.md); `pt:catalog/contract/roadmap-prioritization`, guarantees 1 and 2).
- **A draft is not handed on.** A drafted item goes to Project management only once the Roadmap steward confirms it says what the team meant (graph mode reason, a candidate).
- **Handing off changes no roadmap.** Defining an item adds, drops, reorders or changes the meaning of nothing the team agreed; the roadmap is "a collective decision" (context map, row "team decisions").
- **Handing off plans no work.** Turning roadmap items into planned work, and matching it to members' commitments, sit in Project management (domain map, Project management; `pt:catalog/contract/work-planning`).
- **An item with no measurable intended result.** It is not handed on: every roadmap item states a measurable intended result when handed on, so Improvement outcome review can compare against it (decisions from the steward survey, Product Evolution 18).
- **An imposed change.** One that is not a declared mandatory change is handed on here as a roadmap item with any binding date; a declared mandatory change goes to Mandatory change planning (Product Evolution 3).

Not settled; each is an open question:

- What else a defined item holds. (The form of the intended result is settled: one named measure and its source, baseline at hand-off, target, when it is checked, and no personal data; third open register P-55, pt3-060, 10 December 2026; draft.)
- What happens to items already handed on, and to work planned from them, when the team agrees a new order.
- What follows when a drafted item cannot be made to say what the team meant.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, invariant): only agreed items are handed on; handing off changes no agreed roadmap.
- "The team manages its own projects; there is no project manager role above it" (domain map, Project management). Recorded there; no catalog rule entry.

The confirmation before hand-over is the graph's candidate mode, not a rule.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/roadmap-cycle`, Agreeing the product roadmap | 8, Handoff of roadmap items to planning |
| `pt:journey/improvement-outcome-review`, Reviewing whether an improvement achieved its aim | 1, Statement of the intended result |
| `pt:journey/work-planning-cycle`, Planning and tracking the team's work | 1, Receipt of prioritized roadmap items |
| `pt:journey/feature-delivery`, Delivering a product feature | 1, Intake of the planned work |
| `pt:journey/product-launch`, Launching a product or major release to market | 1, Intake of what is released and when |
| `pt:journey/catalog-first-behavior-change`, Changing product behavior through the catalog first | 1, Receipt of the roadmap item |
| `pt:journey/product-scope-change`, Changing the product's scope | 6, Update of the roadmap |
| `pt:journey/external-change-into-roadmap`, Taking an imposed change into the roadmap | 5, Planning of the change |
| `pt:journey/compliant-path-redesign`, Finding a compliant path for a blocked roadmap item | 5, Update of the roadmap item |

This draft was written for the first row; the others were read for triggers only.

## Specification

[`../specifications/roadmap-item-handoff.feature`](../specifications/roadmap-item-handoff.feature)

## Contract

[`../contracts/roadmap-item-handoff.md`](../contracts/roadmap-item-handoff.md) (draft). Cross-domain contract for the row "roadmap items": [`../contracts/product-roadmap-improvement-to-project-management-roadmap-items.md`](../contracts/product-roadmap-improvement-to-project-management-roadmap-items.md) (draft).

## Personal data

*Proposed:* a roadmap item names an improvement, not a customer or a member. Nothing is stored in this repository.

## Open questions

1. **What a defined roadmap item holds** (glossary: "What an item holds is not recorded"). *Partly settled:* it states a measurable intended result (Product Evolution 18) and, for an imposed change, any binding date (Product Evolution 3). The form of the intended result is settled by P-55 (third open register, pt3-060): five parts, as in Exceptions. Anything else an item holds is not recorded; the glossary entry and the gap on stage 1 of `pt:journey/improvement-outcome-review` still state the old position (for the steward).
2. **Items already handed on when the team agrees a new order**: whether they are withdrawn, changed or left to planning, and what becomes of work planned from them.
3. **A drafted item that cannot be made to say what the team meant**: whether it goes back to the team's consensus, and how.
4. **Whether a scope question found while defining an item** is taken to Scope change initiation, and whether the item is held meanwhile.
5. **Several journeys use this capability to "update" the roadmap** (`pt:journey/product-scope-change`, 6; `pt:journey/compliant-path-redesign`, 5). Updating the roadmap is not in the graph's description; the roadmap changes only by consensus through Roadmap prioritization. Whether those stages mean the hand-on of changed items is not recorded.
6. **Role question, parked:** who holds the Roadmap steward role is for the Management domain map's open questions.
