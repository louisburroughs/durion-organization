---
id: tech:catalog/contract/cross-team-migration-method
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/cross-team-migration-method
graph_nodes: [tech:capability/cross-team-migration-method]
sources:
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-22, tech5-068)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-014, tech5-032)
  - tech:catalog/capability/cross-team-migration-method
  - tech:catalog/specification/cross-team-migration-method
  - tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/contract/technology-transfer-experiments
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 4)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-035)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-043)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-060, tech4-073)
---

# Cross-team migration method: capability contract

Promises the Management Team's Shared services management, and through it the teams that must make a declared change, that the method for the change is supplied only for a declared change, only after a trial and only once a person has decided it; and promises every team that the method is offered, not required, and that supplying it runs, tracks, selects and dates nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The declared mandatory change and its fixed date | That a change is mandatory, what it is and by when, declared by Management Team consensus on a recorded decision (an approved standard that forces the change, or a decision to exit a vendor); the declaration triggers the method (steward survey decision, Shared Operations 4) | Shared services management, Management Team (`mgmt:capability/mandatory-cross-team-change-coordination`, output "The declared mandatory change and its fixed date"), on the two-way row of the Technical context map, Management Team section: "A declared mandatory change that starts the method; the method for a mandatory change every team must make by a fixed date" (tech3-043, third open register; entry, open question 3 answered) | no | always, for the method to be supplied |
| The replacement vendor or component | Which vendor or component the teams are to move to | Component sourcing (build or buy) (`tech:capability/shared-vendor-selection`, stage 2; graph relation), on a new two-way row inside the Technical Team: a request for a replacement vendor or component that a mandatory change needs; the build-or-buy result back; vendor checks and the contract stay with Procurement (fourth open register, tech4-073 link 2; drawn; cross-domain contract `tech:catalog/contract/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`, tech5-032). The method does not wait for it (The Board, P-22, tech5-068, fifth open register, 11 December 2026) (entry, open question 5) | no | when the change replaces a vendor or component |
| Early notice of a provider change | That a provider change may lead to a fixed-date change | Model provider watcher (`tech:role/model-provider-watcher`), contributing role in the graph | no | when given |
| The tooling for the change | The tooling matched to the method, with which teams make and show the change, or notice that it cannot be ready | CI/CD practices & pipeline tooling (`tech:capability/mandatory-change-tooling`), on a new two-way row inside the Technical Team: "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready" (fourth open register, tech4-073 link 3 and tech4-060 part 3; drawn). The late notice to Shared services management stays on CI/CD's own row (mgmt3-040) | no | when the change needs tooling |
| The judged trial of the method | That the method has been tried in a tools-development sandbox and how the Portability method steward judged the trial | Technology transfer experiments, same subdomain (`tech:catalog/contract/technology-transfer-experiments`, output "The judged trial"; steward survey decision, Experimentation & Innovation 8) | no | always, for the method to be supplied |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The method for the change | How each team makes the declared change in its own product, as decided by the Portability method steward | Shared services management, Management Team (cross-domain contract) | no |
| The method to the teams | The same method, offered to the Product Teams that must make the change as help to meet it | Product engineering (Product Teams), on the widened two-way row "technology transfer support; the method for a mandatory change, as help to meet it" (fourth open register, tech4-073 link 1, option A); the row with Shared services management stays for the declared change and the method (entry, open question 4) | no |
| The method, for matching the tooling | The method, so that the tooling for the change is matched to it | CI/CD practices & pipeline tooling, on the new two-way row (tech4-073 link 3; tech4-060 part 3) | no |
| A request for a replacement vendor or component | That a mandatory change needs a replacement vendor or component | Component sourcing (build or buy), on the new two-way row (tech4-073 link 2) | no |
| Notice of a late method | That the method cannot be ready by the fixed date | Shared services management, Management Team, on the Technology portability & migration methods row (steward survey decision, Architecture & Standards 14; mgmt3-040) | no |

## Preconditions

1. The change has been declared mandatory, with its fixed date, in Shared services management, by Management Team consensus on a recorded decision; the declaration is what triggers work on the method ("The method for a declared mandatory change is supplied to Shared services management", Given; "No method is supplied for a change that has not been declared mandatory"; Management contract, guarantee 1; steward survey decision, Shared Operations 4).
2. For the method to be supplied: a person holding the Portability method steward role has decided it ("A method drafted with AI help is not supplied until a person has decided it"; graph mode reason).
3. *Proposed.* For the method to be read: it has been supplied (guarantee 1).
4. For the method to be supplied: it has been tried in Technology transfer experiments, and the trial was not declined ("A method is supplied only after a trial"; "A method whose trial was declined is revised, not supplied"; steward survey decision, Experimentation & Innovation 8).

## Guarantees

