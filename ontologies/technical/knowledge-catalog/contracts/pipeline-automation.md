---
id: tech:catalog/contract/pipeline-automation
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/pipeline-automation
graph_nodes: [tech:capability/pipeline-automation]
sources:
  - tech:catalog/capability/pipeline-automation
  - tech:catalog/specification/pipeline-automation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/agent-evaluation-tooling
  - tech:catalog/contract/ontology-check-integration
  - tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (K-21)
---

# Pipeline automation: capability contract

Promises CI/CD practices & pipeline tooling that a release of automation it receives on the row "automation" was built and tested only in the Technical Team's tools-development sandboxes and approved by the Agent tooling engineer, and, for evaluation, automates only approved evaluation tooling; and promises every Product Team that the Technical Team runs the automation in no team's pipeline and requires no team to adopt it. Written for `tech:journey/agent-evaluation-tooling-release`, stage 4. The grouping of inputs and outputs, and the names "built release" and "approved release", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What is to be automated | In this journey, the approved evaluation tooling to run as a pipeline step; elsewhere, a Product Team's request | Automation & agent tooling, Agent evaluation tooling (same subdomain). *Proposed:* Open: no row carries a team's request in (entry, open question 2) | no | always |
| A ready sandbox | That a tools-development sandbox is set up for building and testing | Tools-development sandboxes (Sandbox provisioning), context-map row "a ready sandbox; notice of a breach that requires retesting" (AI & Agent Engineering 11 and 12) | no | to build and test |
| Test data | Data used to test the automation | Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (P-78, third open register; settled by K-21) | no | to test |
| The approval or the decline | The Agent tooling engineer's decision on a built release | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always, before a release goes on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A built release, awaiting approval | The automation as built with AI and tested in a sandbox; available to no one | Agent tooling engineer | no |
| An approved release of the automation | Automation meant to run on delivery in the pipelines teams operate, with what it runs | CI/CD practices & pipeline tooling, on the row "automation" ([cross-domain contract](automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation.md)) | no |
| That no release stands | That the build was declined or is not approved | Whoever asked | no |

## Preconditions

1. Something to automate is stated: approved evaluation tooling in this journey, or a Product Team's request (`tech:journey/agent-evaluation-tooling-release`, stage 4; `tech:journey/pipeline-automation-request`, trigger).
2. For evaluation: the evaluation tooling has been approved by the Agent tooling engineer (scenario "Only approved evaluation tooling is automated"; `tech:catalog/contract/agent-evaluation-tooling`, guarantee 1).
3. To build: a tools-development sandbox is ready (sandbox policy, statement 1; scenario "A release of the automation goes on only once the Agent tooling engineer approves it", Given).
4. To approve or decline: a built release exists (first and second scenarios, Given).
5. To hand over or read as approved: the release has been approved (scenario "Approved automation is handed to pipeline tooling and the Technical Team runs it nowhere").

## Guarantees

