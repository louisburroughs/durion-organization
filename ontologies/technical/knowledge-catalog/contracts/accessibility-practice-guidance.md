---
id: tech:catalog/contract/accessibility-practice-guidance
status: accepted
steward: tech:role/design-system-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/accessibility-practice-guidance
graph_nodes: [tech:capability/accessibility-practice-guidance]
sources:
  - tech:catalog/capability/accessibility-practice-guidance
  - tech:catalog/specification/accessibility-practice-guidance
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - pt:catalog/policy/team-designs-its-own-product
  - tech:catalog/policy/engineering-principles-user-experience
  - tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
---

# Accessibility practice guidance: capability contract

Promises every Product Team that accessibility practice offered by the Technical Team was approved by the Design system steward before it was offered; and promises that offered practice binds no team, that a requirement meant to bind every team goes the standards path, and that the Technical Team checks and approves nothing in a team's product. Written for `pt:journey/help-content-update`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Drafted accessibility practice | Accessibility practice, *Proposed:* drafted with AI from published accessibility standards (graph mode reason) | Design systems & UX practices, same subdomain | no | always |
| The approval or the decline of the practice | The Design system steward's decision on the drafted practice | Design system steward (`tech:role/design-system-steward`) | no | always, before practice is offered |
| *Proposed.* The accessibility rules and standards the practice draws on | Which laws and standards apply, and where | Open: no capability watches accessibility law; Legal advice is needed (Technical journey map, gap at stage 1) | no | Open |
| That the offered practice is asked for | A Product Team looks for the accessibility practice on offer | Product design & UX (Product Team); an input fact, not a request to approve | no | when a team asks |
| That the offered practice is asked for help content | The Education content author looks for practice while checking help content | Customer onboarding & education (Product Team), on the new context-map row decided in Customer Experience 11 (the row is added by the cartographers) | no | when a team asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted practice, awaiting approval | The draft | Design system steward | no |
| Offered accessibility practice | Accessibility practice a Product Team may apply in its own design work | Product design & UX (Product Team), by the context-map row "design methods & systems" (entry, open question 3) | no |
| *Proposed.* That practice is offered to no team | That the draft was declined or is not approved | Design systems & UX practices | no |
| Offered accessibility practice, for help content and training | The same practice, which covers help content and training | Customer onboarding & education (Product Team), on the new context-map row | no |
| An accessibility requirement for the standards path | A requirement judged to be needed by every team, to be proposed as a standard | Standards proposer (`tech:role/standards-proposer`), in Technical standards | no |

## Preconditions

1. Drafted accessibility practice exists (scenarios "Accessibility practice is offered ..." and "Drafted accessibility practice that is not approved ...", Given).
2. For practice to be offered: the Design system steward has approved it (scenario "Accessibility practice is offered to Product Teams once the Design system steward has approved it"; graph owner and candidate mode).
3. For offered practice to be listed: some practice has been offered (guarantee 3).

## Guarantees

1. Practice is offered only once the Design system steward has approved it (scenario "Accessibility practice is offered to Product Teams once the Design system steward has approved it"; graph mode reason).
2. *Proposed.* Drafted practice that is declined or not approved is offered to no team, and the practice already offered is unchanged (scenario "Drafted accessibility practice that is not approved is offered to no team").
3. Approved practice is offered to every Product Team's Product design & UX, on the context-map row "design methods & systems" (first scenario; Technical and Product Team context maps; graph relation "application of the accessibility practice").
4. Offered practice binds no team: a team applies it where it helps, by its own choice (scenario "A Product Team applies offered practice where it helps ..."; `pt:catalog/policy/team-designs-its-own-product`; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").
5. A requirement meant to bind every team is passed to the Standards proposer for the standards path and is not made binding through this capability (scenario "An accessibility requirement meant to bind every team goes the standards path"; `tech:journey/design-and-accessibility-practice-update`, stage 3; graph note on the Standards proposer).
6. The Technical Team makes no accessibility check for a team and approves no team's design or content (scenario "The Technical Team checks and approves nothing in a team's product"; Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?"; Technical domain map, purpose).
7. Approved practice covers help content and training and is offered to Customer onboarding & education as to Product design & UX (scenario "Offered practice covers help content and training"; steward survey, Customer Experience 11).

It promises nothing about which laws and standards the practice draws on or whether applying it meets any legal duty, about demonstration on a team's own work, about the one register, or about withdrawing superseded practice (entry, open questions 2, 4, 5 and 7).

## Error behaviour

