---
id: mgmt:catalog/capability/mandatory-cross-team-change-coordination
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/mandatory-cross-team-change-coordination]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Shared services management; Decisions from review, "Who runs a change that every Product Team must make by a fixed date?"; "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"; open question 6)
  - "ontologies/management/domain-models/context-map.md (Other Durion teams: Product Teams and Shared services management; Technical Team and Shared services management, method and tooling)"
  - ontologies/product-team/domain-models/context-map.md (Project management, "Mandatory cross-team changes and their dates from the Management Team; progress back")
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "Does the Technical Team run a mandatory cross-team change ...?")
  - ontologies/management/domain-models/journey-map.md (Running a mandatory cross-team change, stages 2 and 5; Exiting or replacing a critical vendor, stage 5; and the journeys listed under "Used by")
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "map"; roles and journeys)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/capability/supplier-risk-and-exit-planning
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-078)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-073)
---

# Mandatory cross-team change coordination

Declares a change that every Product Team must make by a fixed date as mandatory, when an approved standard or a vendor exit requires it; publishes and tracks every mandatory change, including those Compliance declares from a legal obligation; and takes teams' requests for a later date.

## Where it sits

Shared services management subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: Shared services management declares the change mandatory and tracks it to the date; the Technical Team supplies the method and tooling, and each Product Team does the work in its own product (Management domain map, Decisions from review).

A change has one of three recorded bases: an approved standard, a decision to exit a vendor, or a published legal obligation (conflict 13). Compliance declares a change that comes from a legal obligation; Shared services management publishes every declared change to the Product Teams, tracks progress to the date and takes later-date requests (conflict 13, B). Shared services management declares a change whose basis is an approved standard or a vendor exit.

For those two bases the declaration is taken by Management Team consensus, and only on a recorded decision: an approved standard that forces the change, or a decision to exit a vendor. The declaration triggers the Technical Team's method (decisions-steward-survey.md, Shared Operations 4; needs agreement from `tech-experimentation-innovation`). A decision to exit a vendor every product depends on is itself taken by Management Team consensus, after Enterprise risk has checked the continuity plan (Shared Operations 5).

What sits elsewhere, by the graph edges of the capability and the same decisions:

- The method for the change: Technology portability & migration methods (Technical Team).
- The tooling with which each team makes the change and shows it is done: CI/CD practices & pipeline tooling (Technical Team).
- The planning and doing of the work in each product: Project management and the team's own delivery (each Product Team; `pt:capability/mandatory-change-planning`).
- The signal of a shared vendor change or exit that forces the change: Procurement (same domain; `mgmt:capability/supplier-risk-and-exit-planning`).

## Roles

