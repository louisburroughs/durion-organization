---
id: pt:catalog/capability/automated-testing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/automated-testing]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-catalog/glossary.md
  - guidelines/product-ontology/README.md
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - pt:catalog/contract/release-deployment
  - pt:catalog/contract/feature-implementation
  - pt:catalog/contract/live-product-maintenance
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
---

# Automated testing

Testing the product against its contracts and catalog rules before release (graph description). In the journey *Carrying out a mandatory change in the product* (`pt:journey/mandatory-change-implementation`) it tests the change the team builds or maintains in its own product before deployment (stage 4, "Carrying out the change").

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`): "Building, coding and testing the product to the approved catalog and contracts, using the team's chosen architectures, frameworks and approved standards" (domain map).

The graph relates the capability to **Contracts & MCP tool catalog** (Product Ontology domain): "source of contracts to test against". Context-map row "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog | Code is built to the contracts; the MCP catalog is generated from them". No cross-domain contract is written for that row yet; it is the Product Ontology domain's to write.

Other rows that bear on it: "Product engineering | DevOps | releases" (same domain); "DevOps | pipeline tooling, CI checks" from the Technical Team, carried by `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`, into DevOps, where the tests run in the pipeline.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): execution of automated tests in the delivery pipelines.
- **Named on stage 4 of the mandatory-change journey:** Product engineer and Delivery engineer.

## How it is done

Candidate, from the graph: **mode** deterministic, with AI-led and human-approved as the secondary mode; **provider** in-house. Reason given: "Tests run as code in the pipeline with no judgement; AI writes new tests, which a role approves." This entry takes the approving role to be the accountable one, the Product engineer.

## Starts when

- A change to the product has been built or drafted (Feature implementation, Live product maintenance) and is to be released (graph description, "before release"; journey stage 4).
- A new or changed test is drafted, by AI or the Product engineer.

## Ends when

- The tests have run and their result is recorded: a change whose tests pass can go on to DevOps as a release; one whose tests fail does not (glossary, *Release*: "built and verified in the pipeline").
- A drafted test has been approved, and is used, or declined.

## Exceptions

Settled by a recorded decision, a catalog rule or an established guideline:

- **Tests check the approved contracts and catalog rules.** The product is built and tested "to the approved catalog and contracts" (domain map); the catalog is authoritative (guidelines, rule 2, *Established*), so a test is written to approved contracts, not to drafts.
- **A test drafted by AI is used only once approved** (graph mode reason).
- **Deployment is not done here.** A tested change goes to DevOps as a release (row "releases"); tests run in DevOps' pipeline on tooling the Technical Team supplies, and the Technical Team runs nothing in production (Technical domain map, Decisions from review).
- **A mandatory change is tested like any other change** in the team's own product (journey stage 4; [mandatory cross-team change policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), point 3).
- **No release over a failed test.** A change passes to DevOps only after the Product engineer approves it and its automated tests pass; a failing change is never released, and a broken test is fixed as its own change (decided 7 December 2026, Product Development 7).
- **Test data is synthetic or masked.** Anything else needs an exception in Security policy & risk (Product Development 15).
- **A model change** is tested with evaluation tooling fit for the new model when the Technical Team offers it, otherwise with the team's own tests, recording the gap (Product Development 5).

Settled (mandatory change): the check result is accepted as evidence, or the team declares the change with its own proof, either to Shared services management; use of the Technical Team's tooling is optional (steward survey Delivery Practices & Tooling 6 and Architecture & Standards 14; Product Development 3; open register 2 confirmation 16).

## Rules it depends on

- Product-ontology guidelines, rule 2, "The catalog is authoritative" and rule 3, "Update the catalog before changing business behavior" (*Established*; `guidelines/product-ontology/README.md`). No catalog entry restates them.
- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (`mgmt`, application policy), point 3.
- Approval of an AI-drafted test rests on the graph's candidate secondary mode and its reason, not on a catalog rule.
- Business Support's security and privacy policies are constraints the team accepts as they are (context-map design rule); none is written for test data.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/mandatory-change-implementation` | 4, Carrying out the change |
| `pt:journey/feature-delivery` | 6 |
| `pt:journey/production-release` | 2 |
| `pt:journey/defect-resolution` | 4 |
| `pt:journey/vulnerability-remediation` | 4 |
| `pt:journey/component-and-dependency-upkeep` | 4 |
| `pt:journey/ai-model-change` | 4 |
| `pt:journey/contract-change-implementation` | 3, Contract testing |
| `pt:journey/billing-integration-change` | 4 |
| `pt:journey/sandbox-lifecycle` | 3 |
| `pt:journey/delivery-pipeline-lifecycle` | 2 |

Other teams' journeys (from their graphs; not examined for this draft): `tech:journey/agent-evaluation-tooling-release` (5).

## Specification

[`../specifications/automated-testing.feature`](../specifications/automated-testing.feature)

## Contract

[`../contracts/automated-testing.md`](../contracts/automated-testing.md) (draft)

## Open questions

1. **Release over a failed test.** Settled on 7 December 2026 (Product Development 7): never.
2. **Test data.** Settled on 7 December 2026 (Product Development 15): synthetic or masked; anything else by exception in Security policy & risk. Needs agreement from `bss-data-management-security`.
3. **The Technical Team's tooling (settled, see above).** Whether the tooling for a mandatory change carries tests the team must run, and whether test results show the change done (Technical contract `mandatory-change-tooling`, open questions 1 and 2).
4. **Who approves a drafted test.** The graph says "a role"; this entry assumes the Product engineer.
5. **What is tested.** Whether accessibility checks are part of this capability or run beside it is not recorded. A Technical Team check the team adopts into its pipeline, such as the pipeline ontology checks, becomes one of Delivery pipeline operation's checks (Product Development 8).
