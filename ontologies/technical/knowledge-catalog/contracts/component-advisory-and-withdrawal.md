---
id: tech:catalog/contract/component-advisory-and-withdrawal
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/component-advisory-and-withdrawal
graph_nodes: [tech:capability/component-advisory-and-withdrawal]
sources:
  - tech:catalog/capability/component-advisory-and-withdrawal
  - tech:catalog/specification/component-advisory-and-withdrawal
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/component-maintenance-and-release
  - tech:catalog/contract/recommended-component-watch
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
---

# Component advisory and withdrawal: capability contract

Promises the teams that adopted a shared component that, when it is found faulty, they are sent an advisory only once the Component maintainer has approved it, and that the advisory says whether a corrected release will come or the release is withdrawn; and promises that the Technical Team fixes, deploys and runs nothing in their products and that the advisory by itself requires nothing of them. Written for `bss:journey/vulnerability-remediation`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The faulty component | Which shared component, in the maintained reusable set, and which of its releases | Reusable frameworks & components, same subdomain | no | always |
| That the fault or vulnerability is confirmed | What is wrong with the component, and that it has been confirmed | *Proposed:* Open: Security operations & incident response, Business Support (Vulnerability tracking; for a vulnerability, the single notice on the context-map row "A single vulnerability notice, through component advisory and withdrawal"), or the Component maintainer (`tech:journey/component-fault-advisory`, stage 1, names both); a change to a recommendation from Component sourcing (watch contract, Outputs) | no | always |
| The adopting teams | Which teams the register shows as having adopted the component; the register counts adoption from each team's shipped-component records (steward survey, Architecture & Standards 9) | Reusable frameworks & components (register contract, Outputs, "The adopting teams of an item") | no | always |
| The rating of the vulnerability | Business Support's assessment of the risk. It follows Vulnerability tracking's single notice and is not waited for (Data Management & Security 6) | Security policy & risk, Business Support (Security risk assessment; same stage, no context-map row) | no | when given |
| A drafted advisory | The warning, *Proposed:* drafted with AI, with the proposal to correct or to withdraw | Reusable frameworks & components, same subdomain | no | always |
| The decision on the draft | The Component maintainer's approval or decline, and whether to correct or withdraw | Component maintainer (`tech:role/component-maintainer`) | no | always, before anything is sent |
| A review of the recommendation behind the component | Whether the sourcing recommendation still stands | Sourcing analyst (`tech:role/sourcing-analyst`; graph) | no | when the fault puts the recommendation in question |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted advisory, awaiting approval | The draft | Component maintainer | no |
| The component advisory | That a shared component the team adopted is faulty, what is wrong, and whether a corrected release will come or the release is withdrawn | Each adopting team. *Proposed:* Open: on which row it reaches Product engineering (entry, open question 4) | no |
| That a corrected release is needed | That a released component was found faulty and is to be corrected | Reusable frameworks & components, same subdomain (Component maintenance and release, Inputs) | no |
| The withdrawal of a release | That a release is available to no team for embedding | Reusable frameworks & components (the releases available); each adopting team | no |
| *Proposed.* That an advisory was issued, and to which teams | The record of the advisory | Reusable frameworks & components. Open: Security operations & incident response, for tracking to closure (no context-map row; entry, open question 4) | no |

The advisory names teams, never a person.

## Preconditions

1. The component is a shared component in the maintained reusable set (specification, first scenario, Given; graph description; Component maintenance and release, precondition 1).
2. The fault or vulnerability has been confirmed (first scenario, Given; `tech:journey/component-fault-advisory`, stage 1). *Proposed:* Open: by whom (entry, open question 6).
3. The register shows the teams that adopted the component (first scenario, Given; register contract, guarantee 3). Adoption counts from each team's shipped-component records (Architecture & Standards 9; entry, open question 3).
4. For an advisory to be sent, or a withdrawal or a request for a corrected release to take effect: the Component maintainer has approved it (first and second scenarios; graph mode reason).

## Guarantees

