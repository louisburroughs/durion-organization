---
id: tech:catalog/contract/openapi-specification-generation
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/openapi-specification-generation
graph_nodes: [tech:capability/openapi-specification-generation]
sources:
  - tech:catalog/capability/openapi-specification-generation
  - tech:catalog/specification/openapi-specification-generation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/contract/api-documentation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-032)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-055, tech4-056)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-45, P-14)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-064, X20)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
  - tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-architecture
---

# API description generation: capability contract

Promises MCP tool generation a release of the OpenAPI generation tooling that says what the generated document holds, and promises every Product Team that runs the tooling on its own API source an `OpenAPI.yaml` generated only from that source, the same each time on the same source, with the Technical Team running nothing in the team's pipeline and approving or blocking nothing. Written for `pt:journey/existing-product-ontology-build`, stage 19. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The API documentation standards | How product APIs are documented: the approved API documentation standard, EP-OPS-06 | Technical standards (row "API documentation standards"); approval in the Management Team's Standards subdomain | no | for a release |
| The OpenAPI specification | The published specification the generated document follows | Specification bodies, through the anti-corruption layer (external-party row "OpenAPI specification") | no | for a release. *Proposed:* Open: which version (entry, open question 5) |
| *Proposed.* The MCP generators' requirements on the document | What the generators need from `OpenAPI.yaml` | MCP tool generation (graph: MCP generator maintainer contributes) | no | for a release. Open: not recorded (entry, open question 6) |
| A tools-development sandbox | An isolated, non-production sandbox to develop and test the tooling | Tools-development sandboxes (`tech:catalog/policy/tools-development-sandboxes-are-non-production`) | no | for a release |
| The product's API source | The operations the product exposes, as implemented, with their documentation annotations | The Product Team running the generation (Product engineering; Product engineer); it stays with the team | no | when a team runs it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release of the OpenAPI generation tooling | The tooling, with what it generates from and what the generated document holds | MCP tool generation (row "OpenAPI.yaml, permissions.yaml"; cross-domain contract). To Product Teams: only on the row "pipeline tooling, CI checks and release practice", to DevOps (`pt:subdomain/devops`), which takes it into the team's pipeline; no row runs from API documentation & contract tooling to a Product Team (guarantee 6) | no |
| The OpenAPI document | The product's `OpenAPI.yaml`, generated from its API source | The Product Team running it (Contract and tool curator, Product engineer); it stays with the team and feeds its API documentation and MCP catalog generation | no |
| A warning of a fault in delivery tooling | That a released version of the generation tooling is faulty, what is affected and what teams can do; sent to the adopters named in the one register of recommendations and adoptions | DevOps (`pt:subdomain/devops`), on the row "pipeline tooling, CI checks and release practice"; DevOps reads it as advice and decides whether to roll back or keep the version (fourth open register, tech4-056) | no |
| A security-relevant finding | That a confirmed fault in, or finding about, a released version of the OpenAPI generation tooling has a security effect, what it is and which version it affects; sent once, with no personal data | Vulnerability tracking, Security operations & incident response (Business Support Team; `bss:subdomain/security-operations-incident-response`), under `tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding` (fifth open register, tech5-064 and X20) | no |

## Preconditions

