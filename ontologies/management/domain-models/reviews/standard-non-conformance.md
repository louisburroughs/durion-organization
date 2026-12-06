---
id: mgmt:domain-model/review/standard-non-conformance
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a shortfall against an approved standard

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/standard-non-conformance` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Must the Management Team's Standards subdomain also confirm that a check definition means what it approved, or does the Standards proposer's confirmation suffice? The graph makes the Standards proposer accountable; tech:journey/documentation-and-permissions-check-rollout stage 1 also names the Standards steward and Standards publication and versioning. | the specification's outcome (who confirms a definition) and possibly the capability's owner |
| `tech-architecture-standards-1` | May a check for an approved standard be made mandatory in Product Team pipelines, or is it offered only (gap in tech:journey/documentation-and-permissions-check-rollout stage 4)? | the specification's outcome and the stages of mgmt:journey/standard-non-conformance (whether stage 1 detection by pipeline check happens in every team) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | mgmt:subdomain/standards | A shortfall against an approved standard found by a pipeline check (the check runs in a Product Team's pipeline, so the finding is first the team's); no row carries it (also mgmt.undecided.shortfall-report-link-not-agreed). |
| `tech-architecture-standards-1` | tech:subdomain/technical-standards | bss:subdomain/security-policy-risk | Check definitions used for monitoring adherence to security policy (bss:journey/security-policy-lifecycle, stage 6); no row carries anything from Technical standards to Business Support. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | Technical context map row 'Technical standards / API documentation & contract tooling / API documentation standards' (ontologies/technical/domain-models/context-map.md) against the graph capability tech:capability/api-documentation-standards in API documentation & contract tooling ('Maintain the Swagger/OpenAPI documentation standards'): both sides appear to own API documentation standards. Within one team; would change a capability's owner; for tech-delivery-practices-tooling and tech-architecture-standards to settle. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | Which side owns the meaning of the API documentation standards: the row 'Technical standards / API documentation & contract tooling / API documentation standards' runs from Technical standards, but tech:capability/api-documentation-standards, which maintains them, sits in API documentation & contract tooling. No cross-domain contract was written for that row. Needs agreement from tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the 'standards checks' row, whose reason names documentation and permissions only, also carries checks for the AI agent and backup and recovery requirements the graph description names. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether anything comes back from CI/CD practices & pipeline tooling (what it can test, or that a definition cannot be implemented). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How a retired standard's check definition is removed (mgmt:journey/standard-retirement stage 7) and what counts as a new version of a standard (mgmt.undecided.standard-version-and-transition-rules). | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a check definition holds (its form). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The rule 'only approved standards bind teams' has no catalog policy; which team's catalog should hold it is not decided. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
