---
id: mgmt:catalog/contract/mandatory-cross-team-change-coordination
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/mandatory-cross-team-change-coordination
graph_nodes: [mgmt:capability/mandatory-cross-team-change-coordination]
sources:
  - mgmt:catalog/capability/mandatory-cross-team-change-coordination
  - mgmt:catalog/specification/mandatory-cross-team-change-coordination
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates
  - mgmt:catalog/contract/supplier-risk-and-exit-planning
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-078)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (23)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-16, C-30)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-052)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-059, tech4-060, tech4-073)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-026)
---

# Mandatory cross-team change coordination: capability contract

Promises every Product Team, and the Management Team, that a change binds the Product Teams as mandatory only once the Management Team has declared it by consensus on a recorded decision (an approved standard that forces it, or a decision to exit a vendor; decisions-steward-survey.md, Shared Operations 4), that every Product Team receives it with its fixed date, and that each team's progress is tracked to that date without its plan being approved. It does no work in a product and makes no method or tooling. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recorded decision that forces the change | An approved standard that forces every Product Team to change (a regulation reaches teams as an approved working standard), the Management Team's decision to exit a vendor (Shared Operations 4 and 5), or a published legal obligation, declared by Compliance (conflict 13) | Standards for an approved standard; for a vendor's exit, the Management Team's consensus decision, with the exit plan from Procurement; for a legal obligation, Compliance's declaration (Risk & Compliance). Compliance's declaration has its row; no context-map row carries an approved standard or a vendor-exit decision to Shared services management | no | always |
| A team's request for a later date | That a Product Team asks for the fixed date to be moved (conflict 13) | *Proposed:* Project management, each Product Team. Open: no context-map row carries it | no | when a team asks |
| The accepted exit plan | How Durion would leave or replace the vendor | Procurement (supplier risk and exit planning contract, output "The accepted exit plan"; same domain) | no | when the change follows a vendor's exit, with the decision to exit (Shared Operations 5) |
| *Proposed.* The technical judgement on scope and feasibility | Whether and how the change can be made by every team | Chief technology officer (graph, contributing role) | no | Open: whether it is needed for every change, and whether it binds |
| The fixed date | The date by which every Product Team must have made the change | *Proposed:* Open: how it is chosen is not recorded (entry, open question 7) | no | always, before the change is published |
| The method for the change | How the change is made | Technology portability & migration methods, Technical Team (context map, "The method for a mandatory change every team must make by a fixed date") | no | after declaration (journey stage 3) |
| The tooling for the change | The pipeline tooling with which each team makes the change and shows it is done | CI/CD practices & pipeline tooling, Technical Team (context map, "The tooling for a mandatory change ...") | no | after declaration (journey stage 3) |
| A team's progress | *Proposed:* How far a Product Team has come toward making and showing the change by the fixed date | Project management, each Product Team (context map, "progress back"; cross-domain contract) | no | after the change is published |
| Evidence the change is made | Either the check result of the Technical Team's tooling, which a team may use or not, or the team's own declaration with its own proof (Delivery Practices & Tooling 6, Technical) | The Product Team; the check result from CI/CD practices & pipeline tooling where the team used it | no | when a team shows the change done |
| The Technical Team cannot be ready in time | That the method or tooling the change counts on cannot be met by the date (Team Management 14, Technical) | The Technical Team, at once, on the context-map row "Notice that a method or tooling for a mandatory change cannot be ready by the fixed date"; recorded by `record-readiness-notice` (The Board, C-16, 10 December 2026) | no | when it happens |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The declared mandatory change and its fixed date | That a change is mandatory for every Product Team, what it is and by when | Project management, each Product Team (cross-domain contract) | no |
| The progress of every team to the fixed date | Each team's progress, and whether it has shown the change done | Shared services agreement owner | no |
| *Proposed.* The late teams | Which teams have not shown the change done by the fixed date | Open: no context-map row carries them to Standards or Enterprise risk (entry, open question 2) | no |
| The start of the Technical Team's method | That a declared change needs the method for it | Technology portability & migration methods (Technical Team; Shared Operations 4), on the context-map row "A declared mandatory change out, which starts the method" | no |
| The declared change that starts the tooling | That a declared change needs tooling every team can use by the fixed date | CI/CD practices & pipeline tooling (Technical Team), on the tooling row widened to two-way: "The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back" (fourth open register, tech4-060 part 2) | no |
| What gives way | After the Technical Team's notice that it cannot be ready, which of the three the Management Team decided by consensus: the fixed date moves (never a date that comes from a legal obligation), the change's scope is narrowed, or the teams proceed with their own method or proof (The Board, C-16, 10 December 2026) | Project management, each Product Team bound by the change (existing two-way row); the Technical Team subdomain that gave the notice. Open: the cross-domain contract with the Product Teams does not yet name this fact, and none realizes the Technical Team's row in this direction, so no event carries it | no |

