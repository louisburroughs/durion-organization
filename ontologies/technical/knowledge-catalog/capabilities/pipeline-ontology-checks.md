---
id: tech:catalog/capability/pipeline-ontology-checks
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/pipeline-ontology-checks]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; Delivery Practices & Tooling; purpose; scope decisions "DevOps, CI/CD & reliability" and "Production operations")
  - ontologies/technical/domain-models/context-map.md (Ontology quality & validation tooling to CI/CD practices & pipeline tooling, "ontology checks"; domain coupling)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/ontology-coverage-measurement
  - tech:catalog/contract/ontology-consistency-checking
  - pt:catalog/contract/automated-testing
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 3 and 9; Experimentation & Innovation 4 and 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3 and 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-022)
---

# Pipeline ontology checks

Packages the ontology measurements as checks that Product Teams run in their own pipelines.

## Where it sits

Ontology quality & validation tooling subdomain, Knowledge Engineering domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to CI/CD practices & pipeline tooling (Delivery Practices & Tooling) as the "pipeline tooling carrying the checks", and the context map carries "ontology checks" from this subdomain to that one ("Ontology checks run in pipelines"). Turning the checks into pipeline steps is a separate candidate capability there, Ontology check integration (`tech:capability/ontology-check-integration`; `tech:journey/pipeline-ontology-check-integration`, stages 1 and 2).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`).
- No contributing role is recorded in the graph. The journeys name the Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`) for the packaging as pipeline steps, and, when a Product Team runs the checks, its Product engineer and Delivery engineer (`pt:role/product-engineer`, `pt:role/delivery-engineer`; `pt:journey/feature-delivery`, stage 6) and its Catalog steward (`pt:role/catalog-steward`; `tech:journey/pipeline-ontology-check-integration`, stage 3).

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: "Packaging the measurements as pipeline checks is code that runs the same way every time in each team's pipeline."

## Starts when

- A measurement of Ontology quality & validation tooling (coverage, freshness or consistency) has been validated and is to run on delivery (`tech:journey/ontology-quality-tool-release`, stage 4; trigger of `tech:journey/pipeline-ontology-check-integration`), or a check is corrected after a fault (`tech:journey/ontology-quality-tool-fault`, stage 2).
- A Product Team runs the checks in its own pipeline: when a built feature is tested against contracts and catalog rules (`pt:journey/feature-delivery`, stage 6), and in the other Product Team journeys that use it (Used by).

## Ends when

A release of the pipeline ontology checks, saying what each check tests, is available to CI/CD practices & pipeline tooling to package as pipeline steps (*Proposed:* "a release of the pipeline ontology checks"); or, when a team runs them, the team has the checks' findings on its own ontology (*Proposed:* "ontology check findings").

## Exceptions

Settled by recorded decisions:

- The Technical Team runs no team's pipeline and nothing in production; Product Teams run their own pipelines (Technical domain map, purpose, Delivery Practices & Tooling and scope decisions; [policy](../policies/tools-development-sandboxes-are-non-production.md)).
- The checks change nothing in a team's ontology and require nothing of the team; the team stays accountable for its ontology and adopts the checks by its own choice ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md)).
- **A failed check is a finding.** The Product Team weighs it and sets whether a failed check blocks its own pipeline; it is a non-conformance only where an approved standard requires the check (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 2).
- **Both routes are intended.** The tools reach Catalog stewardship & change control on the row "ontology validation tooling"; the packaged pipeline steps reach DevOps through CI/CD practices & pipeline tooling on the row "pipeline tooling, CI checks" (decided 7 December 2026, Knowledge Engineering 3).
- **Findings come back only by the team's choice.** A team's findings feed the Technical Team's practice assessment only when the team chooses to share them, on the row "ontology validation tooling" (decided 7 December 2026, Knowledge Engineering 9).
- **An adopted check is an optional input the team's pipeline enforces.** The checks are an optional input the team fits to its own choices, with help on request and a way back for shortfalls (decided 7 December 2026, Product Team survey decisions, Product Development 3). A check the team adopts into its pipeline becomes one of Delivery pipeline operation's checks in DevOps, and a failure there returns the change; it arrives on the row "pipeline tooling, CI checks", and Catalog stewardship & change control reads the ontology results (Product Development 8). The team's pipeline enforces it; the Technical Team does not.
- **What a coverage check states.** Coverage states domain coverage and guide 6 completeness (decided 7 December 2026, Technical survey decisions, Experimentation & Innovation 9), so a coverage check no longer stops on `tech.undecided.coverage-meaning-not-agreed` (open-register-2 `CONFIRMATIONS.md` point 16).
- **A fault in the checks is warned about here.** A fault in the checks goes to Ontology quality & validation tooling, the subdomain that supplied them, which warns its adopters using the one register; a team's failed change caused by the checks is reported here as a tooling fault, with help through Technology transfer support (decided 7 December 2026, Technical survey decisions, Experimentation & Innovation 4). No capability of this subdomain yet carries the warning (open point; the graph's stage 3 of `tech:journey/ontology-quality-tool-fault` still uses Adopter fault notification).

