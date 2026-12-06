---
id: tech:domain-model/review/architecture-decision-recording
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Recording an architecture decision

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/architecture-decision-recording` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Whose architecture decisions does Business decision traceability link: only the Technical Team's own, or a Product Team's as well? A Product Team's Architecture and framework selection already records each choice with the business decision it implements (pt:catalog/contract/architecture-and-framework-selection guarantee 1), and no context-map row brings a Product Team's decision records into the Technical Team. | The journey's stage 3 (whether it is the recording team's own step or the Technical Team's) and the capability's reach and possibly its owner. |
| `tech-architecture-standards-1` | What happens to an architecture decision that implements no business decision, or whose business decision is not recorded: left unlinked, flagged, or returned to the recording team? Rule 10 says ADRs are linked to the business decisions they implement; guide 8 step 16 says 'linked where it implements a business decision'. | The specification's outcome for an unlinkable architecture decision (tech.undecided.adr-without-business-decision). |
| `tech-architecture-standards-1` | What counts as the record of a business decision that a link may point to: a DDR (Proposed, not mandated), a domain map's Decisions from review row, a team decision record, or any of these? | The specification's outcome for linking (precondition 2; tech.undecided.business-decision-record-not-defined). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/architecture-decision-practice-adrs | A Product Team's recorded architecture decisions, for linking at stage 3 of tech:journey/architecture-decision-recording (the same gap decision-input-to-standards and technical-risk-reporting report) |
| `tech-architecture-standards-1` | pt:subdomain/domain-modeling-context-mapping | tech:subdomain/architecture-decision-practice-adrs | A Product Team's records of business decisions (DDRs or model decision records) that an architecture decision is linked to |
| `tech-architecture-standards-1` | tech:subdomain/specification-contract-methods | tech:subdomain/architecture-decision-practice-adrs | The DDR side of the link (graph: Specification practice coach contributes 'Links from ADRs to the DDR records of the business decisions'); no row joins the two subdomains |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | tech:journey/architecture-decision-recording puts linking an architecture decision to its business decision in the Technical Team (stage 3), while pt:capability/architecture-and-framework-selection (pt-product-development) records each Product Team choice already 'with the business decision it implements' (pt:catalog/contract/architecture-and-framework-selection guarantee 1) and pt:catalog/policy/rules-classified-by-kind point 4 keeps the link in the team's own records. If the Technical Team linked a Product Team's decisions it would duplicate that work and cut across 'practices and tooling, not execution' (Technical domain map scope decision). Would change: the journey's stage 3 and the capability's reach. Not resolved; the entry links only the Technical Team's own records until decided. |
| `tech-architecture-standards-1` | Guidelines rule 10 ('Keep architecture decisions in ADRs, linked to the business decisions they implement', Established) and guide 8 step 16 ('linked where it implements a business decision') differ on whether every ADR has a business decision. Internal to the guidelines, not cross-team; would change the specification's outcome for an unlinkable decision. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | Size and frequency of the Reference architect's sampled review of links. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What follows when the sampled review finds a link wrong (withdraw, correct, tell the recording team). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Where ADR practice sits (Architecture decision practice (ADRs) or Specification & contract methods); the contributing role here comes from the second. Needs agreement from tech-knowledge-engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Which Product Team capability records ADRs at stage 2 (model-decision-record or architecture-and-framework-selection). Needs agreement from pt-product-development and pt-product-ontology. | ontologies/product-team/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No catalog rule states for Architecture & Standards what tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies states for Knowledge Engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Retention of decision records and their links (Records management & retention, Business Support). | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