1. No release is handed over or relied on until the Agent tooling engineer has approved it; a declined release does not stand and releases approved earlier are unchanged (scenarios "A release of the automation goes on only once the Agent tooling engineer approves it" and "A release the Agent tooling engineer declines does not stand"; graph mode reason).
2. No automation of evaluation tooling is built or handed over before that tooling is approved (scenario "Only approved evaluation tooling is automated").
3. The automation is built and tested only in the Technical Team's tools-development sandboxes; the Technical Team runs it in no team's pipeline and on no product (scenario "Approved automation is handed to pipeline tooling and the Technical Team runs it nowhere"; sandbox policy, statement 1; Technical domain map, scope decisions).
4. An approved release goes to CI/CD practices & pipeline tooling on the row "automation"; hosting it in pipeline tooling and packaging it as pipeline steps are left to that subdomain (same scenario; graph relation; Ontology check integration's contract, precondition 2).
5. No Product Team is required to adopt it; it becomes a recommendation only once entered in the register (scenario "Approved automation binds no team"; one-register policy; "Demonstrate, don't police").

6. A failed automation step is a result reported to the Product Team. The step is built so the adopting team can set stop or continue; the Technical Team sets no default that binds and approves or blocks nothing (scenario "A failed automation step is a result for the Product Team to act on"; fifth open register, tech5-061, confirmed by The Board, 11 December 2026).

Not promised, because nothing recorded supports it: the route from CI/CD practices & pipeline tooling to a Product Team (open question 1).

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Automation is to be built and nothing to automate is stated | `tech.not-ready.no-automation-call-stated` | Nothing is built | States what is to be automated |
| Evaluation tooling is to be automated and the Agent tooling engineer has not approved it | `tech.not-ready.agent-evaluation-tooling-not-approved` (existing) | Nothing is built or handed over (guarantee 2) | Puts the evaluation tooling to the Agent tooling engineer first |
| Automation is to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` (existing) | Nothing is built or tested anywhere else (guarantee 3) | Asks the Sandbox steward for a sandbox and tries again |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be used to test the automation (P-78) | `tech.declined.data-not-allowed-in-sandbox` (K-21; replaces the retired `tech.undecided.sandbox-data-rules-not-stated`) | The data does not go into the sandbox and nothing is tested with it | Uses synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| A release is to be handed over, or read as approved, and the Agent tooling engineer has not approved it | `tech.not-ready.pipeline-automation-not-approved` | Nothing is handed over (guarantee 1) | Puts the built release to the Agent tooling engineer |
| The Agent tooling engineer declines a built release | `tech.declined.pipeline-automation-not-accepted` | The release does not stand; releases approved earlier are unchanged (guarantee 1) | Changes the build and proposes it again |
| *Proposed.* A release is asked about, approved, declined or handed over and none exists | `tech.not-found.pipeline-automation-not-found` | Nothing is changed or returned; a built release is not returned as approved | Checks which release is meant, or has one built |
| The capability is asked to run the automation in a team's pipeline or on a product, host it in pipeline tooling, package it as pipeline steps, approve or block a team's release, or require a team to adopt it | `tech.declined.outside-pipeline-automation` | None of it is done here (guarantees 3 to 5) | CI/CD practices & pipeline tooling hosts and packages; the Product Team runs its pipeline and decides its release |
| A step is to be built so that a failure stops, or does not stop, a team's pipeline or release by a default the Technical Team sets | `tech.declined.outside-pipeline-automation` | No default is set; a failed step is a result reported to the Product Team | Builds the step so the adopting team can set stop or continue; the team sets whether a failure stops its own pipeline or release (fifth open register, tech5-061, confirmed by The Board, 11 December 2026) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), statement 1: precondition 3 and guarantee 3.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md) and Technical domain map, "Demonstrate, don't police": guarantee 5.
- Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations": guarantee 3. No catalog entry.
- Guarantees 1 and 2 rest on the graph's candidate mode and its reason, and on `tech:catalog/contract/agent-evaluation-tooling`, guarantee 1; no rule in a catalog states them.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-evaluation-tooling-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Pipeline automation | requires | Agent evaluation tooling (`tech:capability/agent-evaluation-tooling`) | Precondition 2 holds only because Agent evaluation tooling approved the tooling (its guarantee 1) |
| Ontology check integration (`tech:capability/ontology-check-integration`) | requires | Pipeline automation | Its precondition 2 holds only because automation was received on the row "automation"; this contract's guarantee 4 |
| Practical experimentation (`tech:capability/practical-experimentation`) | precedes | Pipeline automation | Stage 3 (sandbox demonstration) before stage 4. Not `requires`: no precondition here rests on a demonstration's result |
| Pipeline automation | precedes | Automated testing (`pt:capability/automated-testing`) | Stage 4 before stage 5. Not `requires`: a team adopts by its own choice and the route to it is open (open question 1) |

## Links

- Capability entry: [`../capabilities/pipeline-automation.md`](../capabilities/pipeline-automation.md)
- Specification: [`../specifications/pipeline-automation.feature`](../specifications/pipeline-automation.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose; scope decisions "DevOps, CI/CD & reliability" and "Production operations"
- Cross-domain contracts it relies on: [`automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation`](automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation.md) (outbound, written with this contract). Onward, possibly [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (open question 1).

## Open questions

1. The route from CI/CD practices & pipeline tooling to a Product Team (entry, open question 1). Needs agreement from `tech-delivery-practices-tooling`.
2. How a Product Team's request reaches this subdomain (entry, open question 2); the first input is open for that case.
3. Settled: a failed step is a result reported to the Product Team, which sets whether a failure stops its own pipeline or release (guarantee 6; tech5-061).
4. The approving role is the graph owner, taken as *Proposed* (entry, open question 4).
5. Decided: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (K-21).
6. Whether the tool-catalog refresh is one of these automations or travels only on its own row (entry, open question 3).
