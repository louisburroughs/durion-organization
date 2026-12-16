---
id: pt:catalog/contract/product-design-system-upkeep
status: accepted
steward: pt:role/product-designer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/product-team/knowledge-graph/graph.yaml (capability and roles accepted; mode proposed)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 13)
---

# Product design system upkeep: capability contract

Promises the team that its product's design system changes only by changes the Product designer approved, that taking in a shared design system is the team's own choice, and that an approved change is made available to Product engineering to implement. Written for `pt:journey/design-system-upkeep`, stage 2. Sits in **Product design & UX** (`pt:subdomain/product-design-ux`). Roles are accepted (approval round 4a); "drafted design system change" and "design system inconsistency" are *Proposed* names. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's design system | The product's current components, patterns and styles | Product design & UX (this subdomain) | no | always |
| A released shared design system version | A version of a reusable design system containing only changes the Design system steward approved | Design systems & UX practices, Technical Team, on the row "design methods & systems" (`tech:catalog/contract/design-system-maintenance`, guarantee 6; the cross-domain contract's design system row is open, open question 1) | no | when a shared release is taken in |
| The accessibility practice | Practice the team may adopt | Design systems & UX practices, Technical Team (same row; `tech:capability/accessibility-practice-guidance`) | no | when accessibility guidance changes |
| The design system inconsistencies found | Where the product's interface or design system departs from the design system | Checks run in Product design & UX (graph mode reason, secondary deterministic mode) | no | when the interface has drifted |
| Implementation input | The Product engineer's view on implementing a component in the product | Product engineer (`pt:role/product-engineer`, graph contribution) | no | when the change touches components |
| The approval | Approval of the drafted change, or not, by the Product designer with the Product engineer | Product designer (`pt:role/product-designer`); Product engineer (Product Development 13) | no | always |
| The checks' results | That the accessibility review, the usability testing and the alignment with the customer experience are done, or the alignment recorded as not applicable | Accessibility design and Usability testing (same subdomain); Customer experience design, Customer success & accounts (Product Development 13) | no | before the change reaches Product engineering |
| The team's consensus on a clash | How a clash with the agreed customer experience is settled | Consensus decisions & escalation (Product Development 13) | no | when the change clashes with the agreed customer experience |
| *Proposed.* The binding accessibility requirements | Which requirements the product must meet | Open: not decided; depends on where the customers are (open question 3) | no | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed:* A drafted design system change | A change to the product's design system prepared with AI help; not current until approved | Product designer | no |
| *Proposed:* The design system inconsistencies found | A report of findings; changes nothing | Product designer | no |
| The product's updated design system | The design system with the approved change current | Product design & UX | no |
| The checked change, as work to plan | An approved change whose checks are done, to become planned work | Work planning, Project management (Product Development 13; row "Product design & UX \| Project management") | no |
| That the change is not made | That the drafted change was declined; the design system is unchanged | Product design & UX | no |

## Preconditions

1. A change to the product's design system has been drafted from a stated reason: a shared release or accessibility practice taken in, or a design system inconsistency found (specification, scenarios 1 to 3, Given; journey trigger).
2. For the change to become current: the Product designer has approved it with the Product engineer (graph mode reason; scenario "A drafted design system change the Product designer and the Product engineer approve becomes current"; Product Development 13).
3. *Proposed.* For a change made because of accessibility requirements: which requirements bind the product is decided. Open (open question 3); until then no conformance is claimed and such a requirement stops on `pt.undecided.binding-accessibility-requirements`.
4. For the change to reach Product engineering: its accessibility review, usability testing and alignment with the customer experience are done, alignment being recorded as not applicable where no customer experience is agreed (scenarios "An approved change reaches engineering only after accessibility review, usability testing and alignment", "An approved change whose checks are not done does not reach engineering" and "With no agreed customer experience, alignment is recorded as not applicable"; Product Development 13).

## Guarantees

1. A change is current in the product's design system only once the Product designer has approved it with the Product engineer; AI drafts changes and finds inconsistencies and approves none (scenarios "A drafted design system change the Product designer and the Product engineer approve becomes current", "An inconsistency found in the interface is a finding until a change is approved"; graph mode reason; Product Development 13).
2. A drafted change that is declined or not approved leaves the product's design system as it was and is not passed to Product engineering as a design to implement (scenario "A drafted design system change that is not approved does not become current").
3. Taking in a shared design system release is the team's own choice; no Technical Team approval is asked for, and nobody outside the team changes or approves a change to the product's design system (scenario "The team chooses whether to take in a shared design system release"; policy `pt:catalog/policy/team-designs-its-own-product`).
4. An approved change reaches Product engineering only after its accessibility review, usability testing and alignment, and then as planned work through Work planning in Project management; nothing is implemented or deployed here (scenarios "An approved change reaches engineering only after accessibility review, usability testing and alignment" and "An approved change whose checks are not done does not reach engineering"; journey stage 5; Product Development 13).
5. *Proposed.* It does not state that the product or its design system conforms to any law or accessibility requirement (open question 3). No scenario.
6. A clash with the agreed customer experience is settled by team consensus; with no customer experience agreed, alignment is recorded as not applicable (scenarios "A clash with the agreed customer experience is settled by team consensus" and "With no agreed customer experience, alignment is recorded as not applicable"; Product Development 13).

It promises nothing about undoing a change already current (open question 5).

## Error behaviour

Codes are defined in the Product Team's [`errors.md`](errors.md). `pt.undecided.binding-accessibility-requirements` exists; the others are new with this contract (this run's notes).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted change is asked about, approved or declined and none exists | `pt.not-found.design-system-change-not-found` | Nothing changes | Has the change drafted |
| *Proposed.* The product's design system is asked for and none is kept yet | `pt.not-found.product-design-system-not-found` | Nothing is returned in its place | Starts the product's design system in Product design & UX |
| A drafted change is to be implemented, or read as current, and the Product designer, with the Product engineer, has not approved it | `pt.not-ready.design-system-change-not-approved` | It is not current and not passed on (guarantee 2) | Takes the draft to the Product designer and the Product engineer |
| An approved change is to reach Product engineering and its accessibility review, usability testing or alignment is not done (precondition 4) | `pt.not-ready.design-system-change-checks-not-done` | It is not passed on (guarantee 4) | Has the checks done, or the alignment recorded as not applicable |
| The Product designer declines a drafted change | `pt.declined.design-system-change-not-accepted` | The design system is unchanged (guarantee 2) | Changes the draft and proposes it again, or drops it |
| A change to the product's design system is made or approved outside the team, for example by the Technical Team | `pt.not-permitted.product-design-system-changed-outside-team` | Nothing in the product's design system changes (guarantee 3) | Brings the change to the team's Product designer |
| *Proposed.* It must be known which accessibility requirements bind the product | `pt.undecided.binding-accessibility-requirements` | No conformance is claimed (guarantee 5) | Stops and raises the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/team-designs-its-own-product`: guarantee 3 and the not-permitted error.
- Guarantees 1 and 2 rest on Product Development 13 and the accepted specification, not on a catalog rule.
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
| Product design system upkeep | requires | Accessibility design (`pt:capability/accessibility-design`) | A change is passed on only after accessibility review (precondition 4; decisions-steward-survey, Product Development 13) |
| Product design system upkeep | requires | Usability testing (`pt:capability/usability-testing`) | A change is passed on only after usability testing (precondition 4; Product Development 13) |
| Product design system upkeep | requires | Customer experience design (`pt:capability/customer-experience-design`) | A change is passed on only after alignment with the customer experience (precondition 4; Product Development 13) |
| Product design system upkeep | precedes | Work planning (`pt:capability/work-planning`) | A change becomes planned work through Work planning in a new step before stage 5 (Product Development 13) |

The rows "Product design & UX \| Customer success & accounts" and "Product design & UX \| Project management" carry this (Product Development 13).

## Links

- Capability entry: [`../capabilities/product-design-system-upkeep.md`](../capabilities/product-design-system-upkeep.md)
- Specification: [`../specifications/product-design-system-upkeep.feature`](../specifications/product-design-system-upkeep.feature)
- Rules: [`../policies/team-designs-its-own-product.md`](../policies/team-designs-its-own-product.md)
- Decisions: Product Team and Technical domain maps, Decisions from review, "Who covers design and user experience?"
- Cross-domain contracts it relies on: [`design-systems-ux-practices-to-product-design-ux-design-methods-systems`](../../../technical/knowledge-catalog/contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (Technical Team; its "A design system" row is open). Inside the domain, the row "designs" needs none.

## Open questions

1. The Technical Team's cross-domain contract lists "A design system" as open; its owner should complete it from `tech:catalog/contract/design-system-maintenance`.
2. Settled on 7 December 2026 (Product Development 13): the Product designer approves with the Product engineer; a clash with the agreed customer experience is settled by team consensus. Needs agreement from `pt-customer-experience` and `pt-management`.
3. Which accessibility requirements bind the product (US federal and the states of its customers, not listed; Canada and its provinces if it sells there). No source is in the RAG.
4. No context-map row carries proven patterns back to Design systems & UX practices (`tech:journey/design-system-release-and-adoption`, stage 1).
5. Undoing a change already current, and telling Product engineering.
