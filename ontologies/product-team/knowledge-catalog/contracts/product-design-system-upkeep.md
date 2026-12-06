---
id: pt:catalog/contract/product-design-system-upkeep
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/product-design-system-upkeep
graph_nodes: [pt:capability/product-design-system-upkeep]
sources:
  - pt:catalog/capability/product-design-system-upkeep
  - pt:catalog/specification/product-design-system-upkeep
  - pt:catalog/policy/team-designs-its-own-product
  - tech:catalog/contract/design-system-maintenance
  - tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, mode, roles; none agreed)
---

# Product design system upkeep: capability contract

Promises the team that its product's design system changes only by changes the Product designer approved, that taking in a shared design system is the team's own choice, and that an approved change is made available to Product engineering to implement. Written for `pt:journey/design-system-upkeep`, stage 2. Sits in **Product design & UX** (`pt:subdomain/product-design-ux`). Draft of a candidate capability; roles are candidates, and "drafted design system change" and "design system inconsistency" are *Proposed* names. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's design system | The product's current components, patterns and styles | Product design & UX (this subdomain) | no | always |
| A released shared design system version | A version of a reusable design system containing only changes the Design system steward approved | Design systems & UX practices, Technical Team, on the row "design methods & systems" (`tech:catalog/contract/design-system-maintenance`, guarantee 6; the cross-domain contract's design system row is open, open question 1) | no | when a shared release is taken in |
| The accessibility practice | Practice the team may adopt | Design systems & UX practices, Technical Team (same row; `tech:capability/accessibility-practice-guidance`) | no | when accessibility guidance changes |
| The design system inconsistencies found | Where the product's interface or design system departs from the design system | Checks run in Product design & UX (graph mode reason, secondary deterministic mode) | no | when the interface has drifted |
| Implementation input | The Product engineer's view on implementing a component in the product | Product engineer (`pt:role/product-engineer`, graph contribution) | no | when the change touches components |
| The Product designer's decision | Approval of the drafted change, or not | Product designer (`pt:role/product-designer`) | no | always |
| The binding accessibility requirements | Which requirements the product must meet | Open: not decided; depends on where the customers are (open question 3) | no | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted design system change | A change to the product's design system prepared with AI help; not current until approved | Product designer | no |
| The design system inconsistencies found | A report of findings; changes nothing | Product designer | no |
| The product's updated design system | The design system with the approved change current | Product design & UX; Product engineering, on the row "designs" (same domain) | no |
| That the change is not made | That the drafted change was declined; the design system is unchanged | Product design & UX | no |

## Preconditions

1. A change to the product's design system has been drafted from a stated reason: a shared release or accessibility practice taken in, or a design system inconsistency found (specification, scenarios 1 to 3, Given; journey trigger).
2. For the change to become current: the Product designer has approved it (graph mode reason; scenario "A drafted design system change the Product designer approves becomes current").
3. For a change made because of accessibility requirements: which requirements bind the product is decided. Open (open question 3); until then no conformance is claimed and such a requirement stops on `pt.undecided.binding-accessibility-requirements`.

## Guarantees

1. A change is current in the product's design system only once the Product designer has approved it; AI drafts changes and finds inconsistencies and approves none (scenarios "A drafted design system change the Product designer approves becomes current", "An inconsistency found in the interface is a finding until a change is approved"; graph mode reason).
2. A drafted change that is declined or not approved leaves the product's design system as it was and is not passed to Product engineering as a design to implement (scenario "A drafted design system change that is not approved does not become current").
3. Taking in a shared design system release is the team's own choice; no Technical Team approval is asked for, and nobody outside the team changes or approves a change to the product's design system (scenario "The team chooses whether to take in a shared design system release"; policy `pt:catalog/policy/team-designs-its-own-product`).
4. An approved change is available to Product engineering to implement on the row "designs"; nothing is implemented or deployed here (scenario 1; context map; journey stage 5).
5. It does not state that the product or its design system conforms to any law or accessibility requirement (open question 3). No scenario.

It promises nothing about who else must approve a change (open question 2) or about undoing a change already current (open question 5).

## Error behaviour

Codes are defined in the Product Team's [`errors.md`](errors.md). `pt.undecided.binding-accessibility-requirements` exists; the others are new with this contract (this run's notes).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A drafted change is asked about, approved or declined and none exists | `pt.not-found.design-system-change-not-found` | Nothing changes | Has the change drafted |
| The product's design system is asked for and none is kept yet | `pt.not-found.product-design-system-not-found` | Nothing is returned in its place | Starts the product's design system in Product design & UX |
| A drafted change is to be implemented, or read as current, and the Product designer has not approved it | `pt.not-ready.design-system-change-not-approved` | It is not current and not passed on (guarantee 2) | Takes the draft to the Product designer |
| The Product designer declines a drafted change | `pt.declined.design-system-change-not-accepted` | The design system is unchanged (guarantee 2) | Changes the draft and proposes it again, or drops it |
| A change to the product's design system is made or approved outside the team, for example by the Technical Team | `pt.not-permitted.product-design-system-changed-outside-team` | Nothing in the product's design system changes (guarantee 3) | Brings the change to the team's Product designer |
| A change is to be approved and it is needed whether anyone besides the Product designer must also approve it | `pt.undecided.design-system-change-approver` | Nothing becomes current on an assumed approval | Stops and raises the open question (open question 2) |
| It must be known which accessibility requirements bind the product | `pt.undecided.binding-accessibility-requirements` | No conformance is claimed (guarantee 5) | Stops and raises the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/team-designs-its-own-product`: guarantee 3 and the not-permitted error.
- Guarantees 1 and 2 rest on the graph's candidate mode and its reason, not on a catalog rule.
- No external constraint is enforced: no accessibility law is in the RAG.

## Related capabilities

Edges within `pt:journey/design-system-upkeep`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Design system maintenance (`tech:capability/design-system-maintenance`) | precedes | Product design system upkeep | Stage 1 before stage 2. Order only: an update can also start from drift, so no precondition here holds only because a shared release exists |
| Accessibility practice guidance (`tech:capability/accessibility-practice-guidance`) | precedes | Product design system upkeep | Stage 1 before stage 2; order only, for the same reason |
| Product design system upkeep | precedes | Accessibility design (`pt:capability/accessibility-design`) | Stage 2 before stage 3, "Accessibility review of the interface" |
| Product design system upkeep | precedes | Usability testing (`pt:capability/usability-testing`) | Stage 2 before stage 3 |
| Product design system upkeep | precedes | Feature implementation (`pt:capability/feature-implementation`) | Guarantee 4: the approved change is implemented in stage 5 by Product engineering; order only, as feature implementation also builds other planned work |

No edge to Customer experience design (stage 4): no context-map row joins the two subdomains (open question 4).

## Links

- Capability entry: [`../capabilities/product-design-system-upkeep.md`](../capabilities/product-design-system-upkeep.md)
- Specification: [`../specifications/product-design-system-upkeep.feature`](../specifications/product-design-system-upkeep.feature)
- Rules: [`../policies/team-designs-its-own-product.md`](../policies/team-designs-its-own-product.md)
- Decisions: Product Team and Technical domain maps, Decisions from review, "Who covers design and user experience?"
- Cross-domain contracts it relies on: [`design-systems-ux-practices-to-product-design-ux-design-methods-systems`](../../../technical/knowledge-catalog/contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (Technical Team; its "A design system" row is open). Inside the domain, the row "designs" needs none.

## Open questions

1. The Technical Team's cross-domain contract lists "A design system" as open; its owner should complete it from `tech:catalog/contract/design-system-maintenance`.
2. Whether the Product engineer named in stage 2, or the team by consensus, must also approve a change that "alters the whole product's look" (graph mode reason).
3. Which accessibility requirements bind the product (US federal and the states of its customers, not listed; Canada and its provinces if it sells there). No source is in the RAG.
4. No context-map row joins Product design & UX to Customer success & accounts for stage 4, "Alignment with the customer experience", nor carries proven patterns back to Design systems & UX practices (`tech:journey/design-system-release-and-adoption`, stage 1).
5. Undoing a change already current, and telling Product engineering.
