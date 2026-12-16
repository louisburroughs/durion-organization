---
id: pt:catalog/contract/bundle-indexing-and-competency-testing
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/bundle-indexing-and-competency-testing
graph_nodes: [pt:capability/bundle-indexing-and-competency-testing]
sources:
  - pt:catalog/capability/bundle-indexing-and-competency-testing
  - pt:catalog/specification/bundle-indexing-and-competency-testing
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling
  - tech:catalog/contract/pipeline-ontology-checks
  - pt:catalog/contract/catalog-change-control
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/06-quality.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9)
---

# Bundle indexing and competency testing: capability contract

Promises the team that the bundle's indexes are generated from its entries on every change, that its format and ontology checks run on every change and on a schedule and report what they find without approving or correcting anything, and that before a release each domain's approved competency questions are tested, with every unanswerable question recorded as a gap.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The bundle's entries | The catalog, graph, contracts, RAG manifest and tool designs of the product's ontology, as changed | Product Ontology (all four subdomains) | no | always |
| Ontology validation tooling | A release of the checks and measurements the team runs | Ontology quality & validation tooling, Technical Team (row "ontology validation tooling"; cross-domain contract in Links) | no | always, for the checks. Taken by the team's choice (tech policy, point 3) |
| *Proposed.* A drafted competency question | A question a domain's ontology must answer | Domain modeler (`pt:role/domain-modeler`), per domain; or drafted by AI (graph, mode reason) | no | for competency testing |
| *Proposed.* An unanswered question from support | A customer question support could not answer from the approved catalog | Customer support. Open: no context-map row runs this way (open question 3) | yes, possibly: whether it may carry a customer's details is open; held in Customer support | when one exists |
| That a release is being prepared | The trigger of the pre-release check | *Proposed:* DevOps (`pt:journey/pre-release-ontology-check`, hands_from "Releasing a product version to production"). Open: no row runs to Catalog stewardship & change control (open question 2) | no | for competency testing |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The bundle's indexes | One generated index per folder | Everyone who reads the bundle; Catalog steward (`pt:role/catalog-steward`) | no |
| The check findings | What each format and ontology check found, or that it passed | Catalog steward; Catalog change control (`pt:capability/catalog-change-control`), which gathers them into the one pre-release report for Release planning and the team's release decision (Product Ontology 11) | no |
| *Proposed.* The domain's competency questions | The approved questions for each domain | Domain modeling & context mapping (Domain modeler) | no |
| The competency test results | A recorded result for each approved question, and the gaps | Catalog steward; Domain modeler, for the domain's open questions | no |
| Shared quality results and method experience | The check findings, test results and the team's experience with the methods, as the team chooses to share them | Ontology engineering methods, Technical Team (`tech:capability/ontology-practice-assessment`), on the "ontology validation tooling" row; only when the team chooses to share them (Knowledge Engineering 9) | no |

## Preconditions

1. For indexing and checking: the bundle has changed, *Proposed:* a scheduled check is due, or a release is being prepared (graph description; trigger of `pt:journey/pre-release-ontology-check`). Specifications, "The bundle's indexes are generated from its entries on every change" and "Checks that find faults report them and correct nothing". Open: the schedule (open question 1).
2. For the checks: the team has the validation tooling and it can be run (row "ontology validation tooling"; tech policy, point 3). Same scenario.
3. *Proposed.* For a question to be tested: it has been approved (graph, mode reason). Specification, "A drafted competency question counts only once it is approved".
4. For competency testing: a release of the product is being prepared (graph description, "before a release"). Specification, "Competency questions are tested before a release and an unanswered one becomes a gap".

## Guarantees

1. Every index is generated from the entries; no index is edited by hand ("The bundle's indexes are generated from its entries on every change").
2. When a check finds faults, the findings are recorded and available to the Catalog steward and the team, and the bundle is not reported as passing ("Checks that find faults report them and correct nothing").
3. Nothing in the bundle is approved or corrected by a check; a correction goes through Catalog change control (same scenario; tech policy, point 3).
4. *Proposed.* No drafted question is tested as a competency question until the Catalog steward has approved it; a declined draft does not stand ("A drafted competency question counts only once it is approved").
5. Before a release each approved question has a recorded result, and a question the bundle cannot answer is added to its domain's open questions as a gap ("Competency questions are tested before a release and an unanswered one becomes a gap").
6. When the tooling cannot be run, no result is given as a pass (guarantee 2; no scenario of its own).
7. A first build of the bundle does not become the product's working source until it passes its competency tests (scenario "A first build becomes the working source only once its competency tests pass"; Product Ontology 10).
8. Otherwise, a failed check or an unanswered competency question is a finding for the team's release decision, weighed under its decision rights; it stops a release only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking (scenario "A failed check after the first build is a finding for the release decision"; Product Ontology 10).
9. The team's quality results and its experience with the methods reach the Technical Team's practice assessment only when the team chooses to share them; nothing is sent by default (scenario "Quality results reach the Technical Team only when the team chooses to share them"; Knowledge Engineering 9).

