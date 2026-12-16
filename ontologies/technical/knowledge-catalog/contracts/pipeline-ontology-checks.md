---
id: tech:catalog/contract/pipeline-ontology-checks
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/pipeline-ontology-checks
graph_nodes: [tech:capability/pipeline-ontology-checks]
sources:
  - tech:catalog/capability/pipeline-ontology-checks
  - tech:catalog/specification/pipeline-ontology-checks
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/ontology-coverage-measurement
  - tech:catalog/contract/ontology-consistency-checking
  - pt:catalog/contract/automated-testing
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 3 and 9; Experimentation & Innovation 4 and 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3 and 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-022)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Pipeline ontology checks: capability contract

Promises CI/CD practices & pipeline tooling a release of ontology checks built only from validated measurements, saying what each check tests; and promises every Product Team that runs the checks in its own pipeline findings that are the same each time on the same ontology, that change nothing in its ontology, and that the Technical Team neither runs its pipeline nor approves or blocks its release. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A validated measurement | A coverage, freshness or consistency measurement validated on more than one ontology | Same subdomain: Ontology coverage measurement, Ontology freshness measurement, Ontology consistency checking; validation in Generalization & validation (`tech:journey/ontology-quality-tool-release`, stages 2 and 3) | no | for a release |
| A tools-development sandbox ready for the packaging | An isolated, non-production sandbox | Tools-development sandboxes (`tech:journey/ontology-quality-tool-fault`, stage 2; `tech:catalog/policy/tools-development-sandboxes-are-non-production`) | no | for a release |
| The team's own ontology | The product ontology the checks are run on | The Product Team running the checks (Product Ontology domain); it stays with the team | *Proposed:* no. Open: whether a product ontology's RAG holds personal data (`tech:catalog/capability/ontology-coverage-measurement`, open question 8) | when a team runs the checks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release of the pipeline ontology checks | The checks, packaged from validated measurements, with what each tests | CI/CD practices & pipeline tooling (row "ontology checks"; cross-domain contract), which carries the packaged pipeline steps on to DevOps on "pipeline tooling, CI checks"; the tools themselves reach Catalog stewardship & change control on "ontology validation tooling" (Knowledge Engineering 3), carried by the publish operations of Ontology coverage measurement, Ontology freshness measurement and Ontology consistency checking, not by this capability, which keeps only the CI/CD route (open-register-2 tech2-022) | no |
| Ontology check findings | What the checks found on a team's ontology | The Product Team running the checks (Product engineer, Delivery engineer, Catalog steward); they stay with the team, and reach the Technical Team only when the team chooses to share them, on "ontology validation tooling" (Knowledge Engineering 9) | no |

## Preconditions

1. For a release: every measurement in it has been validated on more than one ontology ("Only validated measurements are packaged as pipeline checks"; `tech:journey/ontology-quality-tool-release`, stage 3, candidate).
2. For a release: the packaging is done in a tools-development sandbox (`tech:catalog/policy/tools-development-sandboxes-are-non-production`; `tech:journey/ontology-quality-tool-fault`, stage 2).
3. For a team's run: the team has taken a release into its own pipeline ("A Product Team runs the ontology checks in its own pipeline"), as packaged pipeline steps through DevOps on "pipeline tooling, CI checks" or as tools through Catalog stewardship & change control on "ontology validation tooling" (Knowledge Engineering 3).
4. For a team's run: the team's ontology is given (same scenario).

## Guarantees

