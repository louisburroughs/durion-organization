---
id: tech:catalog/capability/standards-check-definition
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/standards-check-definition]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Technical standards; Delivery Practices & Tooling, CI/CD practices & pipeline tooling; purpose, "Demonstrate, don't police"; scope decisions "Architecture & platform services" and "DevOps, CI/CD & reliability"; Decisions from review, "Who approves technical standards?", "Who owns AI governance for product AI agents?", "Who sets the backup and recovery requirements every product must meet?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Technical standards | CI/CD practices & pipeline tooling | standards checks | Pipelines reject missing or stale documentation and permissions"; section 2, Architecture & Standards to Delivery Practices & Tooling, customer-supplier; Management Team, "Technical standards | proposed ⇄ approved standards (Standards) | Two-way")
  - ontologies/management/domain-models/journey-map.md (Handling a shortfall against an approved standard, stages 1 and 2)
  - ontologies/technical/domain-models/journey-map.md (Turning an approved standard into a documentation and permissions check; Proposing a technical standard, stage 7; Revising an approved technical standard, stage 4)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles)
  - mgmt:catalog/contract/standards-exception-and-non-conformance-handling
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-058)
---

# Standards check definition

Defines what an approved standard requires, including the approved backup and recovery and AI agent requirements, in a form that pipeline checks and API documentation tooling can test (graph description). It defines; it runs no check, finds no shortfall and adds nothing to what was approved.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **CI/CD practices & pipeline tooling** ("implementation of the standards checks in pipeline tooling") and to **API documentation & contract tooling** ("destination of the API documentation standards"), both in Delivery Practices & Tooling. The definition reaches CI/CD practices & pipeline tooling on the context-map row "standards checks" ("Pipelines reject missing or stale documentation and permissions"); the coupling is customer–supplier ("standards all end up as pipeline tooling"). The approved standard comes from the Management Team's **Standards** subdomain on the row "proposed ⇄ approved standards (Standards)".

The check definitions of the approved backup and recovery requirements go to **Reliability & observability practices** (Delivery Practices & Tooling), so that a practice can be shown to meet them. They travel back on the existing row from that subdomain to Technical standards ("drafted backup and recovery requirements, for submission"), widened to two-way with "the check definitions of the approved requirements back"; this capability is the sender on that direction (fourth open register, tech4-058 option B, 11 December 2026). The receiver reads them as an input fact; no event is sent.

