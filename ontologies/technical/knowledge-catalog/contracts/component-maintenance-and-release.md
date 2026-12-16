---
id: tech:catalog/contract/component-maintenance-and-release
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/component-maintenance-and-release
graph_nodes: [tech:capability/component-maintenance-and-release]
sources:
  - tech:catalog/capability/component-maintenance-and-release
  - tech:catalog/specification/component-maintenance-and-release
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/contract/standard-billing-integration
  - tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-028)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Component maintenance and release: capability contract

Promises every Product Team that a release of a shared framework or component is available only once the Component maintainer has approved it, and under its own version; and promises that the Technical Team embeds, deploys and runs it in no product and that a release by itself requires nothing of any team. Written for `tech:journey/billing-service-sourcing-and-integration`, stage 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The component to be released | Which shared framework or component, in the maintained reusable set | Reusable frameworks & components, same subdomain (Component intake; context-map rows "reusable components" and "sourced or built components") | no | always |
| A drafted release | What the release is to contain, *Proposed:* drafted with AI, and the version it is to carry | Reusable frameworks & components, same subdomain | no | always |
| The approval or the decline of the release | The Component maintainer's decision on the drafted release | Component maintainer (`tech:role/component-maintainer`) | no | always, before a release is available |
| That a corrected release is needed | That a released component was found faulty | Reusable frameworks & components, same subdomain (Component advisory and withdrawal) | no | when a release corrects a fault |
| An approved change to the standard billing integration | The integration as built and approved in Standard billing integration | Reusable frameworks & components, same subdomain (Standard billing integration) | no | when the release is of the billing integration (steward survey, Architecture & Standards 10) |
| The design quality check of a drafted change | The Design system steward's check of a drafted design system change for design quality and consistency (guarantee 13) | Design systems & UX practices (Design system maintenance, `record-design-quality-check`), same domain | no | when the release is of a design system (tech-048; open register 2, tech2-028) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted release, awaiting approval | The draft | Component maintainer | no |
| A release of the shared component | The component as products may embed it, identified by its version | Product engineering, Product Teams (context-map row "frameworks, standard billing integration", out to the team) | no |
| That a drafted release is not available | That the draft was declined or is not approved | *Proposed:* Whoever drafted or asked for the release | no |
| A released version, for the register | Which version of which item was released | Reusable frameworks & components, same subdomain (Recommendation and adoption register) | no |
| A released design system version | A design system version containing only changes the Design system steward checked and the Component maintainer approved; the event `design-system-released` is emitted here (guarantee 13; open register 2, tech2-028) | Product design & UX, Product Teams (context-map row "design methods & systems") | no |
| A release of the standard billing integration | The integration each product embeds, containing only approved changes; the event `billing-integration-released` is emitted here instead of `component-release-published` (guarantee 14; Q-122) | Product engineering, Product Teams (context-map row "frameworks, standard billing integration", out to the team) | no |

Data of a product's customers is neither an input nor an output: the Technical Team runs the component nowhere.

## Preconditions

