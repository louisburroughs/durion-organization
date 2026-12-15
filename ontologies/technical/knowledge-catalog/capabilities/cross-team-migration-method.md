---
id: tech:catalog/capability/cross-team-migration-method
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/cross-team-migration-method]
sources:
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-22, tech5-068: the method and the tooling do not wait for the vendor choice)"
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-014, tech5-032)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Technology portability & migration methods; purpose "Practices and tooling, not execution"; Decisions from review "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?" and "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?")
  - ontologies/technical/domain-models/context-map.md (Management Team, "Technology portability & migration methods | The method for a mandatory change every team must make by a fixed date | Out to the team"; Product Teams, "Technology portability & migration methods | technology transfer support | Two-way")
  - ontologies/management/domain-models/context-map.md (Other Durion teams, "Technical Team | Shared services management | The method for a mandatory change every team must make by a fixed date | Into the Management Team")
  - ontologies/technical/domain-models/journey-map.md (Reselecting the vendor for a shared component, stage 5; Supplying the method for a mandatory cross-team change; Supplying tooling for a mandatory cross-team change, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (capability and roles)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 4)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-043)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-060, tech4-073)
---

# Cross-team migration method

Supplying the method for a change that every team must make by a fixed date, such as moving off a shared technology or provider.

## Where it sits

Subdomain **Technology portability & migration methods**, in the Technical Team's **Experimentation & Innovation** domain: "Ways to transfer applications between technologies without losing their ontology. Also the method for a mandatory change that every team must make by a fixed date" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

Two recorded decisions place it:

- "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?" **Technology portability & migration methods supplies the method** and CI/CD practices & pipeline tooling supplies the tooling (Technical domain map, Decisions from review).
- "Does the Technical Team run a mandatory cross-team change ...?" **No.** "The Management Team tracks the change (Shared services management), holds the contract (Procurement) and arranges cover. The Technical Team supplies the method and tooling and keeps selecting the vendor; it still runs nothing in production" (same table). The Management Team's draft policy restates it ([policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 1 to 3).

What crosses is recorded in both teams' context maps: "Technology portability & migration methods | The method for a mandatory change every team must make by a fixed date | Out to the team" (Technical) and "Technical Team | Shared services management | The method for a mandatory change every team must make by a fixed date | Into the Management Team" (Management). A cross-domain contract for that row is written with this entry.

The graph also relates the capability to Shared services management ("declaration of the change as mandatory; tracking of it to the date"), the Product Team's Product engineering ("carrying out of the change in the product"), Component sourcing (build or buy) ("selection of the replacement vendor or component") and CI/CD practices & pipeline tooling ("source of the tooling for the mandatory change"). Since the fourth open register (11 December 2026, tech4-073 and tech4-060) each of those three has an agreed row: the Product Team row "technology transfer support" is widened to "technology transfer support; the method for a mandatory change, as help to meet it", and two new two-way rows inside the Technical Team link this subdomain with Component sourcing (the replacement vendor) and with CI/CD practices & pipeline tooling (the tooling matched to the method). The cartographer draws them (Open questions 4, 5 and 7).

## Roles

- **Accountable:** Portability method steward (`tech:role/portability-method-steward`).
- **Contributing:** Model provider watcher (`tech:role/model-provider-watcher`): "Early notice of provider changes that may trigger a fixed-date change"; Innovation disseminator (`tech:role/innovation-disseminator`): "Adoption help for teams applying the method".
- Named with it in `tech:journey/shared-vendor-reselection`, stage 6: the Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`, Management Team) and the Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "A method every team must follow by a fixed date carries high stakes and accountability; a person leads with AI help." The reason's wording is older than the steward survey decision (Experimentation & Innovation 8): only the change by the fixed date binds a team; the method is offered, not followed by obligation.

## Starts when

- The Management Team declares a change every team must make by a fixed date, such as leaving a shared technology or provider (`tech:journey/mandatory-change-method-supply`, trigger; `tech:journey/mandatory-change-tooling-supply`, stage 2).
- In `tech:journey/shared-vendor-reselection`, stage 6, "Declaration and tracking of the mandatory change": the vendor of a shared component has been replaced and the method tried (stages 2 to 5) and the change to the new vendor is declared mandatory, in the same stage.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Portability method steward has decided the method for the declared change, and it is supplied to Shared services management for that change and its fixed date. Supporting teams that apply it sits in Technology transfer support and Adoption support (`tech:journey/mandatory-change-method-supply`, stage 7); capturing lessons sits in Portability pattern capture (stage 9).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **The Technical Team neither runs nor tracks the change.** It does no work of the change in any product; each Product Team does the work in its own product, and Shared services management declares and tracks it (Decisions from review; Management policy, points 1 to 3). The existing code `tech.declined.running-or-tracking-a-mandatory-change` applies.
- **A method only for a declared change.** A change binds the teams only once a person has declared it (Management contract `mandatory-cross-team-change-coordination`, guarantee 1). A method is not supplied as the method for a mandatory change before the declaration (existing code `tech.not-ready.mandatory-change-not-declared`).
- **The method is not the tooling and does not choose the vendor.** Tooling comes from CI/CD practices & pipeline tooling (decision); the replacement vendor is selected in Component sourcing and its contract held in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)).
- **The method sets no date.** The fixed date is stated with the declaration in Shared services management (Management contract, precondition 2).
- **A person leads.** The method is decided by a person holding the Portability method steward role; a draft prepared with AI help is not supplied (graph mode reason; candidate).
- **The method is offered; only the change binds.** Only the change by the fixed date binds a Product Team; the method from Technology portability & migration methods is offered, and a team may make the change its own way (steward survey decision, Experimentation & Innovation 8). Method and tooling bind only if approved as a standard (Architecture & Standards 14).
- **The declaration triggers the method.** A change is declared mandatory in Shared services management by Management Team consensus, only on a recorded decision (an approved standard that forces change, or a decision to exit a vendor), and the declaration triggers the method (steward survey decision, Shared Operations 4; needs agreement from this domain, given here). A change that comes from a legal obligation is declared by Compliance; Shared services management publishes it and tracks it to the date (Conflict 13, 9 December 2026).
- **A late method is reported; the evidence is the team's.** If the method cannot be ready by the fixed date, Shared services management is told; the evidence that a team made the change is the team's own record, sent to Shared services management, and nothing here collects or judges it (steward survey decision, Architecture & Standards 14).
- **Tried before it is supplied.** The method is supplied only after a trial in Technology transfer experiments; a method whose trial is declined is revised, not supplied (same decision).

Not settled; each is an open question:

- Whether "every team" includes Business Support and the Technical Team (Open questions 2).
- *Settled* (The Board, P-22, tech5-068, fifth open register, 11 December 2026): the method does not wait for the replacement vendor's selection, and neither does the tooling (Open questions 5). How the method reaches the teams, the vendor request and the tooling match are settled (Open questions 4, 5 and 7).

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft): point 2, the method from Technology portability & migration methods.
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- "The only constraints a team must accept as they are: Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations" (context-map design rules). How a mandatory change forced by a vendor's change fits that rule is the Management policy's own open question.
- No law is stated here. Where a change is forced by a regulation, the regulation is an obligation Compliance publishes (Management policy, Classification).

## Used by

- `tech:journey/shared-vendor-reselection`, "Reselecting the vendor for a shared component", stage 6, Declaration and tracking of the mandatory change. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/mandatory-change-method-supply` (stages 3 and 5), `tech:journey/mandatory-change-tooling-supply` (stage 2), `tech:journey/mandatory-change-work-planning` (stage 2) and `mgmt:journey/mandatory-cross-team-change` (stage 4, after the trial at stage 3).

