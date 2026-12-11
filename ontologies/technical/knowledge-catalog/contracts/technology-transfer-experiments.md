---
id: tech:catalog/contract/technology-transfer-experiments
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/technology-transfer-experiments
graph_nodes: [tech:capability/technology-transfer-experiments]
sources:
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-014, tech5-032)
  - tech:catalog/capability/technology-transfer-experiments
  - tech:catalog/specification/technology-transfer-experiments
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/contract/cross-team-migration-method
  - tech:catalog/contract/migration-method-development
  - tech:catalog/contract/sandbox-provisioning
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-043; P-78; P-83)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-073; P-21; C-05; tech4-034)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Technology transfer experiments: capability contract

Promises the Technical Team, and through Cross-team migration method the teams that must make a declared change, that a method is tried only in a tools-development sandbox and that a trial counts as judged only once the Portability method steward has judged it; and promises every team that a trial does no work in any product and supplies, recommends and requires nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The method to try | A drafted or decided migration method, or the method being developed for a declared mandatory change | Same subdomain: Migration method development or Cross-team migration method (`tech:journey/migration-method-development`, stages 2 and 3; `tech:journey/mandatory-change-method-supply`, stage 3) | no | always |
| The experiment design | How the trial is to be run | Technology researcher (`tech:role/technology-researcher`), contributing role in the graph; Technology research & experiments (row "transfer experiments") | no | always |
| A tools-development sandbox ready for the trial | That an isolated, non-production sandbox is set up for this trial | Tools-development sandboxes, Sandbox steward (`tech:role/sandbox-steward`; `tech:catalog/contract/sandbox-provisioning`) | no | always |
| What is transferred | The application or sample moved in the trial. Its data: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (The Board, P-78, tech3-061; sandbox policy, point 4). A copy of a product's own application may be used only when it is code, configuration and schema only, every secret, key and production address is removed, it holds no customer or personal data, and the owning Product Team agreed (The Board, P-21, 11 December 2026); personal data in product material is masked before hand-over (The Board, C-05) | Open (entry, open question 3) | no | always |
| The declared mandatory change and its fixed date | That a change is mandatory, what it is and by when | Shared services management, Management Team, on the two-way row of the Technical context map, Management Team section: "A declared mandatory change that starts the method; the method for a mandatory change ..." (tech3-043, third open register) | no | when the trial is for a mandatory change |
| The replacement vendor or component | Which vendor or component the change moves to | Component sourcing (build or buy) (`tech:capability/shared-vendor-selection`), on the two-way row Technology portability & migration methods and Component sourcing: a request for a replacement vendor or component that a mandatory change needs; the build-or-buy result back (fourth open register, tech4-073 link 2; drawn; cross-domain contract `tech:catalog/contract/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`, tech5-032) | no | when the change replaces a vendor or component |
| The steward's judgement | The Portability method steward's judgement of a trial result | Portability method steward (`tech:role/portability-method-steward`) | no | for a trial to be recorded as judged |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A trial result, awaiting judgement | What a trial transfer showed, as carried out with AI in the sandbox | Portability method steward | no |
| The judged trial | The trial result with the steward's judgement, held with the method it tried; for a method for a mandatory change, what Cross-team migration method needs before it supplies the method | Same subdomain: Migration method development, Cross-team migration method and, later, Portability pattern capture | no |

## Preconditions

1. A method to try is stated: drafted in Migration method development or being developed in Cross-team migration method (entry, Starts when; journey stages above).
2. A tools-development sandbox is ready for the trial ("No trial starts without a tools-development sandbox"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Sandbox provisioning in `tech:journey/migration-method-development`, stage 3).
3. For a trial to be recorded as judged: a person holding the Portability method steward role has judged its result ("A trial result is not a judgement until the Portability method steward has judged it"; graph mode reason).
4. For a judged trial to be read: it has been recorded (guarantee 3).

## Guarantees

