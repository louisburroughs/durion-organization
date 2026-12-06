---
id: tech:domain-model/review/billing-service-sourcing-and-integration
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Sourcing and integrating the standard billing service

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/billing-service-sourcing-and-integration` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | In stage 5 of the billing journey, is a release of the standard billing integration made through Component maintenance and release, through Standard billing integration alone, or through both? Standard billing integration's contract already has the Component maintainer approve each change and publish each release; this capability's candidate mode has the role approve each release. | The journey's stage 5 (one capability or two) and the outcome of both specifications (one approval or two before a release of the integration is available). |
| `tech-architecture-standards-1` | What makes an adoption count for the register: the adopting team's confirmation, a report by a Technical Team role, or the product's own shipped-component record? And is a team ever asked to report an adoption? | The outcome of the register's second scenario and whether stage 7 has a hand-over from Billing integration operation to the register (a requires edge and a context-map row into the Technical Team); it also decides whether the deterministic mode can hold. |
| `tech-architecture-standards-1` | Does Component maintenance and release cover what products do not embed (generators, agent and pipeline tooling, off-boarding automation, a design system)? The journey map records that it does not cover pipeline tooling, yet thirteen journeys of other domains use it for such releases. | The stages of those journeys (they would need another release capability) and possibly a capability's owner (releases of tooling would sit with the domain that builds it). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/reusable-frameworks-components | A team's confirmation of what it adopted (here, that a product embeds the standard billing integration), for the register. The only row between the two runs out to the team. |
| `tech-architecture-standards-1` | tech:subdomain/packaging-dissemination | tech:subdomain/reusable-frameworks-components | Recommended packaged innovations and the teams that adopted them, for the one register (Innovation adoption reporting). The existing row carries 'reusable components' only. |
| `tech-architecture-standards-1` | bss:subdomain/records-management-retention | tech:subdomain/reusable-frameworks-components | The retention schedule and legal holds the register follows, and any confirmation back that an entry was kept or disposed of. |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | open (Business Support Team; the subdomain was not established in this run) | Which teams adopted a recommended component, read from the register in bss:journey/vulnerability-remediation (stage 2) and bss:journey/open-source-licence-clearance (stage 4). |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | mgmt:subdomain/standards | What the register shows, read in mgmt:journey/standard-retirement (stage 2). |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | pt:subdomain/devops | Releases of shared components reach a product's pipelines and running product; the row 'frameworks, standard billing integration' ends in Product engineering (the same point the billing integration's cross-domain contract raises). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | Licence terms and other legal duties that attach to a framework or component Durion releases for its products to embed, including third-party and open-source material inside it | US (federal copyright law; contract law of the states involved, not listed); Canada (federal and provincial) | Statute or regulator guidance, and the licences themselves; Business Support's Legal (open-source licence advice) |
| `tech-architecture-standards-1` | Whether any law, regulation or customer contract requires a record of the software components a product ships or depends on (a software bill of materials), which would bear on what the register and the products' own records must hold | US (federal, and the states involved, not listed); Canada (federal and provincial) | Regulator or standards-body publication |
| `tech-architecture-standards-1` | How long a register of recommended components and their adopters must or may be kept; no retention period is written for any kind of record | US (federal and the states involved, not listed); Canada | Business Support's retention schedule, and the law it rests on |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | Within the Technical Team, not cross-team: the journey map (tech:journey/pipeline-tooling-development, stage 5 gap) says Component maintenance and release 'covers embedded components, not pipeline tooling', while journeys of AI & Agent Engineering, Delivery Practices & Tooling and Experimentation & Innovation use it to release generators, agent tooling, off-boarding automation and packaged innovations. Would change those journeys' stages; raised under for_steward. |
| `tech-architecture-standards-1` | Technical context map and Product Team context map both end the row 'frameworks, standard billing integration' in Product engineering, while the Product Team's capability that embeds and runs the billing integration sits in DevOps (ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md). Already raised by the billing integration's cross-domain contract; it would change no stage, owner or outcome here. Park in the Product Team domain map. |
| `tech-architecture-standards-1` | Standard billing integration's contract (same domain, same subdomain) and this run's Component maintenance and release contract both describe approving and publishing a release of the integration. Not a contradiction of rules, but two candidate routes for one release; raised under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | What is checked before a release of a shared component is approved (approved standards, security and privacy policies, licence clearance, sandbox testing). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a version means, what may change between versions and how long an earlier release stays available. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How adopting teams are told of a release and whether a team must ever take one (the billing integration's contract asks the same). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Planned retirement of a healthy but superseded component has no capability (gap in tech:journey/shared-component-lifecycle, stage 6). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What counts as a recommendation the register holds beyond components and packaged innovations (the graph adds frameworks; journeys add reference architectures, a design system and tooling), and whether each release is an entry. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | When and against what the register is reconciled with products' shipped-component records. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who outside the Technical Team may read the register (Business Support and Management journeys use it; no context-map row). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No retention period is set for the register's entries, and how a legal hold reaches the Technical Team is not recorded. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The cross-domain contract reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration still marks its 'Frameworks' row open (its open question 1); it can now be filled from the Component maintenance and release contract. Not edited in this run. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The gap text in tech:journey/pipeline-tooling-adoption stage 4 ('Two adoption registers exist as candidates') is stale: the graph node tech:capability/innovation-adoption-register is now labelled 'Innovation adoption reporting' and passes to the one register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The domain map says the register covers 'components and packaged innovations'; the graph description says 'components, frameworks and packaged innovations'. The entry follows the graph description and the policy quotes the decision. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Role questions: who holds the Component maintainer role; whether the Innovation disseminator and a Product Team role may write to the register themselves. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The register's mode is deterministic, yet every command in the tool design is called by a role, because the events that would drive it by rule are not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No review of the tool designs' personal-data flags (all false) by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The event tech:event/component-maintenance-and-release/component-release-published refers to a cross-domain contract whose frameworks half is open; the Product Team side has no matching event. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