1. The method for a declared mandatory change is supplied to Shared services management for that change and its fixed date ("The method for a declared mandatory change is supplied to Shared services management"; Management policy, point 2; context-map row).
2. Nothing is supplied as the method for a mandatory change before the change is declared ("No method is supplied for a change that has not been declared mandatory").
3. *Proposed.* No method is supplied until the Portability method steward has decided it; a draft prepared with AI help is not a method ("A method drafted with AI help is not supplied until a person has decided it"). Rests on the graph's candidate mode.
4. Supplying the method does no work of the change in any product, runs nothing in production, tracks nothing, selects no vendor and sets no date ("Supplying the method runs and tracks nothing"; Technical domain map, Decisions from review; Management policy, points 1 to 3; `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`).

5. The method is offered, not required: only the change by the fixed date binds a team, and nothing here tells a team it must follow the method or stops a team that makes the change its own way; the method would bind only if it were approved as a standard ("The method is offered; only the change by the fixed date binds"; steward survey decisions, Experimentation & Innovation 8 and Architecture & Standards 14).
6. No method is supplied until it has been tried in Technology transfer experiments; a method whose trial was declined is revised and not supplied (same scenarios; same decision).
7. When the method cannot be ready by the fixed date, Shared services management is told ("Shared services management is told of a late method"; steward survey decision, Architecture & Standards 14).
8. Nothing here collects or judges the evidence that a team has made the change: the evidence is the team's own record, which the team sends to Shared services management (same decision). No scenario states it.
9. A supplied method is offered to the Product Teams that must make the change, through Technology transfer support, as help to meet the change and never as an approval gate ("The method reaches the Product Teams as help to meet the change"; fourth open register, tech4-073 link 1, option A).
10. A decided method goes to CI/CD practices & pipeline tooling so that the tooling is matched to it; the matched tooling, or notice that it cannot be ready, comes back on the same row ("The method goes to CI/CD practices & pipeline tooling to match the tooling"; tech4-073 link 3; tech4-060 part 3). Supplying the tooling stays with CI/CD (guarantee 4).
11. The method does not wait for the replacement vendor's selection: where the change needs a replacement vendor, the request to Component sourcing is one of the method's steps, and the parts of the tooling that depend on the vendor follow the build-or-buy result ("The method does not wait for the replacement vendor"; The Board, P-22, tech5-068, fifth open register, 11 December 2026). The cross-domain contract for that request sets no timing (tech5-032).

Not promised, because nothing recorded supports it: that each Product Team takes the method up (it is offered); how long before the date a late method is reported.

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A method is to be supplied as the method for a mandatory change that Shared services management has not declared or dated | `tech.not-ready.mandatory-change-not-declared` (existing) | Nothing is supplied as a method for a mandatory change (guarantee 2) | Waits for the declaration and the date from Shared services management |
| *Proposed.* A method is to be supplied and the Portability method steward has not decided it | `tech.not-ready.migration-method-not-decided` | Nothing is supplied (guarantee 3) | Puts the draft to the Portability method steward |
| *Proposed.* A method is asked for a change and none has been supplied | `tech.not-found.migration-method-not-found` | Nothing changes | Asks which change is meant, or waits for the method |
| The Technical Team is asked to run the change in a team, to do its work in a product, or to track it to the date | `tech.declined.running-or-tracking-a-mandatory-change` (existing) | Nothing is run or tracked here (guarantee 4) | Each team makes its own change; Shared services management tracks it |
| The method is asked to select the replacement vendor, to set or move the fixed date, or to supply the tooling | `tech.declined.outside-cross-team-migration-method` | Nothing is selected, dated or supplied as tooling here (guarantee 4) | Goes to Component sourcing for the vendor, to Shared services management for the date, to CI/CD practices & pipeline tooling for the tooling |
| A method is to be supplied and no transfer experiment has tried it | `tech.not-ready.migration-method-not-tried` (existing) | Nothing is supplied (guarantee 6) | Asks Technology transfer experiments to try it |
| A method is to be supplied and its trial was declined | `tech.declined.migration-method-trial-declined` | Nothing is supplied (guarantee 6) | Revises the method and has it tried again |
| A team is to be told it must follow the method | `tech.declined.migration-method-offered-not-required` | Nothing is required of the team; only the change by the fixed date binds (guarantee 5) | Offers the method and help through Technology transfer support; the team may make the change its own way; a method that must bind goes to the standards path |
| The method cannot be ready by the fixed date | `tech.not-ready.migration-method-late-for-fixed-date` (new; **Proposal**, open register 2, FINAL-SET tech2-034) | Shared services management is told (guarantee 7); nothing is supplied untried or undecided | Goes on preparing the method; Shared services management decides what follows for the date |
| This capability is asked to collect or judge a team's evidence that the change is made | `tech.declined.running-or-tracking-a-mandatory-change` (existing) | Nothing is collected or judged here (guarantee 8) | The team sends its own record to Shared services management |
| *Proposed.* It is needed whether the change, and so the method, reaches Business Support or the Technical Team | `mgmt.undecided.mandatory-change-team-scope` (existing, Management) | The method is supplied for the teams the declaration names | Stops and raises the open question (entry, open question 2) |
| The tooling for the change cannot be ready by the fixed date | No code here: CI/CD practices & pipeline tooling sends its own late notice to Shared services management on its row (mgmt3-040; C-16) | The method still stands; nothing is supplied as tooling here | Goes on; Shared services management decides what gives way |

