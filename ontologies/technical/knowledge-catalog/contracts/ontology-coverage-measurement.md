---
id: tech:catalog/contract/ontology-coverage-measurement
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ontology-coverage-measurement
graph_nodes: [tech:capability/ontology-coverage-measurement]
sources:
  - tech:catalog/capability/ontology-coverage-measurement
  - tech:catalog/specification/ontology-coverage-measurement
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/migration-method-development
  - tech:catalog/contract/technology-transfer-experiments
  - tech:catalog/contract/sandbox-provisioning
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9; Experimentation & Innovation 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-010)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Ontology coverage measurement: capability contract

Promises the Technical Team, and the Product Teams that take up the tooling, that a coverage measurement states how much of a domain an ontology covers against a named coverage definition, changes nothing in the ontology and requires nothing of its team; that the Technical Team measures only in its tools-development sandboxes; and that coverage tooling is offered only once validated, for teams to run by their own choice. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ontology to measure | A product ontology, or the ontology of an application after a trial transfer, in a tools-development sandbox | A Product Team's Product Ontology domain, held there; in the migration journey, Technology transfer experiments (Experimentation & Innovation). *Proposed:* Open: no context-map row carries a trial's ontology here (entry, open question 5) | no. *Proposed:* Open: whether a product ontology's RAG holds personal data (entry, open question 8) | always |
| The coverage definition | What coverage is measured against | Ontology engineering methods, Ontology methodologist (row "quality criteria"; graph contributing role). Open: what it holds (entry, open question 1) | no | always |
| *Proposed.* The sources the AI compares against, and the limits of the comparison | Which sources an ontology is compared with, and within which limits | Open (entry, open question 3) | no | Open |
| That a tools-development sandbox is ready | An isolated, non-production sandbox for the Technical Team's own measurement | Tools-development sandboxes (`tech:catalog/contract/sandbox-provisioning`) | no | when the Technical Team measures |
| That a tooling version is validated | That the coverage tooling has been validated on more than one ontology | Generalization & validation, Cross-context validation (`tech:journey/ontology-quality-tool-release`, stage 3) | no | for tooling to be offered |
| *Proposed.* The Ontology quality toolsmith's review | The toolsmith's view, afterwards, of whether an AI estimate is sound | Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`) | no | after a measurement is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The coverage measurement | How much of the domain an ontology covers, with the coverage definition it was measured against and whether AI estimated it | The role that asked for it, inside the subdomain. *Proposed:* To Technology portability & migration methods: open, no context-map row (entry, open question 5) | no |
| The offered coverage tooling | A validated version of the tooling a Product Team may run on its own ontology | Catalog stewardship & change control, Product Teams (cross-domain contract on the row "ontology validation tooling") | no |

## Preconditions

1. An ontology to measure is given (entry, Starts when; first scenario).
2. A coverage definition exists for it, from Ontology engineering methods ("Coverage is measured against the coverage definition"; row "quality criteria"). Open: what it holds (entry, open question 1).
3. For the Technical Team's own measurement: a tools-development sandbox is ready for it ("The Technical Team measures coverage only in its tools-development sandboxes"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
4. For tooling to be offered: the version has been validated on more than one ontology ("Coverage tooling is offered for Product Teams to run themselves"; `tech:journey/ontology-quality-tool-release`, stage 3).
5. For a measurement to be read: it has been recorded (guarantee 1).

## Guarantees

1. A coverage measurement states how much of the domain the ontology covers and names the coverage definition it was measured against ("Coverage is measured against the coverage definition").
2. Measuring changes no entry of the ontology, approves nothing and requires nothing of the Product Team, which remains accountable for its ontology ("Measuring coverage changes nothing in the ontology measured"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`).
3. *Proposed.* An AI estimate is recorded as such without waiting for a person, and the Ontology quality toolsmith reviews it afterwards ("An AI estimate of coverage is reviewed after it is recorded"). Rests on the graph's candidate mode.
4. The Technical Team's own measurements run only in a tools-development sandbox; nothing is run in production ("The Technical Team measures coverage only in its tools-development sandboxes").
5. Coverage tooling is offered only once validated, for each Product Team to run on its own ontology by its own choice; the offer is not an approval gate ("Coverage tooling is offered for Product Teams to run themselves"; Technical context map, domain coupling, "Open host service").
6. A Product Team's results reach the Technical Team only when the team chooses to share them, on "ontology validation tooling" ("Results reach the Technical Team only when the team shares them"; Knowledge Engineering 9).
7. A coverage measurement states both domain coverage and guide 6 completeness (scenario "Coverage states domain coverage and guide 6 completeness"; Experimentation & Innovation 9).
8. After a product's technology transfer, the ontology is measured against the product's catalog and graph before the transfer: the same concepts, rules and contracts, with their specifications still passing; the Product Team runs the check, and this capability supplies the tooling it runs (scenario "A product's transfer is measured against its catalog and graph before the transfer"; Experimentation & Innovation 9). A trial transfer or pattern on a sample application has no product catalog; its result is marked "ontology check missing" and is not shown as preserving the ontology (`FINAL-SET.md` tech-053).

Not promised, because nothing recorded supports it: that a coverage measurement alone shows an ontology preserved after a transfer (preservation also needs the consistency check and the passing scenarios; P-83, tech3-066); what follows an estimate found wrong (entry, open question 6).

## Error behaviour

