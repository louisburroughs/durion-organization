---
id: tech:catalog/contract/ontology-consistency-checking
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ontology-consistency-checking
graph_nodes: [tech:capability/ontology-consistency-checking]
sources:
  - tech:catalog/capability/ontology-consistency-checking
  - tech:catalog/specification/ontology-consistency-checking
  - tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-coverage-measurement
  - tech:catalog/contract/technology-transfer-support
  - tech:catalog/contract/portability-pattern-capture
  - pt:catalog/contract/change-impact-tracing
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/06-quality.md
  - guidelines/product-ontology/README.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 9 and 12)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-010)
---

# Ontology consistency checking: capability contract

Promises every Product Team tooling it runs itself to check its own ontology for broken references, schema faults and possible contradictions in meaning, with a consistency report that changes nothing, decides no meaning, approves or requires nothing, and does not show a rule as right. The grouping of inputs and outputs, and the names "consistency report", "finding" and "contradiction flag", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ontology to check | The product ontology's layers named for the check: knowledge graph, knowledge catalog, contracts and the RAG manifest | Catalog stewardship & change control, Product Team; the Catalog steward (`pt:role/catalog-steward`) runs the check | no. *Proposed:* Open: whether RAG documents with attributed practitioner evidence are read (entry, open question 6) | always |
| A release of the consistency checks | The checks a team runs, with what each tests | Ontology quality & validation tooling (this capability; cross-domain contract) | no | always |
| *Proposed.* The quality criteria | What the ontology engineering method requires a consistent ontology to satisfy | Ontology engineering methods, same domain (row "quality criteria"); Ontology methodologist (`tech:role/ontology-methodologist`), contributing role. Open: none is written (entry, open question 1) | no | for a release; Open |
| *Proposed.* The product graph's node and edge types | The types a product graph may use | Open: not agreed (entry, open question 5) | no | for schema faults in a product graph; Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release of the consistency checks | The checks, with what each tests, for a team to run itself | Catalog stewardship & change control, Product Team (cross-domain contract); Pipeline ontology checks, same subdomain, for pipelines | no |
| The consistency report | The findings made by rule (broken references, schema faults) and the contradiction flags an AI agent raised, each with where it is | Catalog steward (`pt:role/catalog-steward`); held by the Product Team that ran the check | no |

No output goes to the Technical Team unless the team chooses to share its report, on "ontology validation tooling" (Knowledge Engineering 9; guarantee 7).

## Preconditions

1. For a team to run the checks: a release of the consistency checks has been made available to Product Teams (scenario "The consistency checks are tooling the Product Team runs itself", Given).
2. For a check: the ontology to check is named and its layers can be read (scenario "A broken reference is found by rule and reported where it is", When).
3. *Proposed.* For a release to be made available: the checks test the quality criteria from Ontology engineering methods (Technical context map, section 1, "Quality checks test what the method requires"). Open: no criteria are written; until they are, a check of something no criterion covers stops on `tech.undecided.consistency-criteria-not-defined` (entry, open question 1).
4. *Proposed.* For a schema fault in a product graph to be found: the node and edge types of product graphs are agreed. Open (entry, open question 5).
5. For a release to be made available: the checks have been validated on more than one ontology (`tech:journey/ontology-quality-tool-release`, stage 3, "Validation on more than one ontology"; as for coverage tooling, `tech:catalog/contract/ontology-coverage-measurement`, precondition 4).
6. For the check after a product's technology transfer: the transfer has been released (Knowledge Engineering 12).

## Guarantees

1. Each broken reference and schema fault the checks find by rule is in the consistency report as a finding, with where it is ("A broken reference is found by rule and reported where it is"; graph mode reason).
2. A contradiction an AI agent flags is shown as a flag for the Catalog steward to judge, never as a finding or a decision of meaning; neither entry is changed or shown as wrong because of it ("A contradiction an AI agent flags is not a decision of meaning"; guidelines, rule 5).
3. Checking changes nothing in the ontology it checks ("A broken reference ...", second Then; guidelines, rule 3; guide 3).
4. The report approves, stops and requires nothing of the team; what is corrected, and when, is decided in the team's own catalog change control ("A consistency report approves, stops and requires nothing of the team"; context-map design rules; Technical context map, section 2, open host service).
5. The checks are tooling the Product Team runs on its own ontology, by its own choice; the Technical Team runs nothing in production and holds no copy of a team's ontology ("The consistency checks are tooling the Product Team runs itself"; guide 6; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 to 3; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
6. No rule is shown as right because the report holds no finding or flag for it ("A consistent rule is not shown as a right rule"; Technical domain map, Decisions from review on the rule correctness method).
7. A team's report reaches the Technical Team only when the team chooses to share it, on "ontology validation tooling" ("Results reach the Technical Team only when the team shares them"; Knowledge Engineering 9). A failed check is a finding the team weighs, and a non-conformance only where an approved standard requires the check (Knowledge Engineering 2).
8. After a product's technology transfer, the check runs together with coverage measurement, once the transfer has been released ("After a transfer the check runs with coverage once the transfer is released"; Knowledge Engineering 12).