The three routes are agreed and drawn (fourth open register, tech4-073 links 1 to 3; tech4-060 part 3); the former undecided code for them is retired (fifth open register, tech5-014).

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: point 1 in precondition 1 and guarantee 2; point 2 in guarantee 1; points 2 and 3 in guarantee 4 and the existing declined error.
- `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`: guarantee 4 and `tech.declined.outside-cross-team-migration-method`.
- "Practices and tooling, not execution" (Technical domain map, purpose; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `tech:journey/shared-vendor-reselection` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/cross-team-migration-method` | requires | `mgmt:capability/mandatory-cross-team-change-coordination` | Precondition 1 holds only because Mandatory cross-team change coordination declared the change and its date (Management contract, guarantees 1 and 2); both in stage 5 |
| `tech:capability/shared-vendor-selection` | precedes | `tech:capability/cross-team-migration-method` | Journey order (stage 2, then stage 5); also `tech:journey/mandatory-change-method-supply` (stage 2, then stage 3). Not `requires`: the method does not wait for the selection (The Board, P-22, tech5-068, fifth open register, 11 December 2026) |
| `tech:capability/cross-team-migration-method` | requires | `tech:capability/technology-transfer-experiments` | Precondition 4 holds only because Technology transfer experiments tried the method and the steward judged the trial (its guarantees 2 and 3; steward survey decision, Experimentation & Innovation 8). Replaces the `parallel_with` edge between the two in `tech:journey/mandatory-change-method-supply` |
| `tech:capability/cross-team-migration-method` | precedes | `tech:capability/mandatory-change-tooling` | Both in stage 5; method before tooling in `tech:journey/mandatory-change-tooling-supply` (stages 2 and 3) and `tech:journey/mandatory-change-method-supply` (stages 3 and 4). The method now reaches CI/CD on its own row so the tooling is matched to it (tech4-073 link 3). Kept as `precedes`, not `requires`: no source says the tooling cannot start before the method |
| `tech:capability/cross-team-migration-method` | precedes | `pt:capability/release-deployment` | Journey order (stage 5, then stage 6, switch-over in each product). Order only: the method is offered as help through Technology transfer support (tech4-073 link 1); the team's switch-over does not wait for it |

## Links

- Capability entry: [`../capabilities/cross-team-migration-method.md`](../capabilities/cross-team-migration-method.md)
- Specification: [`../specifications/cross-team-migration-method.feature`](../specifications/cross-team-migration-method.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); [`shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, Decisions from review, "Does the Technical Team run a mandatory cross-team change ...?" and "Which Technical Team subdomain supplies the method and tooling ...?"; Management domain map, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?"
- Cross-domain contracts it relies on: [`technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change`](technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md) (draft, written in this run). The Management Team's [`mandatory-cross-team-change-coordination`](../../../management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md) contract names this method as its input.

## Open questions

1. Settled (Experimentation & Innovation 8; Architecture & Standards 14; Shared Operations 4): the method is offered and binds only if approved as a standard; it is supplied only after a trial; the declaration, by Management Team consensus on a recorded decision, triggers it; a late method is reported to Shared services management; the evidence of the change is the team's own record.
2. How the declaration reaches the Technical Team: *settled* (tech3-043, third open register): the two-way row with Shared services management carries the declared change and the method. How the method reaches the teams: *settled* (fourth open register, tech4-073 link 1, option A): the Product Team row "technology transfer support" is widened to "technology transfer support; the method for a mandatory change, as help to meet it"; the Management row stays (guarantee 9).
3. The replacement vendor and the tooling: *routes settled* (tech4-073 links 2 and 3; tech4-060 part 3): a two-way row with Component sourcing (build or buy) and a two-way row with CI/CD practices & pipeline tooling, both inside the Technical Team, now drawn. *Settled* (The Board, P-22, tech5-068, fifth open register, 11 December 2026): the method does not wait for the replacement vendor, and neither does the tooling; the parts of the tooling that depend on the vendor follow the build-or-buy result. The Component sourcing row has a cross-domain contract (`tech:catalog/contract/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`, tech5-032). No event ids are named for the two rows; inside the team they may share a model.
4. Guarantee 3 rests on the graph's candidate mode; guarantees 1, 2 and 4 on recorded decisions and accepted catalog entries.