Not settled; each is an open question:

- What the coverage definition holds, which the coverage checks depend on (`tech:catalog/contract/ontology-coverage-measurement`, open question 1).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Product-ontology guidelines, rules 2 and 3 (*Established*), which the Product Team's Automated testing applies (tests are written to approved contracts, not drafts; `pt:catalog/contract/automated-testing`, precondition 2). No catalog entry restates them.

## Used by

- `pt:journey/feature-delivery`, stage 6, "Testing against contracts and catalog rules".
- `tech:journey/pipeline-ontology-check-integration`, stage 1, "Intake of the checks and automation".
- `tech:journey/ontology-quality-tool-release`, stage 4, "Packaging as pipeline checks".
- `tech:journey/ontology-quality-tool-fault`, stage 2, "Correction in the tools sandbox".
- `tech:journey/product-ontology-guideline-revision`, stage 6, "Help for Product Teams to meet the guideline".
- Product Team journeys: `pt:journey/contract-change-implementation` (stage 3), `pt:journey/delivery-pipeline-lifecycle` (stage 2), `pt:journey/catalog-first-behavior-change` (stage 4), `pt:journey/existing-product-ontology-build` (stage 22), `pt:journey/initial-ontology-establishment` (stage 19), `pt:journey/pre-release-ontology-check` (stage 2).
- Management Team journeys: `mgmt:journey/product-ontology-guideline-approval` (stage 5), `mgmt:journey/standard-non-conformance` (stage 1), `mgmt:journey/organization-ontology-change` (stage 5).

## Specification

[`../specifications/pipeline-ontology-checks.feature`](../specifications/pipeline-ontology-checks.feature)

## Contract

[`../contracts/pipeline-ontology-checks.md`](../contracts/pipeline-ontology-checks.md) (draft). The release crosses to CI/CD practices & pipeline tooling on [`ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks`](../contracts/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md) (draft).

## Open questions

1. The route to Product Teams. Decided 7 December 2026 (Knowledge Engineering 3): both routes, the tools on "ontology validation tooling" to Catalog stewardship & change control and the packaged pipeline steps on "pipeline tooling, CI checks" to DevOps (Exceptions). This capability keeps only the CI/CD route; the direct route to Catalog stewardship & change control is carried by `tech:operation/ontology-coverage-measurement/publish-coverage-tooling`, `tech:operation/ontology-freshness-measurement/publish-freshness-tooling` and `tech:operation/ontology-consistency-checking/publish-consistency-checks` (decided 10 December 2026, open-register-2 `FINAL-SET.md` tech2-022).
2. How a failed check bears on a team's release decision. Decided 7 December 2026 (Knowledge Engineering 2): a finding the team weighs; the team sets whether it blocks its own pipeline; a non-conformance only where an approved standard requires the check (Exceptions).
3. The line between this capability (packaging the measurements as checks) and Ontology check integration (packaging checks as pipeline steps, AI-led and human-approved, in CI/CD practices & pipeline tooling) is not drawn beyond the graph descriptions. Needs agreement from `tech-delivery-practices-tooling`.
4. Whether the Product Team's Automated testing includes the pipeline ontology checks (`pt:catalog/contract/automated-testing`, open question 5). Product Development 8 places an adopted check among Delivery pipeline operation's checks in DevOps (Exceptions); whether Automated testing also includes it is still open. Needs agreement from `pt-product-development`.
5. How teams running a faulty check are warned. Decided 7 December 2026 (Experimentation & Innovation 4): by this subdomain, using the one register (Exceptions). Still open: no capability of Ontology quality & validation tooling carries the warning (`tech:journey/ontology-quality-tool-fault`, stage 3, gap).
6. Which checks guide 6 of the product-ontology guidelines (Proposed) expects at which moment (every change, every build, before a release) is a guideline, not a decision; which of them are packaged here is not recorded.
7. Whether a team's findings come back to the Technical Team. Decided 7 December 2026 (Knowledge Engineering 9): only when the team chooses to share them, on "ontology validation tooling" (Exceptions).