## Specification

[`../specifications/cross-team-migration-method.feature`](../specifications/cross-team-migration-method.feature)

## Contract

[`../contracts/cross-team-migration-method.md`](../contracts/cross-team-migration-method.md) (draft), and the cross-domain contract for the row "The method for a mandatory change every team must make by a fixed date", written with this entry: [`../contracts/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md`](../contracts/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md) (draft).

## Personal data

None. A method describes how a change is made in a product; it names no person and holds no customer data.

## Open questions

1. **Must teams follow the method? Settled** (steward survey decision, Experimentation & Innovation 8): only the change by the fixed date binds; the method is offered. Left: the graph's mode reason still says "a method every team must follow", which now states the old position (listed for the graph in the survey knock-on notes).
2. **Every team or every Product Team.** The context-map rows say "every team"; the Management decision and glossary say "every Product Team" (Management policy, open question 3; error `mgmt.undecided.mandatory-change-team-scope`).
3. **The declaration into the Technical Team. Settled** (tech3-043, third open register, 10 December 2026): the Technical context map's row with Shared services management is two-way, "A declared mandatory change that starts the method; the method for a mandatory change every team must make by a fixed date". The routes are agreed and drawn (open questions 4, 5 and 7; fourth open register), and the former undecided code for them is retired (fifth open register, tech5-014). The Management contract's open question 4 should be closed on its side.
4. **The method to the teams. Settled** (fourth open register, tech4-073 link 1, option A, 11 December 2026): the Product Team row "technology transfer support" is widened to "technology transfer support; the method for a mandatory change, as help to meet it"; the Management row stays for the declared change and the method. The method reaches the Product Teams as help, never as a gate.
5. **Waiting for the replacement.** *Route settled* (tech4-073 link 2): a new two-way row inside the Technical Team, Technology portability & migration methods and Component sourcing (build or buy): a request for a replacement vendor or component that a mandatory change needs; the build-or-buy result back; vendor checks and the contract stay with Procurement. *Settled* (The Board, P-22, tech5-068, fifth open register, 11 December 2026): the method does not wait for the selection, and neither does the tooling. Where the change needs a replacement vendor, the request to Component sourcing is one of the method's steps; CI/CD practices & pipeline tooling starts at once the parts of the tooling that do not depend on the vendor, and the parts that do follow the build-or-buy result. If the tooling cannot be ready by the fixed date, CI/CD sends the existing late-tooling notice to Shared services management, and a team that cannot be ready in time takes the existing route. The row has a cross-domain contract (`tech:catalog/contract/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`, tech5-032), which sets no timing.
6. **Tried before it is supplied. Settled** (steward survey decision, Experimentation & Innovation 8): the method is supplied only after a trial, and a declined trial means it is revised, not supplied. In `tech:journey/shared-vendor-reselection` the trial in Technology transfer experiments is at stage 5, before the method is supplied at stage 6.
7. **Method and tooling together. Settled** (tech4-073 link 3; tech4-060 part 3): a new two-way row inside the Technical Team carries "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready". The late notice to Shared services management stays on CI/CD's own row (mgmt3-040).
8. **Role question, parked:** who holds the Portability method steward role belongs in the Management domain map's open questions.