1. A trial transfer runs only in a tools-development sandbox, never in production, in a product's environment or in a Product Team's sandbox ("A method for a declared mandatory change is tried in a tools-development sandbox"; "No trial starts without a tools-development sandbox"; policy, points 1 and 2).
2. No trial is recorded as judged, and no method is shown as tried, until the Portability method steward has judged the trial result; a trial result an AI agent produced is not a judgement ("A trial result is not a judgement until the Portability method steward has judged it"). Rests on the graph's candidate mode.
3. A judged trial is held with the method it tried, so that the method can be shown as tried ("A judged trial is recorded with the method it tried"; Technical glossary, *Migration method*, "whether transfer experiments have tried it").
4. A trial does no work of a change in any product, runs nothing in production, supplies no method to Shared services management, recommends nothing and requires nothing of any team ("A trial does no work of the change in any product"; Technical domain map, purpose and Decisions from review; Management policy, points 1 to 3; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).
5. A method for a declared mandatory change is tried here before Cross-team migration method supplies it, and a judged trial records whether the trial was declined, so that a method whose trial was declined is revised and not supplied ("A method for a mandatory change is tried before it is supplied"; steward survey decision, Experimentation & Innovation 8).
6. Where a trial is checked against a product's catalog and graph, it counts as preserving the ontology only when nothing covered before is uncovered after, no new inconsistency is found and every scenario that passed before still passes; any loss is listed as a gap, and the check blocks nothing: the judged trial is still recorded and the work goes on ("A loss found in a trial is listed as a gap and blocks nothing"; The Board, P-83, tech3-066, 10 December 2026; fourth open register, tech4-034).
7. A copy of a product's own application is used in a trial only on P-21's four conditions, and product material only with its personal data masked (The Board, P-21 and C-05, 11 December 2026; sandbox policy, point 4).

Not promised, because nothing recorded supports it: that a trial on a sample application shows the ontology preserved, since the measure decided in Experimentation & Innovation 9 is a product's catalog and graph before the transfer (entry, open question 1); which application a trial transfers (entry, open question 3).

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A trial is asked for and no method to try is stated | `tech.not-ready.no-migration-method-to-try` | Nothing is tried | States the method (Migration method development or Cross-team migration method), then asks again |
| A trial is to start and no tools-development sandbox is ready for it | `tech.not-ready.trial-sandbox-not-available` (existing) | Nothing is tried anywhere else (guarantee 1) | Asks the Sandbox steward for a sandbox and tries again |
| A trial is asked for in production, in a product's environment or in a Product Team's own sandbox | `tech.declined.trial-outside-tools-development-sandbox` (existing) | Nothing is tried there (guarantee 1) | Asks for a tools-development sandbox |
| A trial is to be recorded as judged, or a method shown as tried, and the Portability method steward has not judged the result | `tech.not-ready.trial-transfer-not-judged` | The result stays awaiting judgement; the method is not shown as tried (guarantee 2) | Puts the result to the Portability method steward |
| The Portability method steward finds a trial result not a reliable account of the trial | `tech.declined.trial-transfer-result-not-accepted` | Nothing is recorded as judged (guarantee 2) | Runs the trial again, or sets the method aside |
| A trial is asked about and none is recorded for the method meant | `tech.not-found.trial-transfer-not-found` | Nothing changes | Checks which method or trial is meant |
| A trial is to be recorded or shown as preserving the ontology, and what was transferred has no product catalog and graph from before the transfer to measure against (the measure set by Experimentation & Innovation 9; open register, tech-053) | `tech.not-ready.ontology-check-missing` (new) | The result is marked "ontology check missing" and is a judgement of the trial; nothing is shown as preserving the ontology | Has the check run against a product's catalog and graph where one exists, in Ontology consistency checking and Ontology coverage measurement (open register 2, FINAL-SET tech2-041) |
| A trial would use customer data, personal data or any data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts | `tech.declined.data-not-allowed-in-sandbox` (new, P-78) | No such data enters the sandbox for the trial | Runs the trial on synthetic data or a sample application |
| Data other than synthetic data, the team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |
| A trial is asked to make the change in a product, or the Technical Team to run or track the change | `tech.declined.running-or-tracking-a-mandatory-change` (existing) | Nothing is done in a product (guarantee 4) | Each team makes its own change; Shared services management tracks it |
| A trial is asked to supply the method, recommend it or require it of a team | `tech.declined.outside-technology-transfer-experiments` | Nothing is supplied, recommended or required (guarantee 4) | Cross-team migration method supplies; the register records recommendations; only the standards path binds |
| A copy of a product's own application is to be used and one of P-21's conditions does not hold, or product material arrives with its personal data not masked (C-05) | `tech.declined.data-not-allowed-in-sandbox` (widened, fourth open register) | The copy or material does not enter (guarantee 7) | Has the copy cleaned, the owning team's agreement recorded or the data masked, then asks again |

