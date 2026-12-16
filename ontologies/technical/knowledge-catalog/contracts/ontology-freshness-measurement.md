---
id: tech:catalog/contract/ontology-freshness-measurement
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ontology-freshness-measurement
graph_nodes: [tech:capability/ontology-freshness-measurement]
sources:
  - tech:catalog/capability/ontology-freshness-measurement
  - tech:catalog/specification/ontology-freshness-measurement
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/knowledge-graph-and-catalog-method
  - tech:catalog/contract/ontology-coverage-measurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/06-quality.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 4 and 9)
---

# Ontology freshness measurement: capability contract

Promises the Technical Team, and the Product Teams that take up the tooling, that a freshness report states, by rule and the same way every time, which entries are past their review date or rest on a source that has changed since, and which have no review date; that a stale finding means "check again", changes nothing and requires nothing of a team; that the Technical Team measures only in its tools-development sandboxes; and that freshness tooling is offered only once validated, for teams to run by their own choice. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ontology to measure | A product ontology's entries with their review dates and the sources they rest on | A Product Team's Catalog stewardship & change control (its approved catalog) and Knowledge acquisition & practitioner research (its RAG manifest); held there | no. *Proposed:* Open: whether a product ontology's RAG holds personal data (entry, open question 8 of `tech:catalog/capability/ontology-coverage-measurement`) | always |
| The sources' dates and versions | When each source an entry rests on was last changed or reviewed | The ontology's sources (RAG manifest); *Proposed:* for sources outside the ontology, open (entry, open question 4) | no | always |
| *Proposed.* The freshness criteria | What counts as stale | Ontology engineering methods, Ontology methodologist (row "quality criteria"). Open: none written (entry, open question 1) | no | always |
| That a tools-development sandbox is ready | An isolated, non-production sandbox for the Technical Team's own measurement | Tools-development sandboxes (`tech:catalog/contract/sandbox-provisioning`) | no | when the Technical Team measures |
| That a tooling version is validated | That the freshness tooling has been validated on more than one ontology | Generalization & validation, Cross-context validation (`tech:journey/ontology-quality-tool-release`, stage 3). *Proposed:* Open: no context-map row (entry, open question 7) | no | for tooling to be offered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The freshness report | *Proposed:* For each entry or source checked: review date passed, source changed since review, no review date, or not determined; with the criteria applied | The role that ran it: in a Product Team, the Catalog steward or the Practitioner researcher; in the Technical Team, the Ontology quality toolsmith | no |
| The offered freshness tooling | A validated version of the tooling a Product Team may run on its own ontology | Catalog stewardship & change control, Product Teams (cross-domain contract on the row "ontology validation tooling") | no |

## Preconditions

1. *Proposed.* An ontology to measure is given, with entries that record their review dates and the sources they rest on (entry, Starts when; "Stale entries are found by comparing entries with their sources"). Open: in which fields (entry, open question 8).
2. *Proposed.* Freshness criteria exist for it, from Ontology engineering methods (row "quality criteria"). Open: none written (entry, open question 1).
3. For the Technical Team's own measurement: a tools-development sandbox is ready for it ("The Technical Team measures freshness only in its tools-development sandboxes"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
4. For tooling to be offered: the version has been validated on more than one ontology ("Freshness tooling is offered for Product Teams to run themselves"; `tech:journey/ontology-quality-tool-release`, stage 3).

## Guarantees

