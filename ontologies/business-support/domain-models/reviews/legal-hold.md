---
id: bss:domain-model/review/legal-hold
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Placing and lifting a legal hold

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/legal-hold` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Should bss:journey/legal-hold use Legal hold requests at stage 6 as well? The stage names the Legal hold requester and the capability's description includes asking for the hold to be lifted, but the graph links only Legal hold handling there. | the journey's stages (a capability added to stage 6) |
| `bss-legal-1` | May the Legal domain ask for the lifting of a hold Disputes & claims or Compliance requested, and may only a hold's requester ask for its lifting? | a specification's outcome (scenario on lifting; currently raised as bss.undecided.lifting-hold-placed-by-another-requester) |
| `bss-legal-1` | When the third-party expert service cannot deliver, may the Legal hold requester request a hold without its view? | a specification's outcome (scenario 'What a hold must cover is the outside service's judgement, approved before the request goes') |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | bss:subdomain/data-governance-stewardship | bss:subdomain/regulatory-compliance-advisory | The data catalog (where records are held), needed to work out which records, systems and people a hold must cover |
| `bss-legal-1` | bss:subdomain/privacy-data-protection | bss:subdomain/regulatory-compliance-advisory | The personal data inventory, needed to work out which people's records a hold must cover |
| `bss-legal-1` | bss:subdomain/records-management-retention | bss:subdomain/regulatory-compliance-advisory | Word back that a Legal domain hold was placed, set narrower or wider than asked, or lifted |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | external party: third-party legal expert service | The hold scope question and the service's view back; the context map names External law firms (specialist advice), not the service |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | When a duty to preserve records for a dispute, claim, inquiry or audit arises, what it covers, and what follows a failure to preserve | US federal and the states involved (not listed); Delaware for the entity; then Canada (federal and provinces) | Federal Rules of Civil Procedure (Rule 37(e)) and state rules of civil procedure via Cornell LII; Canadian rules of court and The Sedona Canada Principles (candidate for the allow-list) |
| `bss-legal-1` | Whether what passes between the Legal domain, a role that is not a lawyer and the third-party legal expert service about a hold is protected from disclosure | US federal and the states involved; then Canada | Federal Rules of Evidence 502 and state privilege rules via Cornell LII; ABA guidance (americanbar.org); Canadian solicitor-client privilege case law |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | Which side writes the cross-domain contract for the 'Legal hold requests' rows (requester or Records management & retention); written here on the requester side, following the Management Team's tax contract (legal hold handling contract open question 7). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the context-map row 'Legal hold requests' also carries the request to lift; the event hold-lifting-requested was defined on the strength of the graph description. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What a legal hold request must contain and what it may record about a person; needs a privacy requirement from Privacy & data protection. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether Contract support or Intellectual property support may request a hold directly (decision names the Legal domain; row names Regulatory & compliance advisory). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | How double requests for the same case by the Legal domain and Disputes & claims are avoided. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Whether the third-party expert service is the context map's External law firms party. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
