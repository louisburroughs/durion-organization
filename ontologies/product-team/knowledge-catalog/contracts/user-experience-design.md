---
id: pt:catalog/contract/user-experience-design
status: accepted
steward: pt:role/product-designer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/user-experience-design
graph_nodes: [pt:capability/user-experience-design]
sources:
  - pt:catalog/capability/user-experience-design
  - pt:catalog/specification/user-experience-design
  - pt:catalog/policy/team-designs-its-own-product
  - pt:catalog/contract/feature-implementation
  - pt:catalog/contract/customer-discovery-research
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 6)
---

# User experience design: capability contract

Promises Product engineering that a design reaches it to be built only once the Product designer has recorded it, that the design is the team's own, and that no design is recorded that needs behaviour the approved catalog and contracts do not describe. Written for `pt:journey/feature-delivery`, stage 3. Sits in **Product design & UX** (`pt:subdomain/product-design-ux`). Roles are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | Work the team has planned that changes what users see or do | Project management, through Product engineering (row "planned work"; Product Development shares its model inside the domain) | no | always |
| The approved catalog and contracts | The behaviour the product must have | Contracts & MCP tool catalog, through Product engineering (row "contracts, MCP catalog") | no | always |
| The design methods and systems | Methods and reusable design systems the team may adopt | Design systems & UX practices, Technical Team (row "design methods & systems") | no | when they help |
| Accessibility practice guidance | Advice on designing for accessibility | Accessibility practice guidance (`tech:capability/accessibility-practice-guidance`), Technical Team, at stage 3 of `pt:journey/feature-delivery` (Architecture & Standards 6) | no | when the team asks; advice, not an approval |
| *Proposed.* The discovery findings | What customer research found about a customer problem | Customer feedback & discovery. Open: no context-map row carries them here (open question 2) | no | when research was done |
| *Proposed.* The feasibility input | The Product engineer's view on whether and how the draft can be built | Product engineer (graph contributing role) | no | when given |
| A drafted design | User flows, interactions and interface for the planned work, *Proposed:* drafted with AI help | Product designer | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded design | A design the Product designer has recorded as the one to build | Product engineering (row "designs") | no |
| Behaviour sent to catalog change | That the design needs behaviour the approved catalog and contracts do not describe | Catalog stewardship & change control, through the journey *Changing product behavior through the catalog first*. *Proposed:* Open: no row runs from Product design & UX to it (open question 4) | no |

## Preconditions

1. There is planned work that changes what users see or do (scenario "A recorded design goes to Product engineering to be built"; made true by `pt:capability/work-planning`).
2. The behaviour the design needs is described by the approved catalog and contracts (scenario "A design that needs behaviour the approved catalog does not describe goes to catalog change first"; guidelines rule 3, *Established*).

## Guarantees

1. A design reaches Product engineering to be built only once the Product designer has recorded it; *Proposed:* an unrecorded draft is not a design to build (scenarios "A recorded design goes to Product engineering to be built", "A drafted design is not built until the Product designer records it"; graph candidate mode).
2. The design is the team's own; the Technical Team's methods and systems are used where they help and no Technical Team approval is asked for (scenario "The team designs its own product"; policy points 1 to 3).
3. No design is recorded that needs behaviour the approved catalog and contracts do not describe; that behaviour is taken to catalog change first (scenario "A design that needs behaviour the approved catalog does not describe goes to catalog change first").
4. *Proposed.* The Product engineer's feasibility input is kept with the draft; the choice of design stays with the Product designer (scenario "The Product engineer's feasibility input is kept with the draft").
5. It builds nothing and changes no catalog entry, contract or plan (entry, Where it sits and Ends when). No scenario.
6. A design that changes a user workflow goes to usability testing before it is built; for any other design, testing is the team's choice (scenario "A design that changes a user workflow goes to usability testing before build"; Product Development 14).
7. A recorded design may be revised while it is being built; the revised design is recorded the same way, and the build follows the latest recorded version (scenario "A design revised during build is followed by the build"; Product Development 14).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A design is to go to Product engineering and the Product designer has not recorded it | `pt.not-ready.design-not-recorded` | Nothing is available to build (guarantee 1) | Take the draft to the Product designer |
| *Proposed.* A design is looked for and none exists for the planned work | `pt.not-found.design-not-found` | Nothing changes | Check which planned work is meant, or have a design drafted |
| Design is asked for and there is no planned work | `pt.not-found.planned-work-not-found` (existing) | Nothing is designed as planned work | Have the work planned (Work planning) |
| The design needs behaviour the approved catalog and contracts do not describe | `pt.not-ready.behaviour-not-in-approved-catalog` (existing) | The design is not recorded as one to build (guarantee 3) | Take it to catalog change |
| A design that changes a user workflow is to be built and has not been usability-tested | `pt.not-ready.workflow-change-not-usability-tested` | It is not available to build (guarantee 6) | Have it tested (Usability testing) |
| *Proposed.* Discovery findings are to reach design and no row carries them | `pt.undecided.discovery-findings-handover` (existing) | Nothing is taken over an assumed link | Stop and raise the open question (open question 2) |

## Rules enforced

- `pt:catalog/policy/team-designs-its-own-product`: guarantee 2.
- Product-ontology guidelines, rule 3 (*Established*): precondition 2 and guarantee 3. No catalog entry restates it.
- Guarantee 1 rests on the graph's candidate mode ("a designer role leads"), not on a catalog rule.

## Related capabilities

Edges within `pt:journey/feature-delivery`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/user-experience-design` | requires | `pt:capability/work-planning` | Precondition 1: design starts from planned work (stage 1 before stage 3) |
| `pt:capability/user-experience-design` | precedes | `pt:capability/usability-testing` | Stage 3 before stage 4; usability testing tries the recorded design; required before build for a change to a user workflow (guarantee 6) |
| `pt:capability/user-experience-design` | precedes | `pt:capability/feature-implementation` | Row "designs"; stage 3 before stage 5. Mere order: the feature implementation contract needs designs only when a change has a user experience |

Accessibility design `requires` this capability (a drafted design); the edge is in its contract. Not reported: an edge with `pt:capability/customer-discovery-research` (no context-map row carries the findings) or with `tech:capability/design-method-guidance` (the methods are adopted where they help, so neither requires the other).

## Links

- Capability entry: [`../capabilities/user-experience-design.md`](../capabilities/user-experience-design.md)
- Specification: [`../specifications/user-experience-design.feature`](../specifications/user-experience-design.feature)
- Rules: [`../policies/team-designs-its-own-product.md`](../policies/team-designs-its-own-product.md); guidelines rule 3 (`guidelines/product-ontology/README.md`)
- Decisions: Product Team domain map, Decisions from review, "Who covers design and user experience?"; Technical domain map, the same question
- Cross-domain contracts it relies on: none written. The row "design methods & systems" is the Technical Team's to carry; "planned work" lands in Product engineering ([`project-management-to-product-engineering-planned-work`](project-management-to-product-engineering-planned-work.md))

## Open questions

1. Settled on 7 December 2026 (Product Development 14): a change to a user workflow is usability-tested before build, otherwise at the team's choice; a design may be revised during build and the build follows the new version.
2. No context-map row carries discovery findings from Customer feedback & discovery to Product design & UX.
3. Who besides the Product designer records a design, and whether larger design changes need the team's consensus.
4. No context-map row runs from Product design & UX to Catalog stewardship & change control for behaviour a design needs.
5. Whether a design must use the product's own design system.
