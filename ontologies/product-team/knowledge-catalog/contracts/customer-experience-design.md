---
id: pt:catalog/contract/customer-experience-design
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-experience-design
graph_nodes: [pt:capability/customer-experience-design]
sources:
  - pt:catalog/capability/customer-experience-design
  - pt:catalog/specification/customer-experience-design
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-designs-its-own-product
  - pt:catalog/contract/customer-need-synthesis
  - pt:catalog/contract/consensus-decision-making
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 13)
---

# Customer experience design: capability contract

Promises the team that a customer experience design and improvement plan stand as the team's only once agreed by consensus, that an agreed design is available to the subdomains that deliver it, and that an interface change is aligned with it on the record. Written for `pt:journey/design-system-upkeep`, stage 4, and covering the design itself (`pt:journey/customer-experience-design`, stages 2 and 3). Sits in **Customer success & accounts** (`pt:subdomain/customer-success-accounts`). The name "the alignment" is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Stated customer needs | Needs stated from feedback and discovery, naming no person | Customer feedback & discovery (Customer need synthesis; same domain) | no | when held |
| Support performance measures | How support is performing | Customer support (Support performance measurement; same domain) | no | when held |
| The team's consensus decision on the design and plan | That the team has agreed the design and improvement plan | Consensus decisions & escalation (Consensus decision-making) | no | always, to record a design as agreed |
| The interface change | The update to the product's design system or interface, as reviewed for accessibility and usability | Product design & UX (Product design system upkeep; Accessibility design; Usability testing). Open: no context-map row (open question 2) | no | always, to align |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted customer experience design and improvement plan | The intended experience across onboarding, support, account reviews and renewal, and the improvements proposed | Customer success partner; the team, for agreement | no |
| The agreed customer experience design and improvement plan | The design and plan the team has agreed | Customer support; Customer onboarding & education; Customer success & accounts (same domain) | no |
| The alignment | Whether the interface change fits the agreed customer experience design, and the differences found | Product design & UX (open question 2); Product Development, for rollout | no |

## Preconditions

1. A customer experience design and improvement plan have been drafted, before they are recorded as agreed (scenario "A drafted design does not stand until the team agrees it by consensus").
2. The team has an agreed customer experience design, before an interface change is aligned with it (scenario "An interface change is aligned with the agreed customer experience"). When it has none, the alignment is recorded as not applicable (scenario "With no agreed customer experience design the alignment is not applicable"; steward survey, Product Development 13).
3. The product's design system or interface has been updated, before it is aligned (same scenario; made by `pt:capability/product-design-system-upkeep`).

## Guarantees

1. A drafted design sets out the intended experience across onboarding, support, account reviews and renewal, drawing on the stated needs and support measures held, and is available for the team's agreement (scenario "The design is drafted from stated customer needs and support measures").
2. A design or plan is recorded as agreed only on the team's consensus; a draft is never carried as the team's, and no vote or tie-breaker makes it so (scenario "A drafted design does not stand until the team agrees it by consensus"; invariant).
3. An agreed design and plan are available to Customer support, Customer onboarding & education and Customer success & accounts (scenario "An agreed design is carried into support, onboarding and success").
4. An alignment of an interface change is recorded by the Customer success partner and the Product designer, with any differences found (scenario "An interface change is aligned with the agreed customer experience").
5. It never designs or changes the product's interface or design system; that sits in Product design & UX (same scenario; policy statement 1).
6. *Proposed.* No AI agent records a design as agreed, or records an alignment, with no person present (graph mode and reason). No scenario.
7. A clash between an interface change and the agreed customer experience design is settled by the team's consensus; *Proposed:* the difference stays recorded until then ("A clash with the agreed customer experience is settled by the team's consensus"; steward survey, Product Development 13).
8. With no agreed customer experience design the alignment is recorded as not applicable, and nothing is held back on that account ("With no agreed customer experience design the alignment is not applicable"; Product Development 13).

It promises nothing about what a team's consensus on a clash decides, or whether rollout waits meanwhile (open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A customer experience design is looked for, revised or recorded and none exists | `pt.not-found.customer-experience-design-not-found` | Nothing changes | Have a design drafted |
| A design or plan is to be recorded as agreed, or carried, and the team has not agreed it by consensus | `pt.not-ready.customer-experience-design-not-agreed` | It is not the team's design and is not carried (guarantee 2) | Bring it to the team's consensus decision |
| A vote or tie-breaker is proposed to settle the design | `pt.declined.vote-or-tie-breaker` | The design is not agreed | Return to seeking consensus |
| *Proposed.* The interface change to align is not found | `pt.not-found.design-not-found` | Nothing is aligned | Check which change is meant (Product design system upkeep) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 2 and the errors `pt.not-ready.customer-experience-design-not-agreed` and `pt.declined.vote-or-tie-breaker`.
- `pt:catalog/policy/team-designs-its-own-product`: guarantee 5.
- Guarantee 6 rests on the graph's candidate mode and its reason, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/design-system-upkeep` (and, for consensus, `pt:journey/customer-experience-design`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/customer-experience-design` | requires | `pt:capability/product-design-system-upkeep` | Precondition 3: the alignment needs an updated design system or interface (stage 2) |
| `pt:capability/accessibility-design` | precedes | `pt:capability/customer-experience-design` | Stage 3 before stage 4 |
| `pt:capability/usability-testing` | precedes | `pt:capability/customer-experience-design` | Stage 3 before stage 4 |
| `pt:capability/customer-experience-design` | precedes | `pt:capability/feature-implementation` | Stage 4 before stage 5 (rollout in the product) |
| `pt:capability/customer-experience-design` | requires | `pt:capability/consensus-decision-making` | Guarantee 2: a design is recorded as agreed only on the team's consensus (`pt:journey/customer-experience-design`, stage 4) |

## Links

- Capability entry: [`../capabilities/customer-experience-design.md`](../capabilities/customer-experience-design.md)
- Specification: [`../specifications/customer-experience-design.feature`](../specifications/customer-experience-design.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/team-designs-its-own-product.md`](../policies/team-designs-its-own-product.md)
- Decisions: Product Team domain map, Decisions from review, "Who covers design and user experience?"; steward survey, Product Development 13.
- Cross-domain contracts it relies on: none written; no context-map row joins Customer success & accounts and Product design & UX

## Open questions

1. Partly settled (steward survey, Product Development 13): a clash is settled by the team's consensus. Still open: which side changes, and whether rollout waits meanwhile.
2. No context-map row carries the interface change from Product design & UX to Customer success & accounts, or the alignment back.
3. Settled (Product Development 13): with no agreed customer experience design the alignment is recorded as not applicable.
4. What a customer experience design and an improvement plan contain, and how often they are revisited.
5. No context-map row runs from Customer success & accounts to Consensus decisions & escalation.
