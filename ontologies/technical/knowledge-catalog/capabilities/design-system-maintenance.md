---
id: tech:catalog/capability/design-system-maintenance
status: accepted
steward: tech:role/design-system-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/design-system-maintenance]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Design systems & UX practices; purpose, "Demonstrate, don't police"; Decisions from review, "Who covers design and user experience?" and "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Design systems & UX practices | design methods & systems | Out to the team"; section 1, "Design systems & UX practices ... have no recorded links inside the team yet")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product design & UX | design methods & systems | Into the Product Team")
  - ontologies/product-team/domain-models/domain-map.md (Product design & UX, "keeping the product's own design system"; Decisions from review, "Who covers design and user experience?")
  - ontologies/management/domain-models/domain-map.md (Brand & corporate communications, "The Durion Software Solutions corporate brand (logos, design system and style guide) and its rules")
  - ontologies/management/domain-models/journey-map.md (Changing the corporate brand, stage 5)
  - ontologies/technical/domain-models/journey-map.md (Design system release and adoption; Updating design and accessibility practice, stage 2)
  - ontologies/product-team/domain-models/journey-map.md (Keeping the product's design system and accessibility current, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, owner and contributing roles)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems
  - mgmt:catalog/capability/corporate-brand-stewardship
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048)
---

# Design system maintenance

Maintains reusable design systems that teams can adopt for their products (graph description). A team adopts a released design system by its own choice; each Product Team still designs its own product and keeps its own product's design system.

## Where it sits

Subdomain **Design systems & UX practices**, in the Technical Team's **Architecture & Standards** domain ("Design methods, reusable design systems and accessibility practice that teams can adopt. Each Product Team designs its own product."). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Product Team's **Product design & UX** ("adoption of the design system; design of its own product"). Released design systems reach that subdomain on the context-map row "design methods & systems" (Technical map: Out to the team; Product Team map: Into the Product Team), realized by the existing cross-domain contract [`design-systems-ux-practices-to-product-design-ux-design-methods-systems`](../contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md), whose "A design system" row is still open (that contract, open question 1).

The Durion Software Solutions **corporate** design system is not held here: it is part of the corporate brand, which sits in the Management Team's **Brand & corporate communications** (Management domain map). How the corporate design system relates to the Technical Team's design systems is undecided (gap in `mgmt:journey/corporate-brand-change`, stage 5; `mgmt.undecided.corporate-and-technical-design-system-relation`). No context-map row runs between Brand & corporate communications and Design systems & UX practices.

The same subdomain holds Design method guidance and Accessibility practice guidance; this entry covers design systems only.

## Roles

- **Accountable:** Design system steward (`tech:role/design-system-steward`), who checks each release "for design quality and consistency" before the one release approval given in Component maintenance and release (graph mode reason; tech-048).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Versioning and release of the design system's shared components".
- **Named in a journey stage, not on the capability:** Brand and communications steward (`mgmt:role/brand-communications-steward`), in `mgmt:journey/corporate-brand-change`, stage 5; Product designer (`pt:role/product-designer`), in `tech:journey/design-system-release-and-adoption`, stage 1, and `pt:journey/design-system-upkeep`, stage 1.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "Agents can build and update design-system components; a role approves each release for design quality and consistency."

## Starts when

- Design patterns proven in products, or a need shared by several products, call for a new or revised design system release (`tech:journey/design-system-release-and-adoption`, trigger and stages 1 and 2).
- Accessibility practice is revised and the design system is revised with it (`tech:journey/design-and-accessibility-practice-update`, stage 2).
- In `mgmt:journey/corporate-brand-change`, stage 5, "Publication and roll-out": a change to the corporate brand has been decided and is published. What that stage asks of this capability is not recorded (Open questions 1).

## Ends when

A released design system version is available to Product Teams, containing only changes the Design system steward approved; or the drafted change is not released and the released version stays as it was. The teams that choose it adopt it in their own product designs (outcome of `tech:journey/design-system-release-and-adoption`, candidate); adoption is the teams' own work.

## Exceptions

Settled by a recorded decision, a domain map or the graph:

