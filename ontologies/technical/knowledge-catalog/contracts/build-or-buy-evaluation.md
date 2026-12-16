---
id: tech:catalog/contract/build-or-buy-evaluation
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/build-or-buy-evaluation
graph_nodes: [tech:capability/build-or-buy-evaluation]
sources:
  - tech:catalog/capability/build-or-buy-evaluation
  - tech:catalog/specification/build-or-buy-evaluation
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-044)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-073)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-032)
---

# Build-or-buy evaluation: capability contract

Promises whoever acts on it (Shared vendor selection, Reusable frameworks & components, and the teams whose products could embed the component) that a recorded build-or-buy outcome was decided by the Sourcing analyst on a comparison of the options; and promises that evaluating buys nothing, contracts nothing, builds nothing and obliges no Product Team. Written for `mgmt:journey/shared-vendor-contracting`, stage 1. The grouping of inputs and outputs, and the term "build-or-buy outcome", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The component need | Which technical component is needed and what it must do | Component sourcing (build or buy); from a Product Team or Business Support, by service request (Procurement Advisory 4) | no | always |
| A request for a replacement vendor or component that a mandatory change needs | Which vendor or component a mandatory change replaces, and what the replacement must do | Technology portability & migration methods (Experimentation & Innovation), on the new two-way row with Component sourcing (build or buy) (fourth open register, tech4-073 link 2), under the cross-domain contract [`technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`](technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request.md) (tech5-032 A). Vendor checks and the contract stay with Procurement, on the existing Component sourcing row to Shared operations | no | when a mandatory change needs a replacement |
| Estimate of the build and upkeep effort | What building and keeping up the component would take | Component maintainer (`tech:role/component-maintainer`; graph, contributing role) | no | always |
| Fit with the reference architectures | How each option fits the reference architectures | Reference architect (`tech:role/reference-architect`; graph, contributing role) | no | always |
| Assessments of vendors, open-source components and licences | The technical fit of each option to source | Vendor and licence assessment, same subdomain (`tech:journey/build-or-buy-decision`, stage 2) | no | when an option to source exists |
| Recorded licence advice | The licence advice on an option to source, as recorded on receipt in Business Support's licence clearance record (steward survey, Architecture & Standards 7) | Intellectual property support, Business Support, on the context-map row "Licence advice, and a pointer to the licence clearance record" | no | when advice was given |
| A watch finding | A vulnerability, licence change, end of support, vendor failure or unmet requirement found on a recommended component (steward survey, Architecture & Standards 13) | Recommended component watch, same subdomain | no | for a review of a recommendation |
| A comparison of the options | How the options to source and to build compare, *Proposed:* prepared with AI. Open: against what (entry, open question 6) | Component sourcing (build or buy), same subdomain | no | always |
| The Sourcing analyst's decision | Whether the component is to be sourced or built | Sourcing analyst (`tech:role/sourcing-analyst`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The build-or-buy outcome | Whether the component is to be sourced or built, with the options compared | Component sourcing (build or buy) | no |
| The outcome, for the destination of the component | That a sourced or built component is to come | Reusable frameworks & components, same domain (context-map row "sourced or built components"); Component maintainer | no |
| The build-or-buy result for a mandatory change | Whether the replacement is to be sourced or built, with the options compared | Technology portability & migration methods, back on the same two-way row (tech4-073 link 2) | no |
| *Proposed.* That no outcome stands | That nothing is decided, or that the request was not one this capability takes | Whoever asked | no |
| A withdrawn outcome | That an outcome no longer stands, so pending intake stops and a review of components already in starts (steward survey, Architecture & Standards 8) | Reusable frameworks & components (Component intake; Component maintainer) | no |
| A changed recommendation | A recommendation the Sourcing analyst approved after a watch finding (steward survey, Architecture & Standards 13) | Component sourcing (build or buy); Reusable frameworks & components | no |

## Preconditions

1. A need for a technical component is stated (specification, first scenario, Given).
2. The options to source and to build have been compared, with the Component maintainer's estimate and the Reference architect's view of fit (specification, first scenario, Given; graph, contributing roles).
3. The Sourcing analyst has decided (graph mode reason; specification, "A comparison of options is not an outcome until the Sourcing analyst has decided").

