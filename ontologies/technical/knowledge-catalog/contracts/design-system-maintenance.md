---
id: tech:catalog/contract/design-system-maintenance
status: accepted
steward: tech:role/design-system-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/design-system-maintenance
graph_nodes: [tech:capability/design-system-maintenance]
sources:
  - tech:catalog/capability/design-system-maintenance
  - tech:catalog/specification/design-system-maintenance
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems
  - mgmt:catalog/contract/corporate-brand-stewardship
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml (capability and roles accepted; mode a candidate)
  - tech:catalog/policy/engineering-principles-user-experience
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-028)
---

# Design system maintenance: capability contract

Promises every Product Team that a released design system version contains only changes the Design system steward approved, that it binds no team and that the Technical Team designs no product; and promises the Management Team's Brand & corporate communications that the corporate brand, including its design system, is not changed here. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a design system change | That design patterns proven in products, or a need shared by several products, call for a new or revised release (`tech:journey/design-system-release-and-adoption`, trigger) | Design systems & UX practices. *Proposed:* Open: patterns collected with a Product Team's Product design & UX cross on no context-map row (entry, open question 2) | no | always |
| The revised accessibility practice | Accessibility practice the design system is revised with | Design systems & UX practices, same subdomain (`tech:journey/design-and-accessibility-practice-update`, stage 2) | no | when accessibility practice changes |
| *Proposed.* An approved corporate brand change | A change to the corporate logos, design system or style guide, decided and published | Brand & corporate communications (Management Team). Open: no context-map row, and how the corporate design system relates to the Technical Team's is undecided (entry, open question 1) | no | open |
| Versioning and release of shared components | The version under which the design system's shared components are released | Component maintainer (`tech:role/component-maintainer`, graph contribution) | no | when the release holds shared components |
| The Design system steward's decision | Approval of the drafted change for design quality and consistency, or not | Design system steward (`tech:role/design-system-steward`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted design system change | A change, *Proposed:* prepared with AI help; in no release until approved | Design system steward | no |
| The design quality check of a drafted change | The Design system steward's check of the drafted change for design quality and consistency, recorded before the release approval (guarantee 7; open register 2, tech2-028) | Component maintenance and release (`tech:capability/component-maintenance-and-release`, Reusable frameworks & components) | no |
| A released design system version | A design system version containing only approved changes. It is released, and the event `design-system-released` emitted, in Component maintenance and release, not here (guarantee 7; open register 2, tech2-028) | Design systems & UX practices; Product design & UX (Product Team), on the row "design methods & systems" | no |
| That nothing is released | That the drafted change is not approved, *Proposed:* with reasons; the released version is unchanged | *Proposed:* Whoever proposed the change | no |

## Preconditions

1. A design system change has been drafted from a stated need: proven patterns, a need shared by several products, or revised accessibility practice (specification, first and second scenarios, Given; `tech:journey/design-system-release-and-adoption`, trigger).
2. For a release: the Design system steward has approved the change for design quality and consistency (graph mode reason, candidate; specification, "A design system change the Design system steward approves is released for teams to adopt").
3. *Proposed.* For a change that would carry a corporate brand change into the Technical Team's design systems: how the corporate design system relates to them is decided. Open (entry, open question 1); until then such a change stops on `mgmt.undecided.corporate-and-technical-design-system-relation`.

## Guarantees

