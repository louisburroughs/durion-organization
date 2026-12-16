---
id: tech:catalog/contract/documentation-and-permissions-checks
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/documentation-and-permissions-checks
graph_nodes: [tech:capability/documentation-and-permissions-checks]
sources:
  - tech:catalog/capability/documentation-and-permissions-checks
  - tech:catalog/specification/documentation-and-permissions-checks
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/standards-check-definition
  - tech:catalog/contract/permissions-file-tooling
  - pt:catalog/contract/api-documentation
  - pt:catalog/contract/mcp-catalog-generation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-006)
---

# Documentation and permissions checks: capability contract

Promises every Product Team that runs the checks in its own pipeline a result, a pass or a rejection naming each operation found missing documentation or a permission entry, that is the same each time on the same files, tests only what a confirmed standards check definition states and changes nothing in the team's files; and promises that the Technical Team runs nothing in production, decides no permission and approves or blocks no team's release. Written for `pt:journey/pre-release-ontology-check`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A confirmed standards check definition | What an approved standard requires of API documentation and permissions, in testable form, confirmed by the Standards proposer | Technical standards, on the row "standards checks" (cross-domain contract) | no | for building or changing a check |
| The definition of the files inspected | What the OpenAPI document and the permissions file hold, for the checks to inspect | API documentation & contract tooling (same domain); API contract steward (`tech:role/api-contract-steward`, graph contributing role) | no | for building or changing a check |
| *Proposed.* A drafted change to the check rules | Rules drafted with AI help from the inputs above | CI/CD practices & pipeline tooling, same subdomain (graph secondary mode) | no | for a change |
| *Proposed.* The approval or decline of the drafted change | The Pipeline tooling engineer's decision on the draft | Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`; graph mode reason) | no | always, before a change stands |
| The team's OpenAPI document | The product's OpenAPI.yaml, generated in the team's pipeline | The Product Team running the checks (API documentation; Contract and tool curator, Product engineer); it stays with the team | no | when a team runs the checks |
| The team's permissions file | The product's permissions.yaml | The Product Team running the checks (Permissions catalog maintenance); it stays with the team | no | when a team runs the checks |
| *Proposed.* What counts as stale | Against what documentation or a permission entry is judged out of date | Open (entry, open question 1) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release of the documentation and permissions checks | The checks, each saying what it tests and from which confirmed definition | DevOps (Product Team), on the row "pipeline tooling, CI checks" (cross-domain contract) | no |
| A documentation and permissions check result | A pass, or a rejection naming each operation found missing documentation or a permission entry, and what is missing | The Product Team running the checks: Contract and tool curator, Product engineer, Delivery engineer; it stays with the team | no |
| *Proposed.* That a drafted change does not stand | The draft was declined or not approved | CI/CD practices & pipeline tooling, same subdomain | no |

## Preconditions

1. For a check to be built or changed: a standards check definition exists for the standard meant, the standard is approved, and the Standards proposer has confirmed the definition (scenario "A check tests only what a confirmed standards check definition states"; cross-domain contract "standards checks", Exposed and Permitted interactions).
2. *Proposed.* For a drafted change to the rules to stand: the Pipeline tooling engineer has approved it (scenario "An AI-drafted change to the check rules stands only once the Pipeline tooling engineer approves it"; graph mode reason, candidate).
3. For a team's run: a release of the checks has been made available and the team has taken it into the pipeline it operates (scenario "The checks run in the team's own pipeline and the Technical Team decides nothing for the team"; Technical context map, open host service). A release is made available directly on the row "pipeline tooling, CI checks", versioned with Semantic Versioning, once a Pipeline tooling engineer other than its builder approves it (decision, Delivery Practices & Tooling 4); whether a sandbox trial must come first is open (entry, open question 4).
4. For a team's run: the team's OpenAPI document and permissions file are given (scenarios "An operation with missing documentation or no permission entry is rejected ..." and "Documentation and permissions that meet the definition pass", Given).
5. *Proposed.* For a check on staleness: what "stale" means is set. Open (entry, open question 1).

## Guarantees

