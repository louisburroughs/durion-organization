---
id: pt:domain-model/review/pre-release-ontology-check
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Checking the ontology before a release

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/pre-release-ontology-check` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Is there a link from Customer support to Catalog stewardship & change control carrying unanswered recurring questions (and suspected catalog errors) into competency testing, or does Support issue pattern capture leave stage 5 of the pre-release check? | The stages of pt:journey/pre-release-ontology-check (whether Support issue pattern capture stays in stage 5) and the outcome of the unanswered-question scenarios in both this specification and Bundle indexing and competency testing's. |
| `tech-delivery-practices-tooling-1` | Does a rejection by the documentation and permissions checks stop the team's pipeline or release, or is it a finding the team weighs in its release decision? | The outcome of stage 6 of pt:journey/pre-release-ontology-check, and whether this capability precedes or is required by Release planning and rollback; a specification scenario would be added (same question as raised for Pipeline ontology checks). |
| `tech-delivery-practices-tooling-1` | What does "stale" documentation or a stale permission entry mean: out of step with the implementation, the capability contract, the OpenAPI document (for a permissions entry), or the deployed API version? | A specification's outcome: no staleness scenario can be written until it is defined, though the domain map names staleness in the subdomain's responsibility. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/catalog-stewardship-change-control | Recurring customer questions support could not answer from the approved catalog, for competency testing before a release (pre-release check, stage 5) |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/catalog-stewardship-change-control | A suspected catalog error seen in support patterns (Correcting a wrong catalog entry, stage 1) |
| `tech-delivery-practices-tooling-1` | Product Team running the checks (DevOps / Contracts & MCP tool catalog) | mgmt:subdomain/standards | A team's documentation and permissions check result as a shortfall against an approved standard (already open as mgmt.undecided.shortfall-report-link-not-agreed) |
| `tech-delivery-practices-tooling-1` | Product Team running the checks | tech:subdomain/ci-cd-practices-pipeline-tooling | A team's check results or reports of a faulty check, back to the Technical Team; the row "pipeline tooling, CI checks" runs one way |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether and how customer contacts' personal data in support requests may be used to record patterns and to draft competency questions (purpose limitation, notice, retention). | US federal and the US states involved (not listed); Canada federal and provincial | Regulator guidance or statute text on consumer and customer personal data use |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | The Technical domain map states that CI/CD practices & pipeline tooling provides checks that 'reject missing or stale documentation and permissions', while the Product Team catalog (pt:catalog/contract/api-documentation, pt:catalog/contract/mcp-catalog-generation; pt.undecided.ci-rejection-of-stale-documentation) treats pipeline rejection as undecided under guidelines rule 14 (Proposed). This run reads them as compatible (the check gives a rejection result; whether it stops the team's pipeline or release is undecided), which would change none of a journey's stages, a capability's owner or a specification's outcome if agreed; park in ontologies/technical/domain-models/domain-map.md. Needs agreement from pt-product-ontology. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Which role reviews recorded patterns after the effect, and when (mode reason names none; Customer insight steward proposed). | ontologies/management/domain-models/domain-map.md (roles) |
| `pt-customer-experience-1` | The form of recorded patterns the Customer insight steward agrees; what counts as recurring. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether pattern capture replaces or adds to Support request handling's hand-over of questions and complaints (its guarantee 6). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How long support issue patterns are kept; whether a pattern may name a customer contact. | ontologies/business-support/domain-models/domain-map.md (Records management & retention; Privacy & data protection) |
| `pt-customer-experience-1` | Education content author, Catalog steward and Domain modeler are named in this capability's journey stages with no graph edge to it. | ontologies/management/domain-models/domain-map.md (roles) |
| `tech-delivery-practices-tooling-1` | Whether a documentation and permissions check may be made mandatory in Product Team pipelines or is offered only (tech:journey/documentation-and-permissions-check-rollout, stage 4 gap); already raised by the standards-check-definition run. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What makes a release of the checks available to teams, and whether a sandbox trial on real product repositories must come first. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether guide 5's Established documentation rules can stand as the definition a check tests, or a check waits for a standard approved in Standards. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Proposed split inside Delivery Practices & Tooling: rejection of missing or out-of-step documentation and permissions sits in this capability (as the domain map words the subdomain), while Permissions file tooling and OpenAPI specification generation report and reject nothing; answers their open questions 4 and 3 if agreed. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The cross-domain contract tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks lists only the dependency watch tooling in Exposed; a row for 'A release of the documentation and permissions checks' and this capability in its graph_nodes should be added (its open question 1 allows it). Not edited here because another run wrote it; the event tech:event/documentation-and-permissions-checks/checks-available refers to it. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The cross-domain contract technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks names 'none written yet' for the CI/CD side; its Links can now point to tech:catalog/contract/documentation-and-permissions-checks. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Pipeline tooling engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
