---
id: tech:catalog/capability/documentation-and-permissions-checks
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/documentation-and-permissions-checks]
sources:
  - "ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, CI/CD practices & pipeline tooling: \"checks that reject missing or stale documentation and permissions\"; Scope decisions \"DevOps, CI/CD & reliability\" and \"Production operations\"; Decisions from review, \"Who approves technical standards?\")"
  - "ontologies/technical/domain-models/context-map.md (section 1: Technical standards | CI/CD practices & pipeline tooling | standards checks | Pipelines reject missing or stale documentation and permissions; section 2: Delivery Practices & Tooling to Product Teams, open host service; section 4, Product Teams: CI/CD practices & pipeline tooling | pipeline tooling, CI checks | Out to the team)"
  - "ontologies/product-team/domain-models/journey-map.md (Checking the ontology before a release, stage 4)"
  - "ontologies/technical/domain-models/journey-map.md (Turning an approved standard into a documentation and permissions check, stages 2 to 5; Proposing a new technical standard, stage 7; Revising the API documentation standards, stage 4; Putting the MCP catalog refresh into a product's pipeline, stage 3)"
  - "ontologies/technical/knowledge-graph/graph.yaml (capability, basis \"map\"; owner role, contributing role and relations)"
  - "guidelines/product-ontology/05-contracts-and-tools.md (Document at the point of implementation, Established; Generate the human and machine interfaces, Established; Proposed CI controls)"
  - "guidelines/product-ontology/06-quality.md (Checks to run: missing or stale OpenAPI documentation and permissions.yaml entries, every build; Proposed)"
  - tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/standards-check-definition
  - tech:catalog/capability/permissions-file-tooling
  - tech:catalog/capability/openapi-specification-generation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/capability/api-documentation
  - pt:catalog/capability/mcp-catalog-generation
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-006)
---

# Documentation and permissions checks

Provide pipeline checks that reject missing or stale documentation and permissions. The checks are supplied from the Technical Team; each Product Team runs them in its own pipeline on its own OpenAPI document and permissions file.

## Where it sits

Subdomain **CI/CD practices & pipeline tooling**, in the Technical Team's **Delivery Practices & Tooling** domain. The subdomain says where the responsibility sits; it does not act. The domain map names these checks in the subdomain's responsibility ("checks that reject missing or stale documentation and permissions"), and the graph records the capability with `basis: map`.

The graph relates the capability to:

- **Technical standards** (Architecture & Standards), "source of the standards the checks enforce". The Technical context map carries "standards checks" from there to this subdomain ("Pipelines reject missing or stale documentation and permissions"), realized in [`technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks`](../contracts/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md).
- **API documentation & contract tooling** (same domain), "source of the documentation and permission files checked". Subdomains in one domain may share a model; the coupling inside Delivery Practices & Tooling is a partnership (Technical context map, section 2).
- The Product Team's **DevOps**, "running of the checks in the team's pipelines". The row "pipeline tooling, CI checks" carries the checks there (both teams' context maps), realized in [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md). The coupling is an open host service, "Tooling the teams run themselves".

## Roles

- **Accountable:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- **Contributing:** API contract steward (`tech:role/api-contract-steward`), "Definition of the documentation and permissions files the checks inspect".
- **Beside it in the journey this entry is written for** (`pt:journey/pre-release-ontology-check`, stage 4, "Check of contracts, permissions and generated tools"): the Product Team's Contract and tool curator (`pt:role/contract-and-tool-curator`) and Product engineer (`pt:role/product-engineer`). The team's Delivery engineer (`pt:role/delivery-engineer`) runs the team's pipeline (`tech:journey/documentation-and-permissions-check-rollout`, stage 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**, with **AI-led and human-approved** as a secondary mode; provider **in-house**. Reason given there: "Presence and staleness checks are rules in code; a role owns the rules and approves AI-drafted changes to them." So a check gives the same result each time on the same files, and a change to its rules drafted with AI stands only once the owning role approves it.

## Starts when

- **The checks are built or changed:** Standards approves or revises a standard a pipeline can test, and a confirmed standards check definition reaches this subdomain (`tech:journey/documentation-and-permissions-check-rollout`, trigger and stage 2; `tech:journey/technical-standard-proposal`, stage 7); the API documentation standards are revised (`tech:journey/api-documentation-standard-revision`, stage 4); or the MCP catalog refresh is put into a product's pipeline and is paired with the checks (`tech:journey/mcp-catalog-pipeline-adoption`, stage 3).
- **A team runs the checks:** in its own pipeline, on every build (guide 6, Checks to run, *Proposed*), and before a release (`pt:journey/pre-release-ontology-check`, stage 4; journey trigger "A release of the product is being prepared, or a scheduled freshness check is due").
- **After a contract change:** in `pt:journey/contract-change-implementation`, the team runs the checks in its own pipeline at stage 5, after it updates the API documentation (stage 4) (decision, Delivery Practices & Tooling 5; needs agreement from `pt-product-development`).

## Ends when

- For a release of the checks: the checks, saying what each tests and from which confirmed definition, are available to the Product Teams' DevOps to take into their own pipelines (*Proposed:* "a release of the documentation and permissions checks").
- For a team's run: the team has the check result for its OpenAPI document and permissions file, a pass or a rejection, with each operation found missing documentation or a permission entry (*Proposed:* "documentation and permissions check findings"). In `pt:journey/pre-release-ontology-check` the findings go before the team at stage 6 for its release decision; a rejection is a finding the team weighs there, and blocks only where an approved standard or a check the team adopted makes it blocking (Open questions 2, closed).

