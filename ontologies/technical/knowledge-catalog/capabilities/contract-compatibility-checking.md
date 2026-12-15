---
id: tech:catalog/capability/contract-compatibility-checking
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/contract-compatibility-checking]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (tech:capability/contract-compatibility-checking; its part_of, relates_to and owned_by edges)
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, API documentation & contract tooling; purpose; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (Specification & contract methods to API documentation & contract tooling, "capability & cross-domain contracts"; CI/CD practices & pipeline tooling to Product Teams, "pipeline tooling, CI checks"; domain coupling)
  - ontologies/technical/domain-models/journey-map.md (Providing and evolving contract compatibility checks; Releasing the specification and contract method, stage 4)
  - ontologies/product-team/domain-models/journey-map.md (Changing product behavior through the catalog first, stage 5; Keeping contracts, API documentation and the MCP catalog in step, stage 2; Checking the ontology before a release, stage 4)
  - ontologies/product-team/domain-models/context-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - guidelines/product-ontology/06-quality.md
  - mgmt:rag/organizational-operating-model
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - pt:catalog/contract/contract-definition
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-032)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
---

# Contract compatibility checking

Provides checks that detect incompatible changes between versions of an API contract (graph description, meaning unchanged).

## Where it sits

API documentation & contract tooling subdomain, Delivery Practices & Tooling domain, Technical Team ("... checks that reject an incomplete description or an incompatible contract change", Technical domain map). (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Specification & contract methods (Knowledge Engineering) as the "source of capability and cross-domain contracts", carried by the context-map row "capability & cross-domain contracts" ([cross-domain contract](../contracts/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts.md)), and to CI/CD practices & pipeline tooling, in the same domain, as the "running of the checks in pipelines". CI/CD practices & pipeline tooling reaches each Product Team's DevOps with "pipeline tooling, CI checks" ([cross-domain contract](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md)); no row carries a release from API documentation & contract tooling to a Product Team; a warning of a fault in delivery tooling goes to DevOps on its own row (fourth open register, tech4-056): a release of the check reaches Product Teams only on "pipeline tooling, CI checks" (open register 2, tech2-032; Open questions, 1).

## Roles

- Accountable: API contract steward (`tech:role/api-contract-steward`).
- Contributing: Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`), "running of the compatibility checks as pipeline steps".
- When a Product Team runs the check: its Contract and tool curator and Product engineer (`pt:role/contract-and-tool-curator`, `pt:role/product-engineer`; `pt:journey/catalog-first-behavior-change`, stage 5; `pt:journey/pre-release-ontology-check`, stage 4) and its Delivery engineer (`pt:role/delivery-engineer`; `tech:journey/contract-compatibility-check-lifecycle`, stage 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: "Comparing two versions of a contract for incompatible changes is rule-based and runs as code."

## Starts when

- The check is to be built or revised: a team or the contract method asks for detection of breaking API changes, or a missed break is found (trigger of `tech:journey/contract-compatibility-check-lifecycle`, stage 2), or the contract method is released and the tooling is aligned with it (`tech:journey/specification-method-release`, stage 4).
- A Product Team runs the check in its own pipeline on a changed contract: when a roadmap item changes the product's contracts and permissions (`pt:journey/catalog-first-behavior-change`, stage 5), when a contract changes (`pt:journey/contract-and-tool-release-cycle`, stage 2), or before a release (`pt:journey/pre-release-ontology-check`, stage 4).

## Ends when

A release of the contract compatibility check, saying what it compares and which kinds of change it reports as incompatible, is available to CI/CD practices & pipeline tooling to integrate into pipeline tooling (*Proposed:* "a release of the contract compatibility check"; `tech:journey/contract-compatibility-check-lifecycle`, stage 3); or, when a team runs it, the team has the check's findings on the two versions of its contract (*Proposed:* "contract compatibility findings"), which stay with the team. The journey's outcome is that "teams run a current compatibility check that reports incompatible contract changes before release".

## Exceptions

Settled by recorded decisions:

- The Technical Team runs no team's pipeline and nothing in production; Product Teams run the check themselves (Technical domain map, purpose, Delivery Practices & Tooling and scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md)).
- The check is developed and tested only in the Technical Team's tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- The check reports; it changes nothing in a team's contracts and approves or blocks nothing. The team stays accountable for its own ontology, its contracts included ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md); Technical context map, Delivery Practices & Tooling to Product Teams, open host service, "Tooling the teams run themselves").
- The check reads contracts in the approved form of the contract method, not in a draft (cross-domain contract on the row "capability & cross-domain contracts", permitted interactions).
- Only standards approved by the Management Team's Standards subdomain bind a team; guide 6's "Contract compatibility | Every build" and guide 5's "verify contract compatibility" are *Proposed* CI controls, so running the check is advice until approved (Technical domain map, Decisions from review, "Who approves technical standards?").

- **One route to teams.** A release of the check reaches Product Teams only on the row "pipeline tooling, CI checks" (CI/CD practices & pipeline tooling to DevOps), and DevOps takes it into the team's pipeline; its results stay inside the team; no row carries a release from API documentation & contract tooling to a Product Team; a warning of a fault in delivery tooling goes to DevOps on its own row (fourth open register, tech4-056) (open register 2, tech2-032).

Not settled; each is an open question:

- Who runs the check in the Product Team (a role question; Open questions, 1).
- How a deliberate breaking change is versioned and announced (journey-map gap, `tech:journey/contract-compatibility-check-lifecycle`, stage 2) (Open questions, 4).
- Which kinds of change count as incompatible (Open questions, 2).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [The catalog is updated before the product's behaviour changes](../../../product-team/knowledge-catalog/policies/catalog-updated-before-behavior-changes.md) (Product Team, draft): the journey this entry is written for runs the check before engineering changes the code.
- Guide 5, "Backend contracts" (*Established*): "Use contract validation to preserve behavior when a module is replaced and to detect incompatible changes" (also operating model, section on contracts). No catalog entry restates it.
- Guide 5, Proposed CI controls, and guide 6, "Contract compatibility | Every build" (*Proposed*): shown only as open questions.
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (Technical Team, accepted), EP-ARC-07: contracts change by addition; a breaking change gets a new version beside the old one, checked by a compatibility check.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-01, EP-OPS-02 and EP-OPS-07.

## Used by

- `pt:journey/catalog-first-behavior-change`, stage 5, "Update of contracts and permissions" (written for this).
- `pt:journey/contract-and-tool-release-cycle`, stage 2, "Compatibility check".
- `pt:journey/pre-release-ontology-check`, stage 4, "Check of contracts, permissions and generated tools".
- `tech:journey/contract-compatibility-check-lifecycle`, stage 2, "Building or revision of the check".
- `tech:journey/specification-method-release`, stage 4, "Alignment with contract tooling".
- `tech:journey/delivery-tooling-fault-response`, stage 3, "Warning of adopters".

## Specification

[`../specifications/contract-compatibility-checking.feature`](../specifications/contract-compatibility-checking.feature)

## Contract

[`../contracts/contract-compatibility-checking.md`](../contracts/contract-compatibility-checking.md) (draft). The release reaches teams through CI/CD practices & pipeline tooling ([`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), which today holds only the dependency watch tooling; the only route, open question 1, closed by open register 2, tech2-032).

