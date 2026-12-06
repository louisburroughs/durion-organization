---
id: tech:domain-model/review/agent-tooling-retirement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Retiring agent tooling or a generator

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/agent-tooling-retirement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-experimentation-innovation-1`, `tech-experimentation-innovation-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Are released MCP generators recorded in the one register of recommendations and adoptions? If not, the generator fault warning cannot reach every adopting team from the lab register. | Specification outcome of tech:capability/generator-fault-notification (guarantee 3) and its proposed group. |
| `sourcing` | Who sets the limits of unattended sandbox upkeep, and where do records still to be kept go when a sandbox is retired? | Specification outcome of tech:capability/sandbox-upkeep (guarantees 2, 4 and 5); without limits the AI-autonomous mode cannot run. |
| `tech-experimentation-innovation-1` | When a tools-development sandbox is retired while it still holds records that must be kept (under a legal hold, or before their published period has passed), are the records kept in the sandbox, which then is not fully retired, or moved somewhere they are kept, and where? | The outcome of the specification's retirement scenarios and the journey's outcome ('its sandboxes are retired'); possibly a stage that moves records before retirement. |
| `tech-experimentation-innovation-pass2-tech` | Should stage 5 of tech:journey/agent-tooling-retirement ('Retirement of sandboxes and records') also use bss:capability/legal-hold-handling? Sandbox upkeep's guarantee 4 (no record under a legal hold is disposed of) depends on a hold reaching Tools-development sandboxes, and Legal hold handling is the capability that tells holders to suspend disposal and that a hold is lifted; today the stage uses only Retention schedule management, and Legal hold handling addresses its notices only to Workplace technology & support. | The capabilities of the journey's stage 5, and the inputs of the sandbox-upkeep contract (where a legal hold comes from) and of its tool design. |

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
| `tech-experimentation-innovation-1` | tech:subdomain/reusable-frameworks-components (and tech:subdomain/consensus-decisions-escalation) | tech:subdomain/tools-development-sandboxes | Notice that agent tooling or a generator is retired and withdrawn from the register, so the sandboxes kept for it are no longer needed (tech:journey/agent-tooling-retirement, stages 2 and 3 to 5) |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling and tech:subdomain/mcp-tool-generation | tech:subdomain/tools-development-sandboxes | Which sandboxes are kept for the agent tooling or generator being retired |
| `tech-experimentation-innovation-1` | bss:subdomain/records-management-retention | tech:subdomain/tools-development-sandboxes | The published retention periods and legal holds for records held in sandboxes (journey map 'Leads to: bss Records management & retention: retention rules for sandbox records'; bss policy open question 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether any rule requires keeping, or bars disposing of, the contents of a non-production software environment (for example logs written by an AI agent under test) when it is decommissioned | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on records retention and on personal data in test environments |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | No contradiction found. Tension noted, not a conflict between teams: the journey's outcome ('its sandboxes are retired') and the Business Support decision that the holder keeps a record for its period and under a legal hold cannot both hold for a sandbox still holding such records (see for_steward). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether one fault-warning workflow should serve Generator, Adopter, Agent tooling and Shared model fault notification, given shared-model warnings were proposed in the semantic model registry. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Backup and recovery tooling is demonstrated in the sandboxes, not in the publishing application; the line with Monitoring tooling provision is open. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether process measures in the team work planning application may show an individual member's work needs Data Management & Security review. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether Technical Team services are reviewed in the service request desk alongside Business Support's. | ontologies/management/domain-models/domain-map.md (open questions) |
| `tech-experimentation-innovation-1` | The limits of unattended sandbox upkeep, and which role sets them (graph mode reason 'within set limits'). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How the notice that a sandbox is no longer needed reaches Tools-development sandboxes, in this journey from Architecture & Standards or AI & Agent Engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which contents of a sandbox count as records (for example agent logs written during trials) and which may be discarded with it. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether retiring the sandboxes of agent tooling waits for migration help to adopters (stage 4) to end, for example while a demonstration still runs in one. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What 'current' means for a sandbox, and how often upkeep runs; no frequency or time limit is recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | A sandbox shared by several pieces of tooling or experiments, only one of which is retired. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | Two error codes name the same situation, no published retention period for a kind of record: bss.not-found.no-retention-period-published (retention-schedule-management contract) and tech.undecided.sandbox-record-retention-period (sandbox-upkeep contract). Which one a holder raises is not decided. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | The Business Support tool designs do not reach the sandbox holder: read-retention-period sends the period only to mgmt:role/employment-and-separation-officer and does not list tech:role/sandbox-steward as a caller; legal-hold-handling's notices go only to mgmt:subdomain/workplace-technology-support. Needs agreement from bss-data-management-security (Records management & retention). | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | tech:capability/consensus-decision-making (stage 2, agreement to retire) has no edge to tech:capability/sandbox-upkeep, although the sandbox-upkeep contract's precondition 3 names that agreement; only the register's 'precedes' (order only) is in the graph. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | No operation in sandbox-upkeep.yaml takes the notice that a legal hold is lifted, so nothing restarts the retirement of a sandbox kept back for held records; withdraw-sandbox does not list bss.declined.records-under-legal-hold or bss.not-ready.retention-period-not-passed, which only dispose-sandbox-records raises. Tool-design housekeeping. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | No state model says where a tools-development sandbox stands (in use, retiring with records kept, retired). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: passed
- `generate_tools --check`: passed