## Roles

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`), "Testable form of the AI agent requirements".
- **Named in journeys:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`) and API contract steward (`tech:role/api-contract-steward`) in the stages that use this capability; Standards steward (`mgmt:role/standards-steward`) in `tech:journey/documentation-and-permissions-check-rollout`, stage 1 (Open questions 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, secondary **deterministic**; provider **in-house**. Reason given there: "AI can turn a standard into testable rules; a role confirms the rules mean what was approved, then code applies them." Here: AI drafts the testable rules, the Standards proposer confirms them, and the code that applies them sits in CI/CD practices & pipeline tooling.

## Starts when

- Standards approves or revises a standard that a pipeline can test (`tech:journey/documentation-and-permissions-check-rollout`, trigger; `tech:journey/technical-standard-proposal`, stage 7 after the decision in stage 5; `tech:journey/technical-standard-revision`, stage 4).
- In `mgmt:journey/standard-non-conformance`, stage 1 ("Detection and report of the shortfall"): a shortfall can be detected by a pipeline check only where the standard has a confirmed check definition.

## Ends when

The Standards proposer has confirmed that the testable form means what Standards approved, and the confirmed definition is available to CI/CD practices & pipeline tooling to implement as a check that teams run in their own pipelines.

## Exceptions

Settled by a recorded decision or a domain map:

- **Only an approved standard is defined.** Only standards approved in Standards bind teams (Technical and Management domain maps); a proposal not yet approved gets no check definition.
- **The definition adds nothing.** It states in testable form what was approved; anything more would bind teams without Standards' approval (same rows).
- **Defined, not run.** The Technical Team owns practices and tooling, not execution; Product Teams build, deploy and run their own products and pipelines (scope decisions "Architecture & platform services" and "DevOps, CI/CD & reliability"). The check is implemented in CI/CD practices & pipeline tooling (`tech:journey/documentation-and-permissions-check-rollout`, stage 2) and run in each team's pipeline (stage 5).
- **The standard stays as approved.** A definition that shows a standard to be unclear or untestable changes nothing in it; a change goes through Standards as a revision (`tech:journey/technical-standard-revision`).

Not settled; each is an open question:

- Whether Standards must also confirm the definition (Open questions 1).
- Whether a check may be made mandatory in Product Team pipelines or is offered only (Open questions 2).
- How a shortfall a check finds reaches Standards (Open questions 3).

## Rules it depends on

Engineering principles (accepted 15 December 2026) govern it: EP-ARC-04 and -14 ([architecture](../policies/engineering-principles-architecture.md)); EP-SEC-02, -05 and -11 ([security](../policies/engineering-principles-security.md)); EP-OPS-01 and -04 ([delivery](../policies/engineering-principles-delivery.md)); EP-UX-04 ([user experience](../policies/engineering-principles-user-experience.md)). Recorded, not yet as catalog entries:

- "Only approved standards are binding" (Technical domain map, Decisions from review, "Who approves technical standards?"; Management domain map, Standards row).
- The Technical Team proposes the AI agent and the backup and recovery requirements, Standards approves them, and each Product Team meets them (Technical domain map, Decisions from review).
- The Technical Team runs nothing in production (scope decision "Production operations").

## Used by

- `mgmt:journey/standard-non-conformance`, stage 1, "Detection and report of the shortfall", with Pipeline ontology checks (Technical Team) and Control testing (Management Team). The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-standard-proposal` (stage 7), `tech:journey/technical-standard-revision` (stage 4), `tech:journey/documentation-and-permissions-check-rollout` (stage 1), `tech:journey/agent-requirements-proposal` (stage 4), `tech:journey/ai-agent-requirements-proposal` (stage 4), `tech:journey/agent-evaluation-tooling-release` (stage 1), `mgmt:journey/technical-standard-approval` (stage 6), `mgmt:journey/standard-retirement` (stages 2 and 7), `pt:journey/backup-and-recovery-assurance` (stage 3) and `bss:journey/security-policy-lifecycle` (stage 6).

## Specification

[`../specifications/standards-check-definition.feature`](../specifications/standards-check-definition.feature)

## Contract

[`../contracts/standards-check-definition.md`](../contracts/standards-check-definition.md) (draft). Cross-domain: [`../contracts/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md`](../contracts/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md) (draft).

## Personal data

None is needed. A definition names a standard and what it requires. No law is stated here.

## Open questions

1. **Who confirms the definition means what was approved.** The graph makes the Standards proposer accountable; `tech:journey/documentation-and-permissions-check-rollout`, stage 1, also names Standards publication and versioning and the Standards steward. Whether Standards must confirm a definition before it is implemented is not recorded.
2. **Mandatory or offered.** Whether a check for an approved standard may be made mandatory in Product Team pipelines, or is offered only, is not decided (`tech:journey/documentation-and-permissions-check-rollout`, stage 4 gap). The context-map row says pipelines "reject missing or stale documentation and permissions"; it does not say a team must run the check.
3. **The shortfall report.** No context-map row carries a shortfall found by a pipeline check to Standards (`mgmt.undecided.shortfall-report-link-not-agreed`; `mgmt:catalog/capability/standards-exception-and-non-conformance-handling`). The check runs in the team's own pipeline, so the finding is first the team's.
4. **API documentation standards.** The row "Technical standards | API documentation & contract tooling | API documentation standards" runs from this subdomain, but the API documentation & contract tooling subdomain holds a capability that maintains the API documentation standards (`tech:capability/api-documentation-standards`). Which side owns their meaning is not settled, so no cross-domain contract was written for that row. Needs agreement from `tech-delivery-practices-tooling`.
5. **Standards that embed a Business Support security or privacy policy.** `bss:journey/security-policy-lifecycle`, stage 6, uses this capability for monitoring adherence; no context-map row carries a check definition from Technical standards to Business Support. Needs agreement from `bss-data-management-security`.
6. **Revised and retired standards.** What counts as a new version, how long teams have to move to it (`mgmt.undecided.standard-version-and-transition-rules`), and how a retired standard's checks are removed (`mgmt:journey/standard-retirement`, stage 7) are not recorded.
7. **Form of the definition.** What a check definition holds is not recorded.
