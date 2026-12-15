---
id: tech:catalog/capability/accessibility-practice-guidance
status: accepted
steward: tech:role/design-system-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/accessibility-practice-guidance]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Design systems & UX practices; purpose, "Demonstrate, don't police"; Decisions from review, "Who covers design and user experience?" and "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Design systems & UX practices | design methods & systems | Out to the team"; section 1, "Design systems & UX practices ... have no recorded links inside the team yet")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product design & UX | design methods & systems | Into the Product Team")
  - ontologies/product-team/domain-models/domain-map.md (Product design & UX; Customer onboarding & education)
  - ontologies/product-team/domain-models/journey-map.md (Keeping help content in step with the product, stage 4; Keeping the product's design system and accessibility current, stage 1)
  - ontologies/technical/domain-models/journey-map.md (Updating design and accessibility practice, stages 1 to 3)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, owner and contributing roles)
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:journey/help-content-update stage 4; pt:journey/design-system-upkeep stage 1)
  - pt:catalog/policy/team-designs-its-own-product
  - pt:catalog/capability/accessibility-design
  - pt:catalog/capability/user-guide-and-help-content-authoring
  - tech:catalog/capability/design-method-guidance
  - tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
---

# Accessibility practice guidance

Provides accessibility practice that teams can apply when they design their own products (graph description). A team applies the practice where it helps in its own work; the practice designs nothing in a product, checks nothing for a team and binds no team.

## Where it sits

Subdomain **Design systems & UX practices**, in the Technical Team's **Architecture & Standards** domain ("Design methods, reusable design systems and accessibility practice that teams can adopt. Each Product Team designs its own product."). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Product Team's **Product design & UX** ("application of the accessibility practice"). The practice reaches that subdomain on the context-map row "design methods & systems" (Technical map: Out to the team; Product Team map: Into the Product Team). The row does not name accessibility practice; it is read as carried there from the subdomain's scope, as the Product Team's Accessibility design entry also notes (open question 3).

The same subdomain holds Design method guidance and Design system maintenance; this entry covers accessibility practice only.

## Roles

- **Accountable:** Design system steward (`tech:role/design-system-steward`): "the reusable design system, design methods and accessibility practice that Product Teams can adopt".
- **Contributing:** Standards proposer (`tech:role/standards-proposer`): "Accessibility requirements proposed for the standards path".
- **On the receiving side, in this journey:** Education content author (`pt:role/education-content-author`) and Product designer (`pt:role/product-designer`), named at stage 4 of `pt:journey/help-content-update`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft guidance from published accessibility standards; a role approves it because teams may rely on it for legal duties." So an AI may draft practice, and nothing drafted is offered until the Design system steward has approved it.

## Starts when

- An accessibility rule or standard changes, and the practice must be revised (`tech:journey/design-and-accessibility-practice-update`, trigger and stages 1 and 2).
- In `pt:journey/help-content-update`, stage 4 ("Accessibility check of the content"), a Product Team looks for the accessibility practice on offer while it checks updated help content. The practice covers help content and training (steward survey, Customer Experience 11).
- In `pt:journey/design-system-upkeep`, stage 1, a Product Team takes in changes to the shared accessibility practice.

## Ends when

Product Teams have the approved accessibility practice on offer, and each team applies it where it helps in its own design or content work, or not. Any check a team makes of its own design or content stays the team's own.

## Exceptions

Settled by a recorded decision, a domain map or a catalog rule:

