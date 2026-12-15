---
id: tech:catalog/capability/design-method-guidance
status: accepted
steward: tech:role/design-system-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/design-method-guidance]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Design systems & UX practices; purpose, "Demonstrate, don't police"; Decisions from review, "Who covers design and user experience?" and "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Design systems & UX practices | design methods & systems | Out to the team"; section 1, "Design systems & UX practices ... have no recorded links inside the team yet")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product design & UX | design methods & systems | Into the Product Team")
  - ontologies/product-team/domain-models/domain-map.md (Product design & UX, "using the Technical Team's design methods where they help"; Decisions from review, "Who covers design and user experience?")
  - ontologies/product-team/domain-models/journey-map.md (Delivering a product feature, stage 3)
  - ontologies/technical/domain-models/journey-map.md (Updating design and accessibility practice, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, owner role; tech:role/design-system-steward)
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/user-experience-design relates_to tech:subdomain/design-systems-ux-practices, "source of design methods")
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
---

# Design method guidance

Provides design and UX methods that Product Teams can adopt (graph description). A team designs its own product and uses a method where it helps; the method designs nothing in a product and binds no team.

## Where it sits

Subdomain **Design systems & UX practices**, in the Technical Team's **Architecture & Standards** domain ("Design methods, reusable design systems and accessibility practice that teams can adopt. Each Product Team designs its own product."). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Product Team's **Product design & UX** ("destination of design methods"). The methods reach that subdomain on the context-map row "design methods & systems" (Technical map: Out to the team; Product Team map: Into the Product Team). On the Product Team side, User experience design (`pt:capability/user-experience-design`) takes design methods from this subdomain (Product Team graph, "source of design methods").

The same subdomain holds Design system maintenance and Accessibility practice guidance; this entry covers design methods only.

## Roles

- **Accountable:** Design system steward (`tech:role/design-system-steward`), whose graph role note includes "demonstration of design methods and accessibility practice".
- **Contributing:** none recorded in the graph.
- **On the receiving side:** Product designer (`pt:role/product-designer`) and Product engineer (`pt:role/product-engineer`), named in `pt:journey/feature-delivery`, stage 3.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Choosing and teaching design methods rests on judgement about users and on working with teams; AI helps prepare material." *Proposed:* material prepared with AI help is a draft; a method is offered only once the Design system steward has accepted it.

## Starts when

- A design method is to be offered, or an offered one must change, for example because a better method is proven (`tech:journey/design-and-accessibility-practice-update`, trigger and stage 1).
- In `pt:journey/feature-delivery`, stage 3 ("Design of the user experience"), a Product Team looks for the design methods on offer while it designs a feature.

## Ends when

Product Teams have the accepted design methods on offer, and each team uses them where they help in its own design work, or not.

## Exceptions

Settled by a recorded decision or a domain map:

- **The Technical Team designs no product.** Each Product Team designs its own product in Product design & UX (Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?").
- **A method binds no team.** The Technical Team demonstrates rather than polices; only standards approved in the Management Team's Standards subdomain bind teams (Technical domain map, purpose and Decisions from review, "Who approves technical standards?"). A team uses a method "where it helps" (Product Team domain map, Product design & UX).
- **A requirement on every team goes the standards path.** Where a method should become binding, it is proposed as a standard (`tech:journey/design-and-accessibility-practice-update`, stage 3, Standards proposal drafting), not imposed through this capability.

Not settled; each is an open question:

- Whether the Technical Team demonstrates a method on a team's own feature when asked, and how a team asks (Open questions 1).
- What a team's use of a method returns to the Technical Team (Open questions 3).

## Rules it depends on

- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md): whether design methods count as recommendations in the one register is not settled by that policy (Open questions 4).
- [Engineering principles: user experience](../policies/engineering-principles-user-experience.md) (accepted), EP-UX-05, -06, -07, -10, -11, -13 and -15.
- Recorded, not yet as catalog entries: "Only approved standards are binding" (Technical domain map, Decisions from review); interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (`CLAUDE.md`, context-map design rules).

## Used by

- `pt:journey/feature-delivery`, stage 3, "Design of the user experience", with User experience design, Accessibility design and Customer discovery research (Product Team). The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/design-and-accessibility-practice-update` (stage 1).

## Specification

[`../specifications/design-method-guidance.feature`](../specifications/design-method-guidance.feature)

## Contract

[`../contracts/design-method-guidance.md`](../contracts/design-method-guidance.md) (draft). Cross-domain: [`../contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md`](../contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (draft).

## Personal data

None is needed to offer a method. A method that involves research or testing with a product's users would lead a Product Team to handle personal data in its own work; what such a method must carry from Business Support's privacy requirements is not recorded (Open questions 5). No law is stated here.

## Open questions

1. **Demonstration on a team's feature.** The Design system steward's graph role note names "demonstration of design methods", and the Technical domain map's purpose is to demonstrate. Whether, in stage 3, the Technical Team demonstrates a method on the team's own feature when asked, and by which row a team asks (the context-map row runs one way, out to the team), is not recorded.
2. **What a design method is, and which methods are offered.** No list or description is recorded.
3. **Lessons back.** Whether teams report how a method worked, and by which link: none is recorded.
4. **The one register.** Whether an offered design method and a team's adoption of it are recorded in the one register (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`, "Not settled by this rule").
5. **Methods involving the product's users.** A method for research or usability testing with users would involve personal data handled by the Product Team; which Business Support privacy requirements it must carry is not recorded. Needs agreement from `bss-data-management-security`.
6. **Line with the other two capabilities of the subdomain.** The row "design methods & systems" also carries design systems (Design system maintenance) and, by the subdomain's scope, accessibility practice (Accessibility practice guidance). Where a design method ends and accessibility practice begins is not recorded.
7. **Coupling.** The Technical context map's domain coupling table records no pattern for Architecture & Standards to Product Teams; the open host service recorded for other Technical domains is not stated for this one.
8. **Withdrawing a superseded method.** Nothing recorded covers it.