- Accountable: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`).
- Contributing: Corporate buyer (`mgmt:role/corporate-buyer`; signal of a shared vendor change or exit behind the change); Chief technology officer (`mgmt:role/chief-technology-officer`; technical judgement on the scope and feasibility of the change).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: declaring a change mandatory overrides team autonomy and needs a person's decision; tracking progress to the date can be coded.

## Starts when

A standard, a regulation, a shared vendor's change or a vendor's exit forces every Product Team to change by a fixed date (trigger of *Running a mandatory cross-team change*). A change is declared only on a recorded decision: an approved standard (a regulation reaches teams as an approved working standard) or a decision to exit a vendor (Shared Operations 4). In *Exiting or replacing a critical vendor* it is used at stage 5, "Migration of every team", after the decision to exit (stage 4), which the Management Team takes by consensus (Shared Operations 5).

## Ends when

Every Product Team has made and shown the change by the fixed date, or the teams that are late are known (outcome of *Running a mandatory cross-team change*). Registering the late teams' risk is not part of this capability: it sits with Standards exception and non-conformance handling and the enterprise risk register (same journey, stage 6).

## Exceptions

Settled by a recorded decision:

- The work in a product is not done here. Each Product Team does it in its own product (Management domain map, Decisions from review).
- The method and the tooling are not made here. They come from the Technical Team's Technology portability & migration methods and CI/CD practices & pipeline tooling (same).
- Tracking is not an approval. Interfaces to Product Teams are services or published constraints, never routine approval gates (context-map design rules, `CLAUDE.md`); progress a team reports is recorded, not approved or declined.
- A change prepared with AI help binds no team until the Management Team has declared it mandatory by consensus (Shared Operations 4).
- No change is declared without a recorded basis behind it: an approved standard that forces it, a decision to exit a vendor (Shared Operations 4), or a published legal obligation, which Compliance declares (conflict 13).
- A team asks for a later date: Shared services management takes the request (conflict 13). How it is decided is not recorded (open question 7). A shared vendor's change that is not an exit is not a basis on its own.
- The vendor's exit has not been decided: nothing is declared on an exit plan alone; the exit is decided by Management Team consensus after Enterprise risk checks the continuity plan (Shared Operations 5).
- A team cannot meet a change forced by an approved standard by the date: it asks Standards for an exception, the risk is entered in the enterprise risk register, and the standard applies meanwhile (Shared Operations 3).
- How a team shows the change done: the Technical Team's tooling is optional; its check result is accepted evidence, or the team declares the change with its own proof, and either reaches Shared services management (Technical decisions, Delivery Practices & Tooling 6).
- The Technical Team cannot have the method or tooling ready in time: it tells Shared services management at once, where the notice is recorded, and the Management Team decides by consensus what gives way: the fixed date (never a date set by a legal obligation), the change's scope, or the use of the Technical Team's method or tooling, the teams then proceeding with their own method or proof (Technical decisions, Team Management 14; The Board, C-16, 10 December 2026). When the tooling (`tech:capability/mandatory-change-tooling`) cannot be ready by the date, Shared services management is told on the same row as for a late method; the tooling still binds only if approved as a standard (open register tech-078, 9 December 2026).

Not settled; each is an open question:

- A team will miss the fixed date of a change forced by a vendor's exit (gap, *Running a mandatory cross-team change*, stage 6).
- Whether Business Support and the Technical Team must also make the change.

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft): points 1 to 4.
- No rule sets how a fixed date is chosen, or what follows a missed date for a change forced by a vendor's exit. None can be linked.

## Used by

- `mgmt:journey/supplier-exit` (*Exiting or replacing a critical vendor*), stage 5, "Migration of every team".
- `mgmt:journey/mandatory-cross-team-change` (*Running a mandatory cross-team change*), stage 2 "Declaration of the change as mandatory" and stage 5 "Tracking of progress to the date".
- `mgmt:journey/obligation-adoption` (stage 6) and `mgmt:journey/regulatory-requirement-to-standard` (stage 5).
- Per the other teams' graphs: `bss:journey/legal-obligation-tracking` (5); `pt:journey/mandatory-change-delivery`; `pt:journey/external-change-into-roadmap` (1); `tech:journey/shared-vendor-reselection` (5, becoming 6 when the new exit-decision stage 3 is added to that journey: tech-073); `tech:journey/mandatory-change-tooling-supply`; `tech:journey/mandatory-change-method-supply`; `tech:journey/mandatory-change-work-planning`.

## Specification

[`../specifications/mandatory-cross-team-change-coordination.feature`](../specifications/mandatory-cross-team-change-coordination.feature)

## Contract

[`../contracts/mandatory-cross-team-change-coordination.md`](../contracts/mandatory-cross-team-change-coordination.md) (draft), and the cross-domain contract for the link to the Product Teams' Project management: [`../contracts/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md`](../contracts/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md) (draft).

## Open questions

1. **Who declares a change mandatory.** Decided (Shared Operations 4): the Management Team by consensus, only on a recorded decision. Still open: which role records the consensus declaration (role question).
2. **A team that will miss the fixed date.** For a change forced by an approved standard, decided (Shared Operations 3): an exception request to Standards, the risk registered, the standard applying meanwhile. For a change forced by a vendor's exit, not decided. No context-map row carries late teams from Shared services management to Standards or Enterprise risk.
3. Whether the change binds every Product Team only (Management decision) or every team (the method and tooling rows say "every team"; Technical glossary, "Mandatory cross-team change").
4. Whether the method and the tooling reach the Product Teams through Shared services management or directly from the Technical Team. Decided: directly from the Technical Team, for the method (fourth open register, tech4-073 link 1 A) and for the tooling (fifth open register, mgmt5-026); Shared services management keeps the declared change, the late-tooling notice and readiness tracking.
5. How the declared change and its fixed date reach the Technical Team, which plans its method and tooling work to the date (Technical glossary, "Fixed date"): it travels on the two-way rows Technical Team and Shared services management (the declared change that starts the method, and the one that starts the tooling, tech4-060). The question is answered.
6. **What forces the change in a vendor's exit.** Decided (Shared Operations 4 and 5): the decision to exit, taken by Management Team consensus after Enterprise risk checks the continuity plan; not the exit plan alone.
7. How a fixed date is chosen, and whether it may be moved once published: nothing is recorded, except that it may move, by Management Team consensus, when the Technical Team cannot be ready, unless the date is set by law (The Board, C-16, 10 December 2026).
8. What "progress" a team reports. What counts as having shown the change done is decided (Delivery Practices & Tooling 6): the tooling's check result or the team's own proof.
9. How this rule fits the context-map design rule that the only constraints a team must accept as they are are approved standards, Business Support's security and privacy policies, and legal and financial obligations, when the change is forced by a shared vendor (policy, open questions).
