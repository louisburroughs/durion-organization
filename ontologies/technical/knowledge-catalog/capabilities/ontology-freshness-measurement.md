---
id: tech:catalog/capability/ontology-freshness-measurement
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/ontology-freshness-measurement]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; Ontology quality & validation tooling; purpose; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (Ontology engineering methods to Ontology quality & validation tooling, "quality criteria"; Product Teams, "ontology validation tooling")
  - ontologies/product-team/domain-models/context-map.md (Catalog stewardship & change control, "ontology validation tooling")
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/06-quality.md
  - guidelines/product-ontology/08-how-to-build.md
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/ontology-coverage-measurement
  - pt:catalog/capability/rag-source-curation
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 4 and 9)
---

# Ontology freshness measurement

Provides tooling that detects stale ontology content against its sources (graph description, meaning unchanged).

## Where it sits

Ontology quality & validation tooling subdomain, Knowledge Engineering domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The domain map gives the subdomain "Tooling that measures product ontologies' coverage, freshness and consistency". The graph relates the capability to the Product Team's Catalog stewardship & change control subdomain for "action on stale entries": the tooling finds stale content, and acting on it stays with the Product Team, which remains accountable for its ontology.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`). The graph names no contributing role.
- In the journeys: the Sandbox steward (`tech:role/sandbox-steward`) beside it while the tooling is developed (`tech:journey/ontology-quality-tool-release`, stage 2); the Catalog steward (`pt:role/catalog-steward`) and the Practitioner researcher (`pt:role/practitioner-researcher`) when a Product Team runs it on its own ontology (`pt:journey/pre-release-ontology-check`, stage 3; `pt:journey/rag-source-lifecycle`, stage 5; `pt:journey/rule-correctness-review`, stage 1).

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: "Comparing ontology entries with their sources' dates and versions is a programmable check needing no judgement." The same ontology and sources give the same result; no AI estimate and no approval is part of a measurement.

## Starts when

- In the Technical Team: the tooling is developed in a tools-development sandbox (`tech:journey/ontology-quality-tool-release`, stage 2, "Development in the tools sandbox"), or an ontology is measured to diagnose it for a team that asked for help (`tech:journey/ontology-coaching-engagement`, stage 2), or quality measurements are gathered to assess the practice (`tech:journey/ontology-practice-assessment`, stage 1).
- In a Product Team, running the tooling on its own ontology: a release is being prepared or a scheduled freshness check is due (`pt:journey/pre-release-ontology-check`, trigger and stage 3); a RAG source comes up for periodic review of its currency (`pt:journey/rag-source-lifecycle`, stage 5); rules are selected for review (`pt:journey/rule-correctness-review`, stage 1).

## Ends when

A freshness report is given for the ontology measured (*Proposed:* "the freshness report"): for each entry or source checked, whether its review date has passed, whether a source it rests on has changed since, or that it has no review date. Or a validated version of the freshness tooling is offered to Product Teams to run themselves (Technical context map, row "ontology validation tooling").

## Exceptions

Settled by guidelines or recorded decisions:

- Stale means "check again", not "false" (guide 8, Freshness, `stale_after`; Proposed). A finding marks nothing as wrong and changes no entry; action on a stale entry sits in the Product Team's Catalog stewardship & change control (graph, "action on stale entries"; [policy](../policies/product-teams-stay-accountable-for-their-ontologies.md)).
- No review date is invented: "Set `stale_after` where a review date is known; don't invent one" (guide 8, Proposed). An entry with no review date is reported as having none.
- The Technical Team measures only in its tools-development sandboxes and runs nothing in production ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- Freshness tooling is offered, never imposed: each team runs it by its own choice, and the offer is not an approval gate (Technical context map, "Open host service"; context-map design rules).
- **A stale entry at release is a finding.** The Product Team weighs it and sets whether it blocks its own pipeline; it is a non-conformance only where an approved standard requires the check (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 2).
- **Results come back only by the team's choice.** A team's results feed the Technical Team's practice assessment only when the team chooses to share them, on the row "ontology validation tooling" (Knowledge Engineering 9).
- **In the one register.** Freshness tooling is a component in the one register in Reusable frameworks & components; a team's adoption is shown by its own dependency record, and no team is asked to report (Knowledge Engineering 4).