1. A release says what each check tests and holds no measurement that has not been validated ("Only validated measurements are packaged as pipeline checks").
2. A release is made available to CI/CD practices & pipeline tooling to package as pipeline steps; no Product Team is required to run it ("A release of the checks is made available to pipeline tooling"; Technical context map, row "ontology checks" and domain coupling).
3. When a team runs the checks, the team has the findings; the Technical Team runs no pipeline and nothing in production ("A Product Team runs the ontology checks in its own pipeline"; Technical domain map, scope decisions).
4. The checks change no entry of the team's ontology; the Technical Team approves or blocks nothing in the team's release; the team remains accountable for its ontology ("Ontology check findings change nothing and stay with the team"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`).
5. *Proposed.* The same release gives the same findings on an unchanged ontology ("The same checks give the same findings on the same ontology"). Rests on the graph's candidate mode.
6. A failed check is a finding the team weighs; the team sets whether it blocks its own pipeline, and it is a non-conformance only where an approved standard requires the check ("A failed check is a finding the team weighs"; Knowledge Engineering 2).
7. A team's findings reach the Technical Team only when the team chooses to share them, on "ontology validation tooling" ("Findings reach the Technical Team only when the team shares them"; Knowledge Engineering 9).
8. The checks are an optional input the team fits to its own choices, with help on request; a check the team adopts into its pipeline is enforced by the team's pipeline as one of Delivery pipeline operation's checks, and the Technical Team enforces nothing ("An adopted check is enforced by the team's own pipeline"; Product Development 3 and 8).
9. A fault in the checks is handled in Ontology quality & validation tooling, which warns its adopters using the one register (entry, Exceptions; Experimentation & Innovation 4). No operation carries the warning yet (open question 5).

Not promised, because nothing recorded supports it: that teams running a faulty check are warned (entry, open question 5).

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; codes marked (coverage run) were proposed in the parallel run for Ontology coverage measurement; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A measurement is to be packaged and it has not been validated on more than one ontology | `tech.not-ready.ontology-measurement-not-validated` | It is not in the release (guarantee 1) | Asks Cross-context validation to validate it |
| *Proposed.* The checks are asked for, or what they test, before a release has been made available | `tech.not-ready.pipeline-ontology-checks-not-published` | Nothing changes | Waits for, or asks for, a release |
| Packaging is to be done and no tools-development sandbox is ready | `tech.not-ready.measurement-sandbox-not-available` (coverage run) | Nothing is packaged elsewhere | Asks the Sandbox steward for a sandbox |
| A team runs the checks and no ontology is given | `tech.not-found.ontology-to-measure-not-found` (coverage run) | No findings | States which ontology is meant |
| The Technical Team is asked to run a team's pipeline or the checks for a team, change a team's ontology, approve or block a release, or require a team to adopt the checks | `tech.declined.outside-pipeline-ontology-checks` | Nothing of it is done (guarantees 2, 3 and 4) | The team runs its own pipeline and decides its own release and corrections |
| A team's findings are to be passed to the Technical Team and the team has not chosen to share them | `tech.declined.outside-pipeline-ontology-checks` | Nothing is passed (guarantee 7) | The findings stay with the team; the team shares them on "ontology validation tooling" if it chooses |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantees 2 and 4 and `tech.declined.outside-pipeline-ontology-checks`.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 2, guarantee 3 and the sandbox error.

## Related capabilities

Edges to other capabilities of `pt:journey/feature-delivery` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/pipeline-ontology-checks` | parallel_with | `pt:capability/automated-testing` | Both in stage 6, "Testing against contracts and catalog rules". Whether Automated testing includes the checks is open (`pt:catalog/contract/automated-testing`, open question 5) |
| `pt:capability/feature-implementation` | precedes | `tech:capability/pipeline-ontology-checks` | Journey order (stage 5, then stage 6): the checks run on a built feature. Not `requires`: the checks run on the ontology, not on what Feature implementation produces |
| `tech:capability/pipeline-ontology-checks` | precedes | `pt:capability/release-deployment` | Journey order (stage 6, then stage 7). Not `requires`: a failed check is a finding the team weighs, and the team sets whether it blocks its release (guarantee 6) |

## Links

- Capability entry: [`../capabilities/pipeline-ontology-checks.md`](../capabilities/pipeline-ontology-checks.md)
- Specification: [`../specifications/pipeline-ontology-checks.feature`](../specifications/pipeline-ontology-checks.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations"
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks`](ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md) (written in this run). Onward to Product Teams, both (Knowledge Engineering 3): [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) for the packaged pipeline steps and [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) for the tools and for findings a team chooses to share.

## Open questions

1. Settled 7 December 2026: the route to Product Teams (Knowledge Engineering 3). The direct route to Catalog stewardship & change control is carried by `tech:operation/ontology-coverage-measurement/publish-coverage-tooling`, `tech:operation/ontology-freshness-measurement/publish-freshness-tooling` and `tech:operation/ontology-consistency-checking/publish-consistency-checks`; this capability keeps only the CI/CD route (open-register-2 FINAL-SET tech2-022).
2. Settled 7 December 2026: the effect of a failed check on the release (Knowledge Engineering 2; guarantee 6).
3. The line with Ontology check integration (entry, open question 3).
4. Whether Automated testing includes the checks (entry, open question 4).
5. Fault warnings (entry, open question 5): who warns is settled (Experimentation & Innovation 4; guarantee 9); which capability carries it is not. Findings shared back are settled (Knowledge Engineering 9; guarantee 7).
6. Guarantee 5 rests on the graph's candidate mode.
7. Settled 7 December 2026: what a coverage check states, domain coverage and guide 6 completeness (Experimentation & Innovation 9); `tech.undecided.coverage-meaning-not-agreed` is no longer raised here (open-register-2 `CONFIRMATIONS.md` point 16).
