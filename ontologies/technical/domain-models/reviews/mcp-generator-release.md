---
id: tech:domain-model/review/mcp-generator-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing an MCP tool catalog generator

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mcp-generator-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Stage 3 of tech:journey/mcp-generator-release names Security policy incorporation for a check of a generator's permission mapping against Business Support's security policy, but the capability builds policies into proposed standards and checks no generator. Is the check a new capability (and in which subdomain: Technical standards, MCP tool generation or Business Support's Security policy & risk), is it done through an approved standard the generator must meet, or is the stage removed? Does release wait on it? | The journey's stage 3 (its capabilities, or its existence) and the outcome of tech:catalog/specification/mcp-tool-catalog-generation (precondition 4 of its contract) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | bss:subdomain/privacy-data-protection | tech:subdomain/technical-standards | Privacy requirements to build into proposed standards (graph description and context-map note say security and privacy policies; the only row into Technical standards carries security policies; Business Support's privacy requirements row goes to Product Teams only) |
| `tech-architecture-standards-1` | tech:subdomain/mcp-tool-generation | tech:subdomain/technical-standards | A generator version's permission mapping, for the check at stage 3 of tech:journey/mcp-generator-release (no row in section 1 of the Technical context map) |
| `tech-architecture-standards-1` | tech:subdomain/technical-standards | bss:subdomain/security-policy-risk | A mapped draft for Business Support's view that nothing was lost or altered (journeys name the Security risk architect at this stage; the row runs one way, into the Technical Team) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | Whether a security standard written in Security policy & risk binds teams before it is incorporated into a technical standard Standards approves: Business Support's policy says security policies bind every team as they are (bss:catalog/policy/security-policies-published-once-for-every-team, points 2 and 4); the Technical and Management domain maps say only approved standards bind. Already open in bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies, open question 1. Would change none of a journey's stages, an owner or a specification's outcome here; park in ontologies/management/domain-models/domain-map.md (Standards). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | Whether privacy requirements reach Technical standards on a row of their own, or with the security policies row (needs agreement from bss-data-management-security). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What happens to a proposal or approved standard when a security policy it incorporates is revised or retired. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether Business Support (Security risk architect, Privacy officer) confirms an incorporation, and on which row its view comes back. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No cross-domain contract exists for the row 'Technical standards / proposed ⇄ approved standards (Standards)'; it belongs with Standards proposal drafting, which submits the proposal, and was not written here. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
