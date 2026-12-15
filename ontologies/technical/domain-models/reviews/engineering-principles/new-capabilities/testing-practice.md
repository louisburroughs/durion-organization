---
id: tech:review/engineering-principles/new-capabilities/testing-practice
status: draft
owner: tech-delivery-practices-tooling
sources:
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "What do the engineering principles leave for The Board?", 15 December 2026, item 5)
  - ontologies/technical/domain-models/reviews/engineering-principles/principles-delivery.md (EP-OPS-07, EP-OPS-08, point left open 4)
---

# Proposal: a candidate capability for testing practice

**This is a Proposal** from the Delivery Practices & Tooling domain agent. Nothing here is decided. It is not in the graph, the catalog or the tool designs. It becomes a candidate capability only when The Board adopts it and it is carried in by the `change-subdomain` skill.

**Why it is proposed.** The Board decided on 15 December 2026 (Technical domain map, Decisions from review, item 5) that a testing-practice capability is to be proposed in Delivery practices. The delivery principles left this point open: EP-OPS-07 and EP-OPS-08 rest only on the Product Team's `pt:capability/automated-testing` (`principles-delivery.md`, point left open 4). The Technical Team's own work under those principles (test helpers, generated test-data builders, a rule that flags untyped test data, and a revert-and-rerun tool) has no capability to sit in.

## The capability

| Field | Proposed value |
| --- | --- |
| Id | `tech:capability/testing-practice` (the slug is unused in every graph) |
| Label | Testing practice |
| Subdomain | `tech:subdomain/ci-cd-practices-pipeline-tooling` (CI/CD practices & pipeline tooling) |
| Mode | `ai-led-human-approved`, secondary `deterministic` |
| Provider | `in-house` |
| Accountable role (`owned_by`) | `tech:role/pipeline-tooling-engineer` |
| Contributing roles (`relates_to`) | `tech:role/api-contract-steward` (the generated contract types the test-data builders follow) |
| Basis | `proposal` |
| Status | `candidate` |

**Description.** Define and demonstrate the testing practice that Product Teams apply in their own pipelines, and provide the tooling for it. That covers test helpers and test-data builders generated from the published contracts, so a made-up or missing field fails before the test runs. It covers a pipeline rule that flags untyped test data. It covers a reusable revert-and-rerun tool (a "mutation check") for each kind of stack the Technical Team supports, which shows that a test fails when the change it guards is reverted. And it covers the testing items on the review checklist the Technical Team publishes. Product Teams write and run their own tests (`pt:capability/automated-testing`); this capability gives them the practice and the tools, and neither runs their tests nor approves their releases.

**Mode reason.** AI can build and maintain the helpers, builders and revert-check tool, and draft the checklist items; a role approves each release because every Product Team's pipeline inherits it. The untyped-data rule and the revert check then run as code, with no judgement on each run. This follows the pattern of `tech:capability/pipeline-tooling-provision`.

## Journeys that would use it

All three are existing Technical journeys. No stage is added; the capability joins an existing stage.

| Journey | Stage | Why |
| --- | --- | --- |
| `tech:journey/pipeline-tooling-development` | 3, Building of the tooling and its practice | The helpers, builders, untyped-data rule and revert-check tool are built and released here, beside the pipeline templates. |
| `tech:journey/pipeline-tooling-adoption` | 2, Demonstration of the tooling on the team's case | EP-OPS-08 asks the Technical Team to demonstrate the revert check; this is where a team sees it on its own code. |
| `tech:journey/contract-compatibility-check-lifecycle` | 5, Learning from missed or false findings | A contract change that the compatibility check passed but tests missed shows where the test-data builders or the call tests fall short (EP-OPS-07: re-check test data when the contract changes). |

The Product Team journeys that use `pt:capability/automated-testing` (among them `pt:journey/feature-delivery` stage 6, `pt:journey/production-release` stage 2, `pt:journey/defect-resolution` stage 4) are not changed: the team runs its tests there with the tools this capability provides.

## Typed edges to existing capabilities

| From | Edge | To | Basis |
| --- | --- | --- | --- |
| `tech:capability/testing-practice` | `requires` | `tech:capability/openapi-specification-generation` | EP-OPS-07: test-data builders are generated from the published contract types, so a generated contract must exist first. |
| `tech:capability/testing-practice` | `parallel_with` | `tech:capability/pipeline-tooling-provision` | Both in stage 3 of `tech:journey/pipeline-tooling-development`; the untyped-data rule and the revert check ship as steps in the pipeline templates. |
| `tech:capability/contract-compatibility-checking` | `triggers` | `tech:capability/testing-practice` | Stage 5 of `tech:journey/contract-compatibility-check-lifecycle`: a missed break found in a team's tests starts a revision of the builders or the call-test pattern. |
| `tech:capability/testing-practice` | `relates_to` (role: "test helpers, generated test-data builders and the revert-and-rerun tool the team's tests use") | `pt:capability/automated-testing` | EP-OPS-07 and EP-OPS-08. No ordering edge, because no journey yet uses both capabilities. **Needs agreement from `pt-product-development`.** |

## Engineering principles it serves

- **EP-OPS-07** Tests are bound to the real contract: the test helpers, generated test-data builders, the untyped-data rule and its checklist item.
- **EP-OPS-08** A test counts only if it is shown to fail: the revert-and-rerun tool per stack, its demonstration, and the load-bearing-test checklist item.
- **EP-SEC-14** Copies, logs, queues and test data carry no sensitive values: generated builders fill test data with made-up values of the right type, never copied real data. The rule itself is Business Support's; **needs agreement from `bss-data-management-security`.**
- **EP-UX-08** A screen applies only the answer to the question it still asks: the practice's pattern for testing with answers that arrive later (EP-OPS-08) is what reaches these guards. The accessibility proof of EP-UX-04 stays with `tech:capability/accessibility-practice-guidance`; **needs agreement from `tech-architecture-standards`** on whether the testing practice packages its test steps.

## What would have to be decided to adopt it

1. The Board adopts the capability, its mode, provider and owning role (the role is itself a candidate, not agreed).
2. Whether the revert-and-rerun tool is built or bought, per stack, is a Component sourcing question for `tech-architecture-standards`; no realization is proposed here.
3. `pt-product-development` agrees the `relates_to` edge, and whether the Product Team journeys should name this capability at the stage where tests are written.
4. Once adopted, the `change-subdomain` skill adds the node, edges and journey stages to the Technical graph, and EP-OPS-07 and EP-OPS-08's "Applies to" lines and point left open 4 in `principles-delivery.md` are updated; the catalog entry, specification, contract and tool design follow in a later run.
