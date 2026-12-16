---
id: tech:catalog/contract/pipeline-tooling-provision
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/pipeline-tooling-provision
graph_nodes: [tech:capability/pipeline-tooling-provision]
sources:
  - tech:catalog/capability/pipeline-tooling-provision
  - tech:catalog/specification/pipeline-tooling-provision
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/non-production-isolation
  - tech:catalog/contract/tooling-needs-gathering
  - tech:catalog/contract/practical-experimentation
  - tech:catalog/contract/cross-context-validation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - tech:catalog/policy/engineering-principles-delivery
---

# Pipeline tooling provision: capability contract

Promises the Product Teams that a release of pipeline tooling and its practice is built and tested only in a tools-development sandbox, carries a Semantic Versioning version number, is available to them directly on the row "pipeline tooling, CI checks and release practice" only once a Pipeline tooling engineer other than its builder has approved it, and is theirs to take up and run in their own pipelines by their own choice; it runs no team's pipeline, deploys nothing and records no recommendation. Written for `tech:journey/pipeline-tooling-development`, stage 3. The name "release of pipeline tooling" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need or practice to build for | A stated tooling need, or an experiment's finding that a pipeline practice is better (journey trigger) | Packaging & dissemination (Tooling needs gathering) or Technology research & experiments (Practical experimentation). *Proposed:* Open: no context-map row carries either into CI/CD practices & pipeline tooling (entry, open question 2) | no | always |
| The ready sandbox | A tools-development sandbox set up and kept separate from production for building and testing the tooling | Tools-development sandboxes (Sandbox provisioning, precondition 1 "the development of a tool", guarantee 1; Non-production isolation, guarantees 1 and 2); Sandbox steward. *Proposed:* Open: no context-map row to this subdomain (entry, open question 2) | no | always |
| Checks or automation to host | Ontology checks, the tool-catalog refresh, standards checks or automation to be carried in the pipeline tooling | Ontology quality & validation tooling, MCP tool generation, Technical standards, Automation & agent tooling (context-map rows into CI/CD practices & pipeline tooling) | no | when the release carries them |
| Contract and documentation steps; deployment-monitoring hooks | Steps and hooks for the pipeline templates | API contract steward; Observability tooling engineer (graph contributing roles; same domain, shared model) | no | when the release carries them |
| The approval or the decline of a drafted release | Whether the drafted release may be made available | A Pipeline tooling engineer other than the one who built the release (decision, Delivery Practices & Tooling 4) | no | always, before a release is made available |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted release, awaiting approval | Pipeline tooling and the practice it carries out, built and tested in a sandbox, not yet available to any team | Pipeline tooling engineer | no |
| The release of pipeline tooling | An approved release of the tooling and its practice, with its Semantic Versioning version number, for a team to take into the pipeline it runs itself | Product Teams' DevOps, directly, on the row "pipeline tooling, CI checks and release practice" (cross-domain contract; decision, Delivery Practices & Tooling 4) | no |
| *Proposed.* That a drafted release was declined | That the draft does not stand | Pipeline tooling engineer | no |

## Preconditions

1. A need or a better practice to build for has been named ("Pipeline tooling is built and tested only in a tools-development sandbox", Given; journey trigger). *Proposed:* How it reaches this subdomain is open (`tech.undecided.pipeline-tooling-route-not-agreed`).
2. A tools-development sandbox is ready for building and testing the tooling and is kept separate from production (same scenario; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, points 1 and 2; Sandbox provisioning, guarantee 1; Non-production isolation, guarantees 1 and 2).
3. For approving or declining: a release has been drafted and tested in that sandbox ("Tooling drafted with AI help reaches no team until a person approves it", Given).
4. For making a release available: a Pipeline tooling engineer other than the one who built it has approved it, and it carries a Semantic Versioning version number ("An approved release of pipeline tooling is available to every Product Team", second Given; scenario "A release is approved by a Pipeline tooling engineer other than its builder"; decision, Delivery Practices & Tooling 4).

## Guarantees

1. Pipeline tooling is built and tested only in a tools-development sandbox; nothing is built, tested or run in production or in a Product Team's product ("Pipeline tooling is built and tested only in a tools-development sandbox"; sandbox policy, points 1 and 2).
2. *Proposed.* A drafted release is available to no team, and no team is told to take it up, until a person has approved it; a declined draft is available to no team ("Tooling drafted with AI help reaches no team until a person approves it"). Rests on the candidate mode.
3. Once approved, a release is available to every Product Team to take into the pipeline it runs itself, and says which practice it carries out ("An approved release of pipeline tooling is available to every Product Team"; context-map row "pipeline tooling, CI checks and release practice").
4. The Technical Team runs no team's pipeline and deploys nothing for a team; DevOps runs the tooling ("The Technical Team provides the tooling and each team runs it"; Technical domain map, Scope decisions, "DevOps, CI/CD & reliability" and "Production operations").
5. A release binds no team; taking it up is the team's own choice ("The Technical Team provides the tooling and each team runs it", last Then; Technical domain map, purpose, "Demonstrate, don't police"; context map, open host service). A check in it is an optional input the team fits to its own choices; once adopted, the team's own pipeline enforces it as one of Delivery pipeline operation's checks, and a failure returns the change (decisions, Product Development 3 and 8).
6. Making a release available records no recommendation and no adoption; both are recorded only in the one register ("Making a release available records no recommendation"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).
7. A release is made available directly by this subdomain on the row "pipeline tooling, CI checks and release practice", carries a Semantic Versioning version number, and is approved by a Pipeline tooling engineer other than its builder; it does not wait for validation beyond the originating team or for packaging (scenarios "A release is approved by a Pipeline tooling engineer other than its builder" and "A release reaches the teams directly, versioned, without waiting for validation or packaging"; decision, Delivery Practices & Tooling 4).
8. A fault in a release, not being a packaged innovation, is handled by this subdomain, which warns the release's adopters using the one register; it does not go through Adopter fault notification (decision, Experimentation & Innovation 4; no scenario states it).

