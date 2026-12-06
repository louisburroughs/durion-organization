---
id: mgmt:domain-model/review/emergency-communications
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Communicating during a declared emergency

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/emergency-communications` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Is an answer to a journalist a corporate communication that needs a role holder's approval before it is given (as Corporate communications' guarantee 1), or is passing the disclosure gate and being given by a person enough? If approval is needed, by whom? | The specification's outcome for mgmt:capability/media-relations (whether 'given by a person after the gate' suffices), and possibly an approval stage in mgmt:journey/media-enquiry |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | pt:subdomain/marketing | A media enquiry about a product brand, referred to the Product Team (mgmt:journey/media-enquiry stage 2; graph relates_to 'publicity for its own product brand') |
| `mgmt-strategy-governance-1` | external party: journalists | mgmt:subdomain/brand-corporate-communications | Media enquiries in; answers out. No external-party row names journalists or the press in the Management context map |
| `mgmt-strategy-governance-1` | any team (a member approached directly) | mgmt:subdomain/brand-corporate-communications | A media enquiry passed on by a team member (journey gap, mgmt:journey/media-enquiry stage 1) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether any rule limits what a company with investors may say to the press (for example selective disclosure of material information), and how it would apply to a privately held Delaware corporation | US federal; Delaware | Securities regulator guidance (SEC) or statute |
| `mgmt-strategy-governance-1` | Same point for a company with Canadian investors or customers | Canada (federal and provincial securities regulators) | Securities regulator guidance (CSA) |
| `mgmt-strategy-governance-1` | How long a journalist's contact details may be kept in the enquiry record, and on what basis | US states involved (not listed); Canada (PIPEDA) | Privacy statute or regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | None found with pt-go-to-market's side: the Product Team domain map keeps the team's own positioning and campaigns (Marketing), consistent with product-brand enquiries being referred, but the Product Team context map has no row receiving a referred enquiry (needs agreement from pt-go-to-market). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Who is the spokesperson for which enquiry and who assigns one; the graph's CEO/CTO split is a candidate. A role question. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Journalists or the press as an external party have no context-map row; an anti-corruption layer would be needed. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Whether Media relations, named at stage 4 of mgmt:journey/corporate-communication-release, carries released corporate communications to the press or only answers enquiries. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | No edge between Media relations and Corporate communications or Regulator relationship management, which share stage 5 of mgmt:journey/emergency-communications; whether they run in parallel is not stated. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Correcting an answer already given; what the enquiry record holds and how long it is kept. | ontologies/management/domain-models/domain-map.md (open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