## Open questions

1. *Closed* (open register 2, tech2-032, 10 December 2026): a release of the check reaches Product Teams only on the row "pipeline tooling, CI checks" (to `pt:subdomain/devops`), as contract guarantee 5 states; DevOps takes it into the team's pipeline; its results stay inside the team; no row carries a release from API documentation & contract tooling to a Product Team; a warning of a fault in delivery tooling goes to DevOps on its own row (fourth open register, tech4-056). Who runs the check is a role question, left open (parked for the Management domain map's open questions). Earlier text: **The route to Product Teams.** The graph relates this capability to CI/CD practices & pipeline tooling for "running of the checks in pipelines", and that subdomain's row "pipeline tooling, CI checks" reaches DevOps. Both subdomains are in Delivery Practices & Tooling, so they may share a model without a row. *Proposed:* the check reaches teams on that row, and its cross-domain contract (open question 1 there) gains the check. In this journey, though, the check is run by the Contract and tool curator, in Contracts & MCP tool catalog, not by DevOps. Needs agreement from `pt-product-ontology` and `pt-product-development`; the same gap is recorded for OpenAPI generation (`tech:catalog/capability/openapi-specification-generation`, open question 1).
2. **What is compared, and what counts as incompatible.** The graph says "versions of an API contract" and relates the capability to the source of "capability and cross-domain contracts". Whether the check compares the capability and cross-domain contracts, the generated `OpenAPI.yaml`, or both, and which kinds of change it reports as incompatible, is not recorded. The rules are to come from the contract method (`tech:journey/contract-compatibility-check-lifecycle`, stage 1), which does not state them (`tech:catalog/contract/capability-and-cross-domain-contract-method`).
3. **What follows an incompatible change.** *Closed on the Technical side* (open register 2, Q-126, the same reading as Q-006, confirmed by The Board on 10 December 2026): a reported incompatible change is a finding the Product Team weighs in its release decision; the team sets whether it blocks its own pipeline, and it is a non-conformance only where an approved standard requires the check (contract guarantee 6). The Product Team records the same question from its side (`pt:catalog/contract/contract-definition`, open question 3, `pt.undecided.incompatible-contract-change`); that code is the Product Team's and this decision does not retire it.
4. **Deliberate breaking changes.** *Partly settled* (EP-ARC-07): a breaking change gets a new version that runs beside the old one until every consumer has moved. Still open: how it is announced (journey-map gap).
5. **Missed or false findings.** The lifecycle ends with "Learning from missed or false findings" (`tech:capability/tooling-needs-gathering`), but no context-map row carries a team's findings back to the Technical Team.
6. **Which earlier version the change is compared with:** the version last released with the product, or the version tied to the catalog version (`pt:journey/contract-and-tool-release-cycle`, stage 6), is not recorded.
7. *Closed* (Delivery Practices & Tooling 4, applied here under open register tech-033): a release of the check, once integrated as pipeline tooling by CI/CD practices & pipeline tooling, is made available directly on the "pipeline tooling, CI checks" row, versioned with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder (the gap in `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`, open question 3, is closed). Open question 1 is now closed by open register 2, tech2-032; who runs the check in the Product Team stays a role question.
