---
id: tech:domain-model/review/ontology-quality-tool-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing ontology quality and validation tooling

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/ontology-quality-tool-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`, `tech-experimentation-innovation-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Which context-map row carries packaged ontology pipeline steps to a Product Team: 'pipeline tooling, CI checks' (CI/CD practices & pipeline tooling to DevOps) or 'ontology validation tooling' (Ontology quality & validation tooling to Catalog stewardship & change control)? Until decided, publish-pipeline-steps is open and no event is emitted. | The receiving Product Team subdomain and the stage roles of tech:journey/ontology-quality-tool-release stage 5 and tech:journey/pipeline-ontology-check-integration stage 3; whether ontology-check-integration emits on tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks |
| `tech-delivery-practices-tooling-1` | Does a packaged ontology step that fails stop a team's pipeline or release, or is it only a finding for the team to weigh? | The outcome of the specifications of ontology-check-integration and pipeline-ontology-checks, and the stages of pt:journey/pre-release-ontology-check (stage 6) |
| `tech-experimentation-innovation-1` | Is ontology quality and validation tooling, which in this journey is built in Knowledge Engineering and packaged as pipeline checks rather than through Innovation packaging, a recommendation the one register holds (journey gap, stage 6; needs agreement from tech-architecture-standards)? | The journey's stage 6: if not, Innovation adoption reporting and the register drop out of tech:journey/ontology-quality-tool-release; if so, whether the reporting sits in Packaging & dissemination or in Ontology quality & validation tooling may change the capability's owner for this journey. |
| `tech-experimentation-innovation-1` | What shows that a team has adopted a packaged innovation: the team's confirmation from Product engineering, its own dependency record in Shared asset dependency tracking, or something else; and is a team ever asked to report? | A specification's outcome: the adoption scenario's Given, and whether reporting can run deterministically at all. |
| `tech-knowledge-engineering-1` | What follows when an accepted entry is past its review date at release: does a stale finding bear on the Product Team's release decision, and how? | A specification's outcome: the pre-release check (pt:journey/pre-release-ontology-check stage 3) and this capability's scenarios could state no release outcome; also the outcome of pt:capability/catalog-change-control. The Product Team's decision; needs agreement from pt-product-ontology. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | tech:subdomain/reusable-frameworks-components | Recommendation reports and adoption reports for packaged innovations (the row 'reusable components' carries packaged assets to become maintained components, not reports; see the cross-domain contract's open question 2) |
| `tech-experimentation-innovation-1` | pt:subdomain/product-engineering | tech:subdomain/packaging-dissemination | Confirmation of what a team adopted (graph relates_to role); the only row runs out to the team ('packaged reusable assets') |
| `tech-experimentation-innovation-1` | pt:subdomain/domain-modeling-context-mapping | tech:subdomain/packaging-dissemination | That a team recorded a validation tooling version it depends on (Shared asset dependency tracking), as evidence of adoption |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | pt:subdomain/local-innovation | Report of adoption back to the originating Product Team (pt:journey/local-innovation-sharing, stage 7) |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/generalization-validation | The freshness tooling to be validated on more than one ontology (journey stage 2 to stage 3), and the validation result back for the offer (contract precondition 4). |
| `tech-knowledge-engineering-1` | pt:subdomain/catalog-stewardship-change-control | tech:subdomain/ontology-quality-validation-tooling | A Product Team's freshness results, for practice assessment (tech:journey/ontology-practice-assessment stage 1, gap); the row 'ontology validation tooling' runs one way. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | pt:journey/local-innovation-sharing stage 7 uses tech:capability/innovation-adoption-register as 'Report of adoption back to the originating team' (to a Product Team), while the graph description has it pass adopters to the one register in Reusable frameworks & components. Files: ontologies/product-team/domain-models/journey-map.md and ontologies/technical/knowledge-graph/graph.yaml. Would change: a journey's stages (pt:journey/local-innovation-sharing stage 7 may need a different capability). Agents: pt-product-evolution and tech-experimentation-innovation. |
| `tech-experimentation-innovation-1` | The graph relates the capability to pt:subdomain/product-engineering for 'confirmation of what was adopted', but in this journey the adopting team records the validation tooling version in pt:capability/shared-asset-dependency-tracking (Domain modeling & context mapping). Files: ontologies/technical/knowledge-graph/graph.yaml and ontologies/product-team/knowledge-catalog/capabilities/shared-asset-dependency-tracking.md. Would change: none of the three; park in ontologies/technical/domain-models/domain-map.md open questions. |
| `tech-knowledge-engineering-1` | Guide 6 (Proposed) lists 'Does the tool catalog match the deployed API version?' under Freshness, which the Technical domain map places in Ontology quality & validation tooling, while the same domain map gives CI/CD practices & pipeline tooling 'checks that reject missing or stale documentation and permissions and that refresh the MCP catalog'. Two places in the Technical Team for one check; would change a capability's owner only if a capability is created for it, otherwise none; park in ontologies/technical/domain-models/domain-map.md. Needs agreement from tech-delivery-practices-tooling. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | The line between Pipeline ontology checks (packaging measurements as checks) and Ontology check integration (packaging checks as pipeline steps) is drawn only by the graph descriptions; needs agreement from tech-knowledge-engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The graph's mode reason says 'a role approves the packaging' without naming it; the owner, Pipeline tooling engineer, is taken as Proposed approver. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The row 'automation' (Automation & agent tooling to CI/CD practices & pipeline tooling) has no cross-domain contract; Automation & agent tooling owns what is exposed and should write it when Pipeline automation is taken through phase 5. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the existing cross-domain contract ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks should be extended with packaged ontology pipeline steps (its open question 1) waits on the route question. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How teams running a faulty packaged step are warned and given a corrected version (tech:journey/ontology-quality-tool-fault; Responding to a fault in delivery tooling). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether packaged pipeline steps are listed in the register of recommendations and adoptions (stage 6 gap); needs agreement from tech-architecture-standards. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What makes a packaged innovation recommended and which role decides (tech.undecided.innovation-recommendation-decision-not-defined). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether changes and withdrawals of a recommendation of a packaged innovation pass through Innovation adoption reporting or go straight to the register. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | The capability's graph id keeps the slug 'innovation-adoption-register' though it is labelled 'Innovation adoption reporting' and keeps no register; ids are stable, so only the label carries the meaning. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Innovation disseminator role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | What the freshness criteria are (source review date, changed source, tool catalog against deployed API version, stale_after); none are written by Ontology engineering methods. | ontologies/technical/domain-models/domain-map.md (Knowledge Engineering open questions) |
| `tech-knowledge-engineering-1` | How often entries and RAG sources are reviewed, and whether the freshness tooling sets the period or only reads dates teams set (pt:catalog/capability/rag-source-curation open question 3). | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | What a freshness report says when a source's date or version cannot be read; Proposed: 'not determined', never 'fresh'. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | In which fields a product ontology records review dates and source versions (stale_after is Proposed in guide 8; this repository's catalogs carry none). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether checking the tool catalog against the deployed API version (guide 6, Freshness) sits in Ontology freshness measurement or in CI/CD practices & pipeline tooling (Documentation and permissions checks, MCP catalog refresh); needs agreement from tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether freshness tooling is listed in the one register of recommendations and adoptions (journey stage 6 gap); needs agreement from tech-architecture-standards. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Three near-identical 'results sharing not defined' codes now exist for coverage, consistency and freshness on the same row; a single code for the row could replace them. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | realization left not_decided as the brief requires; the sibling coverage and consistency tool designs carry a Component sourcing proposal of 'build'. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