## Preconditions

1. A recorded basis forces the change: an approved standard that forces every Product Team to change, a published legal obligation declared by Compliance (conflict 13), or a decision to exit a vendor, which the Management Team takes by consensus after Enterprise risk checks the continuity plan ("No change is declared without a recorded decision behind it"; "A vendor's exit plan alone does not force a change"; Shared Operations 4 and 5).
2. For the change to be published: a fixed date is stated (Management domain map, Decisions from review, "by a fixed date"; context map, "Mandatory cross-team changes and their dates out").
3. For the change to be published: it has been declared mandatory, by Compliance where its basis is a legal obligation (conflict 13), and otherwise by the Management Team's consensus ("A prepared change binds no team until the Management Team has declared it"; Shared Operations 4).
4. For progress to be recorded or read: the change has been declared and published ("Each team's progress is tracked to the fixed date without approving its plan", first Given).
5. For what gives way to be recorded: the Technical Team's notice that it cannot be ready is recorded, and the Management Team has decided by consensus what gives way (The Board, C-16; "The Management Team decides what gives way when the Technical Team cannot be ready").

## Guarantees

1. A change binds the Product Teams as mandatory only once the Management Team has declared it by consensus on a recorded decision; a change prepared with AI help binds no team ("A prepared change binds no team until the Management Team has declared it"; "No change is declared without a recorded decision behind it"; Shared Operations 4).
2. Every Product Team receives a declared change with its fixed date ("A change every Product Team must make is declared mandatory with its fixed date").
3. No work of the change in a product is done here; each Product Team does it in its own product (same scenario; `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`, point 3).
4. A team's progress is recorded against the fixed date, and the team's plan is neither approved nor declined here ("Each team's progress is tracked to the fixed date without approving its plan"; context-map design rule: no routine approval gate for Product Teams).
5. The teams that have shown the change done, and the teams that have not, are known from what the teams have reported ("The teams that have not shown the change done are known at the fixed date").
6. No method or tooling for the change is made here; they come from the Technical Team ("The method and the tooling come from the Technical Team"; policy, point 2).
7. A declaration starts the Technical Team's method for the change ("A change every Product Team must make is declared mandatory with its fixed date"; Shared Operations 4).
8. For a change forced by an approved standard, a team that cannot make it by the date asks Standards for an exception; the risk is entered in the enterprise risk register and the standard applies meanwhile ("A team that cannot meet a change forced by a standard asks for an exception"; Shared Operations 3).
9. A change is shown done by either of two kinds of evidence, both accepted: the check result of the Technical Team's tooling, which no team is made to use, or the team's own declaration with its own proof (Delivery Practices & Tooling 6; "A team shows the change done with the tooling's check or its own proof").
10. When the Technical Team reports that the method or tooling a mandatory change counts on cannot be ready in time (the tooling too, on the same row as for a late method; tech-078), the notice is recorded in Shared services management and the Management Team decides by consensus what gives way: any of the three may give way, the fixed date, the change's scope, or the use of the Technical Team's method or tooling (the teams then proceed with their own method or proof, Delivery Practices & Tooling 6). The outcome goes to the Product Teams bound by the change and to the Technical Team (Team Management 14, Technical; The Board, C-16, 10 December 2026; "The Management Team decides what gives way when the Technical Team cannot be ready").
11. A change declared by Compliance on a legal obligation is published to the Product Teams and tracked here like any other; a request from a team for a later date is taken here. How such a request is decided is not recorded (conflict 13; "Compliance declares a change that comes from a legal obligation"; "A team asks for a later date").
12. A fixed date that comes from a legal obligation is never moved because the Technical Team cannot be ready; the scope or the method gives way instead (Risk & Compliance other 19; The Board, C-16; "A date set by law does not give way").

## Error behaviour

