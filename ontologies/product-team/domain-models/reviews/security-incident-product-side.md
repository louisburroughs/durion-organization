---
id: pt:domain-model/review/security-incident-product-side
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a security incident in the product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/security-incident-product-side` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | Must Security operations & incident response confirm that a hardening change closes the incident's cause before it is released, or does it learn of the hardening only in the joint post-incident review? | The outcome of the Secure coding scenario 'The product is hardened after a contained security incident...' and guarantee 4; possibly a stage-5 role or capability from Business Support in pt:journey/security-incident-product-side. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | bss:subdomain/security-policy-risk | pt:subdomain/product-engineering | Rated security-test findings for the owning team to fix (bss:journey/security-testing-cycle stage 4; bss:catalog/contract/security-testing open question 1) |
| `pt-product-development-1` | bss:subdomain/security-operations-incident-response | pt:subdomain/product-engineering | Notice of which vulnerabilities to fix (already reported for Live product maintenance) |
| `pt-product-development-1` | pt:subdomain/product-engineering | bss:subdomain/security-policy-risk | A security question no published policy covers, a request for help to meet a policy, or a shortfall report (the 'security policies' row runs one way, into the team) |
| `pt-product-development-1` | bss:subdomain/privacy-data-protection | pt:subdomain/product-engineering | Published privacy requirements to build into the product (bss:journey/privacy-requirements-lifecycle stage 5 uses Secure coding; the 'privacy requirements' row lands in Knowledge acquisition & practitioner research) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | Whether any law requires a software product that holds customer personal data to be built or secured in a particular way (reasonable security duties). | US federal and the states of the customers and data (not listed); then Canada federal and provinces | Statutes and regulator guidance (for example the federal consumer-protection regulator and state attorneys general; the Canadian privacy commissioner) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-product-development-1` | Business Support's policy says security policies and standards written in Security policy & risk bind every team as given (bss:catalog/policy/security-policies-published-once-for-every-team, points 3 and 4); the Management domain map says only approved standards bind teams. Which one governs a security standard in Secure coding is not reconciled (bss policy open question 2; ontologies/business-support/domain-models/domain-map.md and ontologies/management/domain-models/domain-map.md). Would change: possibly the outcome of the scenario 'The product is built to the published security policies as they are' for security standards; already raised on the Business Support side. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Where hardening after a security incident ends and Live product maintenance (patches, dependency upgrades) begins; both are at stage 5. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No Durion security policy content and no approved standard is written, so nothing yet says what a change is checked against. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Whether an interim exception to a published security policy can be asked for, and who grants it. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | The approver of a security change is taken as the Product engineer (owned_by); the graph mode reason says only 'a role approves'. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
