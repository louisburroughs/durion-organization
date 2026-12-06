---
id: mgmt:domain-model/review/workplace-technology-planning-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Planning workplace technology and internal systems

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/workplace-technology-planning-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Are the limits within which AI resolves a support request on its own part of how support is offered, and so set and approved in Workplace service management? | The specification's outcome for workplace-service-management (what the approved support offering must contain) and precondition 3 of workplace-user-support, which cannot hold until someone sets the limits. |
| `mgmt-shared-operations-1` | Is the performance and cost of support only measured by rule (as this draft has it, with no approval), or does a role holder approve the measure before the planning review relies on it? | The specification's outcome: whether the support performance summary stands on its own or only once approved; the tool design would gain propose and approve operations for it. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | open (where the cost of workplace technology support is held is not recorded) | mgmt:subdomain/workplace-technology-support | The cost of support over a period, for the support performance summary |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | The security and access policies the support offering must stay within (already reported for the other workplace capabilities) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | Whether, and on what conditions, an employer may measure the work of the people who resolve support requests, or keep and analyse what employees report in support requests (monitoring and employee-data rules). | US federal and the states where employees work (not listed); Canada federal and provincial | Regulator guidance or statute on workplace monitoring and employee personal information |
| `mgmt-shared-operations-1` | A recognized definition of service-level measures and a service catalogue for an internal support service, to ground what a support offering and its measures normally contain. | None (international standard, not law) | Standards body (for example the ISO/IEC 20000 service management standard on www.iso.org); not in the RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Which measures of support performance are used, over what period, and against what targets. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Where the cost of workplace technology support is held and how it reaches Workplace technology & support. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Role question: whether the Workplace support agent (who gives support) should approve how support is offered, and whether the Workplace technology planner must accept its fit with the plan. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The journey map lists the Workplace technology planner and the Workplace technology administrator for stage 2, not the capability's accountable role, the Workplace support agent. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether the support offering is a service agreement of the kind Shared services management keeps (graph relation 'shared practice of reviewing services against what was agreed'). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether any measure of support may be taken by person; this draft allows none. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The capability's uses in mgmt:journey/workplace-support-request (stages 1 and 5) are not written; the draft is scoped to the planning review. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The existing entry workplace-user-support.md says this capability has 'no catalog entry yet'; it now has one (not edited, outside this run's files). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The graph node mgmt:capability/workplace-service-management has no sources list; the entry and contract ids can now be added by the main session. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
