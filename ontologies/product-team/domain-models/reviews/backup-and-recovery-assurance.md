---
id: pt:domain-model/review/backup-and-recovery-assurance
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Assuring backup and recovery

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/backup-and-recovery-assurance` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-delivery-practices-tooling-1`, `tech-delivery-practices-tooling-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Are released MCP generators recorded in the one register of recommendations and adoptions? If not, the generator fault warning cannot reach every adopting team from the lab register. | Specification outcome of tech:capability/generator-fault-notification (guarantee 3) and its proposed group. |
| `sourcing` | Who sets the limits of unattended sandbox upkeep, and where do records still to be kept go when a sandbox is retired? | Specification outcome of tech:capability/sandbox-upkeep (guarantees 2, 4 and 5); without limits the AI-autonomous mode cannot run. |
| `tech-delivery-practices-tooling-1` | Stage 4 ('Intake of the approved requirements and practice by the team') uses Backup and recovery practice with the Site reliability engineer and the Standards steward, but this capability only offers a practice, the Standards steward has no edge to it, and publishing approved requirements sits in Standards publication and versioning, which the journey does not use. Should stage 4 use Standards publication and versioning (and a Product Team intake capability) instead of, or beside, this capability? | The capabilities and roles of stage 4 of pt:journey/backup-and-recovery-assurance |
| `tech-delivery-practices-tooling-1` | No backup and recovery requirements are approved yet. May a general backup and recovery practice be offered to Product Teams before Standards approves any, or is nothing offered until then? | The outcome of the first scenario of tech:catalog/specification/backup-and-recovery-practice (and precondition 3 of its contract) |
| `tech-delivery-practices-tooling-pass2-tech` | Should a shortfall a team's recovery rehearsal finds (stage 7) that traces to the offered practice or its tooling be passed back to Reliability & observability practices, so the journey's correction (stage 9) can include a revision of the practice? Today stage 9 uses only Product Team capabilities and no edge or output returns to the practice. | The capabilities of stage 9 of pt:journey/backup-and-recovery-assurance, and an output of pt:catalog/contract/recovery-exercising |
| `tech-delivery-practices-tooling-pass2-tech` | Backup and restore operation (DevOps, stage 5) names no input from Backup and recovery practice although the journey puts the practice's use before it and the tool design lists the Delivery engineer as a caller. Should its contract take the offered practice as an input (when it exists), as Recovery exercising does? | The inputs of pt:catalog/contract/backup-and-restore-operation and the specification outcome that a backup is set up with or without an offered practice |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `tech:capability/reliability-practice-guidance`, `tech:capability/backup-and-recovery-practice`, `tech:capability/rule-correctness-review-method`, `tech:capability/observability-pattern-design`, `tech:capability/reference-architecture-publication` | None |
| None | None | `tech:capability/sandbox-upkeep` | None |
| None | None | `tech:capability/generator-fault-notification`, `tech:capability/adopter-fault-notification` | None |
| None | None | `tech:capability/generator-validation-for-other-languages` | None |
| None | None | `mgmt:capability/key-person-dependency-management`, `mgmt:capability/commitment-matching`, `mgmt:capability/responsibility-allocation` | None |
| None | None | `bss:capability/team-process-improvement`, `tech:capability/team-process-improvement` | None |
| None | None | `mgmt:capability/service-performance-review` | None |
| None | None | `tech:capability/budget-tracking` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `tech:capability/sandbox-upkeep` | build | tools-development sandboxes | Proposal: keeping and retiring the Technical Team's own sandboxes is the same work as Sandbox provisioning and Non-production isolation, already proposed as sandboxes Durion provisions. Retirement must call the retention schedule and legal holds rather than hold its own periods. | Nothing in production, and no Product Team's sandbox or product, is changed or retired (guarantee 3).<br>No record under a legal hold, or before its published retention period, is disposed of (guarantees 4 and 5).<br>Where no period is published, nothing is disposed of on an assumed period (guarantee 6). |
| `tech:capability/reliability-practice-guidance` | buy | practice publishing | Proposal: an accepted practice offered once to every Product Team is versioned publishing, as for Incident practice guidance and Observability pattern adoption. Nothing in it runs in a product. | Only a practice the Reliability practice engineer accepted is offered; a declined draft reaches no team (guarantees 1 and 2).<br>An offered practice binds no team; only an approved standard binds (guarantee 5). |
| `tech:capability/backup-and-recovery-practice` | buy | practice publishing | Proposal: the practice is published like the other reliability practices; its tooling is demonstrated in the tools-development sandboxes already proposed, not in the publishing application. The Technical Team backs up and restores no product. | Only an accepted practice is offered; offered practices are unchanged by a declined draft (guarantees 1 and 2).<br>Recovery is demonstrated only in the Technical Team's sandboxes; no product is backed up, restored or rehearsed (guarantees 4 and 5).<br>An offered practice binds no team and adds nothing to the approved requirements (guarantee 6). |
| `mgmt:capability/key-person-dependency-management` | build | team register | Proposal: the dependency list is kept with the team's responsibilities, beside Responsibility coverage review and Responsibility deputy cover in the team register Durion builds. It reads the register and grants no access. | Names no deputy, reallocates no responsibility and opens no vacancy (guarantees 2 and 3).<br>Holds, grants and uses no access (guarantee 5).<br>Passes nothing to Enterprise risk and names no member in the continuity input while those questions are open (guarantee 6). |
| `tech:capability/generator-fault-notification` | build | lab register | Proposal: the warning reads who adopted a generator from the one register of recommendations and adoptions, like Agent tooling fault notification, so it sits in the same lab register. The fix itself is built in the sandboxes, not here. | No warning reaches a team until the MCP generator maintainer has confirmed the fault and approved it (guarantee 1).<br>An approved warning reaches every adopting team the register shows and names teams, never a person (guarantee 3).<br>No product's MCP tool catalog is regenerated, changed or held (guarantee 4). |
| `tech:capability/adopter-fault-notification` | build | lab register | Proposal: the same warning workflow over the same register as Generator fault notification and Agent tooling fault notification. One warning workflow serves all three. | A warning is sent only once the Innovation disseminator approved it and only on a confirmed fault (guarantees 1 and 4).<br>An approved warning reaches every adopting team the register shows and names teams, never a person (guarantee 2).<br>The warning requires nothing of a team and corrects or withdraws no component (guarantees 5 and 6). |
| `tech:capability/rule-correctness-review-method` | buy | method publishing | Proposal: a method set in versions and offered to Product Teams, like Ontology rule correction method, already in the publishing application. Nothing in it touches a team's catalog. | Only a version the Ontology quality toolsmith has set is offered; a draft is never shown as the method (guarantee 1).<br>Judges, confirms or changes nothing in a team's ontology and binds no team until Standards approves it (guarantees 4 and 5).<br>A team's case reaches the method only by the team's choice (guarantee 6). |
| `tech:capability/observability-pattern-design` | buy | pattern publishing | Proposal: a pattern approved by the Reference architect and recorded with its reference architecture is versioned publishing, like Observability pattern adoption and Pattern catalog curation. Nothing is installed or monitored in a product. | A pattern is made available only once the Reference architect approved it (guarantees 1 and 2).<br>Described, not run: nothing is installed, operated or monitored in a product (guarantee 3).<br>A pattern binds no team (guarantee 4). |
| `tech:capability/reference-architecture-publication` | buy | architecture publishing | Proposal: publishing a vouched-for architecture with its observability pattern is the same publishing application as the pattern itself. It must not write to the register of recommendations and adoptions. | Not published without the Reference architect's vouching, its approved observability pattern and a confirmed demonstration (guarantees 2 and 3).<br>A published architecture is advice and requires nothing of any team (guarantee 4).<br>Records no recommendation and no adoption in the register (guarantee 5). |
| `mgmt:capability/commitment-matching` | build | team register | Proposal: the same as the Technical Team's Commitment matching, already proposed in the team register Durion builds. It reads the plan and the allocation and writes neither. | A proposed match binds no member until the member confirmed it and it is approved (guarantees 1 and 2).<br>Allocates no responsibility and changes no TMLU (guarantee 4).<br>Holds no reason for absence or departure and no TMLU content (guarantee 5). |
| `mgmt:capability/responsibility-allocation` | build | team register | Proposal: the same as the Technical Team's Responsibility allocation, already proposed in the team register Durion builds. The register holds the allocation other capabilities read. | An allocation is recorded only with the member's acceptance and the team's consensus; a proposal binds no one (guarantees 1 and 2).<br>No allocation is settled by vote or tie-breaker (guarantee 3).<br>Holds no reason for a member's departure or absence (guarantee 5). |
| `bss:capability/team-process-improvement` | buy | team work planning | Proposal: a proposed change, the team's consensus and the hand-over to Team work planning sit naturally in the team work planning application already proposed. Measures come in as figures from service reporting, never per member. | A change is carried out only once the team adopted it by consensus; an AI draft changes nothing (guarantees 1 and 2).<br>Alters no service agreement and no published service level (guarantee 3).<br>No central quality function approves a change (guarantee 5). |
| `mgmt:capability/service-performance-review` | buy | service management | Proposal: the review compares reported performance with the agreement held for Service agreement management, already proposed in the Business Support service request desk. Keeping agreement and review together avoids a hand-over. | Nothing is reviewed without a reported measure; a drafted or declined review is never the result (guarantees 2 and 3).<br>A review changes no service agreement by itself (guarantee 4).<br>Usage is never a basis for charging, and no coaching content is carried (guarantee 6). |
| `tech:capability/team-process-improvement` | buy | team work planning | Proposal: same group as Business Support's Team process improvement and the Technical Team's Progress tracking. Recording an agreed change stays with team decision record keeping in the team register. | A measurement or an AI draft is only a proposal; a change stands only once the team agreed it by consensus (guarantees 1 and 2).<br>Changes no work plan itself (guarantee 3).<br>Changes no other team's processes, service agreement or published service level (guarantee 5). |
| `tech:capability/budget-tracking` | buy | team budget | Proposal: following a team's own spend against its budget is what the team budget application already proposed for the other teams' budget tracking does. It must show only reported spend and never write to the budget or the books. | Shows only reported spend and a budget the team set; nothing is estimated (guarantee 2).<br>Changes neither the operating budget nor the books, and approves or refuses no spending (guarantees 4 and 5).<br>Another team's spend is never tracked here (guarantee 6). |
| `tech:capability/generator-validation-for-other-languages` | build | catalog generators | Proposal: comparing catalogs from two generators on the same inputs belongs with MCP tool catalog generation in the API and tool catalog generators, run in the tools-development sandboxes. The comparison is deterministic and Durion-specific. | Recorded as equivalent only to a named reference version after comparison on the same inputs (guarantee 1).<br>No finding rests on an unapproved AI-written test suite or an unexplained difference (guarantee 2).<br>Runs only in tools-development sandboxes and binds no team (guarantee 4). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/sre | Backup and recovery practice and tooling for recovery exercising; the only row carries 'observability practices & tooling' and whether it also carries this is not recorded |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/devops | Backup and restore practice and tooling (backup and restore exercises as pipeline jobs) for Backup and restore operation, which sits in DevOps |
| `tech-delivery-practices-tooling-1` | mgmt:subdomain/standards | tech:subdomain/reliability-observability-practices | The approved backup and recovery requirements the practice is written to meet |
| `tech-delivery-practices-tooling-1` | tech:subdomain/technical-standards | tech:subdomain/reliability-observability-practices | Check definitions for the approved backup and recovery requirements (same stage 3); different domains, so only an agreed message may cross |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether any law or customer contract requires backups or recovery of a given form (frequency, retention, recovery time) that a practice offered to Product Teams should reflect | US federal and the states where customers and data are (not listed); Canada federal and provincial | Regulator guidance or statute on data availability and backup for software providers; customer contract terms |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | Where the practice lands in a Product Team: the Technical graph relates tech:capability/backup-and-recovery-practice only to pt:subdomain/sre ('backup, restore and recovery exercises for the team's product'), while the Product Team catalog places Backup and restore operation in DevOps (pt:catalog/capability/backup-and-restore-operation) and only Recovery exercising in SRE. Would change: none of a journey's stages, a capability's owner or a specification's outcome; park in ontologies/technical/domain-models/domain-map.md open questions (and the Product Team's). |
| `tech-delivery-practices-tooling-1` | Direction between practice and requirements: mgmt:catalog/capability/backup-and-recovery-requirements-approval cites a graph edge to Reliability & observability practices as 'source of the reliability practices the requirements build on' (practice feeds requirements), while this capability's graph description makes the practice follow the approved requirements. Both may hold in a cycle; no row carries either direction. Would change: none; park in ontologies/technical/domain-models/domain-map.md open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether one fault-warning workflow should serve Generator, Adopter, Agent tooling and Shared model fault notification, given shared-model warnings were proposed in the semantic model registry. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Backup and recovery tooling is demonstrated in the sandboxes, not in the publishing application; the line with Monitoring tooling provision is open. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether process measures in the team work planning application may show an individual member's work needs Data Management & Security review. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether Technical Team services are reviewed in the service request desk alongside Business Support's. | ontologies/management/domain-models/domain-map.md (open questions) |
| `tech-delivery-practices-tooling-1` | Which context-map rows carry backup and recovery practice and tooling to SRE and DevOps (needs agreement from pt-product-development). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which rows bring the approved requirements (from Standards) and check definitions (from Technical standards) to Reliability & observability practices (needs agreement from tech-architecture-standards and mgmt-shared-operations). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The line between Backup and recovery practice and Standards check definition (whether its tooling runs the checks), and with Monitoring tooling provision (tech.undecided.observability-tooling-split). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What is checked before a practice is accepted, and whether a recovery demonstration must come first. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded practice when the approved requirements are revised. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which data may enter a tools-development sandbox for a recovery demonstration (Business Support's security and privacy policies, not yet stated). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Reliability practice engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | The edge from Backup and recovery requirements approval to Backup and recovery practice is precedes, not requires, while precondition 3 makes approval binding for a practice offered as meeting the requirements; whether the edge should be requires once the route is agreed. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | No event is emitted when a backup and recovery practice is offered or changed, so teams using it are not told (tools file open question 1). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
