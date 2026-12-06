---
id: tech:domain-model/review/reference-architecture-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reference architecture from proven pattern to retirement

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/reference-architecture-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-architecture-standards-1`, `tech-architecture-standards-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Are released MCP generators recorded in the one register of recommendations and adoptions? If not, the generator fault warning cannot reach every adopting team from the lab register. | Specification outcome of tech:capability/generator-fault-notification (guarantee 3) and its proposed group. |
| `sourcing` | Who sets the limits of unattended sandbox upkeep, and where do records still to be kept go when a sandbox is retired? | Specification outcome of tech:capability/sandbox-upkeep (guarantees 2, 4 and 5); without limits the AI-autonomous mode cannot run. |
| `tech-architecture-standards-1` | Must a reference architecture have an approved observability pattern and a confirmed demonstration before it is published? The entry reads the candidate journey outcome, the context-map row's 'Architectures include how to observe them' and the domain map as saying yes; no decision states it. | The outcome of the third scenario of tech:catalog/specification/reference-architecture-publication, and the requires edges to Observability pattern design and Architecture demonstration. |
| `tech-architecture-standards-1` | Does withdrawing a superseded reference architecture and telling the teams that adopted it belong to Reference architecture publication, or to a new capability? (gap on stage 6 of tech:journey/reference-architecture-lifecycle) | The journey's stage 6 (which capability fills it). |
| `tech-architecture-standards-1` | Is the Observability tooling engineer's view needed before the Reference architect approves an observability pattern? The role is on stage 3 but has no graph edge to Observability pattern design. | Who approves in the first scenario of tech:catalog/specification/observability-pattern-design, and the roles on stage 3. |
| `tech-architecture-standards-pass2-tech` | When a reference architecture is retired at stage 6, are its observability pattern (already made available to Reliability & observability practices) and any observability practice offered to SRE from it withdrawn or revised with it? The review notes ask only about the architecture and its adopting teams. | Stage 6 of tech:journey/reference-architecture-lifecycle (whether Observability pattern design and Observability pattern adoption, or a new capability, take part in it), and the guarantees of tech:catalog/contract/observability-pattern-design (open question 6). |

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
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/reference-architectures-patterns | That a team adopted a published reference architecture (needed to tell adopting teams when one is retired) |
| `tech-architecture-standards-1` | tech:subdomain/reliability-observability-practices | tech:subdomain/reference-architectures-patterns | A team's monitoring need where no observability pattern has been described (tech:journey/monitoring-tooling-lifecycle trigger) |
| `tech-architecture-standards-1` | tech:subdomain/reference-architectures-patterns | tech:subdomain/reusable-frameworks-components | A published reference architecture to be entered as a recommendation in the one register, if it is one (same domain, shared kernel; no row needed if it is decided to be one) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | What telemetry from a running product may capture about customers and users, and with what notice or consent | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on privacy and electronic monitoring (for example the FTC; the Office of the Privacy Commissioner of Canada) |
| `tech-architecture-standards-1` | Accessibility requirements for the front-end layers a reference architecture describes | US federal and the states involved (not listed); Canada federal and provincial | Statute and regulator guidance on digital accessibility |
| `tech-architecture-standards-1` | Licence terms of third-party and open-source components a reference architecture names | US federal copyright law and the contract law of the states involved (not listed); Canada federal and provincial | Licence texts and legal guidance on open-source licence obligations |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether one fault-warning workflow should serve Generator, Adopter, Agent tooling and Shared model fault notification, given shared-model warnings were proposed in the semantic model registry. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Backup and recovery tooling is demonstrated in the sandboxes, not in the publishing application; the line with Monitoring tooling provision is open. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether process measures in the team work planning application may show an individual member's work needs Data Management & Security review. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether Technical Team services are reviewed in the service request desk alongside Business Support's. | ontologies/management/domain-models/domain-map.md (open questions) |
| `tech-architecture-standards-1` | What an observability pattern contains, and what 'workable for a team that runs it' is checked against. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What counts as proven for a reference architecture, and whether a demonstration in a tools-development sandbox is enough (same question as for the pattern catalog). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a published reference architecture contains (layers, shared components, design system elements). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a published reference architecture is a recommendation the one register holds. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a reference architecture must draw on catalogued patterns, and whether one can be proposed as a standard (only 'proven patterns' reach Technical standards). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The Technical context map records no coupling pattern for Architecture & Standards to Product Teams. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Personal data a pattern may tell a team to capture, and which Business Support security and privacy policy applies; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect role. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | No capability or operation records a reference architecture as 'being prepared' before stage 4, yet Observability pattern design precondition 1 and tech.not-found.reference-architecture-not-found check for one, and propose-reference-architecture needs the approved pattern first; Architecture demonstration records only demonstrations. Which stage opens the architecture's record is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | Neither event is mirrored: tech:event/observability-pattern-design/observability-pattern-made-available has no consumer in observability-pattern-adoption.yaml, and tech:event/reference-architecture-publication/reference-architecture-published has none in pt architecture-and-framework-selection.yaml (events: []). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | No typed edge links stage 1 (Pattern catalog curation, Portability pattern capture) to stage 4, so the graph cannot say which capability supplies the proven work that publication's precondition 1 needs; tied to the parked question whether an architecture must draw on catalogued patterns. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | The competency-questions file changed on disk while this run appended; the block was anchored after tech-guideline-adoption-03 and another agent's block (tech:journey/mcp-specification-change-uptake) follows it. Sections are intact; order is not chronological. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