- **The Technical Team designs and checks nothing in a product.** Each Product Team designs its own product in Product design & UX (Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?"; [team designs its own product](../../../product-team/knowledge-catalog/policies/team-designs-its-own-product.md)). The Technical Team owns practices, not execution (Technical domain map, purpose).
- **The practice binds no team.** The Technical Team demonstrates rather than polices; only standards approved in the Management Team's Standards subdomain bind teams (Technical domain map, purpose and Decisions from review, "Who approves technical standards?").
- **A requirement on every team goes the standards path.** Where an accessibility requirement should bind every team, it is proposed as a standard (`tech:journey/design-and-accessibility-practice-update`, stage 3, Standards proposal drafting; graph note on the Standards proposer), not imposed through this capability.
- **Nothing drafted is offered before approval.** Graph candidate mode and reason.

- **The practice covers help content and training.** It reaches Customer onboarding & education (Product Team) by a new context-map row in both teams' maps, which Customer Experience agrees to (steward survey, Customer Experience 11).

Not settled; each is an open question:

- Which accessibility rules and standards the practice draws on, in which jurisdictions (open question 2).

## Rules it depends on

- [`pt:catalog/policy/team-designs-its-own-product`](../../../product-team/knowledge-catalog/policies/team-designs-its-own-product.md) (Product Team, draft): the Technical Team supplies accessibility practice; the team adopts it where it helps.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md): whether accessibility practice counts as a recommendation in the one register is not settled by that policy (open question 5).
- [Engineering principles: user experience](../policies/engineering-principles-user-experience.md) (Technical Team, accepted), EP-UX-01, EP-UX-02 and EP-UX-04, approved as standards (The Board, 15 December 2026).
- Recorded, not yet as catalog entries: "Only approved standards are binding" (Technical domain map, Decisions from review); interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (`CLAUDE.md`, context-map design rules). Legal obligations on accessibility are constraints a team accepts as they are (`CLAUDE.md`), but none is in a catalog or the RAG.

## Used by

- `pt:journey/help-content-update`, stage 4, "Accessibility check of the content", with Accessibility design (Product Team). The journey map records a gap there (no capability covered the accessibility of help content and training); this capability now covers it (Customer Experience 11). The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `pt:journey/design-system-upkeep` (stage 1), `tech:journey/design-and-accessibility-practice-update` (stages 1 and 2) and `pt:journey/feature-delivery` (stage 3), "Design of the user experience", beside Accessibility design and Design method guidance (steward survey, Architecture & Standards 6).

## Specification

[`../specifications/accessibility-practice-guidance.feature`](../specifications/accessibility-practice-guidance.feature)

## Contract

[`../contracts/accessibility-practice-guidance.md`](../contracts/accessibility-practice-guidance.md) (draft). Cross-domain, on the existing row: [`../contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md`](../contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (draft; it holds only design methods so far, open question 3).

## Jurisdiction

The graph's mode reason says teams may rely on the practice "for legal duties". Which accessibility rules apply to Durion's products and help content (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it, and the Technical journey map records that it needs Legal advice. Going beyond the US and Canada (for example into the EU) would add further rules; not researched.

## Personal data

None is needed to draft or offer practice. A practice that involves testing with people with disabilities would lead a Product Team to handle personal data, possibly health-related, in its own work; what such a practice must carry from Business Support's privacy requirements is not recorded (open question 6).

## Open questions

1. **Help content and training.** Settled (steward survey, Customer Experience 11): the practice covers help content and training and reaches Customer onboarding & education by a new context-map row in both teams' maps. What remains is the graph description, which still says "when they design their own products"; the row is drawn (Technical context map, Product Teams).
2. **Which rules the practice draws on.** Which accessibility laws and standards apply, in which US states and Canadian provinces, is not recorded and not in the RAG; the Technical journey map names Legal advice as needed and records that no capability watches accessibility law.
3. **The row.** The row "design methods & systems" does not name accessibility practice, and its cross-domain contract holds only design methods. Whether accessibility practice is added to that contract or needs its own row is open.
4. **Demonstration and help.** The Design system steward's graph role note names "demonstration of design methods and accessibility practice". Whether the Technical Team demonstrates the practice on a team's own design or content when asked, and by which link (the row runs one way), is not recorded.
5. **The one register.** Whether offered practice and its adoption are recorded in the one register (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`, "Not settled by this rule").
6. **Practice involving people with disabilities.** Testing with users would involve personal data handled by the Product Team; which Business Support privacy requirements it must carry is not recorded. Needs agreement from `bss-data-management-security`.
7. **Withdrawing superseded practice.** When a rule changes, how practice already offered is withdrawn or replaced, and whether adopting teams are told, is not recorded.
8. **Coupling.** The Technical context map's domain coupling table records no pattern for Architecture & Standards to Product Teams; the Product Team map records an open host service from the Technical Team.
