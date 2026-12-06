---
id: tech:catalog/capability/mandatory-change-tooling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/mandatory-change-tooling]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, CI/CD practices & pipeline tooling; Scope decisions, "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?" and "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?")
  - "ontologies/technical/domain-models/context-map.md (Management Team: CI/CD practices & pipeline tooling, \"The tooling for a mandatory change every team must make by a fixed date\"; Product Teams: CI/CD practices & pipeline tooling, \"pipeline tooling, CI checks\"; Domain coupling: Delivery Practices & Tooling to Product Teams, open host service)"
  - "ontologies/management/domain-models/context-map.md (Other Durion teams: Technical Team | Shared services management | The tooling for a mandatory change every team must make by a fixed date)"
  - ontologies/technical/domain-models/journey-map.md (Reselecting the vendor for a shared component, stage 5; Supplying tooling for a mandatory cross-team change; Supplying the method for a mandatory cross-team change, stage 4; Planning the team's work for a mandatory cross-team change, stage 2)
  - ontologies/management/domain-models/journey-map.md (Running a mandatory cross-team change, stages 3 and 5)
  - ontologies/product-team/domain-models/journey-map.md (Carrying out a mandatory change in the product, stage 3; Fitting a mandatory change into the team's work, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, basis "map"; owner role and relations; none agreed)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - mgmt:catalog/capability/mandatory-cross-team-change-coordination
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

Candidates from the graph; none is agreed.

- Accountable: Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- Contributing: none recorded in the graph. The journeys name, beside it, the Portability method steward (`tech:role/portability-method-steward`; the method the tooling carries out) and, as users of the tooling, the Product Team's Delivery engineer and Product engineer (`pt:role/delivery-engineer`, `pt:role/product-engineer`).

## How it is done

Candidate. Mode: AI-led and human-approved, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: AI builds the change tooling for each declared change; a role approves it before every team must use it; completion evidence is generated. Which role approves is not named in the graph; the accountable role is assumed in the contract and listed as an open question.

## Starts when

Shared services management declares a change mandatory for every team by a fixed date (trigger of *Supplying tooling for a mandatory cross-team change*). In *Reselecting the vendor for a shared component* it is used at stage 5, "Declaration and tracking of the mandatory change", after the integration to the new vendor's service is ready (stage 4). How the declared change and its date reach the Technical Team is not carried by any context-map row (open question 4).

## Ends when

The approved tooling for the declared change is available to every affected team and to Shared services management, with which each team can make the change in its own product and show that it is done (outcome of *Supplying tooling for a mandatory cross-team change*: "Every affected team has the tooling and can show completion"). Tracking the teams to the date is not part of this capability.

## Exceptions

Settled by a recorded decision:

- The change is not made here. Each Product Team makes it in its own product, in the pipeline it runs itself (Management and Technical domain maps, Decisions from review; Technical domain map, Scope decisions).
- The change is not tracked here. Shared services management tracks it to the date (same decisions; `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`, point 2).
- A team that cannot do the work is not covered by the Technical Team, which runs nothing in production; the Management Team arranges cover (Technical domain map, Decisions from review).

Following from the capability's candidate mode (not a decision):

- Tooling drafted with AI help is available to no team until a person has approved it.

Not settled; each is an open question:

- What counts as evidence that a team is done, and how it reaches Shared services management (gap, *Supplying tooling for a mandatory cross-team change*, stage 3).
- What help a team that is stuck receives from this capability (gap, same journey, stage 6).
- The tooling cannot be ready in time for the fixed date (existing code `tech.undecided.fixed-date-cannot-be-met`).
- Whether a team must use the tooling, or may make and show the change another way.

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft): point 2 (method and tooling from the Technical Team; it does not run or track the change) and point 3 (each Product Team does the work).
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft): point 4, for a change that follows from a choice of vendor.
- No rule sets what counts as completion evidence, whether use of the tooling binds a team, or who approves the tooling. None can be linked.

## Used by

- `tech:journey/shared-vendor-reselection` (*Reselecting the vendor for a shared component*), stage 5, "Declaration and tracking of the mandatory change".
- `tech:journey/mandatory-change-tooling-supply` (*Supplying tooling for a mandatory cross-team change*), stage 3, "Building of the change tooling and its completion evidence".
- `tech:journey/mandatory-change-method-supply` (stage 4, "Provision of tooling for the change") and `tech:journey/mandatory-change-work-planning` (stage 2, "Scoping of method and tooling work").
- Per the other teams' graphs: `mgmt:journey/mandatory-cross-team-change` (stage 3 "Supply of method and tooling", stage 5 "Tracking of progress to the date"); `pt:journey/mandatory-change-implementation` (stage 3 "Use of the Technical Team's method and tooling"); `pt:journey/mandatory-change-delivery` (stage 2 "Planning of the change against other commitments").

## Specification

[`../specifications/mandatory-change-tooling.feature`](../specifications/mandatory-change-tooling.feature)

## Contract

[`../contracts/mandatory-change-tooling.md`](../contracts/mandatory-change-tooling.md) (draft), and the cross-domain contract for the link to the Management Team's Shared services management: [`../contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md`](../contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md) (draft).

## Open questions

1. What counts as evidence that a team has made the change, and how it reaches Shared services management (gap, *Supplying tooling for a mandatory cross-team change*, stage 3; Management entry, open question 8). The context-map row carries the tooling into Shared services management, not the evidence.
2. Whether a Product Team must use the tooling, or may make and show the change another way. The graph's mode reason says "before every team must use it"; the context map's design principle is "demonstrate, don't police", and the only binding constraints are approved standards, Business Support's security and privacy policies, and legal and financial obligations.
3. Which role approves the tooling before teams use it: the graph says only "a role". The contract assumes the accountable role.
4. How the declared change and its fixed date reach CI/CD practices & pipeline tooling, and how the method reaches it from Technology portability & migration methods: no context-map row carries either (Management entry, open question 5).
5. Whether the tooling reaches the Product Teams directly (the row "pipeline tooling, CI checks" into DevOps) or through Shared services management (the row for this tooling goes there; Management entry, open question 4).
6. Whether the tooling is supplied to every Product Team only, or to every team (the context-map rows say "every team"; the Management decision says "every Product Team").
7. What help a team that is stuck receives from this capability, short of doing the work (gap, *Supplying tooling for a mandatory cross-team change*, stage 6).
8. What follows when the tooling cannot be ready in time for the fixed date (`tech.undecided.fixed-date-cannot-be-met`; no rule).