1. A released design system version contains only changes the Design system steward approved; *Proposed:* AI drafts and updates components and approves none ("A design system change the Design system steward approves is released for teams to adopt"; graph mode reason).
2. A drafted change that has not been approved is in no release, and the released design system stays as it was ("A drafted change that is not approved is in no release").
3. A released design system binds no team: each Product Team chooses whether to adopt it; a requirement on every team comes only from a standard approved in Standards ("A released design system binds no team and designs no product"; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").
4. The Technical Team designs no product, approves no team's design and changes no product's own design system, which stays in Product design & UX (same scenario; Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?").
5. The corporate brand, including the corporate design system, is not changed in Design systems & UX practices; a change to it is asked for in Brand & corporate communications ("The corporate brand's design system is not changed in Design systems & UX practices"; Management domain map, Brand & corporate communications).
6. A released version is made available to every Product Team's Product design & UX on the row "design methods & systems" (first scenario; context maps; cross-domain contract `tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems`).
7. The design system is released in `tech:capability/component-maintenance-and-release`, where the Component maintainer gives the one release approval; this capability prepares the release and checks design quality (the Design system steward's check) before that approval, and gives no release approval of its own ("The design system is released in Component maintenance and release after its design quality is checked"; tech-048, 9 December 2026).

## Error behaviour

Codes are defined in the Technical Team's [`errors.md`](errors.md) and the Management Team's [`errors.md`](../../../management/knowledge-catalog/contracts/errors.md). `tech.declined.products-are-designed-by-the-product-team`, `tech.undecided.what-counts-as-a-recommendation` and `mgmt.undecided.corporate-and-technical-design-system-relation` exist; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A release is asked for, or a change asked about as released, and the Design system steward has not approved it | `tech.not-ready.design-system-change-not-approved` | No release contains it (guarantee 2) | Takes the draft to the Design system steward |
| The Design system steward declines a drafted change | `tech.declined.design-system-change-not-accepted` | Nothing is released; the released version is unchanged (guarantee 2) | Changes the draft and proposes it again, or drops it |
| *Proposed.* A drafted change is asked about, approved or declined and none exists | `tech.not-found.design-system-change-draft-not-found` | Nothing changes | Has the change drafted |
| *Proposed.* A released design system is asked for and none has been released | `tech.not-found.no-design-system-released` | No draft is returned in its place | Waits for, or asks for, a release; the team's own design work is unaffected |
| A released design system is asked to be required of a team or treated as binding | `tech.declined.design-system-is-not-a-requirement` | No team is required to adopt it (guarantee 3) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| The Technical Team is asked to design a product, approve a team's design or change a product's own design system | `tech.declined.products-are-designed-by-the-product-team` | Nothing is designed, approved or changed here (guarantee 4) | The Product Team does it in Product design & UX |
| A change to the corporate logos, design system or style guide is brought here | `tech.not-permitted.corporate-brand-changed-in-technical-team` | Nothing in the corporate brand is changed (guarantee 5) | Asks Brand & corporate communications for the change |
| *Proposed.* A change would carry a corporate brand change into the Technical Team's design systems, and how the two relate is not decided | `mgmt.undecided.corporate-and-technical-design-system-relation` | The released design system stays as it was | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A released design system, or a team's adoption of it, is to be entered in the one register | `tech.undecided.what-counts-as-a-recommendation` | Nothing is entered | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: not applied; whether a design system is in the register is undecided (last error).
- Guarantees 3 to 5 rest on recorded decisions and domain maps cited there, not yet catalog entries. Guarantees 1 and 2 rest on the accepted specification; that AI drafts and approves nothing rests on the graph's mode reason (candidate).
- [`tech:catalog/policy/engineering-principles-user-experience`](../policies/engineering-principles-user-experience.md), EP-UX-02, EP-UX-10 and EP-UX-13 (accepted, The Board, 15 December 2026). Which guarantee each backs is open.
- No external constraint is enforced: no accessibility law is in the RAG.

## Related capabilities

Edges to other capabilities of `mgmt:journey/corporate-brand-change` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Corporate brand stewardship (`mgmt:capability/corporate-brand-stewardship`) | precedes | Design system maintenance | The brand change is designed at stages 1 and 2 and published and rolled out at stage 5. Order only: whether a corporate change reaches the Technical Team's design systems at all is undecided (precondition 3) |
| *Proposed.* Design system maintenance | parallel_with | Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | Both sit in stage 5, "Publication and roll-out"; neither contract takes the other's output |
| Design system maintenance | precedes | Component maintenance and release (`tech:capability/component-maintenance-and-release`) | Outside this journey: the design system is released in Component maintenance and release, and this capability prepares it and checks design quality before the release approval (open register, tech-048). Added from the graph (contract-table review, 13 December 2026) |

No `requires` edge is reported: no precondition here holds because another capability of this journey produced it. No edge to Marketing method library, Brand usage rules or Consensus decision-making: no source links them to the design system.

## Links

- Capability entry: [`../capabilities/design-system-maintenance.md`](../capabilities/design-system-maintenance.md)
- Specification: [`../specifications/design-system-maintenance.feature`](../specifications/design-system-maintenance.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical and Product Team domain maps, Decisions from review, "Who covers design and user experience?"; Technical domain map, Decisions from review, "Who approves technical standards?"; Management domain map, Brand & corporate communications row.
- Cross-domain contracts it relies on: [`design-systems-ux-practices-to-product-design-ux-design-methods-systems.md`](design-systems-ux-practices-to-product-design-ux-design-methods-systems.md) (existing; its "A design system" row is open until it is updated from this contract). On the Management side: [`corporate-brand-stewardship`](../../../management/knowledge-catalog/contracts/corporate-brand-stewardship.md); no row joins it to this capability.

## Open questions

1. What stage 5 of `mgmt:journey/corporate-brand-change` asks of this capability, and how the corporate design system relates to the Technical Team's design systems (entry, open question 1); precondition 3 and the third input rest on it.
2. No context-map row brings proven patterns in from Product design & UX (entry, open question 2).
3. Decided (tech-048, 9 December 2026): the design system is released in Component maintenance and release, where the Component maintainer gives the release approval; this capability prepares it and checks design quality before then (guarantee 7). In the tool design the check is the operation `record-design-quality-check`, and the release and its event are in Component maintenance and release (open register 2, tech2-028). The undecided code for co-approval of a release is no longer used here (see the notes' error-code rows).
4. Whether a released design system is in the one register (entry, open question 4).
5. Withdrawing or superseding a released version, and telling adopting teams (entry, open question 5).
6. The existing cross-domain contract lists "A design system" as open; its Exposed row should be completed from guarantees 1, 2 and 6 here, by its owner.
7. No law is stated. Accessibility requirements bearing on a design system's components (US federal and the states involved, not listed; Canada differs federally and by province) have no source in the RAG.