Not promised, because nothing recorded supports it: any route for needs, results or sandboxes into this subdomain from other Technical domains (open question 2); that a check for an approved standard is mandatory in team pipelines (open question 4).

## Error behaviour

Codes marked (existing) are in the Technical `contracts/errors.md`; the others are new in this run and reported in its notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tooling is to be built and no need or better practice has been named | `tech.not-ready.pipeline-tooling-need-not-named` | Nothing is built (precondition 1) | Names the need or the practice first, through Tooling needs gathering or an experiment |
| Tooling is to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` (existing) | Nothing is built or tested anywhere else (guarantee 1) | Asks the Sandbox steward for a sandbox and tries again |
| A release is to be made available and no person has approved it | `tech.not-ready.pipeline-tooling-release-not-approved` | The release is available to no team (guarantee 2) | Puts the drafted release to the Pipeline tooling engineer |
| *Proposed.* A drafted release to approve or decline, or a release asked for, is not recorded | `tech.not-found.pipeline-tooling-release-not-found` | Nothing is approved, declined or returned; no draft is returned as a release | Checks which release is meant |
| *Proposed.* The Pipeline tooling engineer declines the drafted release | `tech.declined.pipeline-tooling-release-not-accepted` | The draft is available to no team (guarantee 2) | Reworks the draft and proposes it again, or raises why it cannot be built |
| The engineer who built the release is the one asked to approve it | `tech.declined.pipeline-tooling-release-approved-by-builder` | The release is available to no team (guarantee 7) | Puts the release to another Pipeline tooling engineer |
| A release is to be made available without a Semantic Versioning version number | `tech.not-ready.pipeline-tooling-release-not-versioned` | The release is available to no team (guarantee 7) | Gives the release its version number and proposes it again |
| The Technical Team is asked to run a team's pipeline, deploy for a team, build or test in production, or make a team take up a release | `tech.declined.pipeline-tooling-is-provided-not-run` | Nothing runs in any product or production; no team is bound (guarantees 1, 4 and 5) | The team runs the tooling in its own pipeline by its own choice; a requirement on every team comes only from a standard approved in Standards |
| *Proposed.* A need, a result, a sandbox or the built release is to cross between this subdomain and another Technical domain, and no agreed link carries it | `tech.undecided.pipeline-tooling-route-not-agreed` | Nothing is taken in or passed on over an assumed link | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (points 1 and 2): precondition 2, guarantee 1, `tech.not-ready.tooling-sandbox-not-ready` and `tech.declined.pipeline-tooling-is-provided-not-run`.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 6.
- Technical domain map, purpose, "Practices and tooling, not execution" and "Demonstrate, don't police" (no catalog entry): guarantees 4 and 5.
- The capability's candidate mode (graph: "a role approves each release"): preconditions 3 and 4, guarantee 2. A candidate, not a rule.
- Decision, Delivery Practices & Tooling 4 (Technical decisions from the steward survey): precondition 4, guarantee 7 and the two proposed codes above.
- [tech:catalog/policy/engineering-principles-delivery](../policies/engineering-principles-delivery.md) (EP-OPS-04, EP-OPS-07, EP-OPS-08, EP-OPS-13): which term each enforces is open.

## Related capabilities

Edges to other capabilities of `tech:journey/pipeline-tooling-development` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Tooling needs gathering (`tech:capability/tooling-needs-gathering`) | precedes | Pipeline tooling provision | Stage 1 before stage 3; a stated need is one input of precondition 1. Not `requires`: the journey may also start from an experiment, and no row carries the need here (entry, open question 2) |
| Practical experimentation (`tech:capability/practical-experimentation`) | precedes | Pipeline tooling provision | Stage 2 before stage 3; an experiment's finding is the other input of precondition 1. Not `requires`, for the same reasons |
| Pipeline tooling provision | requires | Sandbox provisioning (`tech:capability/sandbox-provisioning`) | Precondition 2 holds only because Sandbox provisioning set the sandbox up (its precondition 1 names "the development of a tool", its guarantee 1) |
| Pipeline tooling provision | requires | Non-production isolation (`tech:capability/non-production-isolation`) | Precondition 2 holds only because Non-production isolation keeps the sandbox separate (its guarantees 1 and 2) |
| Pipeline tooling provision | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | The release (stage 3) comes before it is recorded (stage 6). Proposed in place of the `precedes` edge to Cross-context validation, which no longer stands between the release and the teams (decision, Delivery Practices & Tooling 4) |

## Links

- Capability entry: [`../capabilities/pipeline-tooling-provision.md`](../capabilities/pipeline-tooling-provision.md)
- Specification: [`../specifications/pipeline-tooling-provision.feature`](../specifications/pipeline-tooling-provision.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose; Scope decisions, "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Lab environments".
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (draft), whose Exposed table holds "A release of pipeline tooling".

## Open questions

1. *Closed* (Delivery Practices & Tooling 4): released directly, with Semantic Versioning, no validation or packaging gate.
2. Hand-overs to and from other Technical domains with no context-map row (entry, open question 2): the first two inputs.
3. *Closed* (Delivery Practices & Tooling 4): a Pipeline tooling engineer other than the builder approves.
4. Whether a check for an approved standard may be made mandatory in team pipelines (entry, open question 4); guarantee 5 holds for every release until that is decided. *Partly closed* (Product Development 3 and 8): an adopted check is optional and enforced by the team's own pipeline.
5. What the deterministic secondary mode covers (entry, open question 6).