- **Not approved.** A change the Design system steward has not approved is in no release (graph mode reason, candidate).
- **A design system binds no team.** The Technical Team demonstrates rather than polices; only standards approved in the Management Team's Standards subdomain bind teams (Technical domain map, purpose and Decisions from review, "Who approves technical standards?"). A requirement on every team goes the standards path, not through a release.
- **The Technical Team designs no product.** Each Product Team designs its own product and keeps its own product's design system in Product design & UX (Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?").
- **The release approval is given in Component maintenance and release** (tech-048, 9 December 2026). This capability prepares the design system and checks its design quality (the Design system steward's check) before that release approval; the design system is released in `tech:capability/component-maintenance-and-release`, where the Component maintainer gives the one release approval.
- **The corporate brand is not changed here.** The corporate logos, design system and style guide sit in Brand & corporate communications (Management domain map); a change to them is asked for there.

Not settled; each is an open question:

- Whether, and how, an approved corporate brand change is carried into the Technical Team's design systems (Open questions 1).
- Whether a released design system is a recommendation the one register holds (Open questions 4).
- Withdrawing or superseding a released version (Open questions 5).

## Rules it depends on

- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md): whether a design system is a recommendation the register holds is "Not settled by this rule".
- [Engineering principles: user experience](../policies/engineering-principles-user-experience.md) (accepted), EP-UX-02, -10 and -13; EP-UX-03 (shared design tokens) is still open (CLAUDE.md, Known gaps).
- Recorded, not yet as catalog entries: "Only approved standards are binding" (Technical domain map, Decisions from review); the corporate brand, including its design system, sits in Brand & corporate communications (Management domain map); interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (`CLAUDE.md`, context-map design rules).
- No external constraint is linked. Accessibility requirements that a design system's components may help teams meet have no source in the RAG (US federal and the states involved; Canada differs); no law is stated here.

## Used by

- `mgmt:journey/corporate-brand-change`, "Changing the corporate brand", stage 5, "Publication and roll-out", with Internal corporate announcements. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/design-system-release-and-adoption` (stages 1 and 2), `tech:journey/design-and-accessibility-practice-update` (stage 2), `pt:journey/design-system-upkeep` (stage 1).

## Specification

[`../specifications/design-system-maintenance.feature`](../specifications/design-system-maintenance.feature)

## Contract

[`../contracts/design-system-maintenance.md`](../contracts/design-system-maintenance.md) (draft). Cross-domain, existing: [`../contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md`](../contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (draft; its design system row is open).

## Personal data

None is needed. A design system holds reusable design elements, not records of people.

## Open questions

1. **What stage 5 of `mgmt:journey/corporate-brand-change` asks of this capability.** The journey names the Design system steward beside the Brand and communications steward and records the gap "How the corporate design system relates to the Technical Team's design system is not decided". Whether an approved corporate brand change is taken into the Technical Team's design systems, whether the corporate design system is itself one of them, or whether the two stay separate is not recorded. No context-map row carries the corporate brand to Design systems & UX practices. For the steward: the answer changes the journey's stage 5 and this specification's outcome. Needs agreement from `mgmt-strategy-governance`.
2. **Collection of proven patterns.** `tech:journey/design-system-release-and-adoption`, stage 1, collects proven design patterns with the Product Team's Product design system upkeep; the row "design methods & systems" runs one way, out to the team, so no row brings patterns in.
3. **Release with the Component maintainer.** The graph gives the Component maintainer "versioning and release of the design system's shared components", and stage 2 of the same journey uses Component maintenance and release. Decided (tech-048, 9 December 2026): the design system is released in Component maintenance and release, where the Component maintainer gives the release approval; this capability prepares it and checks design quality before that approval, and gives no release approval of its own.
4. **The one register.** Whether a released design system, and a team's adoption of it, is entered in the Recommendation and adoption register (`tech.undecided.what-counts-as-a-recommendation`).
5. **Withdrawing a released version** and telling the teams that adopted it: nothing recorded covers it.
6. **Coupling.** The Technical context map records no coupling pattern for Architecture & Standards to Product Teams.
7. **Accessibility.** Which accessibility requirements a design system's components help teams meet depends on where customers are (US states not listed; Canada next); the RAG holds no source. See this run's notes (`evidence_needed`).
8. **Role question, parked:** who holds the Design system steward role is a role question for the Management domain map's open questions.
