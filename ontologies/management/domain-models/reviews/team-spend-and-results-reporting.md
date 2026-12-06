---
id: mgmt:domain-model/review/team-spend-and-results-reporting
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reporting spend and results to each team against its budget

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/team-spend-and-results-reporting` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-team-management-1`, `tech-team-management-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Are released MCP generators recorded in the one register of recommendations and adoptions? If not, the generator fault warning cannot reach every adopting team from the lab register. | Specification outcome of tech:capability/generator-fault-notification (guarantee 3) and its proposed group. |
| `sourcing` | Who sets the limits of unattended sandbox upkeep, and where do records still to be kept go when a sandbox is retired? | Specification outcome of tech:capability/sandbox-upkeep (guarantees 2, 4 and 5); without limits the AI-autonomous mode cannot run. |
| `tech-team-management-1` | What counts as a variance of the Technical Team's spending from its budget (measure, threshold, who is told and when)? Without it no scenario can say when an adjustment of plans is put to the team. | The specification's outcome for tech:capability/budget-tracking (scenario 'An adjustment of plans is put to the team, not made by the tracking'), and the same for the three other teams' tracking capabilities in stage 4. |
| `tech-team-management-1` | tech:journey/external-training-and-certification stage 4, 'Confirmation of budget and payment', uses tech:capability/budget-tracking; the contract says the tracking confirms and approves nothing. Should that stage use another capability (for example a team spending decision the Technical Team has no capability for)? | A journey's stages (tech:journey/external-training-and-certification, stage 4). |
| `tech-team-management-pass2-tech` | When the Technical Team cannot reach consensus on an adjustment of plans after a budget variance, while spending keeps departing from the budget, where does the matter go? Consensus decision-making records an escalation route for hiring decisions only, and tech:capability/escalation-to-management has no catalog entry; nor is it recorded whether an overspend the team cannot cover becomes a change to its budget (its own consensus) or a matter for the Management Team. | The specification's outcome for tech:capability/budget-tracking (scenario 'An adjustment of plans is put to the team, not made by the tracking' has no failure branch) and possibly the stages of tech:journey/budget-tracking-and-adjustment (an escalation stage after stage 3). |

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
| `tech-team-management-1` | tech:subdomain/team-budget-profit-share-allocation | tech:subdomain/consensus-decisions-escalation | A proposed adjustment of plans after a variance. Same domain (Team Management), where subdomains may share a model; listed only because the Technical context map records no links inside Team Management yet. |
| `tech-team-management-1` | tech:subdomain/team-budget-profit-share-allocation | tech:subdomain/project-management | The variance, for the adjustment of work plans. Same domain; same remark. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-team-management-1` | Already reported elsewhere, not resolved: mgmt:journey/team-spend-and-results-reporting stage 1 compiles supplier spend, while the Management decision of record and the context-map rows (including the Technical Team's) name expense and company-card spend only (mgmt:catalog/policy/spend-reported-back-to-each-team, open questions). |
| `tech-team-management-1` | Reading differs between teams: mgmt:capability/budget-spend-tracking's mode reason puts adjusting plans in work planning, outside the tracking; the Technical Team's (and Business Support's) mode reason keeps adjusting plans in the tracking with members' approval. Each team's own capability, so not a contradiction of ownership; the four stage-4 capabilities may want one reading. Files: ontologies/management/knowledge-catalog/capabilities/budget-spend-tracking.md, ontologies/technical/knowledge-catalog/capabilities/budget-tracking.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether one fault-warning workflow should serve Generator, Adopter, Agent tooling and Shared model fault notification, given shared-model warnings were proposed in the semantic model registry. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Backup and recovery tooling is demonstrated in the sandboxes, not in the publishing application; the line with Monitoring tooling provision is open. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether process measures in the team work planning application may show an individual member's work needs Data Management & Security review. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether Technical Team services are reviewed in the service request desk alongside Business Support's. | ontologies/management/domain-models/domain-map.md (open questions) |
| `tech-team-management-1` | No cross-domain contract exists for the Technical context-map row 'Expense and company-card spend reported against the team's budget' (Payables into Team budget & profit-share allocation). Payables exposes it, so mgmt-finance-investor-relations writes it; until then the tool design has no event. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether spend of a period that is not closed is tracked, and the schedule and period of the spend report (reused mgmt.undecided.spend-reporting-period). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | What 'results' the Technical Team receives in mgmt:journey/team-spend-and-results-reporting beside its spend; it has no product revenue, and how its funding becomes a budget or is followed against an envelope is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The graph relates tech:capability/budget-tracking to Payables only, while the other three teams' tracking capabilities also relate to Accounting & financial reporting ('source of the team's actuals'); whether the Technical Team compares anything beyond the spend report is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Edges outside this journey not reported: tech:capability/budget-tracking requires tech:capability/operating-budget-planning (precondition 1), and precedes or triggers consensus-decision-making and team-work-planning in tech:journey/budget-tracking-and-adjustment (stage 3). To be reported when that journey is run. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The contract's Rules enforced cites mgmt:catalog/policy/spend-reported-back-to-each-team and pt:catalog/invariant/consensus-not-voting; the graph needs governed_by edges from tech:capability/budget-tracking to mgmt:policy/spend-reported-back-to-each-team and pt:invariant/consensus-not-voting, or validate_catalog.py fails. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The contract reuses two Management error codes (mgmt.not-found.spend-report-not-issued, mgmt.undecided.spend-reporting-period) because the condition arises in Payables' report; confirm reuse across teams is acceptable. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | What an AI agent may draft under the secondary mode (AI-led and human-approved) for an adjustment of plans; no approval block is put on the proposal because the approval is the members' consensus. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the Team budget steward role. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-pass2-tech` | Hand-over written on one side only: budget tracking sends the variance to Project management and its propose-plan-adjustment operation requires 'the team's planned work' from Project management, but tech:catalog/contract/team-work-planning lists no variance or proposed adjustment among its inputs and sends its planned work only to Commitment matching. To be aligned when tech:journey/budget-tracking-and-adjustment is run. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-pass2-tech` | Dependency loop with no carrier: tech:capability/budget-tracking requires mgmt:capability/team-spend-reporting, whose precondition 3 (the team's budget is available to set the spend against) has nothing that makes it true; no context-map row carries the Technical Team's agreed budget from Team budget & profit-share allocation to the Management Team (mgmt:catalog/contract/team-spend-reporting, open question 2). Needs agreement from mgmt-finance-investor-relations on which side exposes it. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-pass2-tech` | Competency questions tech-spend-reporting-01 to 03 were appended while other agents appended to the same file; the section appears once and intact, but its position among the 6 December sections depends on the order of the concurrent edits. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
