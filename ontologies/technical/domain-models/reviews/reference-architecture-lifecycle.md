---
id: tech:domain-model/review/reference-architecture-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reference architecture from proven pattern to retirement

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/reference-architecture-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Must a reference architecture have an approved observability pattern and a confirmed demonstration before it is published? The entry reads the candidate journey outcome, the context-map row's 'Architectures include how to observe them' and the domain map as saying yes; no decision states it. | The outcome of the third scenario of tech:catalog/specification/reference-architecture-publication, and the requires edges to Observability pattern design and Architecture demonstration. |
| `tech-architecture-standards-1` | Does withdrawing a superseded reference architecture and telling the teams that adopted it belong to Reference architecture publication, or to a new capability? (gap on stage 6 of tech:journey/reference-architecture-lifecycle) | The journey's stage 6 (which capability fills it). |
| `tech-architecture-standards-1` | Is the Observability tooling engineer's view needed before the Reference architect approves an observability pattern? The role is on stage 3 but has no graph edge to Observability pattern design. | Who approves in the first scenario of tech:catalog/specification/observability-pattern-design, and the roles on stage 3. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/reference-architectures-patterns | That a team adopted a published reference architecture (needed to tell adopting teams when one is retired) |
| `tech-architecture-standards-1` | tech:subdomain/reliability-observability-practices | tech:subdomain/reference-architectures-patterns | A team's monitoring need where no observability pattern has been described (tech:journey/monitoring-tooling-lifecycle trigger) |
| `tech-architecture-standards-1` | tech:subdomain/reference-architectures-patterns | tech:subdomain/reusable-frameworks-components | A published reference architecture to be entered as a recommendation in the one register, if it is one (same domain, shared kernel; no row needed if it is decided to be one) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | What telemetry from a running product may capture about customers and users, and with what notice or consent | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on privacy and electronic monitoring (for example the FTC; the Office of the Privacy Commissioner of Canada) |
| `tech-architecture-standards-1` | Accessibility requirements for the front-end layers a reference architecture describes | US federal and the states involved (not listed); Canada federal and provincial | Statute and regulator guidance on digital accessibility |
| `tech-architecture-standards-1` | Licence terms of third-party and open-source components a reference architecture names | US federal copyright law and the contract law of the states involved (not listed); Canada federal and provincial | Licence texts and legal guidance on open-source licence obligations |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | What an observability pattern contains, and what 'workable for a team that runs it' is checked against. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What counts as proven for a reference architecture, and whether a demonstration in a tools-development sandbox is enough (same question as for the pattern catalog). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a published reference architecture contains (layers, shared components, design system elements). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a published reference architecture is a recommendation the one register holds. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a reference architecture must draw on catalogued patterns, and whether one can be proposed as a standard (only 'proven patterns' reach Technical standards). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The Technical context map records no coupling pattern for Architecture & Standards to Product Teams. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Personal data a pattern may tell a team to capture, and which Business Support security and privacy policy applies; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
