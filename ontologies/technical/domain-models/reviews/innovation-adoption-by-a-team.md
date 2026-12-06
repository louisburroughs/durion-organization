---
id: tech:domain-model/review/innovation-adoption-by-a-team
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Adopting a packaged innovation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/innovation-adoption-by-a-team` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Is a packaged innovation that is not an architecture (a tool or method) demonstrated in Architecture demonstration, or only by Adoption support? The graph description says 'demonstrations of an architecture'; tech:journey/innovation-adoption-by-a-team uses the capability in stage 1 for any packaged innovation. | This capability's place in stage 1 of tech:journey/innovation-adoption-by-a-team, and the outcome of the first scenario of the specification. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | tech:subdomain/packaging-dissemination | tech:subdomain/reference-architectures-patterns | The packaged innovation to demonstrate, and a team's request to see it |
| `tech-architecture-standards-1` | tech:subdomain/reference-architectures-patterns | tech:subdomain/packaging-dissemination | The confirmed demonstration, for Adoption support to show to the asking team |
| `tech-architecture-standards-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/reference-architectures-patterns | A ready tools-development sandbox for a demonstration |
| `tech-architecture-standards-1` | tech:subdomain/reference-architectures-patterns | pt:subdomain/product-engineering | A demonstration shown to a Product Team; the existing row carries 'reference architectures', not demonstrations |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | Licence terms that attach to running third-party or open-source software in a demonstration in a tools-development sandbox | US federal (copyright) and the contract law of the states involved (not listed); Canada federal and provincial | statute and regulator guidance on software licensing; Business Support Legal advice note |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | Division of stage 1 work with Adoption support (proposed: build and confirm here; show and record there); needs agreement from tech-experimentation-innovation. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the Reference architect checks 'honestly demonstrates the value' against. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How long a confirmed demonstration stays available, and what happens to it when the item is withdrawn. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Which data may enter a tools-development sandbox for a demonstration (Business Support's security and privacy policies, not stated). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No cross-domain contract exists for the row 'Reference architectures & patterns / reference architectures / Out to the team'; it belongs with Reference architecture publication, not written here. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
