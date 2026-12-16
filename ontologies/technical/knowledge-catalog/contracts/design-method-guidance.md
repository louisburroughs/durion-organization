---
id: tech:catalog/contract/design-method-guidance
status: accepted
steward: tech:role/design-system-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/design-method-guidance
graph_nodes: [tech:capability/design-method-guidance]
sources:
  - tech:catalog/capability/design-method-guidance
  - tech:catalog/specification/design-method-guidance
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/engineering-principles-user-experience
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Design method guidance: capability contract

Promises every Product Team that a design method offered by the Technical Team was accepted by the Design system steward before it was offered; and promises that an offered method binds no team and that the Technical Team designs and approves nothing in a product. Written for `pt:journey/feature-delivery`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted design method | A design or UX method, *Proposed:* with material prepared with AI help (graph mode reason) | Design systems & UX practices, same subdomain | no | always |
| The acceptance or the decline of the method | The Design system steward's decision on the drafted method | Design system steward (`tech:role/design-system-steward`) | no | always, before a method is offered |
| That the offered methods are asked for | A Product Team looks for the design methods on offer | Product design & UX (Product Team); an input fact, not a request to approve | no | when a team asks |
| *Proposed.* A team's request for a demonstration on its own feature | That a team wants a method shown on its case | Open: no context-map row carries it into the Technical Team (entry, open question 1) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted method, awaiting acceptance | The draft | Design system steward | no |
| An offered design method | A design method a Product Team may use in its own design work | Product design & UX (Product Team), by the context-map row "design methods & systems" | no |
| *Proposed.* That a method is offered to no team | That the draft was declined or is not accepted | Design systems & UX practices | no |

## Preconditions

1. A drafted design method exists (scenarios "A design method is offered ..." and "A drafted design method that is not accepted ...", Given).
2. *Proposed.* For a method to be offered: the Design system steward has accepted it (scenario "A design method is offered to Product Teams once the Design system steward has accepted it"; graph owner and candidate mode).
3. For offered methods to be listed: at least one method has been offered (guarantee 3).

## Guarantees

1. *Proposed.* A method is offered only once the Design system steward has accepted it (scenario "A design method is offered to Product Teams once the Design system steward has accepted it").
2. *Proposed.* A drafted method that is declined or not accepted is offered to no team, and the methods already offered are unchanged (scenario "A drafted design method that is not accepted is offered to no team").
3. An accepted method is offered to every Product Team's Product design & UX, on the context-map row "design methods & systems" (first scenario; Technical and Product Team context maps).
4. An offered method binds no team: a team uses it where it helps, by its own choice; a requirement on every team comes only from a standard approved in Standards (scenario "A Product Team designs its own feature, using an offered method where it helps"; Product Team domain map, Product design & UX; Technical domain map, purpose and Decisions from review, "Who approves technical standards?"). Where a method should become binding, it is proposed as a standard through Technical standards, not imposed through this capability (entry, Exceptions).
5. The Technical Team designs no feature and approves no team's design (scenario "The Technical Team designs nothing in a product"; Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?").

It promises nothing about demonstrating a method on a team's own feature, about which methods are offered, about lessons coming back, or about methods that involve the product's users (open questions 1, 2, 3 and 5).

## Error behaviour

All `tech.` codes are new and are proposed in this run's notes. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A method is to be offered, or is asked for as offered, and the Design system steward has not accepted it (precondition 2) | `tech.not-ready.design-method-not-accepted` | The method is offered to no team (guarantee 2) | Takes the draft to the Design system steward |
| *Proposed.* The Design system steward declines a drafted method | `tech.declined.design-method-not-accepted` | The method is offered to no team; methods already offered are unchanged (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* A drafted method is asked about, accepted or declined and none exists (precondition 1) | `tech.not-found.design-method-draft-not-found` | Nothing is changed | Has the method drafted |
| *Proposed.* Offered methods are asked for and none has been offered (precondition 3) | `tech.not-found.no-design-method-offered` | Nothing is returned as offered; a draft is not returned in its place | Waits for, or asks for, a method; the team's own design work is unaffected |
| The capability is asked to require a team to use a method, or to treat one as binding | `tech.declined.design-method-is-not-a-requirement` | No team is required to use it (guarantee 4) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| The Technical Team is asked to design a feature or to approve a team's design | `tech.declined.products-are-designed-by-the-product-team` | Nothing is designed or approved here (guarantee 5) | The Product Team designs its own feature in Product design & UX |
| *Proposed.* A team asks for a method to be demonstrated on its own feature, and no route or rule for it is recorded | `tech.undecided.design-method-demonstration-route` | The offered methods stay available; nothing is done in the team's design | Stops and raises the open question (open question 1) |
| *Proposed.* A method would involve research or testing with the product's users, and the privacy requirements it must carry are not recorded | `tech.undecided.design-method-involving-users-privacy` | Nothing is offered for it on an assumption | Stops and raises the open question (open question 5) |

## Rules enforced

- "Only approved standards are binding" and "Demonstrate, don't police" (Technical domain map, Decisions from review and purpose; no catalog rule entry): guarantee 4 and `tech.declined.design-method-is-not-a-requirement`.
- Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?": guarantee 5 and `tech.declined.products-are-designed-by-the-product-team`.
- The capability's candidate mode and owner (graph): precondition 2, guarantees 1 and 2. A candidate, not a rule.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md): nothing in this contract records an adoption; whether methods belong in the register is open (open question 4).
- [`tech:catalog/policy/engineering-principles-user-experience`](../policies/engineering-principles-user-experience.md), EP-UX-05, EP-UX-06, EP-UX-07, EP-UX-10, EP-UX-11, EP-UX-13 and EP-UX-15 (accepted, The Board, 15 December 2026). Which guarantee each backs is open.

## Related capabilities

Edges to other capabilities of `pt:journey/feature-delivery`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Design method guidance | parallel_with | User experience design (`pt:capability/user-experience-design`) | Both in stage 3; the Product Team graph names this subdomain as User experience design's "source of design methods". A team uses a method by choice (guarantee 4), so no `requires` is shown |

Not reported: edges with Accessibility design (its source is Accessibility practice guidance, not this capability) and Customer discovery research (no source shows anything passing between them).

## Links

- Capability entry: [`../capabilities/design-method-guidance.md`](../capabilities/design-method-guidance.md)
- Specification: [`../specifications/design-method-guidance.feature`](../specifications/design-method-guidance.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?"; Technical domain map, "Who approves technical standards?"
- Cross-domain contracts it relies on: [`design-systems-ux-practices-to-product-design-ux-design-methods-systems.md`](design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (draft, written with this contract).

## Open questions

1. Demonstration of a method on a team's own feature, and how a team asks (entry, open question 1; for the steward).
2. What a design method is and which are offered (entry, open question 2).
3. Lessons back from teams (entry, open question 3).
4. Whether methods and their adoption go in the one register (entry, open question 4).
5. Methods involving the product's users and the privacy requirements they carry (entry, open question 5). Needs agreement from `bss-data-management-security`.
6. The line with Design system maintenance and Accessibility practice guidance (entry, open question 6).
7. Withdrawing a superseded method (entry, open question 8).