## Error behaviour

Every code is defined in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The checks found faults | `pt.declined.bundle-checks-failed` | The bundle is not reported as passing; the findings are recorded (guarantee 2) | Takes the corrections to Catalog change control |
| The validation tooling could not be run | `pt.provider-unavailable.validation-tooling-unavailable` | No result is given as a pass (guarantee 6) | Restores the tooling and runs the checks again |
| An index is to be edited by hand | `pt.not-permitted.index-edited-by-hand` | The index is unchanged (guarantee 1) | Changes the entry and generates the index again |
| *Proposed.* A check result is asked for and none is recorded | `pt.not-found.bundle-check-result-not-found` | Nothing is returned as a result | Runs the checks |
| *Proposed.* A competency question is asked for and none exists for the domain | `pt.not-found.competency-question-not-found` | Nothing is tested | Has questions drafted for the domain |
| *Proposed.* A drafted competency question is to be tested and has not been approved | `pt.not-ready.competency-question-not-approved` | It is not tested as one (guarantee 4) | Takes it to the Catalog steward |
| *Proposed.* The Catalog steward declined a drafted competency question | `pt.declined.competency-question-not-accepted` | It does not stand (guarantee 4) | Changes it and puts it again |
| A first build is to become the working source and its competency tests have not passed | `pt.not-ready.first-build-competency-tests-not-passed` | The bundle does not become the working source (guarantee 7) | Close the gaps and test again |
| *Proposed.* A scheduled check is to be run and no schedule is set | `pt.undecided.scheduled-check-period-not-set` | Checks still run on every change; nothing is assumed about a schedule | Stops and raises the open question (open question 1) |
| *Proposed.* An unanswered support question carrying a customer's details is to become a competency question | `pt.undecided.customer-details-in-competency-questions` | It is not added on an assumption | Stops and raises the open question with Data Management & Security (open question 3) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: point 3 in precondition 2 and guarantee 3.
- Knowledge Engineering 9 (Technical Team, steward survey): guarantee 9.

Recorded statements the contract shows, without adding a rule: guide 8, steps 20 and 21, and guidelines rule 22 (*Proposed*), guarantees 1 and 5; guide 6 (*Proposed*), guarantees 2 and 5; the graph's mode reason, guarantee 4.

## Related capabilities

Only capabilities of `pt:journey/existing-product-ontology-build` are listed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Domain agent scoping (`pt:capability/domain-agent-scoping`) | precedes | Bundle indexing and competency testing | Order only: stage 21 before stage 22 |
| Bundle indexing and competency testing | parallel_with | Delivery pipeline operation (`pt:capability/delivery-pipeline-operation`) | Both at stage 22; the graph relates this capability to DevOps for "Running of the checks in the product's own pipelines" |
| Bundle indexing and competency testing | parallel_with | Pipeline ontology checks (`tech:capability/pipeline-ontology-checks`) | Both at stage 22. Not `requires`: the packaged checks are adopted by the team's choice (tech policy, point 3) |
| Bundle indexing and competency testing | precedes | Shared asset dependency tracking (`pt:capability/shared-asset-dependency-tracking`) | Order only: stage 22 before stage 23 |
| Bundle indexing and competency testing | precedes | Catalog change control (`pt:capability/catalog-change-control`) | In `pt:journey/pre-release-ontology-check`, the findings feed the one pre-release report (Product Ontology 11) |

## Links

- Capability entry: [`../capabilities/bundle-indexing-and-competency-testing.md`](../capabilities/bundle-indexing-and-competency-testing.md)
- Specification: [`../specifications/bundle-indexing-and-competency-testing.feature`](../specifications/bundle-indexing-and-competency-testing.feature)
- Rules: [`../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md`](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: steward survey, Product Ontology 10 and 11 (`ontologies/product-team/domain-models/decisions-steward-survey.md`: guarantees 7 and 8; the findings go into Catalog change control's pre-release report); Knowledge Engineering 9 (`ontologies/technical/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](../../../technical/knowledge-catalog/contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (owned by the Technical Team; this capability is on the receiving side).

## Open questions

1. The schedule of the scheduled checks; none is set.
2. Running the checks in the product's pipeline, and the notice that a release is being prepared, cross between DevOps and Catalog stewardship & change control with no context-map row.
3. Unanswered questions from Customer support have no row into Catalog stewardship & change control, and whether one may carry a customer's details is not recorded.
4. Who approves a competency question: the Catalog steward is taken (accountable role); the mode reason says only "a role holder".
5. *Proposed shape:* a question's result is one of answered, partly answered or not answered, as in this repository's own tests (guide 8, step 20, Reference); whether a partly answered question is a gap is not recorded.