1. The component is in the maintained reusable set (specification, first scenario, Given; graph description of Component intake: "Taking packaged innovations and sourced or built components into the maintained reusable set").
2. A release of the component has been drafted (first scenario, Given).
3. For a release to be available: the Component maintainer has approved it (first scenario; rests on the capability's candidate mode).

## Guarantees

1. A release is available to Product Teams only once the Component maintainer has approved it ("A release of a shared component is available only once the Component maintainer has approved it").
2. A release that is available is identified by its own version (same scenario; graph description, "versioning"). What a version means is open (open question 3).
3. A drafted release that is not approved is available to no team, and every product keeps the release it embeds ("A drafted release that is not approved is not available").
4. A declined release does not stand and the releases already available are unchanged ("A declined release does not stand").
5. A release is available to every Product Team for embedding (first scenario; context-map row "frameworks, standard billing integration").
6. Components are provided, not run: the Technical Team embeds, deploys and runs nothing in a product ("Shared components are provided to Product Teams and run by them"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
7. A release changes no product by itself: a product changes only by its own team's embedding of the release (same scenario).
8. A release requires nothing of a team: where no approved standard requires the component, a team that does not embed it is asked for nothing, and the release stays available ("A release binds no team"; Technical domain map, "Demonstrate, don't police").
9. The standard billing integration is released here, and the Component maintainer approves it once, not a second time at release ("The standard billing integration is released here with one approval"; steward survey, Architecture & Standards 10). The one approval is the release approval given here; Standard billing integration has no approval of its own (tech-048, 9 December 2026).
10. Tooling products do not embed is not released here: the domain that builds it releases it, its owning capability approving the build and the release ("Tooling that products do not embed is released by the domain that builds it"; Architecture & Standards 10, amended in review).
11. An AI & Agent Engineering item the team has agreed is a shared component products embed, taken into the maintained set, is released here ("An AI & Agent Engineering item agreed to be a shared component is released here"; same decision).
12. Every released version is entered in the one register ("Every released version is entered in the one register"; same decision, citing AI & Agent Engineering 1).
13. The design system is released here too; Design system maintenance prepares it and checks design quality before the release approval given here ("The design system is released here after its design quality is checked"; tech-048, 9 December 2026).
14. A release of the standard billing integration is published here and gives Product Teams one event ("A release of the standard billing integration gives Product Teams one event"), `tech:event/component-maintenance-and-release/billing-integration-released`, emitted instead of `component-release-published` for that component; Standard billing integration publishes no release and emits no event of its own (Q-122, the billing-integration fold, open register 2 confirmation apply; precedent tech2-028; confirmed by The Board on 10 December 2026 with the round-2 consent).

It promises nothing about what was checked before approval, about what may change between versions, or about how and when adopting teams learn of a release (open questions 2 to 4).

## Error behaviour

All codes are new and are proposed in this run's notes, except the last four, which came here from Standard billing integration with its publish operation (Q-122). No scenario covers the `undecided` and `not-found` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A release is to be drafted or published for something that is not in the maintained reusable set | `tech.not-found.component-not-in-reusable-set` | Nothing is released (precondition 1) | Has the component taken in through Component intake |
| A release is to be published, or is asked for as available, and the Component maintainer has not approved it | `tech.not-ready.component-release-not-approved` | The release is available to no team (guarantee 3) | Takes the draft to the Component maintainer |
| The Component maintainer declines a drafted release | `tech.declined.component-release-not-accepted` | The release is available to no team; releases already available are unchanged (guarantee 4) | Changes the draft and proposes it again |
| *Proposed.* A drafted release is asked about, approved or declined and none exists | `tech.not-found.component-release-draft-not-found` | Nothing is changed | Has the release drafted |
| *Proposed.* A release of a component is asked for and none has been published | `tech.not-found.no-component-release-published` | Nothing is returned as a release; a draft is not returned in its place | Waits for, or asks for, a release |
| The capability is asked to embed, deploy or run a component in a product, or to make a team take a release | `tech.declined.components-are-provided-not-run` | None of it is done here (guarantees 6 to 8) | The Product Team embeds and runs by its own choice; a requirement on every team comes only from an approved standard |
| The capability is asked to withdraw a release, or to warn the teams that adopted it | `tech.declined.component-withdrawal-sits-in-advisory-and-withdrawal` | No release is withdrawn here; a corrected release can still be drafted | Component advisory and withdrawal (same subdomain) |
| *Proposed.* A release is to be approved and it is needed what must be checked first (approved standards, security and privacy policy, licence clearance, testing) | `tech.undecided.component-release-checks` | Nothing is treated as checked by assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* It is needed what a version means, what may change between versions, or how long an earlier release stays available | `tech.undecided.component-versioning-scheme` | Releases keep the versions they carry; nothing is promised between versions | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed how adopting teams are told of a release, or whether or by when a team must take one | `tech.undecided.component-release-notice-and-uptake` | The release stays available; no product is changed (guarantee 7) | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A release of the standard billing integration is to be published and no billing provider has been selected | `tech.not-found.no-shared-vendor-selected` | Nothing is released (guarantee 14; `standard-billing-integration` precondition 1) | Has the provider selected in Shared vendor selection |
| The capability is asked, for the standard billing integration, to embed, deploy or run it in a product, to configure the billing service, to give access to the provider's console, or to collect revenue | `tech.declined.integration-is-provided-not-run` | None of it is done here (guarantee 6; `standard-billing-integration` guarantee 5) | The Product Team's DevOps embeds and runs; Revenue collection & billing operations configures and collects; Workplace technology & support for console access |
| *Proposed.* A release of the standard billing integration is to be published and it is needed what must be checked first (billing requirements, security and privacy policy, approved standards, testing) | `tech.undecided.billing-integration-checks-before-release` | Nothing is treated as checked by assumption | Stops and raises the open question (`standard-billing-integration` entry, open question 1) |
| *Proposed.* It is needed whether, or by when, a Product Team must take a release of the standard billing integration, or how teams are told | `tech.undecided.billing-integration-release-uptake` | The release stays available; no product is changed (guarantee 7) | Stops and raises the open question (`standard-billing-integration` entry, open question 2) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 6 and the "provided, not run" error.
- `tech:catalog/policy/one-standard-billing-service-for-every-product`: the one recorded limit on guarantee 8 (billing is not a team's free choice). Nothing in this contract enforces it; Standard billing integration's contract does.
- The Technical domain map's purpose rule "Demonstrate, don't police": guarantees 7 and 8. A domain-map statement, not yet a catalog rule.
- The accepted entry, Exceptions, "A drafted release is not a release", and the specification's first three scenarios: precondition 3, guarantees 1, 3 and 4.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md), EP-ARC-08, and [`tech:catalog/policy/engineering-principles-security`](../policies/engineering-principles-security.md), EP-SEC-03 and EP-SEC-12 (accepted, The Board, 15 December 2026). Which guarantee each backs is open.

## Related capabilities

Edges to other capabilities of `tech:journey/billing-service-sourcing-and-integration`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Standard billing integration (`tech:capability/standard-billing-integration`) | precedes | Component maintenance and release | The integration built there is released here (steward survey, Architecture & Standards 10); replaces the earlier parallel_with edge |
| Component maintenance and release | triggers | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Every released version is entered in the register (guarantee 12; Architecture & Standards 10); replaces the earlier order-only precedes edge |
| *Proposed.* Component maintenance and release | precedes | Billing integration operation (`pt:capability/billing-integration-operation`) | Order only: stage 5 before stage 7. That capability's `requires` edge is to Standard billing integration, reported in that contract |
| Component maintenance and release | requires | Component intake (`tech:capability/component-intake`) | Outside this journey (`tech:journey/shared-component-lifecycle`, stages 1 and 2): precondition 1, "The component is in the maintained reusable set", holds only because Component intake's guarantee 1 made it true. Added from the graph (contract-table review, 13 December 2026) |
| Design system maintenance (`tech:capability/design-system-maintenance`) | precedes | Component maintenance and release | Outside this journey: the design system is released here, and Design system maintenance prepares it and checks design quality before the release approval (open register, tech-048). Reported in that contract too |

No edge to Shared vendor contract ownership, Contract drafting or Billing provider management (stage 4) is reported from this side: no source shows any of them giving this capability anything. No edge to the two Billing service configuration capabilities (stage 6) is reported: no source shows a release waiting for, or feeding, configuration.

## Links

- Capability entry: [`../capabilities/component-maintenance-and-release.md`](../capabilities/component-maintenance-and-release.md)
- Specification: [`../specifications/component-maintenance-and-release.feature`](../specifications/component-maintenance-and-release.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"), scope decision "Production operations".
- Cross-domain contracts it relies on: [`reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md`](reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md) (draft; its "Frameworks" row is still marked open there).

## Open questions

1. Decided (tech-048, 9 December 2026): the one approval of the billing integration is the release approval here (guarantee 9; entry, open question 1).
2. What is checked before a release is approved (entry, open question 2).
3. What a version means and how long an earlier release stays available (entry, open question 3).
4. How adopting teams are told of a release, and whether a team must ever take one (entry, open question 4).
5. Decided (Architecture & Standards 10, amended; AI & Agent Engineering 8; tech-048): what is released here is what is in the maintained reusable set (precondition 1), including the billing integration, the design system and an AI & Agent Engineering item agreed to be a shared component (guarantees 9, 11 and 13); tooling products do not embed is released by the domain that builds it (guarantee 10). An item not in the set is refused with `tech.not-found.component-not-in-reusable-set`; `tech.undecided.component-release-scope` is retired (open register 2, confirmations point 16, 10 December 2026).
6. Planned retirement of a healthy component has no capability (entry, open question 6).
7. The cross-domain contract for the row "frameworks, standard billing integration" states nothing yet for frameworks; it is not rewritten here.
8. No law is stated. Licence terms that attach to a component released for others to embed (US: federal copyright law and the contract law of the states involved, not listed; Canada differs federally and by province) have no source in the RAG.
9. Decided (Q-122, confirmed 10 December 2026): the publish operation and event of Standard billing integration are folded in here; a release of the integration emits `billing-integration-released` from this capability instead of `component-release-published` (guarantee 14). The Product Team's consumer (`pt:capability/billing-integration-operation`) is to name the new event id.