Codes marked (existing) are in the Technical `errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A measurement is asked for and no ontology to measure is given or found | `tech.not-found.ontology-to-measure-not-found` | Nothing is measured | States which ontology is meant |
| *Proposed.* No coverage definition exists for what is to be measured | `tech.not-ready.coverage-definition-not-available` | Nothing is measured | Asks the Ontology methodologist for a definition (Ontology engineering methods) |
| *Proposed.* An AI comparison is to run and its sources and limits are not set | `tech.undecided.coverage-comparison-limits-not-set` | No AI estimate is recorded; a plain count of entries may still be | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The Technical Team is to measure and no tools-development sandbox is ready | `tech.not-ready.measurement-sandbox-not-available` | Nothing is measured anywhere else (guarantee 4) | Asks the Sandbox steward for a sandbox |
| Data other than synthetic data, the team's own test accounts, public data or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |
| A measurement of a trial transfer on a sample application, which has no product catalog, is to be shown as preserving the ontology | `tech.not-ready.ontology-check-missing` (existing; open register 2, tech2-010) | The measurement stands as a measurement; the result is marked "ontology check missing" and nothing is shown as preserving the ontology | Has the check run against a product's catalog and graph where one exists (Experimentation & Innovation 9) |
| *Proposed.* A trial's ontology is to arrive from Technology transfer experiments, or a measurement to go to Technology portability & migration methods, by a link no context-map row carries | `tech.undecided.coverage-measurement-route-not-agreed` | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 5). The receiving side raises `tech.undecided.migration-method-input-not-agreed` (existing) |
| *Proposed.* Tooling is to be offered and the version has not been validated on more than one ontology | `tech.not-ready.coverage-tooling-not-validated` | Nothing is offered (guarantee 5) | Asks Cross-context validation to validate it |
| A Product Team's results are to be passed to the Technical Team and the team has not chosen to share them | `tech.declined.outside-ontology-coverage-measurement` | Nothing is passed (guarantee 6) | The results stay with the team; the team shares them on "ontology validation tooling" if it chooses |
| *Proposed.* The Ontology quality toolsmith finds an AI estimate wrong at the review | `tech.undecided.coverage-measurement-found-wrong-at-review` | The finding is recorded with the measurement; nothing else changes | Stops and raises the open question (entry, open question 6) |
| The measurement is asked to change an ontology's entries, approve or hold a team's ontology or release, require anything of a team, or run in production | `tech.declined.outside-ontology-coverage-measurement` | Nothing of it is done (guarantees 2 and 4) | The Product Team's Catalog stewardship & change control changes its own ontology and decides its own release |
| *Proposed.* A measurement is asked for and none is recorded for the ontology meant | `tech.not-found.coverage-measurement-not-found` | Nothing changes | Checks which ontology or measurement is meant |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantees 2 and 5 and `tech.declined.outside-ontology-coverage-measurement`.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 3, guarantee 4 and the two sandbox errors.

## Related capabilities

Edges to other capabilities of `tech:journey/migration-method-development` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/technology-transfer-experiments` | precedes | `tech:capability/ontology-coverage-measurement` | Journey order (stage 3, then stage 4). Not `requires`: no context-map row carries a trial's ontology here and what a transfer is measured against is not defined (entry, open questions 2 and 5) |
| `tech:capability/ontology-coverage-measurement` | requires | `tech:capability/sandbox-provisioning` | Precondition 3 (for the Technical Team's own measurement) holds only because Sandbox provisioning made a tools-development sandbox ready (stage 3) |
| `tech:capability/ontology-coverage-measurement` | parallel_with | `tech:capability/ontology-consistency-checking` | Both in stage 4, "Check that the ontology survived the transfer" |
| `tech:capability/ontology-coverage-measurement` | precedes | `tech:capability/portability-pattern-capture` | Journey order (stage 4, then stage 5). Not `requires`: no row carries the measurement to Technology portability & migration methods, and preservation is not defined |

## Links

- Capability entry: [`../capabilities/ontology-coverage-measurement.md`](../capabilities/ontology-coverage-measurement.md)
- Specification: [`../specifications/ontology-coverage-measurement.feature`](../specifications/ontology-coverage-measurement.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, Knowledge Engineering and purpose; scope decision "Production operations"; Decisions from review, "Lab environments"
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (the offered tooling). None for the migration journey's hand-overs (entry, open question 5).

## Open questions

1. What the coverage definition holds (entry, open question 1): that coverage states both domain coverage and guide 6 completeness is decided (guarantee 7; Experimentation & Innovation 9), so `tech.undecided.coverage-meaning-not-agreed` is no longer raised (open-register-2 `CONFIRMATIONS.md` point 16); precondition 2 still cannot be traced to a capability with a contract.
2. What "without losing its ontology" is measured against: decided for a product's transfer (Experimentation & Innovation 9; guarantee 8); decided 9 December 2026 for a trial transfer or a pattern on a sample application (`FINAL-SET.md` tech-053): it has no product catalog, so its result is marked "ontology check missing" and is not shown as preserving the ontology (entry, open question 2).
3. The sources and limits of the AI comparison (entry, open question 3): the third input is open.
4. Settled 7 December 2026: results are shared back only by the team's choice (Knowledge Engineering 9; guarantee 6).
5. The migration journey's hand-overs with no context-map row (entry, open question 5).
6. What follows an estimate found wrong at the review (entry, open question 6).
7. Guarantee 3 rests on the candidate mode and a @proposed scenario; the other guarantees rest on decided scenarios, recorded decisions and accepted policies.
