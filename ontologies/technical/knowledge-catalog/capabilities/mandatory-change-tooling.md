---
id: tech:catalog/capability/mandatory-change-tooling
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/mandatory-change-tooling]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, CI/CD practices & pipeline tooling; Scope decisions, "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?" and "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?")
  - "ontologies/technical/domain-models/context-map.md (Management Team: CI/CD practices & pipeline tooling, \"The tooling for a mandatory change every team must make by a fixed date\"; Product Teams: CI/CD practices & pipeline tooling, \"pipeline tooling, CI checks\"; Domain coupling: Delivery Practices & Tooling to Product Teams, open host service)"
  - "ontologies/management/domain-models/context-map.md (Other Durion teams: Technical Team | Shared services management | The tooling for a mandatory change every team must make by a fixed date)"
  - ontologies/technical/domain-models/journey-map.md (Reselecting the vendor for a shared component, stage 6; Supplying tooling for a mandatory cross-team change; Supplying the method for a mandatory cross-team change, stage 4; Planning the team's work for a mandatory cross-team change, stage 2)
  - ontologies/management/domain-models/journey-map.md (Running a mandatory cross-team change, stages 4 and 6)
  - ontologies/product-team/domain-models/journey-map.md (Carrying out a mandatory change in the product, stage 3; Fitting a mandatory change into the team's work, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, basis "map"; owner role and relations)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - mgmt:catalog/capability/mandatory-cross-team-change-coordination
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-078)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-021)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-059, tech4-060, tech4-073)
---

# Mandatory change tooling

Supplies the pipeline tooling with which each Product Team makes a declared mandatory cross-team change in its own product by its fixed date and shows that it is done.

## Where it sits

CI/CD practices & pipeline tooling subdomain, Delivery Practices & Tooling domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: CI/CD practices & pipeline tooling supplies the tooling for a mandatory change that every team must make by a fixed date, and Technology portability & migration methods supplies the method (Technical domain map, Decisions from review).

What sits elsewhere, by the graph edges of the capability and the recorded decisions:

- Declaring the change mandatory and tracking it to the date: Shared services management (Management Team; `mgmt:capability/mandatory-cross-team-change-coordination`).
- The method for the change: Technology portability & migration methods (Technical Team; `tech:capability/cross-team-migration-method`).
- The work itself, in each team's own product, run in the team's own pipeline: DevOps (each Product Team). The Technical Team runs nothing in production (Technical domain map, Scope decisions, "Production operations").
- Cover for a team that cannot do the work: arranged by the Management Team (Technical domain map, Decisions from review).

## Roles

- Accountable: Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- Contributing: none recorded in the graph. The journeys name, beside it, the Portability method steward (`tech:role/portability-method-steward`; the method the tooling carries out) and, as users of the tooling, the Product Team's Delivery engineer and Product engineer (`pt:role/delivery-engineer`, `pt:role/product-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: AI builds the change tooling for each declared change; a role approves it before it is offered to teams; completion evidence is generated. As pipeline tooling, a release of it is versioned with Semantic Versioning and approved by a Pipeline tooling engineer other than its builder (decision, Delivery Practices & Tooling 4). Using the tooling is optional (decision, Delivery Practices & Tooling 6).

## Starts when

Shared services management declares a change mandatory for every team by a fixed date (trigger of *Supplying tooling for a mandatory cross-team change*). In *Reselecting the vendor for a shared component* it is used at stage 6, "Declaration and tracking of the mandatory change", after the integration to the new vendor's service is ready (stage 5). The declared change and its date reach the Technical Team on the tooling row, widened to two-way (fourth open register, tech4-060; open question 4).

## Ends when

The approved tooling for the declared change is available to every affected team and to Shared services management, with which each team can make the change in its own product and show that it is done (outcome of *Supplying tooling for a mandatory cross-team change*: "Every affected team has the tooling and can show completion"). A team that uses the tooling has its check result as accepted evidence; a team that does not declares the change with its own proof; either goes to Shared services management (decision, Delivery Practices & Tooling 6; needs agreement from `mgmt-shared-operations`). Tracking the teams to the date is not part of this capability.