## Guarantees

1. A build-or-buy outcome stands only by the Sourcing analyst's decision; a comparison, however complete, is not an outcome and nothing is sourced or built on it ("A comparison of options is not an outcome until the Sourcing analyst has decided").
2. A decided outcome is recorded in Component sourcing with the options that were compared ("The Sourcing analyst decides whether a technical component is sourced or built").
3. Evaluating buys nothing and drafts, signs and holds no contract ("Evaluating buys nothing and holds no contract").
4. An outcome obliges no Product Team to adopt the component: a Product Team's own choice stands unless a standard approved by the Management Team's Standards subdomain requires otherwise ("A build-or-buy outcome obliges no Product Team to adopt the component"; Technical domain map, "Demonstrate, don't police"). Billing is standardized by its own rule, not by this outcome.
5. The outcome is known in Reusable frameworks & components, where the sourced or built component is to go (first scenario; context-map row "sourced or built components").
6. Recorded licence advice on an option to source is taken into the decision ("Licence advice is an input to the decision"; steward survey, Architecture & Standards 7).
7. When an outcome is withdrawn, pending intake of the component stops and a review of components already in the maintained set starts; nothing is removed automatically. This capability holds that review after its own outcome is withdrawn: it re-evaluates the components in the maintained set that rest on the withdrawn outcome. No new capability holds it, and `tech:capability/component-advisory-and-withdrawal` stays limited to a fault in a shared component (tech-044, 9 December 2026) ("A withdrawn outcome stops pending intake and starts a review without removal"; steward survey, Architecture & Standards 8).
8. A changed recommendation after a watch finding stands only once the Sourcing analyst approves it here ("A watch finding triggers a review and a changed recommendation is approved here"; steward survey, Architecture & Standards 13).
9. An outcome of "source" for a component used across teams is bought, and its contract held, in the Management Team's Procurement; a Product Team buys and holds its own model provider account within its limits ("A component for shared use is bought in Procurement"; Business Support steward-survey decisions, Procurement Advisory 4).
10. A Product Team or Business Support reaches this capability by service request, and the outcome obliges it to nothing (guarantee 4; "A team reaches build-or-buy evaluation by service request"; Procurement Advisory 4).
11. Building the billing service is not weighed: it is a bought product ("Building the billing service is not weighed"; Business Support steward-survey decisions, Coaching & Advice 15).
12. A recommendation for a vendor every product depends on that Procurement has returned for a failed check, or because the vendor passed the checks but will not sign on acceptable terms ("returned: terms not agreed", mgmt-055, 9 December 2026), stands as "returned: checks failed" (or "returned: terms not agreed") until the Sourcing analyst either confirms the same vendor once the failure is remedied or approves a changed recommendation here; the outcome goes back to Procurement on the existing selection row and restarts the checks. Procurement's suggestion of another vendor is only a candidate for evaluation, and the Sourcing analyst decides whether to evaluate it ("A returned recommendation is confirmed again or replaced here"; decided 9 December 2026, L4).

## Error behaviour

