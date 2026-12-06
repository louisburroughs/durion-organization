---
id: mgmt:domain-model/review/ip-assignment-approval
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Approving an IP assignment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/ip-assignment-approval` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Do IP registrations go to Management Team approval, and if so in which capability (mgmt:capability/ip-ownership-and-assignment-approval or another) and by which context-map row? The Business Support domain map, the graph and the Management policy point 3 say 'for Management Team approval'; the Management decision, its approval capability and both context maps name assignments only (mgmt.undecided.ip-registration-approval). | The stages of bss:journey/ip-registration (stage 3) and mgmt:journey/ip-assignment-approval (stage 4); the outcome of the scenario 'Nothing is filed without Management Team approval'; the owner of registration approval |
| `bss-legal-1` | Which IP does Durion register, in which jurisdictions, and where does that choice sit (gap on mgmt:journey/ip-assignment-approval stage 4)? | A capability's owner (no capability chooses) and stage 4 of mgmt:journey/ip-assignment-approval |
| `bss-legal-1` | Does filing a registration wait for an executed assignment when the asset is not yet Durion's? | A specification's outcome (a requires edge from registration to assignment approval or signature instead of order only) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | mgmt:subdomain/product-portfolio-management | The prepared IP registration application for Management Team approval (the row 'IP assignments for approval' carries assignments only) |
| `bss-legal-1` | mgmt:subdomain/product-portfolio-management | bss:subdomain/intellectual-property-support | The Management Team's decision on a registration (approved or declined) |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | mgmt:subdomain/payables | Office fees for a registration (bss:journey/ip-registration stage 5 uses mgmt:capability/supplier-payment); the Payables subdomain id is to be confirmed |
| `bss-legal-1` | mgmt:subdomain/brand-corporate-communications | bss:subdomain/intellectual-property-support | A proposal to register (for example a logo) (bss:journey/ip-registration stage 1); subdomain id to be confirmed |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Which offices register patents, trademarks and similar rights for a Delaware company, and whether state trademark registration matters alongside federal registration | US federal and the states involved (not listed); Canada federal | USPTO and the national IP office of Canada; state secretary-of-state guidance |
| `bss-legal-1` | Whether a registered patent or trademark practitioner must file or represent the applicant (the graph mode reason says 'may be required by law, jurisdiction to check') | US federal; Canada federal | USPTO rules on representation (CFR via Cornell LII); Canadian IP office guidance on patent and trademark agents |
| `bss-legal-1` | What an application must contain, including whether it must name the persons who created an invention (personal data) | US federal; Canada federal | US Code and CFR (Cornell LII), USPTO; Canadian IP office |
| `bss-legal-1` | Whether the applicant must own the right (or hold an executed assignment) before filing | US federal; Canada federal | USPTO; Canadian IP office |
| `bss-legal-1` | Office fees, and maintenance and renewal periods for patents and trademarks | US federal; Canada federal | USPTO fee schedule; Canadian IP office fee schedule |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | Business Support domain map (Intellectual property support: 'preparing assignments and registrations for Management Team approval') and the Management policy point 3 against the Management domain map decision, mgmt:catalog/capability/ip-ownership-and-assignment-approval and both context maps (row 'IP assignments for approval', assignments only): whether registrations are approved by the Management Team. Reported, not resolved; already raised as mgmt.undecided.ip-registration-approval. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | Who files with the offices: the outside service on Durion's behalf, or Intellectual property support. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | How prosecution (the offices' objections and requests) is handled and approved. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | No capability tracks renewal or maintenance dates for registrations (gap on bss:journey/ip-registration stage 6). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the third-party expert service is the context map's External law firms party, and whether outside-counsel-engagement puts it in place. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Personal data in an instruction or application (for example persons who created an invention): which subdomain holds it and what may go to the service and the offices; personal_data is marked false in the tool design pending review by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Retention of prepared applications and office correspondence. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