1. An advisory is sent only once the Component maintainer has approved it; *Proposed:* a drafted advisory that is not approved, or is declined, reaches no team and leaves the component's releases as they were ("A drafted advisory that is not approved reaches no team").
2. An approved advisory is sent to every adopting team the register shows ("An approved advisory reaches every team the register shows as having adopted the component").
3. The advisory states whether a corrected release will be issued or the faulty release is withdrawn (same scenario; graph description).
4. A corrected release is asked of Component maintenance and release and is available only once approved there; no release is published here ("A corrected release is made in Component maintenance and release"; that contract, guarantee 1).
5. A withdrawn release is available to no team for embedding, and no product changes until its own team acts ("A withdrawn release is available to no team and changes no product by itself").
6. The Technical Team fixes, deploys and runs nothing in a product (same scenario; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
7. The advisory by itself requires nothing of a team; what binds a team comes only from an approved standard or a Business Support security or privacy policy ("An advisory by itself requires nothing of a team"; `bss:catalog/policy/security-policies-published-once-for-every-team`, point 4).
8. Tracking a vulnerability to closure, rating it and responding to an incident are not done here (Technical domain map, scope decision "Security, identity & compliance"). No scenario states it.
9. One owner per item: for an item taken into the maintained reusable set, this capability both warns adopters and corrects or withdraws it; an item that is only a packaged innovation is warned about, corrected or withdrawn in Packaging & dissemination ("A packaged innovation not taken into the set is not warned about here"; Technical steward-survey decisions, Experimentation & Innovation 3).
10. For a vulnerability, the owning team gets one notice, sent from Vulnerability tracking at once within severity rules with the rating following, and adopters are found from each team's shipped-component inventory; no second security notice is sent from here ("A vulnerability reaches the owning team in one notice"; Business Support steward-survey decisions, Data Management & Security 6).

It promises nothing about when an advisory is sent, how a correction or withdrawal for a vulnerability is joined to Vulnerability tracking's notice, or what a team must do after it (entry, open questions 1, 2 and 7).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An advisory is to be drafted for something that is not a shared component in the maintained reusable set | `tech.declined.advisory-only-for-shared-components` | No advisory is drafted (precondition 1; guarantee 9) | The product's own team, with Vulnerability tracking in Business Support; Packaging & dissemination for a packaged innovation not taken into the set |
| *Proposed.* An advisory is to be drafted and the fault or vulnerability is not stated as confirmed | `tech.not-ready.component-fault-not-confirmed` | No advisory is drafted (precondition 2) | Has the fault confirmed; Open: by whom (entry, open question 6) |
| An advisory is to be sent, or a withdrawal or a request for a corrected release made, and the Component maintainer has not approved it | `tech.not-ready.component-advisory-not-approved` | Nothing is sent; releases are unchanged (guarantee 1) | Takes the draft to the Component maintainer |
| *Proposed.* The Component maintainer declines a drafted advisory | `tech.declined.component-advisory-not-accepted` | Nothing is sent; releases are unchanged (guarantee 1) | Changes the draft and proposes it again |
| *Proposed.* A drafted advisory is asked about, approved or declined and none exists | `tech.not-found.component-advisory-draft-not-found` | Nothing is changed | Has the advisory drafted |
| *Proposed.* The register does not show the component | `tech.not-found.recommendation-not-in-register` (existing) | No recipients are given (precondition 3) | Has the recommendation entered, if the Technical Team recommends the component |
| The capability is asked to fix, patch, upgrade or deploy a component in a product | `tech.declined.components-are-provided-not-run` (existing) | Nothing is changed in any product (guarantees 5 and 6) | The adopting team acts in its own product |
| The capability is asked to require a team to take a corrected release or to stop embedding a withdrawn one | `tech.declined.advisory-is-not-a-requirement` | Nothing is required of the team by the advisory (guarantee 7) | A requirement comes only from an approved standard (Standards) or a Business Support security or privacy policy |
| *Proposed.* It is needed whether, or by when, an adopting team must act on an advisory | `tech.undecided.advisory-action-required-of-adopters` | The advisory stands; nothing is required on an assumption | Stops and raises the open question (entry, open question 2) |
| The capability is asked to track a vulnerability to closure, rate it, respond to an incident, or send a security notice of its own for a vulnerability | `tech.declined.vulnerability-handling-sits-in-security-operations` | None of it is done here (guarantees 8 and 10) | Security operations & incident response, or Security policy & risk, in Business Support; Vulnerability tracking sends the single notice |
| *Proposed.* A confirmed fault is to be taken from, or an advisory passed to, Business Support, or an advisory sent to Product engineering, and no context-map row is shown to carry it | `tech.undecided.component-advisory-handover-not-agreed` | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A withdrawal of the standard billing integration is proposed | `tech.undecided.standard-billing-integration-withdrawal` | Nothing is withdrawn; the integration stays available | Stops and raises the open question (entry, open question 5) |
| *Proposed.* An issued advisory is later found wrong | `tech.undecided.component-advisory-found-wrong` | The advisory and any withdrawal stand as issued; nothing is reversed on an assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): precondition 3, guarantee 2.
- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 6 and the "provided, not run" error.
- [bss:catalog/policy/security-policies-published-once-for-every-team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (point 4): guarantee 7; its content is not in the repository.
- [tech:catalog/policy/one-standard-billing-service-for-every-product](../policies/one-standard-billing-service-for-every-product.md): why withdrawing the standard billing integration is undecided.
- Technical domain map, purpose "Demonstrate, don't police" and scope decisions "Security, identity & compliance" and "Production operations": guarantees 5 to 8. Domain-map statements, not yet catalog rules.
- The capability's candidate mode: precondition 4, guarantee 1. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `bss:journey/vulnerability-remediation`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Component advisory and withdrawal | requires | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Precondition 3 holds only because the register gives the adopting teams (register contract, guarantee 3; stage 2 before stage 3) |
| *Proposed.* Recommended component watch (`tech:capability/recommended-component-watch`) | precedes | Component advisory and withdrawal | Order only: stage 1 before stage 3. The watch passes on an approved change to a recommendation "for warning adopters" (watch contract, Outputs), but a fault can also come from Vulnerability tracking, so not `requires` |
| Vulnerability tracking (`bss:capability/vulnerability-tracking`) | triggers | Component advisory and withdrawal | The single vulnerability notice from Security operations & incident response reaches Reusable frameworks & components through this capability and starts it (open register bss-057, The Board, option A; Technical context map, row "A single vulnerability notice") |
| Component advisory and withdrawal | parallel_with | Security risk assessment (`bss:capability/security-risk-assessment`) | Same stage (3); the rating follows the single notice and is not waited for (Data Management & Security 6) |
| Component advisory and withdrawal | triggers | Component maintenance and release (`tech:capability/component-maintenance-and-release`) | A decision to correct starts a corrected release there (that contract, Inputs, "That a corrected release is needed"; its entry, Starts when) |
| *Proposed.* Component advisory and withdrawal | precedes | Live product maintenance (`pt:capability/live-product-maintenance`) | Order only: stage 3 before stage 4; the team fixes its own product, and no source says the advisory is what starts that work |

## Links

- Capability entry: [`../capabilities/component-advisory-and-withdrawal.md`](../capabilities/component-advisory-and-withdrawal.md)
- Specification: [`../specifications/component-advisory-and-withdrawal.feature`](../specifications/component-advisory-and-withdrawal.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md); [security policies](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"), scope decisions "Security, identity & compliance" and "Production operations", Decisions from review "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: none. Inside the domain it takes the adopting teams from [the register](recommendation-and-adoption-register.md) and hands a corrected release to [Component maintenance and release](component-maintenance-and-release.md).

## Open questions

1. Settled in part: one notice for a vulnerability, from Vulnerability tracking, with the rating following (Data Management & Security 6; guarantee 10). How a correction or withdrawal is joined to it is open (entry, open question 1). The undecided error rows for the order against the rating and for reach beyond the register were removed.
2. Whether, and by when, an adopting team must act (entry, open question 2).
3. Settled: adoption counts from each team's shipped-component records (Architecture & Standards 9; Data Management & Security 6). A context-map row for reading those records is still needed (entry, open question 3).
4. The hand-overs with no context-map row: the advisory to Business Support and out to Product engineering, and a confirmed fault other than a vulnerability; the single vulnerability notice comes in on its row (entry, open question 4).
5. Withdrawing the standard billing integration (entry, open question 5).
6. Who confirms the fault, and what follows an advisory found wrong (entry, open question 6).
7. No period for issuing an advisory (entry, open question 7).
8. No law is stated. Whether any law or customer contract requires notice of a vulnerability in software to those who use it (US: federal and the states involved, not listed; Canada differs federally and by province) has no source in the RAG.