The codes are proposed in this run's notes. No scenario covers the `undecided` rows. Guarantees 9 to 11 replace three undecided rows (Procurement Advisory 4; Coaching & Advice 15); no code is defined for a request to weigh building the billing service.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An evaluation is asked for and no component need is stated | `tech.not-ready.component-need-not-stated` | Nothing is compared or decided | States the need |
| An outcome is to be recorded, read as standing or acted on, and the Sourcing analyst has not decided | `tech.not-ready.build-or-buy-not-decided` | No outcome stands (guarantee 1) | Puts the comparison to the Sourcing analyst |
| *Proposed.* An outcome is asked about and none is recorded for the component | `tech.not-found.no-build-or-buy-outcome` | Nothing is returned as an outcome; a comparison is not returned in its place | Asks for an evaluation |
| The capability is asked to buy, to draft, sign or hold a contract, to select a vendor, or to build the component | `tech.declined.evaluation-buys-and-builds-nothing` | None of it is done here (guarantees 3 and 9) | Shared vendor selection for a vendor every product depends on; Procurement for a component used across teams, or the team within its limits for its own buying; Reusable frameworks & components for a built component |
| *Proposed.* An outcome is to be acted on and it is needed whether it is a decision or needs agreement elsewhere when money is spent | `tech.undecided.build-or-buy-outcome-standing` | The outcome stays as recorded; nothing is bought on it by assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A comparison needs criteria, weights or thresholds and none is recorded | `tech.undecided.build-or-buy-criteria-not-defined` | No option is ranked by an invented criterion | Stops and raises the open question (entry, open question 6) |
| An outcome is withdrawn, for example when the need falls away or a recommended component is reviewed | `tech.withdrawn.build-or-buy-outcome-withdrawn` | The outcome no longer stands; Reusable frameworks & components is told, pending intake stops and a review of components already in starts, without automatic removal (guarantee 7) | Asks for a new evaluation if the need remains |

## Rules enforced

- [mgmt:catalog/policy/corporate-buying-sits-in-procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (points 1 and 2): guarantee 3.
- [tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md): guarantee 3, for a vendor every product depends on.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): guarantee 4.
- The capability's candidate mode (graph: "needs an accountable role"): precondition 3, guarantee 1. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `mgmt:journey/shared-vendor-contracting`, and those the steward survey decisions imply in other journeys. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Vendor and licence assessment (`tech:capability/vendor-and-licence-assessment`) | precedes | Build-or-buy evaluation | Order only, from `tech:journey/build-or-buy-decision` (stage 2 before stage 3); in this journey both are in stage 1. Not `requires`: an evaluation with no option to source needs no assessment |
| Recommended component watch (`tech:capability/recommended-component-watch`) | triggers | Build-or-buy evaluation | The watch's finding triggers this capability, which approves a changed recommendation (steward survey, Architecture & Standards 13). In `tech:journey/recommended-component-watch` and `tech:journey/shared-vendor-reselection` |
| Component intake (`tech:capability/component-intake`) | requires | Build-or-buy evaluation | Intake requires a standing build-or-buy outcome, and a withdrawal stops pending intake (steward survey, Architecture & Standards 8). Replaces the earlier `precedes` |

No edge to Shared vendor selection or Billing service sourcing (same stage) is reported: no source says a shared vendor is selected only after an outcome of "source" (entry, open question 7), and for billing the route is set by its own rule. No edge to later stages is reported: nothing this capability produces is an input of a contract there.

## Links

- Capability entry: [`../capabilities/build-or-buy-evaluation.md`](../capabilities/build-or-buy-evaluation.md)
- Specification: [`../specifications/build-or-buy-evaluation.feature`](../specifications/build-or-buy-evaluation.feature)
- Rules: [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (Management Team); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md); [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police"); scope decision "Billing"; steward survey, Architecture & Standards 7, 8 and 13.
- Cross-domain contracts it relies on: [`technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`](technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request.md), on the two-way row with Technology portability & migration methods (tech4-073 link 2; fifth open register, tech5-032 A, 11 December 2026), owned by the sending side; the row "sourced or built components" is inside the Architecture & Standards domain. The contract does not set the method's timing (tech5-068, The Board's P-22).

## Open questions

1. Whether the outcome is a decision or a recommendation that needs agreement elsewhere when money is spent (entry, open question 1): guarantee 1 and the first scenario rest on the graph description.
2. Settled: Procurement buys a component used across teams (Procurement Advisory 4; guarantee 9).
3. Settled: building the billing service is not weighed (Coaching & Advice 15; guarantee 11).
4. Settled in part: a Product Team or Business Support reaches this capability by service request (Procurement Advisory 4; guarantee 10). A Product Team's request travels on the two-way row with the Product Teams; no row carries a request from Business Support.
5. The graph relates the capability to Business Support's Sourcing & purchasing; no context-map row runs there (entry, open question 5).
6. What the options are weighed against (entry, open question 6).
7. The order of the four Technical Team capabilities in stage 1 (entry, open question 7).
