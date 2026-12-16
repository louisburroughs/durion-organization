---
id: tech:catalog/contract/standards-check-definition
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/standards-check-definition
graph_nodes: [tech:capability/standards-check-definition]
sources:
  - tech:catalog/capability/standards-check-definition
  - tech:catalog/specification/standards-check-definition
  - mgmt:catalog/contract/standards-exception-and-non-conformance-handling
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-058)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-031)
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-user-experience
---

# Standards check definition: capability contract

Promises CI/CD practices & pipeline tooling that a check definition it receives states, in testable form, only what Standards approved, and that the Standards proposer confirmed it means that; and promises every team that the definition adds no requirement, changes no approved standard and runs nothing in any product. Written for `mgmt:journey/standard-non-conformance`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved standard | The standard and version in force, as approved in Standards | Standards (Management Team), on the row "proposed ⇄ approved standards (Standards)"; `mgmt:capability/standards-publication-and-versioning` | no | always |
| Drafted testable rules | What the standard requires, drafted with AI as rules a pipeline or API documentation tooling can test (graph mode reason) | Technical standards, same subdomain | no | always |
| Testable form of the AI agent requirements | The agent tooling view of how approved AI agent requirements can be tested (graph contributing role) | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | when the standard holds AI agent requirements |
| The confirmation or the decline of the rules | The Standards proposer's decision that the rules mean what was approved, or not | Standards proposer (`tech:role/standards-proposer`) | no | always, before a definition passes on |
| *Proposed.* What the pipeline tooling can test | Limits of the tooling that will implement the check | Open: the row runs one way, from Technical standards (open question 5) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted definition, awaiting confirmation | The draft rules | Standards proposer | no |
| A confirmed standards check definition | What the approved standard requires, in a form a pipeline check can test | CI/CD practices & pipeline tooling, on the row "standards checks" | no |
| *Proposed.* A confirmed definition for API documentation | What an approved standard requires of API documentation, in testable form | API documentation & contract tooling (graph). Open: which row carries it (entry, open question 4) | no |
| Check definitions of the approved backup and recovery requirements | What the approved backup and recovery requirements require, in testable form, read so that a practice can be shown to meet them | Reliability & observability practices, on the row from that subdomain to Technical standards ("drafted backup and recovery requirements, for submission"), widened to two-way with "the check definitions of the approved requirements back" (fourth open register, tech4-058 option B). This capability is the sender on the "back" direction; the receiver reads them as an input fact; no event | no |
| *Proposed.* That a definition does not stand | That the draft was declined or is not confirmed | Technical standards | no |

## Preconditions

1. The standard is approved and published in Standards (scenario "No check is defined for a standard that is not approved"; `tech:journey/documentation-and-permissions-check-rollout`, trigger; Technical domain map, "Who approves technical standards?").
2. Drafted testable rules for it exist (scenarios "A confirmed check definition ..." and "A drafted definition that is not confirmed ...", Given).
3. For a definition to pass on: the Standards proposer has confirmed the rules mean what was approved (scenario "A confirmed check definition is available to pipeline tooling"; graph owner and candidate mode).
4. For confirmed definitions to be read: at least one has been confirmed (guarantee 1).

## Guarantees

1. A check definition is available to CI/CD practices & pipeline tooling only once the Standards proposer has confirmed it means what Standards approved (scenario "A confirmed check definition is available to pipeline tooling").
2. *Proposed.* A drafted definition that is declined or not confirmed goes nowhere, and definitions already confirmed are unchanged (scenario "A drafted definition that is not confirmed goes nowhere").
3. No definition is made for a standard that is not approved; a proposal binds no team (scenario "No check is defined for a standard that is not approved").
4. The definition requires nothing the approved standard does not require, and leaves the approved standard unchanged; a change goes through Standards as a revision (scenario "The definition adds nothing to the approved standard and runs nothing"; Technical domain map, "Who approves technical standards?"; `tech:journey/technical-standard-revision`).
5. Defined, not run: the Technical Team runs no check, finds no shortfall in a product and reports none; the check is implemented in CI/CD practices & pipeline tooling and runs in each team's own pipeline (same scenario; scope decisions "Architecture & platform services", "DevOps, CI/CD & reliability" and "Production operations"; `tech:journey/documentation-and-permissions-check-rollout`, stages 2 and 5).