## Exceptions

Settled by a recorded decision, a domain or context map, a catalog rule, an *Established* guideline or the graph (candidate):

- **Nothing runs in production from the Technical Team.** The checks run in the pipeline the Product Team operates; the Technical Team runs only its own tools-development sandboxes (Technical domain map, Scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **A check tests only what a confirmed definition states.** A check is built only from a standards check definition the Standards proposer has confirmed means what Standards approved, and tests no more than it states; only approved standards bind (cross-domain contract "standards checks", Permitted interactions; Technical domain map, "Who approves technical standards?").
- **The checks correct nothing and decide no permission.** A rejection names what is missing; the documentation is the team's (Product Team API documentation) and which permissions an operation requires is decided in the team's Permissions catalog maintenance (`tech:catalog/capability/permissions-file-tooling`, Where it sits).
- **The Technical Team approves or blocks no team's release.** It demonstrates rather than polices (Technical context map, design principle 2).
- **AI-drafted changes to the rules stand only on approval** by the owning role (graph mode reason, candidate).

Not settled; each is an open question:

- What "stale" means: out of step with what (Open questions 1).
- Whether a check may be made mandatory in Product Team pipelines (Open questions 3).
- What makes a release of the checks available, and whether a sandbox trial must come first (Open questions 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Technical domain map, "Who approves technical standards?" (only approved standards bind) and scope decisions "DevOps, CI/CD & reliability" and "Production operations": recorded; no catalog entry restates them.
- Product-ontology guide 5, "Document at the point of implementation" and "Generate the human and machine interfaces" (*Established*): what an operation's documentation holds and that `permissions.yaml` lists the permissions each operation requires. The approved standards these checks test are EP-OPS-06 and EP-SEC-06.
- Guide 5's proposed CI control "reject missing or stale documentation and permission entries" and guidelines rule 14 (*Proposed*): shown only as open questions.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-02 and EP-OPS-06.
- [Engineering principles: security](../policies/engineering-principles-security.md) (Technical Team, accepted), EP-SEC-06.

No law bears on this capability as far as the repository records.

## Used by

- `pt:journey/pre-release-ontology-check`, "Checking the ontology before a release", stage 4, "Check of contracts, permissions and generated tools". The specification and contract are written for this journey.
- `pt:journey/contract-change-implementation`, "Implementing a contract change", stage 5, "Documentation and permissions checks" (decision, Delivery Practices & Tooling 5).
- Also, in the graphs, not taken through phase 5 here: `tech:journey/documentation-and-permissions-check-rollout` (stage 2), `tech:journey/technical-standard-proposal` (stage 7), `tech:journey/api-documentation-standard-revision` (stage 4) and `tech:journey/mcp-catalog-pipeline-adoption` (stage 3).

## Specification

[`../specifications/documentation-and-permissions-checks.feature`](../specifications/documentation-and-permissions-checks.feature)

## Contract

[`../contracts/documentation-and-permissions-checks.md`](../contracts/documentation-and-permissions-checks.md) (draft). The checks reach the Product Teams' DevOps on [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), and confirmed definitions arrive on [`technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks`](../contracts/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md) (both draft).

## Personal data

None is needed. A finding names a product, an operation and what is missing. An OpenAPI document and a permissions file describe operations and permissions, not people.

## Open questions

1. **What "stale" means.** The domain map and guide 6 name stale documentation and permissions; nothing records against what staleness is judged (the implementation, the capability contract, the OpenAPI document for a permissions entry, or the deployed API version guide 6 names for the tool catalog). No scenario covers staleness until it is defined.
2. **The effect of a rejection.** *Closed* (open register 2, Q-006, consented in round 2 and confirmed by The Board, 10 December 2026): a rejecting check is a finding the Product Team weighs in its release decision; the team sets whether it blocks its own pipeline; it is a non-conformance only where an approved standard requires the check (Knowledge Engineering 2; Product Team decisions, Product Ontology 8 and 10). Where it blocks, the Product Team raises `pt.declined.blocking-check-failed`. The Technical Team approves or blocks nothing (contract guarantee 5).
3. **Mandatory or offered.** Whether a check for an approved standard may be made mandatory in Product Team pipelines (`tech:journey/documentation-and-permissions-check-rollout`, stage 4 gap; `tech.undecided.standards-check-mandatory-or-offered`).
4. **Release.** *Partly closed* (Delivery Practices & Tooling 4): a release of the checks is made available directly on the row "pipeline tooling, CI checks", versioned with Semantic Versioning, once a Pipeline tooling engineer other than its builder approves it. Still open: whether a trial on real product repositories in a sandbox (`tech:journey/documentation-and-permissions-check-rollout`, stage 3, candidate) must come first.
5. *Closed* (engineering principles approved as standards, 15 December 2026): EP-OPS-06 and EP-SEC-06 are approved standards from which checks are defined.
6. **Lines with neighbours in the same domain.** Permissions file tooling reports out-of-step permissions files and rejects nothing (its open question 4); OpenAPI specification generation leaves open whether it stops on incomplete documentation (its open question 3). The domain map puts rejection here; the split is *Proposed* in this entry and needs the API documentation & contract tooling side's agreement.
7. **Shortfalls to Standards or back to the Technical Team.** No context-map row carries a team's findings to Standards or to the Technical Team (`mgmt.undecided.shortfall-report-link-not-agreed`).
8. **Role question, parked:** who holds the Pipeline tooling engineer role is a role question for the Management domain map's open questions.
