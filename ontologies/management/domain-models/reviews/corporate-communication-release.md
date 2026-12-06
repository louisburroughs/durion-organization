---
id: mgmt:domain-model/review/corporate-communication-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing a corporate communication

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-communication-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Is a briefing to industry analysts or an industry group a corporate communication that a role holder approves at stage 3 (Corporate communications) and releases at stage 4 of mgmt:journey/corporate-communication-release, or is passing the disclosure gate and being given by a person enough? If approval is needed, whose? | The specification's outcome for industry-and-analyst-relations (a scenario on approval), and the journey's stages for an industry briefing (whether it passes through stages 3 and 4) |
| `mgmt-strategy-governance-1` | Do 'industry analysts' include financial or securities analysts who follow companies for investors, or do those relationships sit in Existing investor relations (Finance & Investor Relations)? | Where part of the capability sits (Strategy or Existing investor relations), and so its owner |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | external party: industry analysts & associations | Briefings given in the corporation's name (the only row runs into the team: market intelligence) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | external party: trade and industry groups | The corporation's participation (membership, representation, contributions); the context map names 'Industry analysts & associations' only as a source of market intelligence |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether any rule limits what a company, private or not, may tell analysts selectively (for example rules on selective disclosure), and whether it reaches industry analysts as well as securities analysts | US federal securities law and the states involved; Canada (provincial securities law) | Securities regulator guidance (SEC; Canadian Securities Administrators) |
| `mgmt-strategy-governance-1` | What competition law limits on information exchanged among competitors in a trade or industry group | US federal antitrust law; Canada federal competition law | Competition regulator guidance (FTC/DOJ; Competition Bureau Canada) |
| `mgmt-strategy-governance-1` | Whether membership dues or payments to analysts or industry groups have tax or reporting consequences for a Delaware corporation | US federal and Delaware; Canada | Tax authority guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Who decides to join or leave a trade or industry group, whether its cost falls under the limit for outside buying (limits not yet defined), and who represents the corporation in it | ontologies/management/domain-models/domain-map.md (open questions, Governance) |
| `mgmt-strategy-governance-1` | Who briefs on which topic beyond the graph's candidate split (CEO accountable, CTO technical briefings); a role question | ontologies/management/domain-models/domain-map.md (open questions, roles) |
| `mgmt-strategy-governance-1` | Boundary with Market intelligence gathering (its open question 6). Proposed: this capability holds the relationship and records what analysts give; Market intelligence gathering collects and interprets it | ontologies/management/domain-models/domain-map.md (open questions, Strategy) |
| `mgmt-strategy-governance-1` | The capability is part_of Strategy in the graph while the journey's home and its outward briefings sit with Brand & corporate communications; both are in the Strategy & Governance shared kernel, so no cross-domain link is affected | ontologies/management/domain-models/domain-map.md (open questions, Strategy & Governance) |
| `mgmt-strategy-governance-1` | Correcting or withdrawing a briefing already given; what the relationship record holds and how long it is kept | ontologies/management/domain-models/domain-map.md (open questions, Brand & corporate communications) |
| `mgmt-strategy-governance-1` | Licence terms of analyst and association material (shared with Market intelligence gathering, open question 8) | ontologies/management/domain-models/domain-map.md (open questions, Strategy) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
