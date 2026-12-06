---
id: bss:domain-model/review/data-quality-issue
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving a business data quality problem

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/data-quality-issue` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Can a data quality expectation approved in Data governance & stewardship bind a Product Team (the graph's mode reason says expectations 'bind the data's owners'), when CLAUDE.md lists only Management-approved standards, Business Support's security and privacy policies and legal and financial obligations as constraints a team must accept? Or are expectations agreed with the owner, or published as advice? | A specification's outcome (scenario 1 would say the expectation binds the owner; a new scenario on an owner who does not meet it) and possibly the capability's mode reason |
| `bss-data-management-security-1` | What follows when the data's owner does not fix a quality problem at source: nothing (the problem stays open and is reported back), facilitation, or escalation? | A journey's stages (a stage after stage 4) and a specification's outcome |
| `bss-data-management-security-1` | Where is a quality problem in corporate business data held by Management Team subdomains (finance, people) fixed? The stage 4 gap says no capability there names it. | A journey's stages (stage 4 has no Management Team capability) and possibly a capability's owner |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | pt:subdomain/business-analytics | bss:subdomain/data-governance-stewardship | A data quality problem found while preparing data (stage 1); already reported by pt-go-to-market-1 |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | Product Team subdomains holding the data (open: pt:subdomain/catalog-stewardship-change-control, Product Development) | The approved assessment of a quality problem, put to the data's owner to fix at source (stage 3 to 4) |
| `bss-data-management-security-1` | Product Team subdomains holding the data (open) | bss:subdomain/data-governance-stewardship | The owner's report that the problem is fixed at source (stage 4 to 5) |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | open (users of the data) | Notice to users of the data that a problem existed and has been fixed (stage 5) |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | Management Team subdomains holding corporate business data (finance, people) | A quality problem in corporate business data, for fixing at source (stage 4 gap) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law requires a business to keep business or customer data accurate, or to tell anyone when data it holds was inaccurate | US federal and the states involved (not listed); Canada (federal) | Regulator guidance on data accuracy (for example the Office of the Privacy Commissioner of Canada on the accuracy principle; US state privacy regulators) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Graph mode reason of bss:capability/data-quality-management ('a role approves expectations that bind the data's owners') against the context-map design rule in CLAUDE.md that the only constraints a Product Team must accept as they are are Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations. Would change a specification's outcome; raised for the steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | Who the users of the data are and how they are told at stage 5 (from the data catalog, by the owner, or by Data governance & stewardship). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What a quality expectation consists of and what starts one; no threshold recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | How a problem that looks like a security breach leaves this journey for Security operations & incident response. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether evidence of a quality problem holds personal data (treated as personal data on a cautious reading in the tool design); review with Privacy & data protection. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Context-map rows for the quality problem in, the assessment out, the fix report back and the notice to users (Product Teams, Technical Team, Management Team). | ontologies/business-support/domain-models/context-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
