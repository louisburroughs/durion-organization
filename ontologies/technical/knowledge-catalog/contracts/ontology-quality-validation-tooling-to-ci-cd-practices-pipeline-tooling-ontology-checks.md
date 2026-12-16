---
id: tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ontology-quality-validation-tooling
  to: tech:subdomain/ci-cd-practices-pipeline-tooling
  carries: "ontology checks"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/ontology-quality-validation-tooling, tech:subdomain/ci-cd-practices-pipeline-tooling]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/pipeline-ontology-checks
  - tech:catalog/specification/pipeline-ontology-checks
  - tech:catalog/contract/pipeline-ontology-checks
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2 and 3)
  - tech:catalog/capability/ontology-check-integration
  - tech:catalog/contract/ontology-check-integration
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
---

# Ontology quality & validation tooling to CI/CD practices & pipeline tooling, ontology checks: cross-domain contract

Promises CI/CD practices & pipeline tooling releases of ontology checks built only from validated measurements, each saying what it tests, for it to package as pipeline steps that Product Teams run in their own pipelines. Both sides are in the Technical Team, in different domains.

## Context-map link realized

- Technical Team context map, section 1, subdomain connections: "Ontology quality & validation tooling | CI/CD practices & pipeline tooling | ontology checks | Ontology checks run in pipelines" (`ontologies/technical/domain-models/context-map.md`).
- Domain coupling, between domains: "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier | Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling."

The link is inside one team, so only the Technical map shows it.

## Owner

Ontology quality & validation tooling (Technical Team, Knowledge Engineering) owns the meaning of the ontology checks: what each check tests. CI/CD practices & pipeline tooling (Technical Team, Delivery Practices & Tooling) is its customer and owns how the checks become pipeline steps (`tech:capability/ontology-check-integration`; contract [`ontology-check-integration.md`](ontology-check-integration.md)). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/pipeline-ontology-checks`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A release of the pipeline ontology checks | The checks, packaged from validated coverage, freshness or consistency measurements, with what each tests | no | Once every measurement in it has been validated on more than one ontology (capability contract, precondition 1 and guarantees 1 and 2) |
| *Proposed.* That no release is available yet | That nothing has been made available | no | On asking |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as flowing back on this row | The row runs one way | no | Open: whether CI/CD practices & pipeline tooling reports packaging faults or which teams run the steps (open question 3) |

## Permitted interactions

Kind of interface: **customer–supplier** inside the Technical Team (Technical context map, domain coupling). Not an approval gate on any Product Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Ontology quality & validation tooling | Make a release available; say what each check tests | Run a team's pipeline; package the checks as pipeline steps (Ontology check integration's work); require a team to run the checks; approve or block a team's release (capability contract, guarantees 2 to 4) |
| CI/CD practices & pipeline tooling | Package a release as pipeline steps and offer them, once a Pipeline tooling engineer other than the builder has approved them, to Product Teams' DevOps on "pipeline tooling, CI checks and release practice" (Knowledge Engineering 3; Delivery Practices & Tooling 4) | Change what a check tests; make a failed check stop a team's pipeline (the team sets that; Knowledge Engineering 2); run the steps in a team's pipeline or in production (Technical domain map, scope decisions). *Proposed:* Open: whether it may package a measurement this subdomain has not released (open question 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Pipeline ontology checks | Technical Team | In the glossary (draft) |
| *Proposed.* Ontology check findings | Technical Team | In the glossary (draft) |
| Ontology validation tooling | Technical Team | In the glossary (draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A release is asked for, or what it tests, before one has been made available | `tech.not-ready.pipeline-ontology-checks-not-published` | Waits for, or asks for, a release |
| A measurement is to be packaged before it has been validated on more than one ontology | `tech.not-ready.ontology-measurement-not-validated` | Packages nothing of it |
| Ontology quality & validation tooling is asked through this link to run a team's pipeline, approve or block a release, or require a team to run the checks | `tech.declined.outside-pipeline-ontology-checks` | The Product Team decides; only an approved standard binds a team |

## Links

- Capability contracts on each side: [`pipeline-ontology-checks.md`](pipeline-ontology-checks.md). CI/CD side: [`ontology-check-integration.md`](ontology-check-integration.md).
- Specifications: [`../specifications/pipeline-ontology-checks.feature`](../specifications/pipeline-ontology-checks.feature)
- Rules: [`../policies/product-teams-stay-accountable-for-their-ontologies.md`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling ("Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling."); scope decisions "DevOps, CI/CD & reliability" and "Production operations".

## Open questions

1. Settled 7 December 2026 (Knowledge Engineering 3): both routes are intended. The packaged pipeline steps go on "pipeline tooling, CI checks" to DevOps; the tools go on "ontology validation tooling" to Catalog stewardship & change control.
2. The line between packaging the measurements as checks (here) and packaging checks as pipeline steps (Ontology check integration). Needs agreement from `tech-delivery-practices-tooling`.
3. Whether anything comes back: packaging faults, or which teams run the steps.