The replacement vendor comes on the two-way row with Component sourcing (fourth open register, tech4-073 link 2); the former undecided code for that route is retired (fifth open register, tech5-014).

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: points 1 and 2 in precondition 2, guarantee 1 and the two sandbox errors.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 4 and `tech.declined.outside-technology-transfer-experiments`.
- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: points 1 to 3 in guarantee 4 and `tech.declined.running-or-tracking-a-mandatory-change`.

## Related capabilities

Edges to other capabilities of `tech:journey/mandatory-change-method-supply` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/cross-team-migration-method` | requires | `tech:capability/technology-transfer-experiments` | The method is supplied only after a trial here (steward survey decision, Experimentation & Innovation 8; Cross-team migration method, precondition 4). Replaces the earlier `parallel_with` edge |
| `tech:capability/shared-vendor-selection` | precedes | `tech:capability/technology-transfer-experiments` | Journey order (stage 2, then stage 3). Not `requires`: the row with Component sourcing is now agreed (tech4-073 link 2), but no source says a trial waits for the selection |
| `tech:capability/technology-transfer-experiments` | precedes | `tech:capability/portability-pattern-capture` | Journey order (stage 3, then stage 9); a judged trial is one of the transfer records patterns are drawn from. Not `requires`: transfer support records are another source |

## Links

- Capability entry: [`../capabilities/technology-transfer-experiments.md`](../capabilities/technology-transfer-experiments.md)
- Specification: [`../specifications/technology-transfer-experiments.feature`](../specifications/technology-transfer-experiments.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Technical domain map, scope decision "Production operations"; Decisions from review "Lab environments", "Does the Technical Team run a mandatory cross-team change ...?" and "Which Technical Team subdomain supplies the method and tooling ...?"
- Cross-domain contracts it relies on: none. The link "transfer experiments" is inside Experimentation & Innovation.

## Open questions

1. Settled (open register, tech-053): the measure applies only to a product's catalog and graph before the transfer; a trial on a sample application is marked "ontology check missing" and never shown as preserving the ontology. Settled (open register 2, FINAL-SET tech2-041): where a catalog exists, the check in a Technical Team trial is run by Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering); this capability only reads the result. Which role runs it is a role question (parked).
2. Settled (Experimentation & Innovation 8): a method for a mandatory change is tried here before it is supplied (guarantee 5).
3. What is transferred (entry, open question 3): the source of the fourth input is open. Its data is decided (The Board, P-78 and K-21): synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts only. *Settled* (P-21, C-05, fourth open register): a copy of a product's own application may be used on P-21's four conditions, with personal data masked before hand-over. How the owning Product Team's agreement reaches this subdomain has no context-map row.
4. The declared change: *settled* (tech3-043, third open register): it reaches this subdomain on the two-way row with Shared services management. The replacement vendor: *settled* (tech4-073 link 2, fourth open register): it comes on the two-way row with Component sourcing (build or buy), now drawn; the former undecided code for that route is retired (fifth open register, tech5-014).
5. Guarantee 2 rests on the graph's candidate mode; guarantees 1, 3 and 4 on draft catalog rules, the draft domain map and candidate journeys.
6. What a transfer must preserve: *settled* (The Board, P-83, tech3-066): coverage, consistency and passing scenarios; a loss is listed as a gap and blocks nothing (guarantee 6). The check itself is read from Ontology consistency checking and Ontology coverage measurement (open question 1).