## Exceptions

Settled by a recorded decision:

- The change is not made here. Each Product Team makes it in its own product, in the pipeline it runs itself (Management and Technical domain maps, Decisions from review; Technical domain map, Scope decisions).
- The change is not tracked here. Shared services management tracks it to the date (same decisions; `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`, point 2).
- A team that cannot do the work is not covered by the Technical Team, which runs nothing in production; the Management Team arranges cover (Technical domain map, Decisions from review).
- **Use is optional.** A Product Team may use the tooling or make the change another way (decision, Delivery Practices & Tooling 6). The declared change itself binds by the date; the method and tooling are offered and bind only if approved as a standard (decision, Architecture & Standards 14).
- **Evidence.** If the team uses the tooling, its check result is accepted evidence that the change is made; otherwise the team declares the change with its own proof. Either is the team's own record and goes to Shared services management (decisions, Delivery Practices & Tooling 6 and Architecture & Standards 14; needs agreement from `mgmt-shared-operations`).
- **Faults are warned about from here.** A fault in the tooling, not being a packaged innovation, goes to this subdomain, which warns its adopters using the one register; a team's failed change caused by the tooling is reported here as a tooling fault, with help through Technology transfer support (decision, Experimentation & Innovation 4). The warning is its own command, `issue-fault-warning`, modelled on Pipeline tooling provision's, approved before effect by the Pipeline tooling engineer and sent to the adopters and to Shared services management (contract guarantee 10; open register 2, tech2-021).
- **Release.** A release of the tooling is made available directly on the row "pipeline tooling, CI checks", versioned with Semantic Versioning, once a Pipeline tooling engineer other than its builder approves it (decision, Delivery Practices & Tooling 4).
- **The tooling does not wait for the vendor choice** (The Board, P-22, fifth open register, tech5-068, 11 December 2026; draft). Neither the method nor the tooling waits. This capability matches the tooling to the method as offered and starts at once the parts that do not depend on the vendor. The parts that depend on the vendor follow the build-or-buy result. If the tooling cannot be ready by the fixed date, it sends the existing late-tooling notice to Shared services management. No minimum time between vendor selection and the fixed date is set: no source gives one.
- **Straight to the Product Teams** (fifth open register, mgmt5-026, 11 December 2026). The tooling goes directly from the Technical Team to the Product Teams, on the row "pipeline tooling, CI checks and release practice", widened with "the tooling for a mandatory change, as help to meet it". Shared services management does not pass the tooling on; it keeps the declared change, the late-tooling notice and readiness tracking.
- **Told by the team's plan** (fifth open register, tech5-047, 11 December 2026; fourth open register, tech4-031). When the Technical Team's plan cannot show the tooling ready in time, Project management (Team work planning) tells this subdomain at once, on a Technical-internal row "method or tooling for a mandatory change cannot be ready in time"; the late-tooling notice then goes from here.

Following from the capability's candidate mode (not a decision):

- Tooling drafted with AI help is available to no team until a person has approved it.

Not settled; each is an open question:

- What help a team that is stuck receives from this capability (gap, same journey, stage 6).

Settled by the open register (tech-078, 9 December 2026): when the tooling cannot be ready by the fixed date, Shared services management is told (code `tech.not-ready.mandatory-change-tooling-late`, to be defined); the tooling still binds only if approved as a standard. The third open register (mgmt3-040 option B, 10 December 2026) puts the notice in CI/CD practices & pipeline tooling, on a two-way row that brings what gives way back.

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft): point 2 (method and tooling from the Technical Team; it does not run or track the change) and point 3 (each Product Team does the work).
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft): point 4, for a change that follows from a choice of vendor.
- Decisions, Delivery Practices & Tooling 4 (release, versioning and approver) and 6 (optional use; evidence) in the Technical decisions from the steward survey. No catalog rule entry states them yet.

## Used by

