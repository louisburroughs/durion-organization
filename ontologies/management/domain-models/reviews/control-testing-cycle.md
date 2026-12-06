---
id: mgmt:domain-model/review/control-testing-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Testing controls and closing shortfalls

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/control-testing-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Who decides which certifications Durion pursues: the Standards steward, the Management Team by consensus, or the CEO or the CTO (certification-and-external-audit stage 1 gap)? | Stage 1 of mgmt:journey/certification-and-external-audit and the specification's starting condition; possibly the capability's owner for that decision. |
| `mgmt-shared-operations-1` | Is Compliance the single point of contact with a certification body, as it is for government agencies (certification-and-external-audit stage 4 gap)? | Who hands over the audit and receives the outcome: the hand-over specification's outcome, and possibly a Compliance capability in stage 4. |
| `mgmt-shared-operations-1` | How do a certification audit (Standards), the outside financial audit (Governance) and control testing (Compliance) divide stage 3 of the control testing cycle? | Whether certification-and-external-audits belongs in control-testing-cycle stage 3 at all (the journey's stages). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | mgmt:subdomain/compliance | A certification audit's findings, for control remediation follow-up (certification-and-external-audit stage 5; control-testing-cycle stage 4); the only row between them runs from Compliance to Standards. |
| `mgmt-shared-operations-1` | bss:subdomain/records-management-retention | mgmt:subdomain/standards | Records produced for a certification audit (Records production, certification-and-external-audit stage 4). |
| `mgmt-shared-operations-1` | mgmt:subdomain/compliance | mgmt:subdomain/standards | Readiness results against a certification standard from control testing (certification-and-external-audit stage 3), as audit evidence; the existing row carries 'Regulatory requirements' only. |
| `mgmt-shared-operations-1` | mgmt:subdomain/strategy | mgmt:subdomain/standards | The decision to seek a certification, where Strategic theme setting takes part in it (certification-and-external-audit stage 1). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | What a certification standard Durion might seek requires of its audit cycle (first audit, surveillance, renewal) and of the evidence; no certification standard is in the RAG. | International standards bodies (not a jurisdiction's law); US and Canada would differ only where a regulator names a certification | The standard bodies' own pages (for example www.iso.org for ISO 27001 or 9001) |
| `mgmt-shared-operations-1` | Whether any US federal or state rule, or Canadian rule, requires Durion or its customers' contracts to hold a given certification. | US federal and the states involved (not listed); Canada federal | Regulator or legislative text; customer contract requirements (via Business Support's Legal) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Whether a certification body is chosen and bought through Procurement, and who signs the engagement (delegated signature limits not defined). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | No Decisions-from-review row places certification in Standards; the placement rests on the graph (basis 'proposal') and the context-map external-party row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What follows when a certification is not granted or is lost, and what follows a body that does not take the audit or gives no outcome. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether audit evidence or findings may show a person, and where such a finding is held. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether the external-party link with certification bodies should have a contract of its own (the same question as outside auditor arrangement and board reporting). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
