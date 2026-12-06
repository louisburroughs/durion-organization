---
id: tech:domain-model/review/agent-framework-recommendation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Recommending an agent framework or automation tool

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/agent-framework-recommendation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`, `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | May a sandbox trial of a candidate start before the stage 2 checks (vendor and licence assessment, open-source licence advice, vendor security requirements) are done, or must it wait for them? | The journey's stages (whether stage 2 is a precondition of stage 3) and the specification's outcome for a trial requested early. |
| `tech-ai-agent-engineering-1` | Is demonstrating a framework to teams done in Agent framework evaluation (whose graph description says it 'demonstrates') or in Adoption support (stage 6, Packaging & dissemination)? | A capability's owner (Agent tooling engineer or Innovation disseminator) for the demonstration in stage 6. |
| `tech-experimentation-innovation-1` | Does Adoption support cover a recommended agent framework or component that was not packaged in Packaging & dissemination, or does that help sit in Component adoption support (Reusable frameworks & components)? | the owner of stage 6's adoption help in tech:journey/agent-framework-recommendation, and the outcome of adoption-support's first scenario |
| `tech-experimentation-innovation-1` | Must a sandbox trial of a candidate wait for its vendor and licence assessment (and licence clearance), and who may accept a trial-only licence? | the edge between stages 2 and 3 (precedes or requires) and the outcome of the practical-experimentation specification |
| `tech-experimentation-innovation-1` | In stage 3, does Practical experimentation or Agent framework evaluation record the findings of an agent framework trial? | a capability's owner for the trial findings in tech:journey/agent-framework-recommendation |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/technology-research-experiments | tech:subdomain/automation-agent-tooling | A candidate agent framework or automation tool from scouting or Product Team innovation intake (stage 1), and the practical experiments behind an evaluation (graph relates_to). |
| `tech-ai-agent-engineering-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/automation-agent-tooling | A tools-development sandbox ready for a trial (stage 3; Sandbox steward). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/component-sourcing-build-or-buy | The framework evaluation, for the build-or-buy judgement (stage 4). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/reusable-frameworks-components | A favourable evaluation for the register entry, or the reasons for not recommending (stage 5). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/packaging-dissemination | The evaluation behind demonstration and adoption help (stage 6). |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | tech:subdomain/component-sourcing-build-or-buy | A scouted candidate for vendor and licence assessment (stage 1 to 2), and experiment findings for the build-or-buy judgement (stage 3 to 4) |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technology-research-experiments | Candidate agent frameworks and model-change signals for scouting (graph contributing roles) |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | tech:subdomain/automation-agent-tooling | Findings of a framework trial shared with Agent framework evaluation (stage 3) |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | Business Support Team and Management Team subdomains (open) | Adoption help for teams that are not Product Teams (graph description 'other teams') |
| `tech-experimentation-innovation-1` | pt:subdomain/product-engineering | tech:subdomain/packaging-dissemination | Confirmation that a team adopted an asset (row is one-way into the Product Team) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | What an evaluation or trial-only licence, or an open-source licence, permits during a sandbox trial, and whether accepting one binds Durion | US (federal; Delaware for the entity; the states involved, not listed), then Canada | Contract and licensing law guidance from a regulator or bar body; Business Support legal research note |
| `tech-experimentation-innovation-1` | Whether reading or recording vendor or community material (terms of use, contact persons) raises a legal duty | US (federal and the states involved, not listed), then Canada | Regulator or legal research note |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | Graph edge tech:capability/adoption-support relates_to pt:domain/product-evolution ('destination of packaged reusable assets'), while ontologies/technical/domain-models/context-map.md and ontologies/product-team/domain-models/context-map.md end the 'packaged reusable assets' row in Product engineering (Product Development). Would change none of a journey's stages, an owner or an outcome; park in ontologies/technical/domain-models/domain-map.md open questions. |
| `tech-experimentation-innovation-1` | Graph description of tech:capability/adoption-support says 'a packaged innovation', while tech:journey/agent-framework-recommendation stage 6 uses it for a recommended framework (possibly third-party) and tech:journey/shared-component-lifecycle stage 3 puts it beside Component adoption support (tech-architecture-standards). Raised under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | What a candidate is evaluated against (criteria of fit for teams), and whether the Agent methods engineer's view is needed for every candidate. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Where, to whom and by which capability the reasons for not recommending a candidate are published (journey outcome). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Division of stage 3 between Agent framework evaluation and Practical experimentation. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which data may be used in a sandbox trial: Business Support's security and privacy policies, not yet stated (same gap as Providing a tools-development sandbox, stage 4). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent tooling engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Scope of technology scouting (sources, limits) and who sets it | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What the review afterwards may do to a watch-list entry | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which questions are routine for unattended adoption answers | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How teams learn that a packaged asset or recommendation and help exist (announcement gap) | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No capability publishes the reasons for not recommending a framework (journey outcome) | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Where experiment records and the watch list are kept and for how long | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which data may enter an experiment's sandbox | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Technology researcher and Innovation disseminator roles | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which part of an experiment the secondary mode (AI-led and human-approved) covers | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