Codes marked (existing) are in the Management `contracts/errors.md`; the others are new in this run and reported in its notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be published and no fixed date is stated | `mgmt.not-ready.mandatory-change-fixed-date-not-set` | Nothing is published; no team is bound (guarantee 1) | States the fixed date, then asks again |
| A change is to be published, or progress recorded or read, and the Management Team has not declared it mandatory | `mgmt.not-ready.mandatory-change-not-declared` | No team is bound (guarantee 1) | Takes the prepared change to the Management Team's consensus or, where its basis is a legal obligation, to Compliance |
| A change is to be declared and no approved standard forces it, no decision to exit a vendor is recorded and no published legal obligation declared by Compliance forces it | `mgmt.not-ready.mandatory-change-basis-not-recorded` | Nothing is declared; no team is bound (guarantee 1) | Takes the forcing change through Standards, or the exit to the Management Team's decision |
| *Proposed.* Progress is reported or asked for a change that is not recorded | `mgmt.not-found.mandatory-change-not-found` | Nothing is recorded or returned | Checks which change is meant |
| The work of the change in a product is asked of Shared services management | `mgmt.not-permitted.product-work-outside-product-team` | Nothing is done in the product here (guarantee 3) | The Product Team does the work in its own product |
| A team's plan for the change is put to Shared services management for approval | `mgmt.not-permitted.team-plan-approval-for-mandatory-change` | The plan is neither approved nor declined; the team's progress is recorded if reported (guarantee 4) | The team plans in its own Project management and reports progress |
| A method or tooling for the change is to be made here | `mgmt.not-permitted.mandatory-change-method-or-tooling-outside-technical-team` | Nothing is made here (guarantee 6) | Takes the need to the Technical Team |
| *Proposed.* A team will miss, or has missed, the fixed date of a change forced by a vendor's exit, and it is needed what follows | `mgmt.undecided.missed-fixed-date-handling` | The late team is known (guarantee 5); nothing else is assumed | Stops and raises the open question (entry, open question 2). For a change forced by a standard, see guarantee 8 |
| *Proposed.* It is needed whether Business Support or the Technical Team is bound by the change | `mgmt.undecided.mandatory-change-team-scope` | Only the Product Teams receive the change | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A fixed date is to be chosen, or moved once published for a reason other than the Technical Team's readiness notice (for which guarantee 10 applies) | `mgmt.undecided.fixed-date-choice-and-change` (narrowing proposed, apply-2 notes) | A published date stands as published | Stops and raises the open question (entry, open question 7) |
| What gives way would move a fixed date that comes from a legal obligation | `mgmt.not-permitted.legal-obligation-date-not-moved` (new; The Board, C-16) | The date stands; nothing is recorded as giving way (guarantee 12) | The Management Team chooses the scope or the teams' own method or proof instead |
| The change follows a vendor's exit and the Management Team has not decided the exit | `mgmt.not-ready.mandatory-change-basis-not-recorded` | Nothing is declared on an exit plan alone (precondition 1) | Takes the exit to the Management Team's consensus decision, after Enterprise risk checks the continuity plan (Shared Operations 5) |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: point 1 in where the capability sits and preconditions 2 and 3; point 2 in guarantee 6; point 3 in guarantee 3; point 4 in guarantee 2 and the cross-domain contract.
- Context-map design rule (`CLAUDE.md`; no catalog entry): interfaces to Product Teams are services or published constraints, never routine approval gates; guarantee 4 and the second not-permitted error.

## Related capabilities

