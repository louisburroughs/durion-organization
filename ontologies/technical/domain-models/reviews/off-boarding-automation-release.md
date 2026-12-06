---
id: tech:domain-model/review/off-boarding-automation-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Building customer off-boarding automation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/off-boarding-automation-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | Are tools built to another team's process (the off-boarding tools) documented in Packaging & dissemination at all, given the graph describes Adoption documentation as documenting packaged innovations? If not, stage 5 loses Adoption documentation, or the documentation sits in Automation & agent tooling. | the journey's stages (stage 5) and possibly which capability documents the tools |
| `tech-experimentation-innovation-1` | May any customer or personal data from a product enter a tools-development sandbox to test the off-boarding tools? Business Support's policies are to say; until they do, the isolation specification can state no outcome for data. | a specification's outcome (non-production-isolation; also customer-off-boarding-automation-tooling) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/automation-agent-tooling | The isolated sandbox in which the off-boarding tools are built and tested (stage 3) |
| `tech-experimentation-innovation-1` | tech:subdomain/tools-development-sandboxes | bss:subdomain/security-policy-risk | A recorded isolation breach, for Business Support's security and risk (tech:journey/sandbox-isolation-breach stage 3) |
| `tech-experimentation-innovation-1` | bss:subdomain/security-policy-risk | tech:subdomain/tools-development-sandboxes | The rules for which data may enter a sandbox |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/packaging-dissemination | The approved off-boarding tools and the process they were built to, for documentation (stage 5) |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | pt:subdomain/customer-success-accounts | Approved documentation of the off-boarding tools |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether any rule bears on personal or customer data held in a non-production (test) environment, and on notifying a breach that exposes such data | US federal and the states where customers are (not listed); Canada federal (PIPEDA) and provinces | Regulator guidance or statute text (FTC; state privacy and breach-notification laws; Office of the Privacy Commissioner of Canada) |
| `tech-experimentation-innovation-1` | Whether accessibility or other legal duties attach to documentation the Technical Team offers to Product Teams | US federal and states (not listed); Canada federal and provinces | Statute or regulator guidance; probably none for internal documentation, to be confirmed |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | None found. The tooling entry (tech-ai-agent-engineering) already records that no context-map row links Automation & agent tooling to Packaging & dissemination; this run reports the same gap from the receiving side. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | What the isolation rules hold, where they are kept, and whether they are part of the sandbox definition. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether work in a sandbox stops while an isolation breach is open, and how breaches are found (schedule, on change, or when noticed). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | The reporting path for an isolation breach and any privacy-incident duty; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What makes adoption documentation 'sufficient'. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether documentation of the off-boarding tools waits for Business Support's privacy check (stage 4) and must state those requirements. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Division of stage 5 between Component maintenance and release and Adoption documentation (whether documentation is part of a release); needs agreement from tech-architecture-standards. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How documentation follows a revised version of the off-boarding tools (tech:journey/off-boarding-automation-revision). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No cross-domain contract exists for 'Packaging & dissemination / packaged reusable assets' (to Product engineering); not written because nothing crosses on it in this journey; to be written with Innovation packaging. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Sandbox steward and Innovation disseminator roles. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