It promises nothing about whether a team must run the check, how a shortfall reaches Standards, or whether Standards also confirms the definition (open questions 1 to 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The standard named is not published | `mgmt.not-found.standard-not-published` (existing) | No definition is made (guarantee 3) | Checks which standard is meant |
| A definition is sought for a proposal Standards has not approved | `mgmt.not-ready.standard-not-approved` (existing) | No definition is made; the proposal binds no team (guarantee 3) | Takes the proposal through Standards first |
| *Proposed.* A definition is to pass on, or is read as confirmed, and the Standards proposer has not confirmed it (precondition 3) | `tech.not-ready.standards-check-definition-not-confirmed` (new) | Nothing passes to pipeline tooling (guarantee 2) | Takes the draft to the Standards proposer |
| *Proposed.* The Standards proposer declines a drafted definition | `tech.declined.standards-check-definition-not-accepted` (new) | Nothing passes on; confirmed definitions are unchanged (guarantee 2) | Redrafts from the approved standard |
| A definition is asked about, confirmed or declined and none exists | `tech.not-found.standards-check-definition-not-found` (new) | Nothing is changed | Has the definition drafted |
| A definition is asked to require something the approved standard does not, or to change the standard | `tech.declined.standards-check-definition-adds-no-requirement` (new) | Nothing is added or changed (guarantee 4) | Proposes a new standard or a revision through Standards |
| The Technical Team is asked to run a check in a team's pipeline or to report a team's shortfall | `tech.declined.standards-checks-are-run-by-teams` (new) | Nothing is run or reported here (guarantee 5) | The team runs the check in its own pipeline |
| *Proposed.* A check is to be made mandatory in Product Team pipelines | `tech.undecided.standards-check-mandatory-or-offered` (new) | The definition stays available; nothing is imposed | Stops and raises the open question (open question 2) |
| *Proposed.* Standards' own confirmation of a definition is sought or assumed | `tech.undecided.standards-check-confirmation-by-standards` (new) | The definition stands on the Standards proposer's confirmation only, as the graph has it | Stops and raises the open question (open question 1) |
| *Proposed.* A shortfall found by a check is to reach Standards | `mgmt.undecided.shortfall-report-link-not-agreed` (existing) | Nothing is passed on an assumed link | Stops and raises the open question (open question 3) |
| *Proposed.* A definition is needed for a revised standard and the version or transition rule matters | `mgmt.undecided.standard-version-and-transition-rules` (existing) | Nothing is defined on an assumed rule | Stops and raises the open question (open question 6) |

## Rules enforced

Recorded lines the contract rests on:

- Engineering principles named by the accepted specification: [architecture](../policies/engineering-principles-architecture.md) (EP-ARC-04, -14), [security](../policies/engineering-principles-security.md) (EP-SEC-02, -05, -11), [delivery](../policies/engineering-principles-delivery.md) (EP-OPS-01, -04), [user experience](../policies/engineering-principles-user-experience.md) (EP-UX-04). Which term each enforces is open.
- "Only approved standards are binding" (Technical domain map, Decisions from review; Management domain map, Standards row): precondition 1, guarantees 3 and 4.
- Scope decisions "Architecture & platform services", "DevOps, CI/CD & reliability" and "Production operations" (Technical domain map): guarantee 5.
- The accepted specification's first scenario: precondition 3 and guarantee 1. Guarantee 2 rests on a @proposed scenario.

## Related capabilities

Edges to other capabilities of `mgmt:journey/standard-non-conformance`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Standards check definition | precedes | Standards exception and non-conformance handling (`mgmt:capability/standards-exception-and-non-conformance-handling`) | Stage 1 before stage 2: a shortfall found by a check against a confirmed definition comes before its assessment. Not `requires`: the report has no agreed link (`mgmt.undecided.shortfall-report-link-not-agreed`) and other sources of a shortfall exist |

Not reported: an edge with Pipeline ontology checks (it packages ontology measurements, not standards checks; no source links them) or Control testing (no source shows anything passing between them).

## Links

- Capability entry: [`../capabilities/standards-check-definition.md`](../capabilities/standards-check-definition.md)
- Specification: [`../specifications/standards-check-definition.feature`](../specifications/standards-check-definition.feature)
- Rules: [`engineering-principles-architecture`](../policies/engineering-principles-architecture.md); [`engineering-principles-security`](../policies/engineering-principles-security.md); [`engineering-principles-delivery`](../policies/engineering-principles-delivery.md); [`engineering-principles-user-experience`](../policies/engineering-principles-user-experience.md).
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?", "Who owns AI governance for product AI agents?", "Who sets the backup and recovery requirements every product must meet?"
- Cross-domain contracts it relies on: [`technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md`](technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md) (draft, written with this contract). [`technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions.md`](technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions.md) (draft) for the check definitions sent back to Reliability & observability practices (tech4-058; fifth open register, tech5-031). Management Team: [`standards-exception-and-non-conformance-handling`](../../../management/knowledge-catalog/contracts/standards-exception-and-non-conformance-handling.md).

## Open questions

1. Whether Standards must also confirm a definition (entry, open question 1; for the steward).
2. Whether a check may be made mandatory in Product Team pipelines (entry, open question 2; for the steward).
3. How a shortfall found by a check reaches Standards (entry, open question 3).
4. Who owns the meaning of API documentation standards, and so the row to API documentation & contract tooling (entry, open question 4). Needs agreement from `tech-delivery-practices-tooling`.
5. Whether anything comes back from CI/CD practices & pipeline tooling (what it can test); the row runs one way.
6. Revised and retired standards (entry, open question 6).
7. Definitions for standards that embed a Business Support security or privacy policy (entry, open question 5).
