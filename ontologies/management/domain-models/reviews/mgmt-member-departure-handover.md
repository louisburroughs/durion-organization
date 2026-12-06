---
id: mgmt:domain-model/review/mgmt-member-departure-handover
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handing over a departing Management Team member's responsibilities

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/mgmt-member-departure-handover` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`, `mgmt-team-management-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | In a departure, does Responsibility allocation (with the team's consensus) decide who takes each of the departing member's responsibilities, with Member departure handover only listing them and carrying the decision out; or does the handover decide? (Already raised by the handover contract; the allocation contract takes the first reading in its scenarios, but records nothing on either capability's word until it is answered.) | a specification's outcome (responsibility-allocation and member-departure-handover) and possibly the stages of mgmt:journey/mgmt-member-departure-handover |
| `mgmt-team-management-1` | Who approves a commitment match: is the member's confirmation the approval, or does the Management Team work coordinator also approve (the tool design proposes both)? | a specification's outcome (commitment-matching, scenario 'Planned work is matched to a member who confirms it') |
| `mgmt-team-management-1` | What follows for planned work no member's commitments cover: replanning, Responsibility allocation, the team's consensus, or a membership need? | a specification's outcome (commitment-matching) and possibly the journeys' stages (whether a stage after matching refers unmatched work on) |
| `mgmt-team-management-pass2-mgmt` | Must Commitment matching at stage 5 wait until the departing member's responsibilities have been reallocated at stage 4 (the allocation after the change), or may it match against whatever allocation is recorded? Precondition 2 of the commitment-matching contract and its requires edge to responsibility-allocation accept the allocation in force before stage 4, which still names the departing member. | a specification's outcome (commitment-matching, scenario 'A departing member's open commitments are matched to the members who remain') and the commitment-matching requires edge's meaning |
| `mgmt-team-management-pass2-mgmt` | If Responsibility allocation decides who takes each departing member's responsibility (the first reading of the review notes' first question), must the gap that needs a new member be reported after stage 4 rather than by the handover at stage 3? As written, the handover reports its gap before anyone has been asked, and a responsibility found to have no taker at stage 4 has no route to stage 7 (Membership needs assessment). | a specification's outcome (member-departure-handover guarantee 3, responsibility-allocation output 'A responsibility no member takes on') and possibly the stages of mgmt:journey/mgmt-member-departure-handover |
| `sourcing` | Are released MCP generators recorded in the one register of recommendations and adoptions? If not, the generator fault warning cannot reach every adopting team from the lab register. | Specification outcome of tech:capability/generator-fault-notification (guarantee 3) and its proposed group. |
| `sourcing` | Who sets the limits of unattended sandbox upkeep, and where do records still to be kept go when a sandbox is retired? | Specification outcome of tech:capability/sandbox-upkeep (guarantees 2, 4 and 5); without limits the AI-autonomous mode cannot run. |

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
| `mgmt-team-management-1` | mgmt:subdomain/payroll-benefits | mgmt:subdomain/project-management | Notice to the Management Team's work coordination that a member will be on leave, for planning (mgmt:journey/leave-request, stage 3, Commitment matching); already listed in mgmt:catalog/contract/leave-administration open question 4. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether any law limits what a team may be told about a colleague's leave or absence when work is replanned around it (for example confidentiality of medical or protected-leave information). | US federal and the states involved (not listed); then Canada, federal and provincial | Regulator guidance (US Department of Labor on FMLA records; EEOC on medical information); Canadian federal and provincial employment standards and privacy regulators |
| `mgmt-team-management-1` | Whether any law bears on reallocating the responsibilities of a person on protected leave, or on handing them back on return (job restoration). | US federal and the states involved (not listed); then Canada, federal and provincial | US Department of Labor (FMLA job restoration); state leave laws; Canada Labour Code and provincial employment standards |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-team-management-1` | Business Support's Responsibility allocation (bss:capability/responsibility-allocation) is human-only with an AI-assisted secondary mode and leaves open whether an allocation needs the team's consensus; the Management Team's is AI-assisted and its journeys place reallocation 'by consensus'. The domain maps say the same TMLU framework applies to every team. Would change: none of a journey's stages, owners or outcomes in this journey; park in ontologies/management/domain-models/domain-map.md open questions (and Business Support's). |
| `mgmt-team-management-1` | The Technical Team's Commitment matching (tech:capability/commitment-matching) matches to 'commitments members have made in their TMLUs'; the Management Team's cannot read TMLUs while they are not ratified for Management Team members, so it matches against the allocation of responsibilities. Would change: none; park in ontologies/management/domain-models/domain-map.md open question 2. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | Whether matching comes before or after the plan is approved (team-work-planning open question 5). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Whether a responsibility is a subdomain, a role or something finer (shared with the coverage review). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Whether the team's consensus on an allocation is also recorded in Team decision recording. | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Where a responsibility no member takes on goes from Responsibility allocation (directly to Membership & hiring, or only through the handover's gap and the coverage review). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Allocation touching the CEO's or CTO's named authority; return from a long absence; responsibilities during an open complaint: each is an existing journey gap. | ontologies/management/domain-models/domain-map.md, Open questions (6 for named authority) |
| `mgmt-team-management-1` | No Decisions-from-review row on long absence is stated as a catalog policy; several Management contracts rely on it ('Where does a team member's long absence sit?'). A policy could be written once its owner domain is agreed (split between Payroll & benefits and each team). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | The existing codes mgmt.not-ready.allocation-of-responsibilities-missing and mgmt.undecided.management-tmlu-not-ratified are reused with a wider meaning than errors.md gives them; errors.md wording would need widening. | ontologies/management/knowledge-catalog/contracts/errors.md (main session) |
| `mgmt-team-management-1` | Role questions: who holds the responsibilities steward and work coordinator roles; members have no graph role, so a member's acceptance and confirmation have no caller role. | ontologies/management/domain-models/domain-map.md, open question 7 |
| `mgmt-team-management-pass2-mgmt` | Graph and catalog disagree on rules: mgmt:capability/commitment-matching is governed_by pt:invariant/consensus-not-voting in the graph, but its entry says the invariant is 'not enforced here' and its contract says no rule governs it; mgmt:capability/responsibility-allocation is governed_by mgmt:policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance in the graph and entry, but its contract's 'Rules enforced' and specification '# rules:' header omit it. | main session (ontologies/management/knowledge-graph/graph.yaml and the two contracts) |
| `mgmt-team-management-pass2-mgmt` | No typed edge joins mgmt:capability/member-departure-handover to mgmt:capability/team-work-planning, although planning's input 'A member's open commitments to replan' comes from the handover's output. | main session (ontologies/management/knowledge-graph/graph.yaml) |
| `mgmt-team-management-pass2-mgmt` | contracts/team-work-planning.md open question 5 says 'Commitment matching has no contract yet'; it now has one. | main session (ontologies/management/knowledge-catalog/contracts/team-work-planning.md) |
| `mgmt-team-management-pass2-mgmt` | In the tool designs, propose-commitment-match and approve-commitment-match both carry an approval block with the work coordinator as approver, so a match would be approved twice; record-allocation has no approval block and names no operation of consensus-decision-making as the source of the team's consensus. | ontologies/management/domain-models/reviews/mgmt-member-departure-handover.md (tool design review) |
| `mgmt-team-management-pass2-mgmt` | mgmt:capability/membership-needs-assessment (stage 7) has no contract of its own, and the slot's input 'The team's views of its work, responsibilities and members' commitments' is not bound for the Management Team. | ontologies/management/domain-models/domain-map.md, Open questions |
| `sourcing` | Whether one fault-warning workflow should serve Generator, Adopter, Agent tooling and Shared model fault notification, given shared-model warnings were proposed in the semantic model registry. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Backup and recovery tooling is demonstrated in the sandboxes, not in the publishing application; the line with Monitoring tooling provision is open. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether process measures in the team work planning application may show an individual member's work needs Data Management & Security review. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether Technical Team services are reviewed in the service request desk alongside Business Support's. | ontologies/management/domain-models/domain-map.md (open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