1. A team's run gives a result: a pass, or a rejection that names each operation lacking the documentation the confirmed definition requires or lacking an entry in the permissions file, and what is missing (EP-OPS-06; second scenario; Technical domain map, CI/CD practices & pipeline tooling).
2. *Proposed.* The same release gives the same result on the same files, by rule, with no judgement on each case (first scenario; graph mode, deterministic).
3. No check is built from a definition that is not confirmed or from a standard that is not approved, and no check tests for more than a confirmed definition states (third scenario; cross-domain contract "standards checks"; Technical domain map, "Who approves technical standards?").
4. *Proposed.* A drafted change to the rules changes nothing in the release the teams have until the Pipeline tooling engineer approves it, and a declined draft goes nowhere (fourth scenario; graph mode reason).
5. The checks run in the pipeline the team operates; the Technical Team runs nothing in production, runs no team's pipeline, corrects no documentation, decides no permission and approves or blocks no team's release (fifth scenario; Technical domain map, Scope decisions "DevOps, CI/CD & reliability" and "Production operations"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`; Technical context map, design principle 2).
6. The checks change nothing in the team's OpenAPI document or permissions file, and the result stays with the team (first scenario; cross-domain contract "pipeline tooling, CI checks", Permitted interactions).
7. When a team changes a contract, it can run the checks in its own pipeline after it updates the API documentation and have the result before deployment (scenario "After a contract change the team runs the checks before deployment"; decision, Delivery Practices & Tooling 5, needs agreement from `pt-product-development`).
8. A release of the checks carries a Semantic Versioning version number and is approved by a Pipeline tooling engineer other than its builder (scenario "A release of the checks is versioned and approved by an engineer other than its builder"; decision, Delivery Practices & Tooling 4).
9. A rejection is a finding the Product Team weighs in its release decision; the team sets whether it blocks its own pipeline, and it is a non-conformance only where an approved standard requires the check. Where it blocks, the Product Team raises `pt.declined.blocking-check-failed`; the Technical Team blocks nothing (guarantee 5) (open register 2, Q-006, confirmed 10 December 2026; Knowledge Engineering 2; Product Team decisions, Product Ontology 8 and 10; scenario "A rejection is a finding the team weighs, and blocks only where the team or an approved standard makes it blocking").

Not promised, because nothing recorded supports it: what a stale entry is or that staleness is checked (precondition 5); that a rejection stops the team's pipeline or release by default (guarantee 9); that any team must run the checks; that a team's result reaches Standards or the Technical Team.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A check is to be built from a definition the Standards proposer has not confirmed | `tech.not-ready.standards-check-definition-not-confirmed` (existing) | No check is built from it (guarantee 3) | Waits for the confirmed definition |
| A check is to be built and no definition exists for the standard meant | `tech.not-found.standards-check-definition-not-found` (existing) | No check is built (guarantee 3) | Asks Technical standards for the definition |
| A check is sought for a proposal Standards has not approved | `mgmt.not-ready.standard-not-approved` (existing) | No check is built; the proposal binds no team (guarantee 3) | Takes the proposal through Standards first |
| A check is asked to test more than a confirmed definition states | `tech.declined.documentation-check-tests-only-what-is-defined` (new) | Nothing is added to the check (guarantee 3) | A further requirement comes through Standards and a new confirmed definition |
| *Proposed.* A drafted change to the rules is to stand, or to be released, before the Pipeline tooling engineer approves it | `tech.not-ready.documentation-check-rules-not-approved` (new) | The release the teams have is unchanged (guarantee 4) | Takes the draft to the Pipeline tooling engineer |
| *Proposed.* The Pipeline tooling engineer declines a drafted change | `tech.declined.documentation-check-rules-not-accepted` (new) | The draft goes nowhere; the release is unchanged (guarantee 4) | Redrafts from the confirmed definition |
| *Proposed.* A drafted change is approved or declined and no such draft exists | `tech.not-found.documentation-check-rules-draft-not-found` (new) | Nothing changes | Checks which draft is meant |
| The checks are asked for, or a team runs them, before a release has been made available | `tech.not-ready.documentation-and-permissions-checks-not-published` (new) | Nothing is checked (precondition 3) | Waits for a release |
| A team runs the checks and no OpenAPI document is given | `tech.not-found.openapi-document-not-found` (existing) | No result is given (precondition 4) | Generates the OpenAPI document or states which one is meant |
| A team runs the checks and no permissions file is given | `tech.not-found.permissions-file-not-found` (new) | No result is given on permissions; no operation is reported as having its entry (precondition 4) | States which permissions file is meant, or records one in Permissions catalog maintenance |
| *Proposed.* A check on staleness is to run and what "stale" means is not set | `tech.undecided.staleness-meaning-not-defined` (new) | No entry is reported stale or current on an assumed meaning (precondition 5) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A check is to be made mandatory in Product Team pipelines | `tech.undecided.standards-check-mandatory-or-offered` (existing) | The release stays available; nothing is imposed | Stops and raises the open question (entry, open question 3) |
| The Technical Team is asked to run the checks in a team's pipeline or to report a team's shortfall | `tech.declined.standards-checks-are-run-by-teams` (existing) | Nothing is run or reported by the Technical Team (guarantee 5) | The team runs the checks in its own pipeline |
| The checks are asked to correct documentation, add or decide a permission, or approve or block a release | `tech.declined.documentation-checks-correct-nothing` (new) | Nothing in the team's files or release is changed (guarantees 5 and 6) | The team corrects its documentation in API documentation and its permissions in Permissions catalog maintenance, and decides its own release |
| *Proposed.* A team's result is to reach Standards | `mgmt.undecided.shortfall-report-link-not-agreed` (existing) | Nothing is passed on an assumed link | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md): guarantee 5.
- Technical domain map, "Who approves technical standards?": precondition 1, guarantee 3. Scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Technical context map, open host service and design principle 2: guarantee 5. Domain-map and context-map statements, not yet catalog rules.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md), EP-OPS-06 (the pipeline rejects an incomplete API description): guarantee 1; EP-OPS-02. [Engineering principles: security](../policies/engineering-principles-security.md), EP-SEC-06 (entry, "Rules it depends on").
- The capability's candidate mode and owner (graph): precondition 2, guarantees 2 and 4. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `pt:journey/pre-release-ontology-check`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Documentation and permissions checks | requires | Delivery pipeline operation (`pt:capability/delivery-pipeline-operation`) | Precondition 3: a team's run happens only in the pipeline the team operates, into which the team takes the release as a pipeline change (Product Team glossary, "Pipeline change"). Stage 2 before stage 4 |
| Documentation and permissions checks | parallel_with | Contract compatibility checking (`tech:capability/contract-compatibility-checking`) | Same stage (4); guide 6 lists both checks for every build; no source orders them |
| Documentation and permissions checks | parallel_with | MCP catalog generation (`pt:capability/mcp-catalog-generation`) | Same stage (4); no source orders the check before generation |
| Documentation and permissions checks | precedes | Catalog change control (`pt:capability/catalog-change-control`) | Stage 4 before stage 6, where findings go before the team. Not `requires`: no source says the result is an input it needs |
| Documentation and permissions checks | precedes | Release planning and rollback (`pt:capability/release-planning-and-rollback`) | Stage 4 before stage 6. Not `requires`: a rejection is a finding the team weighs in its release decision, and blocks only where the team or an approved standard makes the check blocking (guarantee 9) |
| Documentation and permissions checks | precedes | Release deployment (`pt:capability/release-deployment`) | In `pt:journey/contract-change-implementation`, stage 5 before stage 6: the checks run before the release is deployed (Product Team decisions-steward-survey.md, Delivery Practices & Tooling 5; Release deployment contract, guarantee 7). Not `requires` (guarantee 9) |

In `pt:journey/contract-change-implementation`, proposed from the decision (Delivery Practices & Tooling 5): API documentation (`pt:capability/api-documentation`) `precedes` Documentation and permissions checks, which `precedes` Release deployment (`pt:capability/release-deployment`). Not `requires`: a rejection is a finding the team weighs before deployment, not a gate set here (guarantee 9).

## Links

- Capability entry: [`../capabilities/documentation-and-permissions-checks.md`](../capabilities/documentation-and-permissions-checks.md)
- Specification: [`../specifications/documentation-and-permissions-checks.feature`](../specifications/documentation-and-permissions-checks.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`engineering-principles-delivery`](../policies/engineering-principles-delivery.md) (EP-OPS-02, EP-OPS-06); [`engineering-principles-security`](../policies/engineering-principles-security.md) (EP-SEC-06)
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?"; Scope decisions "DevOps, CI/CD & reliability" and "Production operations".
- Cross-domain contracts it relies on: [`technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks`](technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md) (definitions arrive) and [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (the release reaches DevOps; its Exposed table lists these checks, third open register, tech3-011).
- Neighbours: [`permissions-file-tooling`](permissions-file-tooling.md), [`standards-check-definition`](standards-check-definition.md); Product Team [`api-documentation`](../../../product-team/knowledge-catalog/contracts/api-documentation.md) and [`mcp-catalog-generation`](../../../product-team/knowledge-catalog/contracts/mcp-catalog-generation.md).

## Open questions

1. What "stale" means (entry, open question 1): precondition 5.
2. *Closed* (open register 2, Q-006, 10 December 2026): the effect of a rejection is guarantee 9; `tech.undecided.documentation-check-rejection-effect-not-defined` is no longer raised here (entry, open question 2).
3. Whether a check may be made mandatory (entry, open question 3).
4. Whether a sandbox trial comes before a release (entry, open question 4): precondition 3. What makes a release available is decided (Delivery Practices & Tooling 4).
5. *Closed* (engineering principles approved as standards, 15 December 2026): EP-OPS-06 and EP-SEC-06 are approved standards from which checks are defined (entry, open question 5).
6. The line with Permissions file tooling and OpenAPI specification generation (entry, open question 6).
7. Findings to Standards or to the Technical Team (entry, open question 7).
