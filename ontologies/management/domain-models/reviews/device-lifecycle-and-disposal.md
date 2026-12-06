---
id: mgmt:domain-model/review/device-lifecycle-and-disposal
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Device from purchase to disposal

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/device-lifecycle-and-disposal` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Should a context-map row carry security policies from Security policy & risk to the Management Team's Workplace technology & support, as the Management domain map and the graph imply? | the outcome of the data-removal scenario (whether the policy reaches Workplace technology & support by an agreed message) and stage 5 of mgmt:journey/device-lifecycle-and-disposal |
| `bss-data-management-security-1` | Which role signs off a security policy before publication? | the owner of the approval in bss:capability/security-policy-and-standards and the outcome of the publication scenario |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | The published security policies (including any on removing company data from equipment before disposal) that workplace technology works within |
| `bss-data-management-security-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/security-policy-risk | A new obligation that calls for a security policy (Legal obligation tracking at stage 1 of the security policy journey) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Rules on disposing of records or devices that hold personal information (secure destruction or data removal before disposal). | US federal and the states involved (not listed); then Canada, federal and provincial | statute and regulator guidance (for example a federal disposal rule, state data-disposal statutes, the Office of the Privacy Commissioner of Canada) |
| `bss-data-management-security-1` | Recognised technical guidance on removing data from storage media before disposal. | US federal guidance (not law) | NIST publication on media sanitization (csrc.nist.gov) |
| `bss-data-management-security-1` | Which US states' e-waste rules apply to Durion's devices. | US states (not listed) | state statutes; depends on where devices and people are located |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Management domain map, Standards: 'Only approved standards bind teams'. Business Support domain map and context map: security policies and standards set in Security policy & risk are non-negotiable for every team. Whether a security standard binds before the Management Team approves it as a technical standard is not reconciled; between bss-data-management-security, tech-architecture-standards and mgmt-shared-operations. Would change the specification outcome of guarantee 5 of bss:catalog/contract/security-policy-and-standards. |
| `bss-data-management-security-1` | Management domain map places Workplace technology & support within Business Support's security and access policies, but neither team's context map has a row carrying security policies to the Management Team (also recorded in mgmt:catalog/policy/workplace-technology-within-security-and-access-policies, open question 2). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | How affected teams are consulted before a security policy is published. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether interim exceptions to a security policy exist and who grants them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Where security policies are published and how a revision is made known. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | No policy on removing company data from equipment before disposal is in the repository. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The graph relates the capability to pt:domain/product-development, the maps to Product engineering; whether DevOps or SRE receive security policies directly. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