Edges to other capabilities in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Supplier risk and exit planning (`mgmt:capability/supplier-risk-and-exit-planning`) | precedes | Mandatory cross-team change coordination | Order of the journey (stage 4, then stage 5); the accepted exit plan is an input. Not `requires`: an exit plan is not the decision to exit |
| Mandatory cross-team change coordination | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The declaration is taken by Management Team consensus (Shared Operations 4) and an exit is decided by consensus (Shared Operations 5); the graph holds this `requires` edge, and decision mgmt-072 confirms it replaces any edge from consensus to the exit (Management `decisions-steward-survey.md`) |
| Mandatory cross-team change coordination | triggers | Cross-team migration method (`tech:capability/cross-team-migration-method`, Technical Team) | Guarantee 7: the declaration starts the Technical Team's method (Shared Operations 4) |
| Mandatory cross-team change coordination | precedes | Contract ending and transfer support (`bss:capability/contract-ending-and-transfer-support`) | Order of the journey only (stage 5, then stage 6). No source says the contract may end only once every team has migrated |
| Mandatory cross-team change coordination | precedes | Shared vendor contract ownership (`mgmt:capability/shared-vendor-contract-ownership`) | Order of the journey only (stage 5, then stage 6) |
| Mandatory cross-team change coordination | triggers | Mandatory change tooling (`tech:capability/mandatory-change-tooling`, Technical Team) | The declaration starts the supply of tooling for the change (graph basis: trigger of `tech:journey/mandatory-change-tooling-supply`; `tech:catalog/contract/mandatory-change-tooling`, precondition 1) |
| Mandatory cross-team change coordination | precedes | Change impact tracing (`pt:capability/change-impact-tracing`) | Order only: stage 1 before stage 2 of `pt:journey/external-change-into-roadmap` (graph basis: Product Team journey map) |
| Mandatory cross-team change coordination | precedes | Portability pattern capture (`tech:capability/portability-pattern-capture`) | Journey order, stage 8 then stage 9: lessons are captured once the change closes (graph basis: `tech:catalog/contract/portability-pattern-capture`) |
| Regulatory requirements translation (`mgmt:capability/regulatory-requirements-translation`) | precedes | Mandatory cross-team change coordination | Stage 4 before stage 6 of `mgmt:journey/obligation-adoption` (graph basis: that journey; this contract's Inputs) |
| Obligations register publication (`mgmt:capability/obligations-register-publication`) | triggers | Mandatory cross-team change coordination | Compliance declares a change whose basis is a legal obligation; it is then published and tracked here (graph basis: conflict 13) |
| Release deployment (`pt:capability/release-deployment`) | requires | Mandatory cross-team change coordination | A switch-over is deployed as a mandatory change only once the Management Team has declared it with its date (Product Team graph; basis: `pt:catalog/contract/release-deployment`) |
| Mandatory change planning (`pt:capability/mandatory-change-planning`) | requires | Mandatory cross-team change coordination | Its precondition 1 holds only because the change was declared and published with its fixed date here (Product Team graph; basis: guarantees 1 and 2) |
| Delivery pipeline operation (`pt:capability/delivery-pipeline-operation`) | precedes | Mandatory cross-team change coordination | Stage 5 before stage 7 (tracking to the fixed date); order only (Product Team graph; basis: `pt:catalog/contract/delivery-pipeline-operation`) |
| Cross-team migration method (`tech:capability/cross-team-migration-method`) | requires | Mandatory cross-team change coordination | Its precondition 1 (the change declared mandatory with its fixed date) holds only because it was declared here (Technical graph; basis: guarantees 1 and 2) |
| Legal awareness training (`bss:capability/legal-awareness-training`) | parallel_with | Mandatory cross-team change coordination | Both at stage 5 of `bss:journey/legal-obligation-tracking`; no source orders them (Business Support graph) |

## Links

- Capability entry: [`../capabilities/mandatory-cross-team-change-coordination.md`](../capabilities/mandatory-cross-team-change-coordination.md)
- Specification: [`../specifications/mandatory-cross-team-change-coordination.feature`](../specifications/mandatory-cross-team-change-coordination.feature)
- Rules: [`../policies/mandatory-cross-team-change-declared-in-shared-services-management.md`](../policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Management domain map, Decisions from review: "Who runs a change that every Product Team must make by a fixed date?"; "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"
- Cross-domain contracts it relies on: [`shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates`](shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md) (draft, written in this run). The method and the tooling come over the Technical Team's rows into Shared services management, under the Technical Team's cross-domain contracts `tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change` and `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change` (both draft); the tool design consumes their events (confirm-apply, point 23, 10 December 2026). The late notice for tooling, and what gives way back, are carried as facts (no event ids) under `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice`, written by `tech-delivery-practices-tooling` (fourth open register, tech4-059).

## Open questions

1. Decided (Shared Operations 4): the Management Team by consensus, on a recorded decision. Which role records the declaration is a role question (entry, open question 1).
2. What follows when a team will miss the fixed date of a change forced by a vendor's exit (for a standard, Shared Operations 3 settles it), and by which link the late teams reach Standards or Enterprise risk (entry, open question 2).
3. Whether the change binds every Product Team or every team (entry, open question 3).
4. How the method and the tooling reach the Product Teams (entry, open question 4). Settled for the method (fourth open register, tech4-073 link 1, option A): it reaches the Product Teams directly from Technology portability & migration methods, on the widened row "technology transfer support; the method for a mandatory change, as help to meet it"; Shared services management declares the change and relays no method. Settled for the tooling (fifth open register, mgmt5-026): it goes directly from CI/CD practices & pipeline tooling to the Product Teams, on the widened row "...; the tooling for a mandatory change, as help to meet it" (for `tech-delivery-practices-tooling`); Shared services management passes neither on and keeps the declared change, the late-tooling notice and readiness tracking. Closed. The change reaches the Technical Team on the context-map row "A declared mandatory change out, which starts the method", and the tooling side on the tooling row widened to two-way (tech4-060 part 2).
5. What a team's progress consists of (entry, open question 8). What shows the change done is decided (Delivery Practices & Tooling 6, guarantee 9).
6. Decided (The Board, C-16, 10 December 2026): when the Technical Team cannot be ready in time, any of the three may give way (the date, never when set by law; the scope; or the method, teams proceeding with their own method or proof), decided by Management Team consensus (guarantees 10 and 12; operations `record-readiness-notice` and `record-what-gives-way`). Still open: which role records the decision (Management open question 13), and the event that would carry the outcome (no cross-domain contract names it).
7. Decided (Shared Operations 4 and 5): in a vendor's exit, the exit is decided by Management Team consensus before the change is declared.
