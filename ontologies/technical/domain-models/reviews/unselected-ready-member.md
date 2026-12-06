---
id: tech:domain-model/review/unselected-ready-member
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Responding to a ready member who stays unselected

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/unselected-ready-member` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | What may the Management Team do after reviewing a report that a ready member has stayed unselected for a long time (for example nothing beyond noting the risk, a suggestion to the Technical Team, a retention action within published rates), given that no team can be required to select a member? | The outcome of stage 5 of tech:journey/unselected-ready-member and the specification of mgmt:capability/retention-risk-review (no scenario states a response today; mgmt.undecided.response-to-long-unselected-member stops it). |
| `mgmt-human-resources-1` | Does the Technical Team's report of ready members long unselected name the member or only count them? | The specification's outcome for stage 5: a counted report can only feed aggregate retention-risk trends; a named one allows a review about one member, with personal data crossing from the Technical Team. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | mgmt:subdomain/talent-retention | tech:subdomain/advancement-transfer-pathways | What came of the review of a ready member long unselected (a renewed plan, or the Management Team's response); the row 'Advancement and transfer outcomes' is one-way into the Management Team. |
| `mgmt-human-resources-1` | bss:subdomain/team-individual-coaching | mgmt:subdomain/talent-retention | Anonymised coaching patterns used in mgmt:journey/engagement-and-retention-review stage 3 before the review; no row carries them to Talent retention (not this journey; noted for the capability). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Rules on gathering and using workforce signals (engagement, exit reasons, development status) to judge who may leave, and on holding them inside an employer | US federal and the states where people work (not listed); Canada federal and provincial | Regulator guidance on employee privacy and on employer data use (for example DOL, EEOC; Office of the Privacy Commissioner of Canada, a candidate for the allow-list) |
| `mgmt-human-resources-1` | Non-discrimination limits on retention actions that follow a review (who is offered what to stay) | US federal (EEOC-enforced laws) and the states involved; Canada federal and provincial human rights law | EEOC guidance; Government of Canada (canada.ca) guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | Whether anything goes back from Talent retention to the Technical Team after a review (a context-map row would be needed). | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Which signals a retention-risk review must draw on (engagement signals, exit feedback, anonymised coaching patterns), and whether non-aggregate engagement signals may be shared within Human Resources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What a review contains, how often it is made, how long it is kept and who inside Human Resources may read it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What the 'fairness' in the graph's mode reason requires of the approving person. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The level of aggregation that keeps a person unidentifiable in retention-risk trends (same gap as mgmt:journey/people-risk-reporting stage 1; mgmt.undecided.people-risk-aggregation-level reused, its Raised by should add this contract). | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether a valued specialist career inside the Technical Team is an agreed path (stage 3 gap) bears on what the review could suggest. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Reused codes whose 'Raised by' should add mgmt:catalog/contract/retention-risk-review: mgmt.undecided.engagement-signals-shared-within-human-resources, mgmt.undecided.people-risk-aggregation-level, mgmt.undecided.individual-or-aggregate-outcome. | ontologies/management/knowledge-catalog/contracts/errors.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
