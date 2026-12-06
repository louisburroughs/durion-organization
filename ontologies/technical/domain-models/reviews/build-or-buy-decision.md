---
id: tech:domain-model/review/build-or-buy-decision
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Deciding to build or buy a technical component

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/build-or-buy-decision` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Are Business Support's licence clearance record (licence advice) and the Technical Team's licence clearance record keeping (the approved assessment behind a recommended component) one record or two, and which is authoritative for a component the Technical Team recommends? | The stages of tech:journey/build-or-buy-decision (stage 5 holds both) and bss:journey/open-source-licence-clearance (stage 3), and possibly a capability's owner if the two are merged. |
| `bss-legal-1` | Does the licence clearance record hold the team's decision on the component, as the outcome of bss:journey/open-source-licence-clearance says ('the team's decision is evidenced'), or only the advice, as the graph description says? | The outcome of bss:catalog/specification/licence-clearance-recording (scenario 'Licence advice is recorded as a clearance when it is received'). |
| `tech-architecture-standards-1` | Are the Technical Team's licence record (Licence clearance record keeping) and Business Support's licence clearance record one record or two, and which is authoritative? | Journey stages: stage 5 of tech:journey/build-or-buy-decision and stage 3 of bss:journey/open-source-licence-clearance hold two capabilities; merging would remove one and could change the capability's owner (Sourcing analyst or IP recorder). |
| `tech-architecture-standards-1` | Must a licence record exist before a sourced component is taken into the maintained reusable set? | A specification's outcome: Component intake would gain a scenario refusing a candidate without a licence record, and the edge would become requires instead of precedes. |
| `tech-architecture-standards-1` | What does bss:journey/open-source-licence-clearance use Component intake for in stage 1, 'Request for licence advice'? | Journey stages: if intake is not a request for advice, it leaves that stage. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | tech:subdomain/component-sourcing-build-or-buy | A licence clearance record shown to the Sourcing analyst (tech:journey/build-or-buy-decision stage 5). |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | tech:subdomain/reusable-frameworks-components | A licence clearance record for a shared component (graph relates_to; bss:journey/open-source-licence-clearance stage 4). |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | pt:subdomain/product-engineering | A licence clearance record shown to the Product Team that asked (graph relates_to). |
| `bss-legal-1` | bss:subdomain/records-management-retention | bss:subdomain/intellectual-property-support | The retention period for clearance records and notices of a legal hold. |
| `tech-architecture-standards-1` | bss:subdomain/intellectual-property-support | tech:subdomain/component-sourcing-build-or-buy | Licence advice cited in the licence record |
| `tech-architecture-standards-1` | bss:subdomain/records-management-retention | tech:subdomain/component-sourcing-build-or-buy | Retention and legal-hold rules for licence records |
| `tech-architecture-standards-1` | bss:subdomain/intellectual-property-support | tech:subdomain/reusable-frameworks-components | Whatever bss:journey/open-source-licence-clearance stage 1 asks of Component intake |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Whether any law requires Durion to keep evidence of how a third-party or open-source component's licence was cleared, and for how long. | US federal; US states involved (not listed); Delaware for the entity; then Canada federal and provinces | Statute or regulator guidance on record keeping; Copyright Office guidance on licences |
| `bss-legal-1` | Whether a record of legal advice kept in-house keeps any privilege or confidentiality it had. | US federal and the states involved (not listed); then Canada | Bar association or court-rule source on privilege of legal advice records |
| `tech-architecture-standards-1` | Whether any law requires evidence of the licence basis of a third-party or open-source component to be kept, and for how long | US federal and the states involved (not listed); Canada federal and provincial | Statute or regulator guidance on records and on copyright licensing |
| `tech-architecture-standards-1` | What duties attach to taking a third-party or open-source component into a set that products embed and distribute (licence obligations on redistribution) | US federal (copyright); Canada federal (copyright) | Copyright statute and regulator or court guidance; licence texts are evidence, not law |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | Overlap, not resolved: bss:capability/licence-clearance-recording (Business Support graph, 'record of licence advice given') and tech:capability/licence-clearance-record-keeping (Technical graph, 'record of the licence assessment behind each component the Technical Team recommends') both record a licence clearance; both teams' journey maps record this as a gap (ontologies/technical/domain-models/journey-map.md, build-or-buy decision stage 5; Business Support graph, bss:journey/open-source-licence-clearance stage 3). Would change journey stages and possibly a capability's owner; for the steward. |
| `tech-architecture-standards-1` | The graph relates Licence clearance record keeping to Business Support's Intellectual property support and Records management & retention, and bss:capability/licence-clearance-recording to Reusable frameworks & components; neither team's context map carries any of these links. |
| `tech-architecture-standards-1` | The Technical graph's gap (build-or-buy-decision stage 5) and Business Support's gap (open-source-licence-clearance stage 3) both name two licence-clearance records with no decision on which is authoritative; reported, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | Whether licence records sit in Intellectual property support: the subdomain's description names recording IP, assignments and registrations only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Who may read a clearance record besides the team that asked, and on which context-map link. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The retention period for clearance records. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What happens to a record when licence terms change, or new advice is given on the same component and use. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Personal data in a record where a licensor or author is one person. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether licence advice on non-software material (pt:journey/rag-source-lifecycle stage 2) is recorded here. | ontologies/product-team/domain-models/domain-map.md |
| `bss-legal-1` | What bss:journey/ip-recording stage 2 reads from a clearance record when checking the origin of a new asset. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | No edge reported to tech:capability/component-intake: no source says intake reads the clearance, although the journey's outcome lists the licence basis being recorded before the component is available. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the intake criteria are (standards, security policies, licence, maintenance effort). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Where a declined candidate component goes next. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a licence record is kept for components not (yet) recommended: trials and packaged innovations before release. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether an earlier licence record is kept or replaced when an assessment is redone after a licence change. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a component taken into the reusable set is thereby a recommendation in the register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No retention period is set for licence records; how a legal hold reaches the Technical Team. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Sourcing analyst and Component maintainer roles. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
