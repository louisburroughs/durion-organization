---
id: bss:domain-model/review/purchase-advice
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Advising a team on a purchase

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/purchase-advice` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-procurement-vendors-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-procurement-vendors-1` | What is a like-for-like comparison made of: which elements of a quote are compared, and are the team's purchase requirements the basis? No template is written. | The outcome of the first scenario of the specification, and whether quote-comparison requires purchase-requirements-definition (stage 2) instead of merely following it |
| `bss-procurement-vendors-1` | What is done with a quote that cannot be put on the same basis as the others, or leaves out what the others state? | A scenario in the specification (shown as it is, left out, or returned to the team to query the vendor) |
| `bss-procurement-vendors-1` | Does the comparison show each quote against the team's budget and the outside-buying limits, or is that left to budget and limit guidance at stage 5? | The order of stages 5 and 6 of bss:journey/purchase-advice (a requires edge on budget-and-limit-guidance) and a scenario |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-procurement-vendors-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/sourcing-purchasing | The team's request for a comparison, its vendors' quotes and its purchase requirements (the row 'sourcing and vendor advice' is one-way, out to the team) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-procurement-vendors-1` | Whether sharing or comparing competing vendors' quotes, or passing one vendor's prices on, raises competition-law or confidentiality duties for the buyer | United States: federal and the states involved (not listed) | Federal regulator guidance and state law; a research note in the Business Support RAG |
| `bss-procurement-vendors-1` | Where Canadian law differs on the confidentiality of a vendor's quote and on competition rules for buyers | Canada: federal and the provinces involved (not listed) | Federal regulator guidance and provincial law; a research note in the Business Support RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-procurement-vendors-1` | What a vendor's quote may hold (personal data, confidential terms), who may see it, and where and for how long quotes and comparisons are kept; needs agreement from bss-data-management-security | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | The team's request and quotes travel against the one-way row 'sourcing and vendor advice' | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What passes to Vendor management advice as compared quotes over the row 'vendors chosen', and when | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What the Sourcing advisor samples afterwards and what follows when a comparison is found wrong | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Which teams may ask for a quote comparison (Business Support's own buying, the Technical Team, the Management Team) | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether quotes are compared before or after the Technical Team's build-or-buy decision for a technical component (journey stage 3 gap); needs agreement from tech-architecture-standards | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | The cross-domain contract for 'sourcing and vendor advice' still marks quote comparison as Open in its Exposed table; it can now be filled from this capability's contract (not edited in this run) | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | The service level for a quote comparison and where the template is published | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
