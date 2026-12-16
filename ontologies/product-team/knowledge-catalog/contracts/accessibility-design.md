---
id: pt:catalog/contract/accessibility-design
status: accepted
steward: pt:role/product-designer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/accessibility-design
graph_nodes: [pt:capability/accessibility-design]
sources:
  - pt:catalog/capability/accessibility-design
  - pt:catalog/specification/accessibility-design
  - pt:catalog/policy/team-designs-its-own-product
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
  - tech:catalog/policy/engineering-principles-user-experience
---

# Accessibility design: capability contract

Promises the team that every design reviewed here carries an accessibility review the Product designer has judged, not only automated checks, and that a barrier found is recorded against the design. Written for `pt:journey/feature-delivery`, stage 3. Sits in **Product design & UX** (`pt:subdomain/product-design-ux`). "The accessibility review" is a *Proposed* name.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted design | The interface to be reviewed | Product design & UX (User experience design) | no | always |
| The accessibility practice | Practice the team may adopt | Design systems & UX practices, Technical Team (row "design methods & systems"; open question 4) | no | where it helps |
| The automated check results | What automated accessibility checks found in the design or build | Product engineer (graph contributing role) | no | when checks were run |
| *Proposed.* The binding accessibility requirements | Which requirements the product must meet | Open: not decided; depends on where the customers are (open question 1) | no | open |
| The team's consensus on an exception | That the team agrees to build a design with a known barrier | Consensus decisions & escalation (Product Development 14) | no | when an exception is asked for |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed:* The accessibility review | What the checks found, the barriers judged, whether any stands, and any exception recorded | Product design & UX; Product engineering (same domain) | no |

## Preconditions

1. A design of the product's interface has been drafted (scenario "The Product designer records an accessibility review of a design"; made by `pt:capability/user-experience-design`).
2. For an exception to be recorded: the team agrees it by consensus, and no legal accessibility obligation applies to the barrier (scenarios "The team may record an exception by consensus where no legal obligation applies" and "No exception is recorded where a legal accessibility obligation applies"; Product Development 14). Which obligations apply is open (open question 1).

## Guarantees

1. A design is recorded as reviewed for accessibility only once the Product designer has judged it; automated checks alone never count as a review (scenarios "The Product designer records an accessibility review of a design", "A passing automated check alone does not make a design accessible"; graph mode reason).
2. A barrier found is recorded against the design, and the design is not recorded as free of barriers while it stands (scenario "A barrier found in a design is recorded against it").
3. The review is the team's own; the Technical Team's practice is used where it helps and no Technical Team approval is asked for (scenario "The team designs accessibility into its own product"; policy).
4. *Proposed.* It does not state that the product conforms to any law or requirement (open question 1). No scenario.
5. A known barrier holds the design: it is not built while the barrier stands, unless an exception is recorded under precondition 2 (scenarios "A known accessibility barrier holds the design", "The team may record an exception by consensus where no legal obligation applies", "No exception is recorded where a legal accessibility obligation applies"; Product Development 14).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review is asked for and no design has been drafted | `pt.not-found.design-not-found` | Nothing is reviewed | Have a design drafted (User experience design) |
| A design is to be taken as reviewed and the Product designer has not judged it | `pt.not-ready.accessibility-review-not-judged` | The design is not recorded as reviewed (guarantee 1) | Take it to the Product designer |
| *Proposed.* A review is looked for and none exists | `pt.not-found.accessibility-review-not-found` | Nothing changes | Have the design reviewed |
| *Proposed.* It must be known which accessibility requirements bind the product | `pt.undecided.binding-accessibility-requirements` | No conformance is claimed (guarantee 4) | Stop and raise the open question (open question 1) |
| A design with a standing barrier and no recorded exception is to be built | `pt.not-ready.design-held-for-accessibility-barrier` | The design is held (guarantee 5) | Remove the barrier, or ask the team for an exception by consensus where no legal obligation applies |
| An exception is asked for a barrier a legal accessibility obligation covers | `pt.not-permitted.accessibility-exception-under-legal-obligation` | No exception is recorded; the design stays held (guarantee 5) | Remove the barrier |

## Rules enforced

- `pt:catalog/policy/team-designs-its-own-product`: guarantee 3.
- Guarantees 1 and 2 rest on the graph's candidate mode and its reason, not on a catalog rule.
- `tech:catalog/policy/engineering-principles-user-experience`, EP-UX-01 to EP-UX-03 (which term each enforces is open; EP-UX-03, shared design tokens, is itself open).

## Related capabilities

Edges within `pt:journey/feature-delivery`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/accessibility-design` | requires | `pt:capability/user-experience-design` | Precondition 1: the review needs a drafted design; both are on stage 3 |
| `pt:capability/accessibility-design` | precedes | `pt:capability/usability-testing` | Stage 3 before stage 4 |
| `pt:capability/accessibility-design` | precedes | `pt:capability/feature-implementation` | Stage 3 before stage 5; the Product engineer implements accessibly (graph contributing role) |
| `pt:capability/feature-implementation` | requires | `pt:capability/accessibility-design` | A known barrier holds the design (guarantee 5; Product Development 14) |

The Technical Team's decision Architecture & Standards 6 adds Accessibility practice guidance (`tech:capability/accessibility-practice-guidance`) to stage 3 of feature delivery; that is the Technical Team's to carry.

## Links

- Capability entry: [`../capabilities/accessibility-design.md`](../capabilities/accessibility-design.md)
- Specification: [`../specifications/accessibility-design.feature`](../specifications/accessibility-design.feature)
- Rules: [`../policies/team-designs-its-own-product.md`](../policies/team-designs-its-own-product.md)
- Decisions: Product Team domain map and Technical domain map, Decisions from review, "Who covers design and user experience?"
- Cross-domain contracts it relies on: none written; the row "design methods & systems" is the Technical Team's to carry

## Open questions

1. Which accessibility requirements bind the product (US federal and the states of its customers; Canada and its provinces if it sells there). No source is in the RAG.
3. Accessibility of help content is asked of this capability by `pt:journey/help-content-update`, outside its description.
4. The row "design methods & systems" does not name accessibility practice.
5. Whether the interface is reviewed again after release.
