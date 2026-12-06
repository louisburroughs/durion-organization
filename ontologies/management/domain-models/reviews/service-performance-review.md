---
id: mgmt:domain-model/review/service-performance-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reviewing shared-service performance

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/service-performance-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-team-management-1`, `mgmt-shared-operations-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-team-management-1` | Does an improvement action agreed with the Management Team's Shared services agreement owner at stage 4 ('Agreement of improvements and improvement actions') bind the Business Support Team without its own consensus, or is it put to the team as a proposal that the team adopts or not? The four domain maps say each team improves its own processes and the graph says the team itself decides. | A specification's outcome (no scenario is written for a review-driven change) and possibly the roles of journey stage 4. |
| `bss-team-management-1` | Should stage 4 of mgmt:journey/service-performance-review use the team's consensus capability (bss:capability/consensus-decision-making, and its Technical Team counterpart), since the graph routes adoption of a process change through Consensus decisions & escalation? | The journey's stages (a capability added to stage 4). |
| `mgmt-shared-operations-1` | Over which context-map row do Business Support's service level performance reports, usage reports and satisfaction results reach Shared services management for the review (or does the 'Service agreements' row carry them)? | The specification's outcome: without a row the review cannot be drafted (the precondition rests on an undecided handover), and stage 3 of the journey has no agreed input. |
| `mgmt-shared-operations-1` | What follows a poor service performance review: agreed improvements only, a change to the agreement, or something else, given that the review enables rather than gates? | The specification's outcome for a review that finds a shortfall, and possibly the journey's stages after stage 3. |
| `mgmt-shared-operations-1` | How is a Technical Team service's performance measured and reviewed, given that no capability measures it? | The journey's stages (a measurement stage or capability for Technical Team services) and this specification's scope. |
| `tech-team-management-1` | Does an improvement action agreed with the Management Team (Shared-services agreement owner) at stage 4 of a service performance review bind the Technical Team, or is it input to the team's own consensus on how it works? The Technical domain map says each team improves its own processes; the journey's stage 3 gap says the review enables rather than gates and what follows a poor review is not decided. | The specification's outcome for a review finding in tech:catalog/specification/team-process-improvement (no scenario written for it), and who agrees at stage 4 of mgmt:journey/service-performance-review |
| `tech-team-management-1` | Are Technical Team services measured for the review at all? Stage 2's gap says equivalent measurement for Technical Team services has no capability; without it, stage 4 has nothing from the review for the Technical Team. | The stages of mgmt:journey/service-performance-review (whether the Technical Team's improvement belongs in stage 4) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-team-management-1` | mgmt:subdomain/shared-services-management | bss:subdomain/project-management | The result of a service performance review of a Business Support service and the improvements it points to (journey stages 3 to 4). |
| `bss-team-management-1` | bss:subdomain/project-management | mgmt:subdomain/shared-services-management | The state of the improvement actions the team took up, for the follow-up at the next review (journey stage 6). |
| `bss-team-management-1` | bss:subdomain/service-usage-demand-reporting | bss:subdomain/project-management | Usage, demand, service-level performance and satisfaction figures that show where the team's own process needs improving (graph edge only). |
| `mgmt-shared-operations-1` | bss:subdomain/service-usage-demand-reporting | mgmt:subdomain/shared-services-management | Service level performance reports, usage reports and satisfaction results read at stage 3 of mgmt:journey/service-performance-review (the graph relates the capability to that subdomain; the only rows carry 'Service agreements'). |
| `mgmt-shared-operations-1` | mgmt:subdomain/shared-services-management | bss:subdomain/service-catalog-service-levels | The service performance review result, reviewed with the Service catalog owner at stage 3; the 'Service agreements' row carries agreements, not review results. |
| `mgmt-shared-operations-1` | mgmt:subdomain/shared-services-management | bss:subdomain/project-management | The review result and the improvements agreed at stage 4, for Business Support's Team process improvement and Team work planning. |
| `mgmt-shared-operations-1` | mgmt:subdomain/shared-services-management | tech:subdomain/project-management | The review result and the improvements agreed at stage 4, for the Technical Team's Team process improvement. |
| `tech-team-management-1` | mgmt:subdomain/shared-services-management | tech:subdomain/project-management | The finding of a shared-service performance review concerning a Technical Team service, taken into the team's process improvement (mgmt:journey/service-performance-review stages 3 to 4). The only Technical row with Shared services management on service agreements is on Packaging & dissemination. |
| `tech-team-management-1` | tech:subdomain/project-management | mgmt:subdomain/shared-services-management | The improvements the Technical Team agreed after a review, for the 'Follow-up at the next review' (stage 6). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-team-management-1` | Whether measuring how members work (if a process measure ever concerns an individual member) brings any notice or consent duty for monitoring employees' work. | US federal and the states where members work (not listed); Canada federal and provincial | Regulator or statute text on employee monitoring and workplace privacy |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-team-management-1` | mgmt:journey/service-performance-review stage 4 ('Agreement of improvements and improvement actions', with mgmt:role/shared-services-agreement-owner) against the Decisions from review row in the Business Support, Management, Product Team and Technical domain maps ('Each team improves its own processes ... There is no central quality function') and the graph description of bss:capability/team-process-improvement ('with the team itself deciding'). Reported, not resolved; the mgmt-shared-operations run writing mgmt:capability/service-performance-review may state the other side. |
| `mgmt-shared-operations-1` | The graph description of bss:capability/team-usage-reporting reports usage back to the team it is about, while this journey reads usage reports in the Management Team's Shared services management; Business Support has reported the same point (ontologies/business-support/domain-models/reviews/capacity-and-staffing-review.md). Reported, not resolved. |
| `tech-team-management-1` | mgmt:journey/service-performance-review stage 4 lists mgmt:role/shared-services-agreement-owner among the roles agreeing improvements that include tech:capability/team-process-improvement, while the Technical and Management domain maps' decision says 'Each team improves its own processes' with no central quality function (ontologies/management/knowledge-graph/graph.yaml against ontologies/technical/domain-models/domain-map.md). Not resolved; would change who agrees at stage 4 and the specification's outcome for a review finding. Check against the mgmt-shared-operations run (mgmt:capability/service-performance-review) and the bss-team-management run (bss:capability/team-process-improvement), written at the same time, for any code or scenario that makes a review action binding. |

