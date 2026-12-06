---
id: tech:domain-model/review/research-agenda-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting the research agenda

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/research-agenda-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-team-management-1` | Does an entry an AI agent records in the Technical Team's decision record stand as the team's record before the Consensus facilitator reviews it (graph mode ai-autonomous, review afterwards), or must members confirm its wording first, as in the Product Team's Team decision record and the Management Team's Team decision recording (both ai-led-human-approved)? | A specification's outcome (whether an unreviewed entry is the team's record) and the capability's mode and approval moment. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | pt:subdomain/product-roadmap-improvement | tech:subdomain/packaging-dissemination | A Product Team's statement of what its product needs from tooling and methods (graph relation of tech:capability/tooling-needs-gathering) |
| `tech-experimentation-innovation-1` | pt:subdomain/devops | tech:subdomain/packaging-dissemination | Feedback of tooling needs from the delivery pipeline (pt:journey/delivery-pipeline-lifecycle, stage 4) |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | mgmt:subdomain/shared-services-management | The current view of stated needs, for the review of agreed services (graph relation); the row 'service agreements: research, tools, methods' carries agreements, not needs |
| `tech-team-management-1` | tech:subdomain/consensus-decisions-escalation | tech:subdomain/technology-research-experiments | The recorded decision agreeing the research agenda (the agreed agenda itself is held in Technology research & experiments); the Technical context map says the Team Management subdomains have no links inside the team. |
| `tech-team-management-1` | bss:subdomain/records-management-retention | tech:subdomain/consensus-decisions-escalation | The retention schedule and legal holds (and their lifting) for the team's decision record, and the team's confirmation back. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether collecting usage signals about how members use tools (employee monitoring) needs notice to or consent from the people concerned | US federal and state law (states where members work not listed; some states have employee-monitoring notice laws); Canada federal privacy law and provincial law for employees | Statutes and regulator guidance on employee monitoring and workplace privacy, and Business Support's privacy policies (not yet stated) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | The Technical graph relates Tooling needs gathering to the Product Team's Product roadmap & improvement ('statement of what the product needs from tooling and methods'), while pt:journey/delivery-pipeline-lifecycle stage 4 feeds tooling needs from the Delivery engineer in DevOps; neither team's context map has a row for either. Files: ontologies/technical/knowledge-graph/graph.yaml and ontologies/product-team/domain-models/journey-map.md. Changes no journey stage, owner or specification outcome; park in ontologies/technical/domain-models/domain-map.md. |
| `tech-team-management-1` | Mode differs across teams for the same kind of capability: tech:capability/team-decision-record-keeping is ai-autonomous (review afterwards) in ontologies/technical/knowledge-graph/graph.yaml, while pt:capability/team-decision-record and mgmt:capability/team-decision-recording are ai-led-human-approved with confirmation before an entry stands (ontologies/product-team/knowledge-catalog/capabilities/team-decision-record.md; ontologies/management/knowledge-catalog/capabilities/team-decision-recording.md). Reported, not resolved; would change a specification's outcome. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | Which usage signals AI may collect for tooling needs, from which tools, and whether they may identify members; the secondary AI-autonomous mode waits for it. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether stated tooling needs reach Shared services management for the review of agreed services, and on which row. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which row carries a Product Team's tooling needs (from Product roadmap & improvement or DevOps) into Packaging & dissemination. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether needs of the Business Support and Management Teams are gathered here. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Innovation disseminator role. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | What the review afterwards does with an entry that does not state what the team decided. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether outcomes the team did not reach itself (escalation outcomes on non-hiring matters, binding emergency decisions) are kept in the decision record and how they are marked. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | How a recorded decision is revisited, changed or replaced, and whether an entry carries a status. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Who may read the decision record, inside and outside the team; whether a declared interest or a standing-aside is recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | No retention period is set for the team's decision record. | ontologies/business-support/domain-models/domain-map.md |
| `tech-team-management-1` | One recording or two: whether the outcome of Consensus decision-making and the decision entry are one act. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Who holds the Consensus facilitator role and whether it rotates. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
