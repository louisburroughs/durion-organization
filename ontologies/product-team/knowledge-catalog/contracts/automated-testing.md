---
id: pt:catalog/contract/automated-testing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/automated-testing
graph_nodes: [pt:capability/automated-testing]
sources:
  - pt:catalog/capability/automated-testing
  - pt:catalog/specification/automated-testing
  - pt:catalog/contract/feature-implementation
  - pt:catalog/contract/live-product-maintenance
  - pt:catalog/contract/release-deployment
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/mandatory-change-tooling
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-catalog/glossary.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
---

# Automated testing: capability contract

Promises the Product Team, and DevOps which deploys its releases, that every built change is tested in the pipeline against the product's approved contracts and catalog rules before release, that a change whose tests fail is not passed on as a release, and that a test drafted by AI is used only once the Product engineer has approved it. Written for `pt:journey/mandatory-change-implementation`, stage 4 ("Carrying out the change"); the capability's other journeys were read for inputs and triggers only. It sits in **Product engineering** (`pt:subdomain/product-engineering`). Draft of a candidate capability; all roles are candidates and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The built change | A change to the product built or drafted for release | Product engineering (Feature implementation; Live product maintenance) | no | always |
| The approved contracts and catalog rules | What the product must do, as the approved contracts and catalog describe it | Contracts & MCP tool catalog (row "contracts, MCP catalog"; graph relation "source of contracts to test against") | no | always |
| The product's tests | The approved tests that check the product against its contracts | Product engineering | no | always |
| A drafted test | A new or changed test, drafted by AI or the Product engineer | Product engineering (graph mode reason) | no | when a test is added or changed |
| The approval of a drafted test | That the Product engineer approves or declines it | Product engineer | no | before a drafted test is used |
| The pipeline tooling and CI checks | The tooling the tests run on | CI/CD practices & pipeline tooling, Technical Team, into DevOps ([`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../../../technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md)) | no | always |
| The Product engineer's approval of the change | That the Product engineer has approved the built change | Product engineer (Product Development 7) | no | before a verified change goes to DevOps |
| Test data | The data the tests run against: synthetic or masked; customer or production personal data only under an exception granted in Security policy & risk (Product Development 15) | Product engineering; an exception from Security policy & risk, Business Support Team | no, unless an exception is granted | always |
| Agent evaluation tooling | Evaluation tooling fit for a new model | Automation & agent tooling, Technical Team, on its own context-map row (Product Development 5; row not yet in the context maps) | no | for a model change, when offered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The test result | For a built change, which tests passed and which failed | Product engineering; DevOps (Delivery engineer, graph contributing role) | no |
| A verified change | A change the Product engineer has approved and whose tests have passed, which goes on to DevOps as a release (glossary, *Release*; Product Development 7) | DevOps (row "Product engineering \| DevOps \| releases") | no |
| An evaluation gap | That a model change was tested with the team's own tests because no fitting evaluation tooling was offered | Product engineering; SRE (Production AI agent oversight) | no |
| A failed change returned | A change whose tests failed, back for correction | Product engineering | no |
| An approved test | A drafted test the Product engineer has approved, now run with the product's tests | Product engineering | no |

## Preconditions

1. Before tests run: a built change exists (scenario "A built change is tested against the product's contracts before release"; made true by `pt:capability/feature-implementation` or `pt:capability/live-product-maintenance`).
2. Before a test is written or run: the contract or catalog rule it checks has been approved (scenario "Tests are written to approved contracts, not drafts"; guidelines rule 2, *Established*).
3. Before a drafted test is used: the Product engineer has approved it (scenario "A drafted test is used only once the Product engineer has approved it"; graph candidate secondary mode).
4. Before a change goes to DevOps: the Product engineer has approved it and its automated tests have passed (scenario "A change passes to DevOps only once the Product engineer has approved it and its tests pass"; Product Development 7).
5. Before tests use customer or production personal data: Security policy & risk has granted an exception (scenario "Tests run on synthetic or masked data"; Product Development 15).

## Guarantees

1. Every built change is tested in the pipeline against the product's approved contracts and catalog rules, and the result is recorded for it (scenarios "A built change is tested against the product's contracts before release" and "A mandatory change is tested in the team's own product like any other change").
2. A change whose tests fail is never passed to DevOps as a release, by anyone; it returns to Product engineering, and a broken test is fixed as a change of its own (scenarios "A change whose tests fail is not released" and "A broken test is fixed as a change of its own"; glossary, *Release*; Product Development 7).
3. A drafted test is not run as one of the product's tests until the Product engineer has approved it; a declined draft is not used (scenario "A drafted test is used only once the Product engineer has approved it").
4. No test checks a drafted, unapproved contract (scenario "Tests are written to approved contracts, not drafts").
5. Testing deploys nothing, changes no contract or catalog entry and approves no release for deployment (capability entry, Exceptions; `pt:catalog/contract/release-deployment`, precondition 1). No scenario.
6. Tests run on synthetic or masked data; customer or production personal data only under a granted exception (scenario "Tests run on synthetic or masked data"; Product Development 15).
7. A model change is tested with evaluation tooling fit for the new model when the Technical Team offers it, otherwise with the team's own tests, and the missing evaluation is recorded as a gap; the team does not wait for tooling (scenario "A model change is tested with fitting evaluation tooling when offered, otherwise with the team's own tests"; Product Development 5).

Whether test results show a mandatory change done is settled: the check result is accepted as evidence, or the team declares the change with its own proof, either to Shared services management; use of the Technical Team's tooling is optional (steward survey Delivery Practices & Tooling 6 and Architecture & Standards 14; Product Development 3; open register 2 confirmation 16) (open question 3).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tests are asked for a change that does not exist | `pt.not-found.change-to-test-not-found` | Nothing is tested | Check which change is meant |
| A test result is looked for and none is recorded | `pt.not-found.test-result-not-found` | Nothing is changed | Run the tests |
| A built change's tests have failed and it is to be passed on as a release | `pt.declined.change-failed-automated-tests` | It is not passed to DevOps (guarantee 2) | Correct the change in Product engineering and test it again |
| A drafted test is to be used and the Product engineer has not approved it (precondition 3) | `pt.not-ready.test-not-approved` | The test is not run as one of the product's tests (guarantee 3) | Take the draft to the Product engineer |
| The Product engineer declines a drafted test | `pt.declined.test-not-accepted` | The draft is not used | Change it and propose it again |
| A drafted test is looked for and none exists | `pt.not-found.test-not-found` | Nothing is changed | Have it drafted |
| A test is to check a contract or catalog rule that has not been approved (precondition 2) | `pt.not-ready.contract-under-test-not-approved` | No test is made to check the draft (guarantee 4) | Wait for the contract's approval, or take it to catalog change |
| The capability is asked to deploy a change itself | `pt.not-permitted.deployment-sits-in-devops` (existing) | Nothing is deployed here (guarantee 5) | Pass the release to Release deployment in DevOps |
| A change whose tests fail is to be released anyway | `pt.declined.change-failed-automated-tests` | It is not released (guarantee 2) | Correct the change, or fix a broken test as its own change |
| A change is to go to DevOps and the Product engineer has not approved it (precondition 4) | `pt.not-ready.feature-change-not-approved` (existing) | It is not passed to DevOps | Take the change to the Product engineer |
| Tests are to use customer or production personal data and no exception is granted (precondition 5) | `pt.not-permitted.production-data-in-development-store` | No such data is used (guarantee 6) | Use synthetic or masked data, or ask Security policy & risk for an exception |
| The pipeline tooling is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | No result is recorded; nothing is passed on as verified | Try again |

## Rules enforced

- Product-ontology guidelines, rules 2 and 3 (*Established*): precondition 2 and guarantee 4. No catalog entry restates them.
- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`, point 3: guarantee 1 for a mandatory change (the team tests it in its own product).
- Precondition 3 and guarantee 3 rest on the graph's candidate secondary mode; guarantee 2 rests on the Product Team glossary's draft definition of *Release*, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/mandatory-change-implementation` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/automated-testing` | requires | `pt:capability/feature-implementation` | Precondition 1: there is something to test only once a change has been built (same stage 4) |
| `pt:capability/automated-testing` | precedes | `pt:capability/release-deployment` | Stage 4 before stage 5; a release is "built and verified in the pipeline" (glossary). Not `requires`: Release deployment's precondition is the release's approval, not the test result |

Not reported: an edge with `pt:capability/live-product-maintenance` (same stage 4). It also produces changes that are tested, but in this journey no source says the mandatory change passes through it.

## Links

- Capability entry: [`../capabilities/automated-testing.md`](../capabilities/automated-testing.md)
- Specification: [`../specifications/automated-testing.feature`](../specifications/automated-testing.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); guidelines rules 2 and 3 (`guidelines/product-ontology/README.md`)
- Decisions: Technical domain map, Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"; Management domain map, "Who runs a change that every Product Team must make by a fixed date?".
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../../../technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md). None yet for "contracts, MCP catalog" (the Product Ontology domain's to write).

## Open questions

Questions 1 and 2 were settled on 7 December 2026; the rest are parked.

1. Settled (Product Development 7): a failing change is never released; a change goes to DevOps only after the Product engineer approves it and its tests pass; a broken test is fixed as its own change.
2. Settled (Product Development 15): tests use synthetic or masked data; anything else needs an exception in Security policy & risk. Needs agreement from `bss-data-management-security`.
3. *Settled:* the check result is accepted as evidence, or the team declares the change with its own proof, either to Shared services management; use of the Technical Team's tooling is optional (steward survey Delivery Practices & Tooling 6 and Architecture & Standards 14; Product Development 3; open register 2 confirmation 16).
4. Who approves a drafted test beyond the accountable role.
5. Whether accessibility checks and the Technical Team's pipeline ontology checks are part of this capability.
