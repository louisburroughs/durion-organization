---
id: tech:domain-model/review/domain-agent-tooling-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Turning agent methods into reusable tooling

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/domain-agent-tooling-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-ontology-1`, `tech-ai-agent-engineering-1`, `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-ontology-1` | What does RAG source curation do when a Product Team adopts released agent tooling (tech:journey/domain-agent-tooling-release, stage 6)? Should the stage use it at all, or is another capability (for example domain agent scoping) the right one? | The journey's stage 6 (which capabilities it uses) and this capability's specification for that journey. |
| `tech-ai-agent-engineering-1` | What makes a published domain agent method ready for tooling ('enough use'), and who decides which method is selected? | the outcome of the selection in stage 1 of tech:journey/domain-agent-tooling-release and the specification's scenarios |
| `tech-ai-agent-engineering-1` | Does the Agent methods engineer alone approve built tooling, or does the Agent tooling engineer or a later release step (Component maintenance and release) approve as well? | the specification's approval outcome and whether a stage is added after stage 5 |
| `tech-experimentation-innovation-1` | Should Turning agent methods into reusable tooling include a reuse readiness judgement (Reuse readiness assessment) between validation (stage 4) and packaging (stage 5), as Generalizing and validating an innovation has at stage 4 and Packaging and releasing a validated innovation assumes in its trigger? | the journey's stages (tech:journey/domain-agent-tooling-release) |
| `tech-experimentation-innovation-1` | Should the journey include the licence and component check (Vendor and licence assessment, Licence clearance record keeping) before packaging, as Packaging and releasing a validated innovation has at stage 2? | the journey's stages (tech:journey/domain-agent-tooling-release) |
| `tech-experimentation-innovation-1` | For tooling the Technical Team builds from a published domain agent method, which team is the 'originating team', and which other teams or products must the tooling be shown to work in? | a specification's outcome (cross-context-validation, first and fourth scenarios cannot be checked) |
| `tech-experimentation-innovation-1` | What happens to built tooling that is not shown to work beyond its origin: returned to Automation & agent tooling for change, or ended? | the journey's stages (a return loop or an end stage after stage 4) |
| `tech-experimentation-innovation-1` | Is released agent tooling taken into the maintained component set (Component intake), or only recorded in the register? The row 'reusable components' says packaged assets become maintained components; this journey has no take-on stage. | the journey's stages (a take-on stage at 5), and which capability receives the packaged tooling |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-ontology-1` | tech:subdomain/packaging-dissemination | pt:subdomain/knowledge-acquisition-practitioner-research | Released agent tooling a team adopts, which draws on the product's RAG (tech:journey/domain-agent-tooling-release, stage 6); the row 'domain agent methods' comes from Domain agent methods, not Packaging & dissemination. |
| `pt-product-ontology-1` | bss:subdomain/intellectual-property-support | pt:subdomain/knowledge-acquisition-practitioner-research | Licence advice and clearance for reference material (pt:journey/rag-source-lifecycle, stage 2; Open-source licence advice and Licence clearance recording are part_of this subdomain in the Business Support graph). |
| `pt-product-ontology-1` | pt:subdomain/knowledge-acquisition-practitioner-research | pt:subdomain/purchasing-outside-services | A request to buy a paid reference source (pt:journey/rag-source-lifecycle, 'Leads to'). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/generalization-validation | Approved method tooling for validation beyond the originating team (journey stage 4) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/packaging-dissemination | Approved method tooling for packaging, documentation and registration (journey stage 5) |
| `tech-ai-agent-engineering-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/automation-agent-tooling | A ready sandbox for building and testing the tooling (journey stage 3) |
| `tech-ai-agent-engineering-1` | tech:subdomain/packaging-dissemination | tech:subdomain/automation-agent-tooling | Teams' asks for tooling to run a published method (journey stage 1, Tooling needs gathering) |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/generalization-validation | Agent tooling built and tested in a sandbox, for validation beyond the originating team (tech:journey/domain-agent-tooling-release, stages 3 to 4) |
| `tech-experimentation-innovation-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/generalization-validation | Validation tooling for innovations that touch product ontologies (graph: tech:role/ontology-quality-toolsmith relates_to tech:capability/cross-context-validation) |
| `tech-experimentation-innovation-1` | tech:subdomain/generalization-validation | tech:subdomain/automation-agent-tooling | The approved validation result, when built tooling does not hold up beyond its origin (only if it is to be returned for change; not recorded) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-ontology-1` | What copyright and licensing law allows a team to hold and use copies of third-party reference material (standards, manuals, regulatory texts) in a RAG, including use by AI agents. | US federal (copyright is federal); Canada federal second | US Copyright Office guidance; Canadian Intellectual Property Office or Copyright Act guidance |
| `tech-experimentation-innovation-1` | Whether real or practitioner data (for example from a product ontology's RAG sources) may be used in non-production validation runs, and on what terms | US federal and the states involved (not listed); Canada federal and provincial | Privacy regulators' guidance on test and non-production use of personal information; Business Support's security and privacy policies |
| `tech-experimentation-innovation-1` | Duties attaching to packaging third-party or open-source components inside tooling other teams run | US federal (copyright and licence terms) and the states involved (not listed); Canada federal | Licence terms of the components; Copyright Office or equivalent guidance; Business Support's Intellectual property support |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | None with another team found in this run. Inside the Technical Team: the register's contract names Packaging & dissemination as a source of recommendations for packaged innovations without a row; the only row is 'reusable components', whose why ('Packaged assets become maintained components') points to Component intake. Reported in the new cross-domain contract's open questions 1 and 2; needs agreement from tech-architecture-standards. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-ontology-1` | Who clears a licence for non-software reference material, and whether Business Support's licence advice covers it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | No review period for RAG sources; whether the Technical Team's freshness measurement sets one. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What happens to approved catalog entries resting on a withdrawn source (journey gap, stage 6). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether a RAG source may hold personal data (attributed practitioner research). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | The two new policies rest on guidelines rules 2 and 15 (Established in the guidelines) and a context-map row; whether a guideline rule should also be restated as a Product Team catalog policy is a method question. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | What happens to approved tooling when its method is revised (re-check, withdraw, leave). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which data may be used to test the tooling in a tools-development sandbox (Business Support's security and privacy policies). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No context-map rows for the sandbox into Automation & agent tooling, nor for the tooling to Generalization & validation and Packaging & dissemination (all inside the Technical Team). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent methods engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The capability is also used in pt:journey/existing-product-ontology-build (stage 21) and pt:journey/initial-ontology-establishment (stage 18), where no row carries the tooling to Product Ontology except through Packaging & dissemination. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What a package holds and what the Innovation disseminator checks before approving. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a validation may use a willing Product Team's own product-development sandbox (already a gap in Generalizing and validating an innovation, stage 3). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether the Technical Team's own tooling counts as a recommendation the register holds, and on which row a recommendation reaches the register (tech.undecided.what-counts-as-a-recommendation). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which data may be used in validation runs (Business Support security and privacy policies). | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether automated tests alone (secondary deterministic mode) may produce a validation result or a scripted build a release without approval. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How a release is announced to the teams (gap, innovation-packaging-and-release stage 6). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Innovation generalizer and Innovation disseminator roles. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
