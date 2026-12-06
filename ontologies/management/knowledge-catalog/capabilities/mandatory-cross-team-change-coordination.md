---
id: mgmt:catalog/capability/mandatory-cross-team-change-coordination
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/mandatory-cross-team-change-coordination]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Shared services management; Decisions from review, "Who runs a change that every Product Team must make by a fixed date?"; "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"; open question 6)
  - "ontologies/management/domain-models/context-map.md (Other Durion teams: Product Teams and Shared services management; Technical Team and Shared services management, method and tooling)"
  - ontologies/product-team/domain-models/context-map.md (Project management, "Mandatory cross-team changes and their dates from the Management Team; progress back")
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "Does the Technical Team run a mandatory cross-team change ...?")
  - ontologies/management/domain-models/journey-map.md (Running a mandatory cross-team change, stages 2 and 5; Exiting or replacing a critical vendor, stage 5; and the journeys listed under "Used by")
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, basis "map"; roles and journeys; none agreed)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/capability/supplier-risk-and-exit-planning
---

# Mandatory cross-team change coordination

Declares a change that every Product Team must make by a fixed date as mandatory, and tracks each team's progress to that date.

## Where it sits

Shared services management subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: Shared services management declares the change mandatory and tracks it to the date; the Technical Team supplies the method and tooling, and each Product Team does the work in its own product (Management domain map, Decisions from review).

What sits elsewhere, by the graph edges of the capability and the same decisions:

- The method for the change: Technology portability & migration methods (Technical Team).
- The tooling with which each team makes the change and shows it is done: CI/CD practices & pipeline tooling (Technical Team).
- The planning and doing of the work in each product: Project management and the team's own delivery (each Product Team; `pt:capability/mandatory-change-planning`).
- The signal of a shared vendor change or exit that forces the change: Procurement (same domain; `mgmt:capability/supplier-risk-and-exit-planning`).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`).
- Contributing: Corporate buyer (`mgmt:role/corporate-buyer`; signal of a shared vendor change or exit behind the change); Chief technology officer (`mgmt:role/chief-technology-officer`; technical judgement on the scope and feasibility of the change).

## How it is done

Candidate. Mode: AI-assisted, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: declaring a change mandatory overrides team autonomy and needs a person's decision; tracking progress to the date can be coded.

## Starts when

A standard, a regulation, a shared vendor's change or a vendor's exit forces every Product Team to change by a fixed date (trigger of *Running a mandatory cross-team change*). In *Exiting or replacing a critical vendor* it is used at stage 5, "Migration of every team", after the decision to exit (stage 4), whose owner is not set.

## Ends when

Every Product Team has made and shown the change by the fixed date, or the teams that are late are known (outcome of *Running a mandatory cross-team change*). Registering the late teams' risk is not part of this capability: it sits with Standards exception and non-conformance handling and the enterprise risk register (same journey, stage 6).

## Exceptions

Settled by a recorded decision:

- The work in a product is not done here. Each Product Team does it in its own product (Management domain map, Decisions from review).
- The method and the tooling are not made here. They come from the Technical Team's Technology portability & migration methods and CI/CD practices & pipeline tooling (same).
- Tracking is not an approval. Interfaces to Product Teams are services or published constraints, never routine approval gates (context-map design rules, `CLAUDE.md`); progress a team reports is recorded, not approved or declined.

Following from the capability's candidate mode (not a decision):

- A change prepared with AI help binds no team until a person has declared it mandatory.

Not settled; each is an open question:

- Who declares the change mandatory (gap, *Running a mandatory cross-team change*, stage 2; domain map open question 6).
- A team will miss the fixed date (gap, same journey, stage 6).
- The vendor's exit has not been decided, because who decides is not set (gap, *Exiting or replacing a critical vendor*, stage 4).
- Whether Business Support and the Technical Team must also make the change.

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft): points 1 to 4.
- No rule sets who declares the change, how a fixed date is chosen, or what follows a missed date. None can be linked.

## Used by

- `mgmt:journey/supplier-exit` (*Exiting or replacing a critical vendor*), stage 5, "Migration of every team".
- `mgmt:journey/mandatory-cross-team-change` (*Running a mandatory cross-team change*), stage 2 "Declaration of the change as mandatory" and stage 5 "Tracking of progress to the date".
- `mgmt:journey/obligation-adoption` (stage 6) and `mgmt:journey/regulatory-requirement-to-standard` (stage 5).
- Per the other teams' graphs: `bss:journey/legal-obligation-tracking` (5); `pt:journey/mandatory-change-delivery`; `pt:journey/external-change-into-roadmap` (1); `tech:journey/shared-vendor-reselection` (5); `tech:journey/mandatory-change-tooling-supply`; `tech:journey/mandatory-change-method-supply`; `tech:journey/mandatory-change-work-planning`.

## Specification

[`../specifications/mandatory-cross-team-change-coordination.feature`](../specifications/mandatory-cross-team-change-coordination.feature)

## Contract

[`../contracts/mandatory-cross-team-change-coordination.md`](../contracts/mandatory-cross-team-change-coordination.md) (draft), and the cross-domain contract for the link to the Product Teams' Project management: [`../contracts/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md`](../contracts/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md) (draft).

## Open questions

1. Who declares a change mandatory: the Management Team by consensus, or the CEO or the CTO (gap, journey stage 2; domain map open question 6). Until it is set, no declaration can be made on a known authority.
2. What happens when a team will miss the fixed date: cover, an exception through Standards, escalation, or risk registered (gap, journey stage 6). No context-map row carries late teams from Shared services management to Standards or Enterprise risk.
3. Whether the change binds every Product Team only (Management decision) or every team (the method and tooling rows say "every team"; Technical glossary, "Mandatory cross-team change").
4. Whether the method and the tooling reach the Product Teams through Shared services management or directly from the Technical Team. The rows bring them into Shared services management; no row carries them from the Technical Team to the Product Teams for this purpose, while the Product Team graph relates its planning to the Technical Team's subdomain directly.
5. How the declared change and its fixed date reach the Technical Team, which plans its method and tooling work to the date (Technical glossary, "Fixed date"): no context-map row runs from Shared services management to the Technical Team for it.
6. In *Exiting or replacing a critical vendor*, what forces the change: the accepted exit plan, or the decision to exit, whose owner is not set.
7. How a fixed date is chosen, and whether it may be moved once published: nothing is recorded.
8. What "progress" a team reports, and what counts as having shown the change done (the Technical Team's tooling "shows that it is done"; what it shows is not recorded here).
9. How this rule fits the context-map design rule that the only constraints a team must accept as they are are approved standards, Business Support's security and privacy policies, and legal and financial obligations, when the change is forced by a shared vendor (policy, open questions).
