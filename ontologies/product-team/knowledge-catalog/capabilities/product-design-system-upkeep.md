---
id: pt:catalog/capability/product-design-system-upkeep
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/product-design-system-upkeep]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, mode, mode reason, owner and contributing role; pt:journey/design-system-upkeep)
  - ontologies/product-team/domain-models/domain-map.md (Product design & UX; Decisions from review, "Who covers design and user experience?")
  - ontologies/product-team/domain-models/context-map.md (Subdomain connections, "Product design & UX | Product engineering | designs"; Technical Team, "Product design & UX | design methods & systems | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Keeping the product's design system and accessibility current, stage 2)
  - ontologies/technical/domain-models/domain-map.md (Design systems & UX practices)
  - ontologies/technical/domain-models/journey-map.md (Design system release and adoption, stages 1 and 3)
  - pt:catalog/policy/team-designs-its-own-product
  - tech:catalog/capability/design-system-maintenance
  - tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 13)
---

# Product design system upkeep

Keeping the product's own design system of components, patterns and styles current and consistent (graph description).

This is a candidate capability (`props.status: candidate`, `basis: map`). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product design & UX**, in the Product Team's **Product Development** domain (`pt:subdomain/product-design-ux`): "Designing the product's user experience and interface, and keeping the product's own design system, using the Technical Team's design methods where they help" (Product Team domain map). A subdomain says where the responsibility lives; it does not act.

The graph relates the capability to the Technical Team's **Design systems & UX practices** as the "source of reusable design systems". Released shared design systems reach the team on the row "Product design & UX | design methods & systems | Into the Product Team" (Product Team context map), realized by the Technical Team's cross-domain contract [`design-systems-ux-practices-to-product-design-ux-design-methods-systems`](../../../technical/knowledge-catalog/contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md), whose "A design system" row is still open there. Inside the domain, the updated design system goes to **Product engineering** on the row "Product design & UX | Product engineering | designs".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product designer (`pt:role/product-designer`), who approves each change "because it alters the whole product's look" (graph mode reason).
- **Contributing:** Product engineer (`pt:role/product-engineer`): "Implementation of design-system components in the product".
- **Named in a journey stage, not on the capability:** Design system steward (`tech:role/design-system-steward`), beside the Product designer in stage 1 of `pt:journey/design-system-upkeep` (intake of shared changes); the Product engineer beside the Product designer in stage 2.

## How it is done

Candidate, from the graph: **mode** AI-led and human-approved, with a deterministic secondary mode; **provider** in-house. Reason given: "AI can update components and find inconsistencies; a role approves each change because it alters the whole product's look."

## Starts when

The trigger of `pt:journey/design-system-upkeep`: the shared design system or accessibility guidance changes, or the product's interface drifts. In stage 2, "Update of the product's design system", the team updates its own design system after taking in shared changes at stage 1. *Proposed:* this entry calls what is prepared "a drafted design system change" (the product's), and a mismatch that checks find "a design system inconsistency".

## Ends when

Either a change the Product designer approved with the Product engineer is current in the product's design system and, once its accessibility review, usability testing and alignment with the customer experience are done, becomes planned work through Work planning in Project management for Product engineering to implement (journey stage 5, "Rollout in the product", sits in Product engineering and DevOps, not here; decided 7 December 2026, Product Development 13); or the drafted change is not approved and the product's design system stays as it was.

## Exceptions

Settled by a recorded decision or the graph's candidate mode:

- **Not approved, not current.** A change the Product designer has not approved does not become part of the product's design system; AI drafts changes and finds inconsistencies and approves none (graph mode reason).
- **Adopting a shared design system is the team's choice.** The Technical Team supplies reusable design systems; the team adopts them where they help, with no Technical Team approval asked for, and the Technical Team does not change the product's design system ([team designs its own product](../policies/team-designs-its-own-product.md); Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?").
- **Rollout is not done here.** Implementing and deploying the change sit in Product engineering and DevOps (journey stage 5; context-map row "designs").
- **Two approvers and three checks.** The Product designer approves with the Product engineer; the change reaches engineering after accessibility review, usability testing and alignment, as planned work through Work planning; a clash with the agreed customer experience is settled by team consensus, and with none agreed alignment is recorded as not applicable (Product Development 13; needs agreement from `pt-customer-experience` and `pt-management`).

Not settled; each is an open question:

- Which accessibility requirements a change must meet (Open questions 3).
- Handing proven patterns back to the Technical Team and aligning with Customer success & accounts (Open questions 4 and 5).

## Rules it depends on

- [The team designs its own product, using the Technical Team's design methods where they help](../policies/team-designs-its-own-product.md) (Product Team, draft): statements 1 to 3.
- Recorded, not yet a catalog entry: interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (`CLAUDE.md`, context-map design rules); only approved standards bind a team (Technical domain map, Decisions from review, "Who approves technical standards?"). No standard on design is written.
- Legal obligations on accessibility are constraints the team accepts as they are; none is in the catalog or the RAG.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/design-system-upkeep` | 2, Update of the product's design system |
| `tech:journey/design-system-release-and-adoption` | 1, Collection of proven design patterns; 3, Adoption in a product's own design (Technical Team graph; not examined for this draft) |

The specification and contract are written for `pt:journey/design-system-upkeep`.

## Specification

[`../specifications/product-design-system-upkeep.feature`](../specifications/product-design-system-upkeep.feature)

## Contract

[`../contracts/product-design-system-upkeep.md`](../contracts/product-design-system-upkeep.md) (draft)

## Personal data

None is needed. A design system holds components, patterns and styles, not records of people.

## Open questions

1. **Shared release row.** The Technical Team's cross-domain contract for "design methods & systems" lists "A design system" as open; this capability takes in a released version on the strength of the context-map row and the Technical capability contract only.
2. **Who approves.** The graph makes the Product designer accountable and says "a role approves each change"; stage 2 also names the Product engineer. Settled on 7 December 2026 (Product Development 13): the Product designer approves with the Product engineer.
3. **Accessibility.** Which accessibility requirements bind the product depends on where its customers are (US states, not listed; Canadian provinces if it sells there); the RAG holds no source. No conformance is claimed here (journey gap, stage 3).
4. **Proven patterns back to the Technical Team.** `tech:journey/design-system-release-and-adoption`, stage 1, collects proven patterns with this capability; no context-map row carries patterns from Product design & UX to Design systems & UX practices (the row runs one way, into the team).
5. **Alignment with the customer experience.** Stage 4 aligns the design system with the customer experience (Customer success & accounts, Customer Experience domain); no context-map row joins Product design & UX to that subdomain. The decision of 7 December 2026 (Product Development 13) makes alignment a condition before engineering, so the row is now needed.
6. **Undoing a change.** Withdrawing a change that is already current, and what Product engineering is told, is not recorded.
7. **Role question, parked:** who holds the Product designer role is a role question for the Management domain map's open questions.
