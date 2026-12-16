---
id: tech:catalog/contract/permissions-file-tooling
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/permissions-file-tooling
graph_nodes: [tech:capability/permissions-file-tooling]
sources:
  - tech:catalog/capability/permissions-file-tooling
  - tech:catalog/specification/permissions-file-tooling
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/openapi-specification-generation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-032)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - tech:catalog/policy/engineering-principles-security
---

# Permissions file tooling: capability contract

Promises MCP tool generation a release of the permissions file tooling that says what it checks, and promises every Product Team that uses it on its own files findings on where its `permissions.yaml` and its OpenAPI document are out of step, and entries proposed for operations that have none, that change nothing until the team approves them and that decide no permission. Written for `pt:journey/existing-product-ontology-build`, stage 19. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The MCP generators' expected format of the permissions file | What the generators need from `permissions.yaml` | MCP tool generation (graph: MCP generator maintainer contributes) | no | for a release. Open: not recorded (entry, open question 2) |
| A tools-development sandbox | An isolated, non-production sandbox to develop and test the tooling | Tools-development sandboxes (`tech:catalog/policy/tools-development-sandboxes-are-non-production`) | no | for a release |
| The OpenAPI document | The product's `OpenAPI.yaml`: the operations it exposes | The Product Team (generated with OpenAPI specification generation or otherwise); it stays with the team | no | when a team uses it |
| The permissions file | The product's `permissions.yaml`: the permissions each operation requires | The Product Team's Contracts & MCP tool catalog (Permissions catalog maintenance; Contract and tool curator); it stays with the team | no | when a team uses it; absent for a product that has none yet |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release of the permissions file tooling | The tooling, with what it checks and the file format it expects | MCP tool generation (row "OpenAPI.yaml, permissions.yaml"; cross-domain contract). To Product Teams: only on the row "pipeline tooling, CI checks and release practice", to DevOps (`pt:subdomain/devops`), which takes it into the team's pipeline (guarantee 6) | no |
| Permissions file findings | Each operation with no permission entry, and each entry for no operation | The Product Team using it (Contract and tool curator, Product engineer); they stay with the team | no |
| Proposed entries | For each operation with no entry, a proposed entry for the team to complete and approve | The Product Team's Contract and tool curator, for Permissions catalog maintenance | no. *Proposed:* Open: what an entry holds (entry, open question 3) |

## Preconditions

