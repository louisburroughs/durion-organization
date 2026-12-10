---
id: tech:catalog/capability/ontology-coverage-measurement
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/ontology-coverage-measurement]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; Ontology quality & validation tooling; purpose)
  - ontologies/technical/domain-models/context-map.md (Ontology engineering methods to Ontology quality & validation tooling, "quality criteria"; Product Teams, "ontology validation tooling")
  - ontologies/product-team/domain-models/context-map.md (Catalog stewardship & change control, "ontology validation tooling")
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/migration-method-development
  - tech:catalog/contract/technology-transfer-experiments
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 4, 9 and 12; Experimentation & Innovation 4 and 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053)
  - guidelines/product-ontology/06-quality.md
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-83, tech3-066)
---

# Ontology coverage measurement

Provides tooling that measures how much of a product's domain its ontology covers.

## Where it sits

Ontology quality & validation tooling subdomain, Knowledge Engineering domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The domain map gives the subdomain "Tooling that measures product ontologies' coverage, freshness and consistency". The graph relates the capability to the Product Team's Product Ontology domain for "running of the tooling on the product's ontology": the ontology measured is the Product Team's, and the team stays accountable for it.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`).
- Contributing: Ontology methodologist (`tech:role/ontology-methodologist`; "Definition of coverage against the domain model").
- When a Product Team runs the tooling on its own ontology, the journeys name its Catalog steward (`pt:role/catalog-steward`) (`pt:journey/pre-release-ontology-check`, stage 3; `pt:journey/rule-correctness-review`, stage 1).

## How it is done

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Estimating how much of a domain is covered needs AI comparison against sources, within set limits; counting entries is plain code." The limits are not recorded (Open questions, 3). *Proposed:* the Ontology quality toolsmith reviews an AI estimate after it is recorded, as the AI-autonomous mode implies; nothing waits on that review.

## Starts when

- An ontology is to be measured: in the Technical Team, while the tooling is developed in a tools-development sandbox (`tech:journey/ontology-quality-tool-release`, stage 2), to check that an application's ontology survived a trial transfer (`tech:journey/migration-method-development`, stage 4), as a first quality baseline for a new product ontology or to diagnose an ontology a team has asked for help with (`tech:journey/new-product-ontology-start`, stage 7; `tech:journey/ontology-coaching-engagement`, stage 2).
- A Product Team runs the tooling on its own ontology, before a release or to select rules for review (`pt:journey/pre-release-ontology-check`, stage 3; `pt:journey/rule-correctness-review`, stage 1).

## Ends when

A coverage measurement is recorded for the ontology, naming the coverage definition it was measured against (*Proposed:* "the coverage measurement"), or a validated version of the coverage tooling is offered to Product Teams to run themselves (Technical context map, row "ontology validation tooling").

## Exceptions

Settled by recorded decisions:

- Measuring changes nothing in the ontology measured, approves nothing and requires nothing of a team: each Product Team remains accountable for its own ontology, and adoption follows demonstrated value ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md)).
- The Technical Team measures only in its tools-development sandboxes and runs nothing in production ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **Results come back only by the team's choice.** A Product Team's results feed the Technical Team's practice assessment only when the team chooses to share them, on the row "ontology validation tooling" (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 9).
- **In the one register.** Coverage tooling is a component in the one register in Reusable frameworks & components; a team's adoption is shown by its own dependency record, and no team is asked to report (Knowledge Engineering 4).
- **After a release, with consistency.** Journeys that build or move an ontology measure coverage together with consistency after a release; in a product's technology transfer the check waits for the transfer to be released (Knowledge Engineering 12).
- **What a transfer is measured against, and what coverage states.** "Without losing its ontology" is measured against the product's catalog and graph before the transfer: the same concepts, rules and contracts, with their specifications still passing. Coverage states both domain coverage and guide 6 completeness. The Product Team runs the check; Technology portability & migration methods supplies tooling and helps on request (decided 7 December 2026, Technical survey decisions, Experimentation & Innovation 9).
- **What a transfer must preserve, and how it is checked** (policy content, draft: The Board, P-83 A, third open register, 10 December 2026, tech3-066). After a product's transfer is released, the transfer has preserved the ontology when three things hold: coverage measurement finds nothing covered before the transfer that is uncovered after it; consistency checking finds no new inconsistency; and every specification scenario that passed before still passes. Any loss is listed as a gap for the team's steward, and the check blocks nothing.
- **A fault in the tooling is warned about here.** A fault in coverage tooling goes to Ontology quality & validation tooling, which warns its adopters using the one register (Experimentation & Innovation 4); no capability of this subdomain yet carries the warning.