- `tech:journey/shared-vendor-reselection` (*Reselecting the vendor for a shared component*), stage 6, "Declaration and tracking of the mandatory change".
- `tech:journey/mandatory-change-tooling-supply` (*Supplying tooling for a mandatory cross-team change*), stage 3, "Building of the change tooling and its completion evidence".
- `tech:journey/mandatory-change-method-supply` (stage 4, "Provision of tooling for the change") and `tech:journey/mandatory-change-work-planning` (stage 2, "Scoping of method and tooling work").
- Per the other teams' graphs: `mgmt:journey/mandatory-cross-team-change` (stage 4 "Supply of method and tooling", stage 6 "Tracking of progress to the date"); `pt:journey/mandatory-change-implementation` (stage 3 "Use of the Technical Team's method and tooling"); `pt:journey/mandatory-change-delivery` (stage 2 "Planning of the change against other commitments").

## Specification

[`../specifications/mandatory-change-tooling.feature`](../specifications/mandatory-change-tooling.feature)

## Contract

[`../contracts/mandatory-change-tooling.md`](../contracts/mandatory-change-tooling.md) (draft), and the cross-domain contract for the link to the Management Team's Shared services management: [`../contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md`](../contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md) (draft).

## Open questions

1. *Closed* (Delivery Practices & Tooling 6): the tooling's check result is accepted evidence, or the team declares the change with its own proof; either goes to Shared services management. Needs agreement from `mgmt-shared-operations`. The context-map row carries the tooling into Shared services management, not the evidence; the evidence goes from the team, nearest on the existing row "Mandatory cross-team changes and their dates out; progress back" (Project management to Shared services management).
2. *Closed* (Delivery Practices & Tooling 6): use of the tooling is optional.
3. *Closed* (Delivery Practices & Tooling 4): a Pipeline tooling engineer other than the builder approves each release.
4. *Closed* (fourth open register, tech4-060 and tech4-073, 11 December 2026): the declared change and its fixed date come from Shared services management on the tooling row, whose sender is confirmed as CI/CD practices & pipeline tooling and which is widened to two-way ("The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back"; `mgmt-shared-operations` accepts the Management mirror). The method comes from Technology portability & migration methods on a Technical-internal row, both ways: "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready". `tech.undecided.mandatory-change-tooling-route` is retired, with no replacement. The outward half was already settled (open questions 5 and 8).
5. *Closed* (Delivery Practices & Tooling 4): as pipeline tooling, a release reaches the Product Teams directly on the row "pipeline tooling, CI checks"; the row to Shared services management still carries the tooling there for tracking. Confirmed by the fifth open register (mgmt5-026): the tools go directly to the Product Teams and Shared services management does not pass them on.
6. Whether the tooling is supplied to every Product Team only, or to every team (the context-map rows say "every team"; the Management decision says "every Product Team").
7. What help a team that is stuck receives from this capability, short of doing the work (gap, *Supplying tooling for a mandatory cross-team change*, stage 6).
8. *Closed* (open register, tech-078; row settled by the third open register, mgmt3-040 option B): Shared services management is told when the tooling cannot be ready by the fixed date, from CI/CD practices & pipeline tooling (a late method uses Technology portability & migration methods' own row); the tooling still binds only if approved as a standard. Earlier text: Architecture & Standards 14 says Shared services management is told of a late *method*; it did not say the same of late tooling (the `undecided` code for a fixed date that cannot be met is no longer used by this capability; Team Management 14 settles it, 10 December 2026).
9. *Closed* (The Board's answer C-16, 10 December 2026): when the tooling cannot be ready, the Management Team decides by consensus what gives way: the fixed date may move (never when it comes from a legal obligation), the change's scope may narrow, or teams may proceed with their own method or proof (contract guarantee 9). The third open register (mgmt3-040 option B, conflict A1, tech3-016, 10 December 2026) settles the route: the notice leaves from CI/CD practices & pipeline tooling and what gives way comes back to it on one two-way row with Shared services management; the contract lists it as the input "What gives way". The row's cross-domain contract is `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice`: the notice an output fact, what gives way an input fact, no events (fourth open register, tech4-059 and W row tech4-040).
