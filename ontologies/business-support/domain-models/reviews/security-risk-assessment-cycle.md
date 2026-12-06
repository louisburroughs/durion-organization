---
id: bss:domain-model/review/security-risk-assessment-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Assessing security risk

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/security-risk-assessment-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Can an interim exception to a security or privacy policy be granted, and if so by which role? (gap, bss:journey/policy-non-conformance stage 3) | a specification's outcome: whether a shortfall can end in an exception instead of only an agreed path; possibly a journey's stages |
| `bss-data-management-security-1` | What happens when a team does not follow the agreed path? (gap, bss:journey/policy-non-conformance stage 5) | a specification's outcome and possibly a journey stage (escalation) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | pt:domain/product-development (a Product Team) | bss:subdomain/security-policy-risk | the team's report of a shortfall against a security or privacy policy |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | pt:domain/product-development (a Product Team) | the agreed path and the follow-up (the existing row carries 'security policies' only) |
| `bss-data-management-security-1` | Technical Team and Management Team | bss:subdomain/security-policy-risk | a shortfall in those teams' own systems or practice (the Management Team has no security-policy row at all) |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/standards and tech:subdomain/technical-standards | a shortfall that also concerns an approved technical standard (journey 'Leads to'; graph relates_to tech:subdomain/technical-standards) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law requires a shortfall against a security or privacy control to be recorded, reported or closed within a set time | US federal and the states involved (not listed); Canada federal and provincial | statute or regulator guidance (for example a state data-security law, PIPEDA safeguards guidance from www.priv.gc.ca) |
| `bss-data-management-security-1` | Whether a customer commitment or an industry standard Durion follows sets terms for handling non-conformance (exceptions, compensating controls) | contractual; standard-specific | Durion customer contracts; standards body text (ISO 27001, PCI DSS) if Durion adopts one |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | The Product Team cross-domain contract security-policy-risk-to-product-engineering-security-policies lets the team 'report a shortfall (Policy non-conformance handling)', but the context-map row it realizes runs one way, out to the team. Not resolved; reported as a handover without a row. |
| `bss-data-management-security-1` | Management's Standards exception and non-conformance handling decides exceptions for approved standards in Standards (mgmt:catalog/contract/standards-exception-and-non-conformance-handling); no exception route exists for security or privacy policies. Where a security policy is incorporated into an approved technical standard, which handling governs a shortfall is not reconciled (also open question 2 of bss:catalog/policy/security-policies-published-once-for-every-team). Would change a specification's outcome; needs agreement from mgmt-shared-operations / mgmt-strategy-governance. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | Which rated risks in the risk-assessment cycle count as policy shortfalls rather than recommended treatment. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Which team role reports a shortfall and agrees the path (the graph points to the Product Development domain; the journeys name no team role). | ontologies/management/domain-models/domain-map.md (role questions) |
| `bss-data-management-security-1` | Whether every open risk of a shortfall goes to Enterprise risk, and whether Enterprise risk is told when a shortfall closes. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether a shortfall report can hold personal data (for example a named person's access); assumed not. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The event bss:event/policy-non-conformance-handling/open-risk-reported uses the existing cross-domain contract security-policy-risk-to-enterprise-risk-security-risk, whose Links name only Security risk assessment as the capability side; that contract's Links could add this capability. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