1. For a release: the tooling has been developed and tested in a tools-development sandbox (scenario "The permissions file tooling is released only after it is tested in a tools-development sandbox"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
2. For a team's use: the team's DevOps has taken a release, received on the row "pipeline tooling, CI checks and release practice", into the team's own pipeline (open register 2, Q-126, extending tech2-032).
3. For a team's use: the product's OpenAPI document is given (scenario "A Product Team finds where its permissions file and its OpenAPI document are out of step"; graph description "alongside the OpenAPI document").
4. For a proposed entry: the OpenAPI document holds an operation with no entry in the permissions file (scenario "Entries proposed for new operations wait for the team's own approval").

## Guarantees

1. A release says what it checks and is available to MCP tool generation as the description of its input (scenario "The permissions file tooling is released only after it is tested in a tools-development sandbox"; Technical context map, row "OpenAPI.yaml, permissions.yaml").
2. When a team checks its files, it has the permissions file findings; nothing in the permissions file or the OpenAPI document is changed; the Technical Team runs no pipeline and nothing in production (scenario "A Product Team finds where its permissions file and its OpenAPI document are out of step"; Technical domain map, scope decisions).
3. A proposed entry goes to the Contract and tool curator, and no permission is recorded until the team approves it in its own Permissions catalog maintenance (scenario "Entries proposed for new operations wait for the team's own approval"; Product Team graph, candidate mode of `pt:capability/permissions-catalog-maintenance`).
4. The Technical Team decides no permission and approves or blocks nothing; the team stays accountable for its permissions file (scenario "The tooling decides no permission"; Technical context map, design principle 2).
5. *Proposed.* The same release gives the same findings on unchanged files (scenario "The same files give the same findings"). Rests on the graph's candidate mode.
6. A release of the tooling reaches Product Teams only on the row "pipeline tooling, CI checks" (label widened to "pipeline tooling, CI checks and release practice"; CI/CD practices & pipeline tooling to DevOps, `pt:subdomain/devops`); DevOps takes it into the team's pipeline, the findings stay with the team, and no row is drawn from API documentation & contract tooling to a Product Team (open register 2, Q-126, extending tech2-032; confirmed by The Board on 10 December 2026; scenario "A release reaches a Product Team only through its DevOps on the pipeline tooling row", added by the third open register, tech3-012).

Not promised, because nothing recorded supports it: that an out-of-step file is rejected in the team's pipeline (entry, open question 4); that the permission mapping is checked against Business Support's security policy (entry, open question 5); that access capabilities or a lexicon are assembled (entry, open question 7).

## Error behaviour

Codes marked (generation run) are proposed in this run's notes for OpenAPI specification generation and shared; the others are new and reported in the same notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The tooling is asked for, or relied on, before a release has been made available | `tech.not-ready.permissions-file-tooling-not-released` | Nothing changes | Waits for, or asks the API contract steward for, a release |
| A release is to be made and no tools-development sandbox is ready to test it | `tech.not-ready.api-tooling-sandbox-not-available` (generation run) | Nothing is released or tested elsewhere | Asks the Sandbox steward for a sandbox |
| *Proposed.* A team checks its permissions file and no OpenAPI document is given | `tech.not-found.openapi-document-not-found` | No findings | Generates or states the OpenAPI document |
| *Proposed.* A release is to say what format the MCP generators expect and that format is not agreed | `tech.undecided.permissions-file-format-not-agreed` | No format is stated on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* An entry is to be proposed with a permission filled in | `tech.undecided.proposed-permission-entry-content` | The entry is proposed without a permission; nothing is recorded | Stops and raises the open question (entry, open question 3) |
| *Proposed.* An out-of-step permissions file is to be rejected | `tech.undecided.out-of-step-permissions-file-rejection` | The findings stand as findings; nothing is rejected on an unratified rule | Stops and raises the open question (entry, open question 4) |
| The Technical Team is asked to decide which permission an operation requires, record or approve a team's permissions, run a team's pipeline, or require a team to adopt the tooling | `tech.declined.outside-api-contract-tooling` (generation run) | Nothing of it is done (guarantees 3 and 4) | The team decides and approves its permissions in its own Permissions catalog maintenance |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 1, guarantee 2 and `tech.not-ready.api-tooling-sandbox-not-available`.
- Guide 5, "Keep the MCP catalog in sync" (*Established*): the findings (guarantee 2) are what a team needs to keep its permission mapping in step. No catalog entry restates it.
- [tech:catalog/policy/engineering-principles-security](../policies/engineering-principles-security.md) (EP-SEC-06): bears on the rejection of an out-of-step file, which is not promised; the check that owns it stays open (entry, open question 4).

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/permissions-file-tooling` | parallel_with | `pt:capability/permissions-catalog-maintenance` | Both in stage 19; the team decides and approves its permissions there, with the tooling's findings and proposed entries (guarantee 3) |
| `tech:capability/permissions-file-tooling` | precedes | `pt:capability/mcp-catalog-generation` | Journey order (stage 19, then stage 20); `permissions.yaml` is an input for generating the tool catalog (guide 5). Not `requires`: the catalog uses the team's file, not the tooling's output |

The pair with OpenAPI specification generation (`parallel_with`) is reported in that contract.

## Links

- Capability entry: [`../capabilities/permissions-file-tooling.md`](../capabilities/permissions-file-tooling.md)
- Specification: [`../specifications/permissions-file-tooling.feature`](../specifications/permissions-file-tooling.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability", "Security, identity & compliance" and "Production operations"
- Cross-domain contracts it relies on: [`api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`](api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml.md) (written in this run). To Product Teams: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), the only route (guarantee 6); it does not list this tooling yet. To Business Support: none (entry, open question 6).

## Open questions

1. The route to Business Support (entry, open question 6). *Closed* for Product Teams (open register 2, Q-126, extending tech2-032, 10 December 2026): guarantee 6; `tech.undecided.api-contract-tooling-route-to-teams` is no longer raised here.
2. The file format the MCP generators expect (entry, open question 2).
3. What a proposed entry holds (entry, open question 3).
4. Rejection of an out-of-step file, and the line with Documentation and permissions checks (entry, open question 4).
5. Security-policy check of the permission mapping, access capabilities and lexicon (entry, open questions 5 and 7).
6. Guarantee 5 rests on the graph's candidate mode.
