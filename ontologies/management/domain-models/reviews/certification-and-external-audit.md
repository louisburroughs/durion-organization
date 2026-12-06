---
id: mgmt:domain-model/review/certification-and-external-audit
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Gaining and keeping a certification

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/certification-and-external-audit` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Who buys and signs for a security test: the product's team, Business Support's own budget, or the Management Team (for corporate systems and certification readiness)? | the stages of bss:journey/security-testing-cycle and mgmt:journey/certification-and-external-audit (whether Procurement or the team's Outside service contracting appears before stage 3), and the outcome of the hand-over scenario |
| `bss-data-management-security-1` | Does a security test for certification readiness go from Security policy & risk to Standards or to Compliance, and who sets its scope? | the stages of mgmt:journey/certification-and-external-audit (stage 3 hand-over) and a specification outcome (where rated findings go) |
| `mgmt-shared-operations-1` | When a team does not correct a shortfall against an approved standard, what follows (an exception decided with its risk registered, escalation, or something else), given that it must stay a service with help and not a routine gate? | The specification's outcome for a shortfall, and stage 4 of the journey 'Handling a shortfall against an approved standard'. |
| `mgmt-shared-operations-1` | Can Standards decide an exception to a standard that embeds a Business Support security policy or a legal obligation, or must Business Support or Compliance agree? | The specification's outcome for such an exception, and the stages of 'Deciding a request for an exception to a standard' (stage 3). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/standards | Rated findings or a readiness result of a security test for certification readiness and the external audit |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/compliance | Rated findings for the readiness assessment beside control testing, and for control remediation follow-up |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | pt:subdomain/product-engineering | Rated findings of a test of the team's product, for the team to fix |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | Rated findings of a test of the corporation's own systems, for fixing |
| `bss-data-management-security-1` | external party: outside security tester | bss:subdomain/security-policy-risk | The approved test scope out and the findings back; no external-party row exists |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | mgmt:subdomain/enterprise-risk | The risk of an accepted exception or an open shortfall (graph relates_to edge; Management journey stage 5 'Registration of the accepted risk') |
| `mgmt-shared-operations-1` | tech:subdomain/technical-standards | mgmt:subdomain/standards | Shortfall reports from pipeline checks, and advice on the technical effect of a shortfall (the existing row names advice on exception requests only) |
| `mgmt-shared-operations-1` | mgmt:subdomain/compliance | mgmt:subdomain/standards | Shortfalls against an approved standard found in control testing |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/standards | The security view on an exception to a standard that embeds a security policy (journey stage 3 gap) |
| `mgmt-shared-operations-1` | open | mgmt:subdomain/standards | Exception requests from the Business Support and Technical Teams |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law obliges Durion to test the security of its systems or products, or how often. | US federal and the states involved (not listed); then Canada, federal and provincial | statute or regulator guidance (for example a regulator's security safeguards guidance) |
| `bss-data-management-security-1` | What a certification standard Durion might seek requires of security testing for readiness and surveillance audits. | international standard (not a law) | the certification standard itself, from the standards body |
| `bss-data-management-security-1` | What terms an outside security tester must accept (authorization to test, handling of data reached during a test). | US federal and the states involved; Canada | regulator or standards-body guidance on authorized security testing |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | The graph lists security testing at stage 3 of a Management journey whose capabilities sit in Standards and Compliance, but neither the Business Support nor the Management context map has a row between Security policy & risk and Standards or Compliance. Report only; for mgmt-shared-operations and mgmt-risk-compliance with this agent. |
| `mgmt-shared-operations-1` | The Management domain map says Standards decides 'a team's request for an exception' (any team), but the Management context map carries requests from Product Teams only; the Technical and Business Support context maps have no row for their own requests. Would change none of stages, owner or outcome for this journey; park in ontologies/management/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | No external-party row for outside security testers; add one (Security policy & risk, two-way) if testing stays third-party. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The rating scale for findings is the same open question as for Security risk assessment. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Who accepts a finding left unfixed, and what follows when an owning team does not fix it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether findings may hold personal data (data a tester reached) and what the tester may be given access to. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | How security testing and control testing divide readiness work at stage 3. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Register, conditions, end dates and review of granted exceptions (no capability keeps a register) | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | How certification findings are split between Standards (shortfalls against approved standards) and Compliance's control remediation follow-up | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a refused request may be made again, and whether the team also receives the Technical Team's advice | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Who in a team asks Standards for an exception (role question) | ontologies/management/domain-models/domain-map.md (open question 7) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