## Found while applying the notes

- edge clash (tech-team-management-1): tech:capability/team-process-improvement precedes mgmt:capability/service-performance-review, but the graph holds the reverse as precedes, which gives the other order; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-team-management-1` | No context-map row links Project management with Service usage & demand reporting, although the graph relates them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Whether measures of the team's own processes (delivery figures included) may show an individual member's work, and whether an AI agent may read them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | How often the team measures its own processes. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The decision 'each team improves its own processes; no central quality function' is in all four domain maps but in no catalog; which team's catalog holds it as a policy (likely the Management Team's, since it is company-wide). No policy was written, to avoid a duplicate with the Technical Team's run. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Who holds the Business Support work coordinator role. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The review period or review point under an agreement, and what counts as a pattern of complaints from Product Teams. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether service performance results are published to Product Teams (journey gap, stage 5). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a review may be approved without a satisfaction result for the service. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether the Service catalog owner, named at stage 3, must agree the review result or only takes part. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Stage 5 uses Team usage reporting after the review, while stage 1 uses it before; no edge from the review to it was reported, because the publication of results to teams (stage 5) is undecided. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The capability's use in mgmt:journey/service-agreement-lifecycle (stage 6) and tech:journey/technical-service-offering-cycle (stage 4) is not specified. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Where the improvements agreed at stage 4 are recorded, so the next review can follow them up. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | No measures for the Technical Team's own processes are defined (gap, tech:journey/team-process-improvement stage 1). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether a process measure may concern an individual member, and what an AI agent may read to measure. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether 'no change needed' is a recorded outcome of team process improvement. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether 'Each team improves its own processes' becomes a catalog rule, and in which team's catalog. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Where the measurements and agreed process changes are kept, and for how long (retention schedule sets no period). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the Work coordinator role, and what the Shared-services agreement owner does at stage 4. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