All `tech.` codes marked *new* are proposed in this run's notes. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Practice is to be offered, or is asked for as offered, and the Design system steward has not approved it (precondition 2) | `tech.not-ready.accessibility-practice-not-approved` (*new*) | The practice is offered to no team (guarantee 2) | Takes the draft to the Design system steward |
| *Proposed.* The Design system steward declines drafted practice | `tech.declined.accessibility-practice-not-approved` (*new*) | The practice is offered to no team; practice already offered is unchanged (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* Drafted practice is asked about, approved or declined and none exists (precondition 1) | `tech.not-found.accessibility-practice-draft-not-found` (*new*) | Nothing is changed | Has the practice drafted |
| *Proposed.* Offered practice is asked for and none has been offered (precondition 3) | `tech.not-found.no-accessibility-practice-offered` (*new*) | Nothing is returned as offered; a draft is not returned in its place | Waits for, or asks for, practice; the team's own accessibility work is unaffected |
| The capability is asked to require a team to apply the practice, or to treat it as binding | `tech.declined.accessibility-practice-is-not-a-requirement` (*new*) | No team is required to apply it (guarantee 4); a requirement for every team goes to the Standards proposer (guarantee 5) | Looks to standards approved in Standards for requirements |
| The Technical Team is asked to make a team's accessibility check, or to approve a team's design or content | `tech.declined.accessibility-checks-are-made-by-the-team` (*new*) | No check is made and nothing is approved here (guarantee 6) | The Product Team makes its own check |
| The Technical Team is asked to design a team's feature | `tech.declined.products-are-designed-by-the-product-team` | Nothing is designed here (guarantee 6) | The Product Team designs its own feature in Product design & UX |
| *Proposed.* Practice is to be drafted or approved and the accessibility laws and standards it must draw on, and their jurisdictions, are not recorded | `tech.undecided.accessibility-rules-and-jurisdictions` (*new*) | Nothing is offered as meeting a legal duty on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Practice would involve testing with people, and the privacy requirements it must carry are not recorded | `tech.undecided.accessibility-practice-involving-users-privacy` (*new*) | Nothing is offered for it on an assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- "Only approved standards are binding" and "Demonstrate, don't police" (Technical domain map, Decisions from review and purpose; no catalog rule entry): guarantees 4 and 5, `tech.declined.accessibility-practice-is-not-a-requirement`.
- [`pt:catalog/policy/team-designs-its-own-product`](../../../product-team/knowledge-catalog/policies/team-designs-its-own-product.md) and the Decisions from review "Who covers design and user experience?": guarantees 4 and 6, `tech.declined.accessibility-checks-are-made-by-the-team`, `tech.declined.products-are-designed-by-the-product-team`.
- The capability's candidate mode and owner (graph): precondition 2, guarantees 1 and 2. A candidate, not a rule.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md): nothing in this contract records an adoption; whether practice belongs in the register is open (entry, open question 5).
- [`tech:catalog/policy/engineering-principles-user-experience`](../policies/engineering-principles-user-experience.md), EP-UX-01, EP-UX-02 and EP-UX-04 (accepted, The Board, 15 December 2026): the practice the capability offers.

## Related capabilities

Edges to other capabilities of `pt:journey/help-content-update`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Accessibility practice guidance | parallel_with | Accessibility design (`pt:capability/accessibility-design`) | Both in stage 4; the team applies the practice where it helps (guarantee 4; `pt:catalog/policy/team-designs-its-own-product`), so no `requires` is shown |

Not reported: an edge with User guide and help content authoring (stages 3 and 5); the practice now covers help content (guarantee 7), but no decision says whether the authoring requires or follows it.

## Links

- Capability entry: [`../capabilities/accessibility-practice-guidance.md`](../capabilities/accessibility-practice-guidance.md)
- Specification: [`../specifications/accessibility-practice-guidance.feature`](../specifications/accessibility-practice-guidance.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`team-designs-its-own-product`](../../../product-team/knowledge-catalog/policies/team-designs-its-own-product.md) (Product Team)
- Decisions: Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?"; Technical domain map, "Who approves technical standards?"
- Cross-domain contracts it relies on: [`design-systems-ux-practices-to-product-design-ux-design-methods-systems.md`](design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (draft; it exposes design methods only so far, entry open question 3).

## Open questions

1. Settled (Customer Experience 11): the practice covers help content and training and reaches Customer onboarding & education by a new context-map row; the row is for the cartographers to add (entry, open question 1).
2. Which accessibility laws and standards the practice draws on, US federal and state first, then Canada (entry, open question 2); not in the RAG.
3. Whether accessibility practice is added to the "design methods & systems" cross-domain contract or needs its own row (entry, open question 3).
4. Demonstration on a team's own design or content, and how a team asks (entry, open question 4).
5. Whether practice and its adoption go in the one register (entry, open question 5).
6. Practice involving testing with people, and the privacy requirements it carries (entry, open question 6). Needs agreement from `bss-data-management-security`.
7. Withdrawing superseded practice (entry, open question 7).
