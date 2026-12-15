---
id: tech:catalog/capability/build-or-buy-evaluation
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/build-or-buy-evaluation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Component sourcing (build or buy); purpose rule "Demonstrate, don't police"; scope decision "Billing")
  - ontologies/technical/domain-models/context-map.md (subdomain link Component sourcing to Reusable frameworks & components, "sourced or built components"; External parties, "Technology vendors & open-source communities")
  - ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component)
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on; Exiting or replacing a critical vendor)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/policy/one-standard-billing-service-for-every-product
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

# Build-or-buy evaluation

Decides, for a technical component, whether to source it or build it. It evaluates and decides the route; it buys nothing, signs nothing, builds nothing and obliges no Product Team to adopt the result.

## Where it sits

Subdomain **Component sourcing (build or buy)**, in the Technical Team's **Architecture & Standards** domain ("Deciding whether to source or build components", domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Reusable frameworks & components**, in the same domain ("destination of the sourced or built component"); context-map row "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components".
- Business Support's **Sourcing & purchasing** ("sourcing and purchasing advice"). No context-map row runs between Component sourcing and Sourcing & purchasing (Open questions 5).

**Technology portability & migration methods** (Experimentation & Innovation) asks here for a replacement vendor or component that a mandatory change needs, and gets the build-or-buy result back, on a new two-way row between the two subdomains (fourth open register, tech4-073 link 2, 11 December 2026). The graph already relates `tech:capability/cross-team-migration-method` to this subdomain ("selection of the replacement vendor or component"). Vendor checks and the contract stay with Procurement.

## Roles

- **Accountable:** Sourcing analyst (`tech:role/sourcing-analyst`). The decision "needs an accountable role; AI gathers options and compares them" (graph mode reason). The role's own description speaks of "build-or-buy recommendations" (Open questions 1).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Estimate of the build and upkeep effort for the build option". Reference architect (`tech:role/reference-architect`): "Fit of each option with the reference architectures".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "The decision weighs cost, risk and strategy and needs an accountable role; AI gathers options and compares them."

## Starts when

- A team or the Technical Team needs a technical component that several products could embed, and the options have been assessed (`tech:journey/build-or-buy-decision`, trigger and stages 1 to 3).
- A vendor every product will depend on is being chosen (`mgmt:journey/shared-vendor-contracting`, stage 1), or replaced (`mgmt:journey/supplier-exit`, stage 3; `tech:journey/mandatory-change-method-supply`, stage 2).
- A recommended component has a vulnerability, a licence change or an end of support and the recommendation is reviewed (`tech:journey/recommended-component-watch`, stage 3).
- A finding of Recommended component watch triggers it: the watch also covers vendor failure and unmet requirements, and its finding triggers this capability, which approves any changed recommendation (steward survey, Architecture & Standards 13). This is what starts the replacement of a shared component's vendor (`tech:journey/shared-vendor-reselection`).
- Other journeys use it at a point where a team weighs a purchase: `tech:journey/agent-framework-recommendation` (stage 4), `bss:journey/open-source-licence-clearance` (stage 1), `bss:journey/purchase-advice` (stage 3), `pt:journey/product-purchase-to-payment` (stage 2), `pt:journey/team-vendor-exit` (stage 2). A Product Team or Business Support reaches it there by service request (Business Support steward-survey decisions, Procurement Advisory 4).

## Ends when

The Sourcing analyst has decided whether the component is to be sourced or built, and the **build-or-buy outcome** is recorded in Component sourcing with the options that were compared; or, after a watch finding, a changed recommendation has been approved here or the recommendation left as it was. Licence advice recorded in Business Support's licence clearance record is an input to the decision (steward survey, Architecture & Standards 7). What follows (assessing and selecting a vendor, buying, building, taking the component into the reusable set) is other capabilities' work.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Evaluating buys nothing.** Buying for the corporation sits in Procurement; a Product Team buys for itself within its limits ([Corporate buying sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md), points 1 and 2, Management Team, draft). For a vendor every product depends on, the contract is held in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)).
- **An outcome binds no Product Team.** "Demonstrate, don't police": adoption is driven by demonstrated value and only standards approved by the Management Team's Standards subdomain bind (Technical domain map, purpose). A build-or-buy outcome is not a standard.
- **Billing is the recorded exception to free choice:** it stays standardized ([policy](../policies/one-standard-billing-service-for-every-product.md)), and the billing service is a bought product, so building it is not weighed here (Business Support steward-survey decisions, Coaching & Advice 15).
- **A component for shared use is bought in Procurement.** The Management Team's Procurement buys and holds the contract for anything used across teams; a Product Team buys and holds its own model provider account within its limits (Procurement Advisory 4).
- **Teams reach it by service request.** A Product Team or Business Support asks for an evaluation by service request; the outcome obliges the team to nothing (Procurement Advisory 4).
- **A comparison prepared with AI is not an outcome.** The accountable role decides (graph mode reason; candidate).
- **A withdrawn outcome stops pending intake and starts a review.** When an outcome is withdrawn, pending Component intake of that component stops, and a review of components already in the maintained set starts; nothing is removed automatically (steward survey, Architecture & Standards 8). This capability holds that review after its own outcome is withdrawn: it re-evaluates the components in the maintained set that rest on the withdrawn outcome. No new capability is added, and `tech:capability/component-advisory-and-withdrawal` stays limited to a fault in a shared component (tech-044, 9 December 2026).
- **A changed recommendation is approved here.** Recommended component watch finds; this capability approves a changed recommendation, keeping one sourcing decision point (steward survey, Architecture & Standards 13).
- **A vendor returned for terms not agreed is handled the same way (mgmt-055, 9 December 2026).** A vendor that passed the checks but will not sign on acceptable terms returns as "returned: terms not agreed", and the recommendation stands as "returned" until this capability confirms or changes it.
- **A returned vendor is confirmed again or replaced here.** When Procurement returns a vendor every product depends on because it failed the supplier risk assessment, the exit plan or the vendor security and privacy check, the recommendation stands as "returned: checks failed" and nothing is contracted. This capability either confirms the same vendor once the failure is remedied or approves a changed recommendation, which comes back to Procurement on the existing selection row and restarts the checks. Procurement may suggest another vendor only as a candidate for evaluation; the Technical Team decides whether to evaluate it (L4, 9 December 2026).