1. For a release: the tooling has been developed and tested in a tools-development sandbox (scenario "The generation tooling is released only after it is tested in a tools-development sandbox"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
2. For a team's run: the team's DevOps has taken a release, received on the row "pipeline tooling, CI checks and release practice", into the team's own pipeline (scenario "A Product Team generates its OpenAPI document in its own pipeline"; open register 2, Q-126, extending tech2-032).
3. For a team's run: the product's API source, with its documentation annotations, is given (same scenario; guide 5, "Document at the point of implementation", *Established*).

## Guarantees

1. A release says what it generates from and what the OpenAPI document holds, and is available to MCP tool generation as the description of its input (scenario "The generation tooling is released only after it is tested in a tools-development sandbox"; Technical context map, row "OpenAPI.yaml, permissions.yaml").
2. When a team runs the tooling, the team has its product's OpenAPI document; the Technical Team runs no pipeline and nothing in production (scenario "A Product Team generates its OpenAPI document in its own pipeline"; Technical domain map, scope decisions; guide 5).
3. The document describes only what the API source and its annotations declare, from the same implementation metadata as the human-readable description; nothing in the team's API source or contracts is changed (scenario "Generation adds nothing the API source does not declare"; guide 5, "Generate the human and machine interfaces", *Established*).
4. *Proposed.* The same release gives the same document on an unchanged API source (scenario "The same API source gives the same OpenAPI document"). Rests on the graph's candidate mode.
5. The Technical Team approves or blocks nothing in a team's documentation or release, and the team stays accountable for its API documentation (scenario "The Technical Team does not run generation for a team or approve its documentation"; Technical context map, design principle 2).
6. A release of the tooling reaches Product Teams only on the row "pipeline tooling, CI checks" (label widened to "pipeline tooling, CI checks and release practice"; CI/CD practices & pipeline tooling to DevOps, `pt:subdomain/devops`); DevOps takes it into the team's pipeline, the generated document stays with the team, and no row is drawn from API documentation & contract tooling to a Product Team (open register 2, Q-126, extending tech2-032; confirmed by The Board on 10 December 2026; scenario "A release reaches a Product Team only through its DevOps on the pipeline tooling row", added by the third open register, tech3-012).
7. When a fault is found in a released version of the tooling, the API contract steward warns the adopters named in the one register of recommendations and adoptions, through DevOps; the warning is advice: DevOps decides whether to roll back or keep the version, and the Technical Team repairs nothing in any team's pipeline and requires no team to move (third open register, R-45; fourth open register, tech4-056, Proposal agreed by consent; scenario "Adopters named in the register are warned of a faulty release of the generation tooling").
8. When the fault, or another finding about a released version of the tooling, is security-relevant (it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is sent (P-14, third open register)), the API contract steward refers it once, with no personal data, to Business Support's Vulnerability tracking, which decides whether it is a security incident, tracks it and tells the teams concerned; the warning to adopters (guarantee 7) is not held back for it and does not repeat the security notice (scenario "A security-relevant fault is referred once to Vulnerability tracking"; fifth open register, tech5-064 and X20, 11 December 2026; steward survey decision, Experimentation & Innovation 5).

Not promised, because nothing recorded supports it: that generation stops on incomplete documentation (entry, open question 3); that the document is tied to a catalog version (entry, open question 7); generation for another technology (entry, open question 4).

## Error behaviour

All codes are new and reported in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The tooling is asked for, or relied on, before a release has been made available | `tech.not-ready.openapi-generation-tooling-not-released` | Nothing changes | Waits for, or asks the API contract steward for, a release |
| A release is to be made and no tools-development sandbox is ready to test it | `tech.not-ready.api-tooling-sandbox-not-available` | Nothing is released or tested elsewhere | Asks the Sandbox steward for a sandbox |
| *Proposed.* A team runs the generation and no API source is given | `tech.not-found.api-source-not-found` | No document is generated | States which API source is meant |
| *Proposed.* An operation's documentation is incomplete and it is to be decided whether generation stops | `tech.undecided.generation-on-incomplete-documentation` | A document is not given as complete; nothing is rejected on an unratified rule | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Generation is asked for a technology the tooling does not cover | `tech.undecided.generation-for-other-technologies` | Nothing is generated or validated on an assumption | Stops and raises the open question (entry, open question 4) |
| A fault warning is to be issued for a version of the tooling that is not found among the released versions | `tech.not-found.api-contract-tooling-version-not-found` (fourth open register, tech4-056) | No warning is sent | States which released version is faulty |
| The Technical Team is asked to run a team's generation or pipeline, edit a team's API source or documentation, approve or block a release, or require a team to adopt the tooling | `tech.declined.outside-api-contract-tooling` | Nothing of it is done (guarantees 2 and 5) | The team runs its own pipeline and decides its own documentation and release |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 1, guarantee 2 and `tech.not-ready.api-tooling-sandbox-not-available`.
- Guide 5, "Generate the human and machine interfaces" (*Established*): guarantee 3. No catalog entry restates it.
- [tech:catalog/policy/engineering-principles-delivery](../policies/engineering-principles-delivery.md) (EP-OPS-06): which term it enforces is open.
- [tech:catalog/policy/engineering-principles-architecture](../policies/engineering-principles-architecture.md) (EP-ARC-03): which term it enforces is open.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/openapi-specification-generation` | parallel_with | `pt:capability/api-documentation` | Both in stage 19; the team's API documentation uses the documentation tooling (`pt:catalog/contract/api-documentation`, input "The documentation tooling") |
| `tech:capability/openapi-specification-generation` | parallel_with | `tech:capability/permissions-file-tooling` | Both in stage 19 and together in four journeys; the permissions file is kept alongside the OpenAPI document |
| `tech:capability/openapi-specification-generation` | precedes | `pt:capability/mcp-catalog-generation` | Journey order (stage 19, then stage 20); `OpenAPI.yaml` is an input for generating the tool catalog (guide 5). Not `requires`: a team may produce the document another way (guide 5, *Proposed*) |

## Links

- Capability entry: [`../capabilities/openapi-specification-generation.md`](../capabilities/openapi-specification-generation.md)
- Specification: [`../specifications/openapi-specification-generation.feature`](../specifications/openapi-specification-generation.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?"
- Cross-domain contracts it relies on: [`api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding`](api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding.md) (a security-relevant finding, out; fifth open register, tech5-064); [`api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`](api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml.md) (written in this run). To Product Teams: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), the only route (guarantee 6); it does not list this tooling yet.

## Open questions

1. *Closed* (open register 2, Q-126, extending tech2-032, 10 December 2026): the route to Product Teams is guarantee 6; `tech.undecided.api-contract-tooling-route-to-teams` is no longer raised here. Who runs the generation in the team is a role question, left open.
2. Who configures the tooling in a team's pipeline (entry, open question 2).
3. Incomplete documentation (entry, open question 3), and the line with Documentation and permissions checks.
4. Other technologies, the OpenAPI version and the MCP generators' requirements (entry, open questions 4 to 6).
5. Guarantee 4 rests on the graph's candidate mode.
6. *Closed* (fourth open register, tech4-055 and tech4-056, 11 December 2026): warning adopters of a faulty release is guarantee 7, through `issue-fault-warning`, at stage 3 of `tech:journey/delivery-tooling-fault-response` (R-45 is the decision; no separate stage confirmation).
7. *Closed* (fifth open register, tech5-064 and X20, 11 December 2026): a security-relevant fault or finding reaches Security operations & incident response on its own row, API documentation & contract tooling to Security operations & incident response, with its Business Support mirror (the cartographer draws both); guarantee 8, event `tech:event/openapi-specification-generation/security-relevant-finding-referred`. Needs `bss-data-management-security` to add the `consumes` entry on `vulnerability-tracking.yaml`.