1. *Proposed.* A freshness report lists each entry whose review date has passed and each entry resting on a source that has changed since the entry was reviewed, naming the criteria applied; the same ontology and sources always give the same report ("Stale entries are found by comparing entries with their sources"; graph mode reason, candidate).
2. A stale finding means "check again", not "false": measuring changes no entry, marks none as wrong, approves nothing and requires nothing of the Product Team; acting on a stale entry stays with its Catalog stewardship & change control ("A stale entry is to be checked again, not treated as false"; guide 8, Proposed; graph, "action on stale entries"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`).
3. An entry with no review date is reported as having none; no review date is set or suggested for it ("No review date is invented for an entry that has none"; guide 8, "don't invent one", Proposed).
4. The Technical Team's own measurements run only in a tools-development sandbox; nothing is run in production ("The Technical Team measures freshness only in its tools-development sandboxes").
5. Freshness tooling is offered only once validated, for each Product Team to run on its own ontology by its own choice; the offer is not an approval gate ("Freshness tooling is offered for Product Teams to run themselves"; Technical context map, domain coupling, "Open host service").
6. A stale entry at release is a finding the Product Team weighs; the team sets whether it blocks its own pipeline, and it is a non-conformance only where an approved standard requires the check ("A stale entry at release is a finding the team weighs"; Knowledge Engineering 2).
7. A Product Team's results reach the Technical Team only when the team chooses to share them, on "ontology validation tooling" ("Results reach the Technical Team only when the team shares them"; Knowledge Engineering 9).

Not promised, because nothing recorded supports it: a review period (entry, open question 3); that a source whose date cannot be read is fresh (entry, open question 4); that the tool catalog is checked against the deployed API version (entry, open question 6).

## Error behaviour

Codes marked (existing) are in the Technical `errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A measurement is asked for and no ontology to measure is given or found | `tech.not-found.ontology-to-measure-not-found` (existing) | Nothing is measured | States which ontology is meant |
| *Proposed.* No freshness criteria are written for what is to be measured | `tech.undecided.freshness-criteria-not-defined` | Nothing is reported as stale on an assumed criterion | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A layer of the ontology to measure (catalog, RAG manifest) cannot be read | `tech.provider-unavailable.ontology-layer-not-readable` (existing) | No report is given as complete | Restores access and measures again |
| *Proposed.* A source's date or version cannot be read | `tech.provider-unavailable.freshness-source-not-readable` | The entries resting on it are not shown as fresh | Restores access to the source, or raises the open question (entry, open question 4) |
| *Proposed.* The Technical Team is to measure and no tools-development sandbox is ready | `tech.not-ready.measurement-sandbox-not-available` (existing) | Nothing is measured anywhere else (guarantee 4) | Asks the Sandbox steward for a sandbox |
| Data other than synthetic data, the team's own test accounts, public data or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |
| *Proposed.* The tool catalog is to be checked against the deployed API version as a freshness measure | `tech.undecided.tool-catalog-freshness-placement-not-agreed` | Nothing is reported on it here | Stops and raises the open question (entry, open question 6) |
| *Proposed.* Tooling is to be offered and the version has not been validated on more than one ontology | `tech.not-ready.freshness-tooling-not-validated` | Nothing is offered (guarantee 5) | Asks Cross-context validation to validate it |
| *Proposed.* A team asks which freshness tooling is offered and none has been | `tech.not-found.ontology-validation-tooling-not-offered` (existing) | Nothing changes | Waits for, or asks for, a version |
| A Product Team's results are to be passed to the Technical Team and the team has not chosen to share them | `tech.declined.outside-ontology-freshness-measurement` | Nothing is passed (guarantee 7) | The results stay with the team; the team shares them on "ontology validation tooling" if it chooses |
| The measurement is asked to change or retire an entry, mark it wrong, set or suggest a review date, approve or hold a team's release, require anything of a team, or run in production | `tech.declined.outside-ontology-freshness-measurement` | Nothing of it is done (guarantees 2, 3 and 4) | The Product Team's Catalog stewardship & change control acts on its own entries and sets its own review dates |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantees 2 and 5 and `tech.declined.outside-ontology-freshness-measurement`.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 3, guarantee 4 and the two sandbox errors.

## Related capabilities

Edges to other capabilities of `tech:journey/ontology-quality-tool-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/knowledge-graph-and-catalog-method` | precedes | `tech:capability/ontology-freshness-measurement` | Journey order (stage 1, "Definition of the quality criteria", then stage 2). Not `requires`: no freshness criteria are written (precondition 2 open) |
| `tech:capability/ontology-freshness-measurement` | requires | `tech:capability/sandbox-provisioning` | Precondition 3 (for the Technical Team's own measurement) holds only because Sandbox provisioning made a tools-development sandbox ready (both stage 2) |
| `tech:capability/ontology-freshness-measurement` | parallel_with | `tech:capability/ontology-coverage-measurement` | Both in stage 2, "Development in the tools sandbox", with no order given |
| `tech:capability/ontology-freshness-measurement` | precedes | `tech:capability/cross-context-validation` | Journey order (stage 2, then stage 3). Order only: no context-map row carries the tooling to Generalization & validation (entry, open question 7) |

## Links

- Capability entry: [`../capabilities/ontology-freshness-measurement.md`](../capabilities/ontology-freshness-measurement.md)
- Specification: [`../specifications/ontology-freshness-measurement.feature`](../specifications/ontology-freshness-measurement.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, Knowledge Engineering and purpose; scope decision "Production operations"; Decisions from review, "Lab environments"
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (the offered tooling).

## Open questions

1. The freshness criteria (entry, open question 1): precondition 2 cannot be traced to a capability with a contract that produces them.
2. Settled 7 December 2026: a stale entry at release is a finding the team weighs (Knowledge Engineering 2; guarantee 6).
3. The review period (entry, open question 3).
4. What a report says when a source's date cannot be read (entry, open question 4).
5. Settled 7 December 2026: results are shared back only by the team's choice (Knowledge Engineering 9; guarantee 7).
6. Where checking the tool catalog against the deployed API version sits (entry, open question 6; needs agreement from `tech-delivery-practices-tooling`).
7. How the tooling reaches Cross-context validation (entry, open question 7).
8. Guarantee 1 rests on the candidate mode and a @proposed scenario; guarantees 2 to 7 rest on decided scenarios, recorded decisions and accepted policies.
