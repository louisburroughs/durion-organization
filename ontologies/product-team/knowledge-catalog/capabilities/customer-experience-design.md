---
id: pt:catalog/capability/customer-experience-design
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-experience-design]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts; Product Development, Product design & UX)
  - ontologies/product-team/domain-models/context-map.md (section 2, Customer Experience shared kernel)
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-designs-its-own-product
  - pt:catalog/contract/customer-need-synthesis
  - pt:catalog/contract/consensus-decision-making
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 13)
---

# Customer experience design

Designing the intended experience of a customer across onboarding, support, account reviews and renewal, and keeping a plan for improving it (graph description).

## Where it sits

Subdomain **Customer success & accounts**, in the Product Team's **Customer Experience** domain (`pt:subdomain/customer-success-accounts`): "Keeping customers successful, renewals and expansion" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The Customer Experience domain is a shared kernel (context map, section 2: "Customer, account, request, feedback"), so the design passes to the other subdomains of the domain without a context-map row. The graph relates the capability to:

- **Customer feedback & discovery** (same domain): "source of the customer needs and signals the design responds to".
- **Customer support** (same domain): "delivery of the support part of the designed experience".
- **Customer onboarding & education** (same domain): "delivery of the onboarding and education part of the designed experience".
- **Product design & UX** (Product Development domain): "consistency of the in-product experience with the customer experience". No context-map row joins Customer success & accounts and Product design & UX (open question 2).

## Roles

- **Accountable:** Customer success partner (`pt:role/customer-success-partner`).
- **Contributing:** Customer insight steward (`pt:role/customer-insight-steward`), "Customer needs and signals the design responds to"; Product designer (`pt:role/product-designer`), "Consistency of the in-product experience with the customer experience"; Onboarding specialist (`pt:role/onboarding-specialist`), "Onboarding part of the designed experience".
- Named on journey stages: Consensus facilitator (`pt:role/consensus-facilitator`), on the team's agreement of the design and plan (`pt:journey/customer-experience-design`, stage 4, through Consensus decision-making).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **mode** AI-assisted; **provider** in-house. Reason given: "Designing the intended experience and its improvement plan is a judgement the team agrees by consensus, with AI drafting and analysing."

## Starts when

- The team sets out or revisits the customer experience its product offers (trigger of `pt:journey/customer-experience-design`), after stated customer needs and support measures are gathered (stage 1).
- The product's design system or interface has been updated and reviewed, and is to be aligned with the customer experience (`pt:journey/design-system-upkeep`, stage 4, "Alignment with the customer experience", after stages 2 and 3).

## Ends when

- A customer experience design and improvement plan the team has agreed by consensus is available to Customer support, Customer onboarding & education and Customer success & accounts to deliver (outcome of `pt:journey/customer-experience-design`).
- Or, in `pt:journey/design-system-upkeep`, the alignment of the interface change with the agreed customer experience design has been recorded, and the change goes on to rollout (stage 5).

## Exceptions

Settled by a recorded rule:

- **A draft is not the team's design.** A design or improvement plan stands as the team's only once the team has agreed it by consensus; there is no vote and no tie-breaker ([consensus, not voting](../invariants/consensus-not-voting.md); graph mode reason).
- **The product's interface is designed in Product design & UX.** Aligning with the customer experience does not design or change the product's interface or its design system; that sits in Product design & UX ([the team designs its own product](../policies/team-designs-its-own-product.md), statement 1).

- **A clash is settled by the team's consensus.** A design-system change reaches engineering after accessibility review, usability testing and alignment; a clash with the agreed customer experience is settled by team consensus (steward survey, Product Development 13).
- **With no agreed customer experience design, the alignment is recorded as not applicable** (Product Development 13).

Not settled; each is an open question:

- Which side changes on a clash, and whether rollout waits while the team reaches consensus.
- What a customer experience design and an improvement plan must contain, and how often the team revisits them.

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft): the design and plan are a collective decision.
- [The team designs its own product](../policies/team-designs-its-own-product.md) (Product Team, draft): the in-product experience is designed in Product design & UX.
- That AI drafts and analyses and people agree rests on the graph's candidate mode only; no catalog rule states it.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/customer-experience-design` | 2, Design of the end-to-end customer experience |
| `pt:journey/customer-experience-design` | 3, Alignment with the in-product experience |
| `pt:journey/design-system-upkeep` | 4, Alignment with the customer experience |

The specification and contract are written for `pt:journey/design-system-upkeep` and cover the design itself, on which the alignment depends.

## Specification

[`../specifications/customer-experience-design.feature`](../specifications/customer-experience-design.feature)

## Contract

[`../contracts/customer-experience-design.md`](../contracts/customer-experience-design.md) (draft)

## Open questions

1. **Misalignment.** Partly settled (Product Development 13): the team settles a clash by consensus. Still open: which side changes, and whether rollout (`pt:journey/design-system-upkeep`, stage 5) waits meanwhile. It would change the journey's stage 4 outcome.
2. **No row to Product design & UX.** No context-map row carries the in-product experience to Customer success & accounts, or the alignment back, although the graph and both journeys join them.
3. **No agreed design.** Settled (Product Development 13): the alignment is recorded as not applicable.
4. **Content and cadence.** What a customer experience design and an improvement plan contain, and how often they are revisited. *Proposed:* the design names, by stage of the customer's life (onboarding, support, account reviews, renewal), the experience intended and the stated needs it answers; the plan lists the improvements the team has agreed.
5. **Accessibility.** Which accessibility requirements bind the product is not decided (journey-map gap, `pt:journey/design-system-upkeep`, stage 3); this entry claims no conformance.
6. **Putting the design to the team.** No context-map row runs from Customer success & accounts to Consensus decisions & escalation; the journey uses Consensus decision-making at stage 4.