Not promised, because nothing recorded supports it: that a consistent ontology after a transfer is the ontology "intact" (entry, open question 2); that any result reaches Technology portability & migration methods (open question 3); any order or severity of findings; that an AI agent flags every contradiction.

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A team asks to run the checks, or to read what they test, and no release has been made available | `tech.not-ready.consistency-checks-not-published` | Nothing is checked | Waits for, or asks the Ontology quality toolsmith for, a release |
| *Proposed.* A release is to be made available and the checks have not been validated on more than one ontology | `tech.not-ready.consistency-checks-not-validated` | Nothing is made available (guarantee 5) | Asks Cross-context validation to validate them |
| *Proposed.* The ontology to check is not named, or what is named is not found | `tech.not-found.ontology-to-check-not-found` | Nothing is checked | Names the ontology and its layers |
| *Proposed.* A layer of the ontology cannot be read | `tech.provider-unavailable.ontology-layer-not-readable` | No report is given as complete; nothing is shown as consistent on a guess | Restores access to the layer and checks again |
| The check is asked to correct an entry, decide what a flag means, approve or stop a team's change, require a correction, or show a rule as right | `tech.declined.outside-ontology-consistency-checking` | Nothing is corrected, decided, approved, stopped, required or shown as right (guarantees 2 to 4 and 6) | Corrects in the team's catalog change control; the Catalog steward judges a flag; the rule correctness review method for whether a rule is right |
| *Proposed.* A check is asked to test something no quality criterion covers, or a release to be made with no criteria set | `tech.undecided.consistency-criteria-not-defined` | Nothing is reported as a finding on an assumed criterion | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A schema fault is to be found in a product graph and the node and edge types for product graphs are not agreed | `tech.undecided.product-graph-schema-not-agreed` | No schema fault is reported on assumed types; broken references are still reported | Stops and raises the open question (entry, open question 5) |
| *Proposed.* An AI agent is to flag contradictions with no person present and no limits are set, or the case lies outside them | `tech.undecided.contradiction-flagging-limits-not-set` | No flag is raised unattended outside set limits; findings by rule still stand | Stops and raises the open question (entry, open question 4); a person may run the flagging |
| A team's report or results are to be passed to the Technical Team and the team has not chosen to share them | `tech.declined.outside-ontology-consistency-checking` | Nothing crosses; the report stays with the team (guarantee 7) | The team shares it on "ontology validation tooling" if it chooses |
| The check after a technology transfer is to run before the transfer has been released | `tech.declined.outside-ontology-consistency-checking` | Nothing is checked as the transfer's result (precondition 6) | Waits for the transfer to be released |
| *Proposed.* Check results are to be passed to Technology portability & migration methods (Portability pattern capture, Technology transfer support) | `tech.undecided.migration-method-input-not-agreed` (existing) | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 3) |
| The report of a trial or pattern on a sample application, which has no product catalog, is to be read or given as showing that the ontology was preserved by a transfer | `tech.not-ready.ontology-check-missing` (existing; open register 2, tech2-010) | The report shows consistency only; the result is marked "ontology check missing" and nothing is shown as preserved | Has the check run against a product's catalog and graph where one exists (Experimentation & Innovation 9) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantees 3 to 5 and `tech.declined.outside-ontology-consistency-checking`.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): guarantee 5.
- Guidelines rule 5 (Established; no catalog entry): guarantee 2.
- Guidelines rule 3 and guide 3 (Established; no catalog entry): guarantee 3.
- Context-map design rules ("never routine approval gates"; no catalog entry): guarantee 4 and `tech.declined.outside-ontology-consistency-checking`.
- Technical domain map, Decisions from review on the rule correctness method (no catalog entry): guarantee 6.

## Related capabilities

Edges to other capabilities of `tech:journey/product-technology-transfer-support` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/technology-transfer-support` | precedes | `tech:capability/ontology-consistency-checking` | Journey order (stage 4, then stage 5). Not `requires`: no precondition here holds because support was given, and no context-map row links Technology portability & migration methods with this subdomain |
| `tech:capability/ontology-consistency-checking` | parallel_with | `pt:capability/change-impact-tracing` | Both used at stage 5, "Check of the product ontology after the transfer", with no order given |
| `tech:capability/ontology-consistency-checking` | parallel_with | `tech:capability/ontology-coverage-measurement` | Both used at stage 5 once Knowledge Engineering 12 is carried into the journey (coverage with consistency after the transfer is released); now in the graph |
| `tech:capability/ontology-consistency-checking` | precedes | `tech:capability/portability-pattern-capture` | Journey order (stage 5, then stage 6). Not `requires`: no context-map row carries check results to Technology portability & migration methods (entry, open question 3) |

## Links

- Capability entry: [`../capabilities/ontology-consistency-checking.md`](../capabilities/ontology-consistency-checking.md)
- Specification: [`../specifications/ontology-consistency-checking.feature`](../specifications/ontology-consistency-checking.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, Knowledge Engineering ("Each Product Team remains accountable for its own ontology"), scope decision "Production operations", and Decisions from review "Where does the method for checking that an ontology rule is right, not only consistent, come from?"
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (draft, written in this run).

## Open questions

1. The quality criteria (entry, open question 1): precondition 3 cannot hold until Ontology engineering methods sets them.
2. What "with its ontology intact" is measured against (entry, open question 2).
3. Whether results reach Technology portability & migration methods (entry, open question 3). Sharing for the practice assessment is settled (Knowledge Engineering 9; guarantee 7).
4. Limits of unattended flagging (entry, open question 4).
5. Product graph node and edge types (entry, open question 5): precondition 4.
6. What the checks read, and whether any of it is personal data (entry, open question 6).