Not settled; each is an open question:

- Whether the outcome is a decision or a recommendation that needs agreement elsewhere when money is spent (Open questions 1).
- What the options are weighed against (Open questions 6).

## Rules it depends on

- [Corporate buying sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (Management Team, draft), points 1, 2 and 5 (the limits for outside buying are set in Governance; their values are not yet defined).
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- [There is one standard billing service for every product](../policies/one-standard-billing-service-for-every-product.md) (Technical Team, draft).
- Technical domain map, purpose: "Practices and tooling, not execution" and "Demonstrate, don't police". Recorded; no catalog entry.

## Used by

- `mgmt:journey/shared-vendor-contracting`, "Contracting a vendor every product depends on", stage 1, Selection of the vendor. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/build-or-buy-decision` (stage 3), `tech:journey/agent-framework-recommendation` (stage 4), `tech:journey/recommended-component-watch` (stage 3), `tech:journey/mandatory-change-method-supply` (stage 2), `mgmt:journey/supplier-exit` (stage 3), `bss:journey/open-source-licence-clearance` (stage 1), `bss:journey/purchase-advice` (stage 3), `pt:journey/product-purchase-to-payment` (stage 2), `pt:journey/team-vendor-exit` (stage 2) and `tech:journey/shared-vendor-reselection` (stage 1).

## Specification

[`../specifications/build-or-buy-evaluation.feature`](../specifications/build-or-buy-evaluation.feature)

## Contract

[`../contracts/build-or-buy-evaluation.md`](../contracts/build-or-buy-evaluation.md) (draft). Cross-domain contract: [`technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`](../contracts/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request.md), on the two-way row with Technology portability & migration methods (tech4-073 link 2; fifth open register, tech5-032 A, 11 December 2026), owned by the sending side; it does not set the method's timing (tech5-068, The Board's P-22).

## Personal data

None is needed. Options, vendors and components are facts about organizations and software. A named contact person at a vendor, or a sole trader, would be personal data held in Component sourcing; never in this repository.

## Open questions

1. **Decision or recommendation.** The graph description says "Deciding"; the Sourcing analyst's role description says "build-or-buy recommendations"; `tech:journey/build-or-buy-decision`, stage 3, records the gap: "Whether the recommendation is a decision or needs agreement elsewhere when money is spent is not stated; the outside-buying limits are not yet defined." This entry follows the graph description. If the outcome is only a recommendation, the specification's first scenario changes.
2. **Who buys a component sourced for shared use.** Settled: the Management Team's Procurement buys and holds the contract for anything used across teams (Procurement Advisory 4). The gap in `tech:journey/build-or-buy-decision`, stage 4, can be dropped (graph, not edited here).
3. **Billing.** Settled: the billing service is a bought product; building it is not weighed (Coaching & Advice 15).
4. **What other teams ask of it.** Settled in part: teams reach this capability by service request (Procurement Advisory 4). The request from a Product Team travels on the two-way row with the Product Teams (Technical context map); no row carries a request from Business Support.
5. **Links the graph has and the context maps do not:** Component sourcing to Business Support's Sourcing & purchasing ("sourcing and purchasing advice").
6. **What the options are weighed against.** The graph mode reason names cost, risk and strategy; no criteria, weights or thresholds are recorded, and none is invented here.
7. **Order within stage 1 of this journey.** Build-or-buy evaluation, Vendor and licence assessment, Billing service sourcing and Shared vendor selection share one stage; `tech:journey/build-or-buy-decision` puts assessment (stage 2) before evaluation (stage 3). Whether a shared vendor can be selected before an outcome of "source" is recorded is not stated.
8. **Role question, parked:** who holds the Sourcing analyst role is a role question for the Management domain map's open questions.
