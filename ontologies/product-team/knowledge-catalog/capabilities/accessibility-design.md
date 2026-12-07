---
id: pt:catalog/capability/accessibility-design
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/accessibility-design]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - pt:catalog/policy/team-designs-its-own-product
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
---

# Accessibility design

Designing the interface so that people with disabilities can use the product (graph description).

This is a candidate capability (`props.status: candidate`, `basis: proposal`). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product design & UX**, in the Product Team's **Product Development** domain (`pt:subdomain/product-design-ux`). (A subdomain says where the responsibility lives; it does not act.) The Technical Team's Design systems & UX practices supplies "accessibility practice that teams can adopt" (Technical domain map); it reaches the team on the row "Product design & UX | design methods & systems | Into the Product Team". Whether accessibility practice travels on that row is read from the Technical domain map's wording, not stated in the row.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product designer (`pt:role/product-designer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): "Accessible implementation and automated accessibility checks".

## How it is done

Candidate, from the graph: **mode** AI-assisted, with a deterministic secondary mode; **provider** in-house. Reason given: "Automated checks catch only part of accessibility; a person must judge real usability, and conformance may be required by law (jurisdiction to check)."

## Starts when

- A design of the product's interface is drafted (`pt:journey/feature-delivery`, stage 3, "Design of the user experience").
- The shared design system or accessibility guidance changes, or the interface drifts (`pt:journey/design-system-upkeep`, stage 3, "Accessibility review of the interface").

## Ends when

The Product designer has recorded an accessibility review of the design or interface: what automated checks found, the barriers the designer judged, and whether any barrier stands. *Proposed:* this entry calls that record "the accessibility review".

## Exceptions

Settled by the graph's candidate mode and a recorded decision:

- **A passing automated check is not enough on its own.** Automated checks catch only part of accessibility; a person judges (graph mode reason).
- **The team designs accessibility into its own product**, using the Technical Team's accessibility practice where it helps ([team designs its own product](../policies/team-designs-its-own-product.md)).
- **A known barrier holds the design.** A design with a barrier that stands is not built; the team may record an exception by consensus only where no legal accessibility obligation applies (decided 7 December 2026, Product Development 14).

Not settled; each is an open question:

- Which accessibility requirements bind the product, and so where an exception is possible. This depends on the product's US customers, and on Canadian provinces if it sells there (journey-map gap, `pt:journey/design-system-upkeep`, stage 3). No law is stated here: the RAG holds no source.

## Rules it depends on

- [The team designs its own product, using the Technical Team's design methods where they help](../policies/team-designs-its-own-product.md) (Product Team, draft).
- Legal obligations on accessibility are constraints the team accepts as they are (`CLAUDE.md`, context-map design rules). None is in the catalog or the RAG.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/feature-delivery` | 3, Design of the user experience |
| `pt:journey/design-system-upkeep` | 3, Accessibility review of the interface |
| `pt:journey/help-content-update` | 4, Accessibility check of the content (journey gap: this capability covers the product interface, not help content) |
| `tech:journey/design-and-accessibility-practice-update` | 4 (Technical Team graph; not examined for this draft) |

The specification and contract are written for `pt:journey/feature-delivery`.

## Specification

[`../specifications/accessibility-design.feature`](../specifications/accessibility-design.feature)

## Contract

[`../contracts/accessibility-design.md`](../contracts/accessibility-design.md) (draft)

## Open questions

1. **Binding requirements.** Which accessibility requirements bind the product depends on where its customers are (US states; Canadian provinces), which is not listed. Would change what the review checks against, and whether a standing barrier stops a design. Needs outside evidence (US federal and state, then Canada) and Business Support's Legal advice.
2. **A standing barrier.** Settled on 7 December 2026 (Product Development 14): the barrier holds the design; an exception by team consensus only where no legal accessibility obligation applies.
3. **Help content.** `pt:journey/help-content-update` uses this capability for help content and training, which the graph description does not cover (journey gap).
4. **Accessibility practice row.** The row "design methods & systems" does not name accessibility practice; the Technical domain map places it in the same subdomain.
5. **After release.** Whether accessibility is reviewed again once a feature is in production is not stated.