Not settled; each is an open question:

- What counts as stale beyond a passed review date or a changed source, and what freshness criteria Ontology engineering methods sets (Open questions, 1).
- How often a source is reviewed, and whether this tooling sets the period (`pt:catalog/capability/rag-source-curation`, open question 3) (Open questions, 3).
- A source's date or version cannot be read (Open questions, 4).
- A product's ontology or data is to enter a Technical Team sandbox: which data may enter a sandbox is not stated.

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Guide 6, Measures, Freshness ("when was each RAG source last reviewed? Does the tool catalog match the deployed API version?") and guide 8, `stale_after` and step "Review on schedule": product-ontology guidelines, Proposed; quality measures, not catalog rules.

## Used by

- `tech:journey/ontology-quality-tool-release`, stage 2, "Development in the tools sandbox" (written for this journey).
- `tech:journey/ontology-coaching-engagement`, stage 2, "Diagnosis with the quality measurements".
- `tech:journey/ontology-practice-assessment`, stage 1, "Gathering of quality measurements".
- `pt:journey/pre-release-ontology-check`, stage 3, "Freshness and coverage check".
- `pt:journey/rag-source-lifecycle`, stage 5, "Periodic review of currency".
- `pt:journey/rule-correctness-review`, stage 1, "Selection of rules to review".

The other journeys were read for the capability's general behaviour only.

## Specification

[`../specifications/ontology-freshness-measurement.feature`](../specifications/ontology-freshness-measurement.feature)

## Contract

[`../contracts/ontology-freshness-measurement.md`](../contracts/ontology-freshness-measurement.md) (draft). The tooling crosses to Product Teams on [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](../contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (draft).

## Open questions

1. What the freshness criteria are. The row "quality criteria" carries them from Ontology engineering methods, and none are written (`tech:catalog/contract/knowledge-graph-and-catalog-method`, precondition 4). Guide 6 and guide 8 (both Proposed) give a source's last review, the tool catalog against the deployed API version, and `stale_after`; which of these the tooling measures is not decided.
2. What follows when an accepted entry is past its review date at release. Decided 7 December 2026 (Knowledge Engineering 2): a finding the team weighs; the team sets whether it blocks its own pipeline (Exceptions).
3. How often a source or entry is reviewed, and whether the freshness tooling sets the period or only reads dates a team has set (`pt:catalog/capability/rag-source-curation`, open question 3). Guide 8 says not to invent a review date.
4. What the report says when a source's date or version cannot be read (a source outside the ontology, or one without a recorded date). *Proposed:* "not determined", never "fresh".
5. Whether a Product Team's results reach the Technical Team. Decided 7 December 2026 (Knowledge Engineering 9): only when the team chooses to share them, on "ontology validation tooling" (Exceptions).
6. Whether checking the tool catalog against the deployed API version (guide 6, Freshness) sits here or with Documentation and permissions checks and the MCP catalog refresh in CI/CD practices & pipeline tooling (Delivery Practices & Tooling). Needs agreement from `tech-delivery-practices-tooling`.
7. How the tooling reaches Cross-context validation (stage 3): no context-map row runs from Ontology quality & validation tooling to Generalization & validation (also `tech:catalog/contract/cross-context-validation`, open question 7).
8. In which fields a product ontology records review dates and source versions. `stale_after` is a Proposed field (guide 8); this repository's catalogs carry none yet.
9. Whether freshness tooling is listed in the one register. Decided 7 December 2026 (Knowledge Engineering 4): yes, as a component in Reusable frameworks & components; adoption is shown by the team's own dependency record (Exceptions).