Not settled; each is an open question:

- (Decided 9 December 2026, `FINAL-SET.md` tech-053: the ontology measure applies only to a product's catalog and graph before the transfer; a trial or pattern on a sample application has no product catalog, so its result is marked "ontology check missing" and is not shown as preserving the ontology.)
- How domain coverage and guide 6 completeness are each computed: no coverage definition is written (Open questions, 1).
- A product's ontology or data is to enter a Technical Team sandbox: which data may enter a sandbox is not stated.

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).

## Used by

- `tech:journey/migration-method-development`, stage 4, "Check that the ontology survived the transfer".
- `tech:journey/ontology-quality-tool-release`, stage 2, "Development in the tools sandbox".
- `tech:journey/new-product-ontology-start`, stage 7, "First quality baseline".
- `tech:journey/ontology-coaching-engagement`, stage 2, "Diagnosis with the quality measurements".
- `tech:journey/ontology-practice-assessment`, stage 1, "Gathering of quality measurements".
- `pt:journey/pre-release-ontology-check`, stage 3, "Freshness and coverage check".
- `pt:journey/rule-correctness-review`, stage 1, "Selection of rules to review".

## Specification

[`../specifications/ontology-coverage-measurement.feature`](../specifications/ontology-coverage-measurement.feature)

## Contract

[`../contracts/ontology-coverage-measurement.md`](../contracts/ontology-coverage-measurement.md) (draft). The tooling crosses to Product Teams on [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](../contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (draft).

## Open questions

1. What "coverage" means and what it is measured against. The graph says "how much of a product's domain its ontology covers", with the Ontology methodologist defining coverage "against the domain model"; guide 6 of the product-ontology guidelines (Proposed) defines coverage as whether capabilities have specifications, contracts, catalog rules and tests, and API operations documentation and permission entries. Decided 7 December 2026 (Experimentation & Innovation 9): coverage states both. Still open: no coverage definition is written for either.
2. What "without losing its ontology" is measured against in a technology transfer. Decided 7 December 2026 (Experimentation & Innovation 9): the product's catalog and graph before the transfer, the same concepts, rules and contracts with their specifications still passing; the Product Team runs the check. Decided 9 December 2026 (`FINAL-SET.md` tech-053): the measure applies only to a product's catalog and graph before the transfer; a trial transfer in `tech:journey/migration-method-development` (stage 4) or a pattern on a sample application has no product catalog, so its result is marked "ontology check missing" and is not shown as preserving the ontology. Decided 10 December 2026 (open register 2, tech2-041): where a catalog exists, this capability and Ontology consistency checking run the ontology check in a Technical Team trial or pattern, as at stage 4 of `tech:journey/migration-method-development`; which role runs it is a role question, parked. Decided 10 December 2026 (third open register, P-83 A, policy content, draft): what the check must show (nothing covered before is uncovered after, no new inconsistency, every passing scenario still passes; losses listed as gaps, nothing blocked; Exceptions).
3. The "set limits" within which AI compares an ontology against its sources (graph mode reason) are not recorded, nor which sources it compares against.
4. Whether a Product Team's results reach the Technical Team. Decided 7 December 2026 (Knowledge Engineering 9): only when the team chooses to share them, on "ontology validation tooling" (Exceptions).
5. Two hand-overs in the migration journey have no context-map row: the ontology of a trial transfer from Technology transfer experiments (Experimentation & Innovation) and the measurement back to Technology portability & migration methods. The only rows for this subdomain run from Ontology engineering methods ("quality criteria"), to CI/CD practices & pipeline tooling ("ontology checks") and out to Product Teams.
6. What follows when the Ontology quality toolsmith finds an AI estimate wrong at the review afterwards is not recorded.
7. Whether coverage tooling is listed in the one register. Decided 7 December 2026 (Knowledge Engineering 4): yes, as a component in Reusable frameworks & components; adoption is shown by the team's own dependency record (Exceptions).
8. Whether a product ontology's RAG may hold personal data (practitioner interview records, for example) that a measurement would read is not recorded.
