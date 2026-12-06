---
id: mgmt:domain-model/review/corporate-continuity-plan
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping the corporate continuity plan ready

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-continuity-plan` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`, `mgmt-team-management-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | Who finds that a Management Team key-person dependency can be relieved only by a new member (the responsibilities steward, the membership steward, or the team by consensus)? | The specification's outcome of 'A dependency only a new member can relieve is an input to the need, not a vacancy' and the accountable role for that hand-over |
| `mgmt-team-management-1` | May the Management Team's input to the corporate continuity plan name the member a dependency rests on, or only the responsibility? | The outcome of the specification scenario 'The continuity plan receives the team's input without taking over the team's view' and of Corporate continuity planning's input (personal data in the plan) |
| `mgmt-team-management-pass2-mgmt` | Which Management Team role gives the team's input on critical people at stage 1 of 'Keeping the corporate continuity plan ready'? The stage names the continuity coordinator, the corporate buyer, the workplace technology administrator and the treasurer, but not the Management Team responsibilities steward, who owns Key-person dependency management and is the only caller of issue-continuity-input. | The roles of stage 1 of mgmt:journey/corporate-continuity-plan |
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
| `mgmt-team-management-1` | mgmt:subdomain/responsibilities-tmlus | mgmt:subdomain/enterprise-risk | The Management Team's input on critical people (which responsibilities depend on a single member) to Corporate continuity planning, journey stage 1 |
| `mgmt-team-management-1` | mgmt:subdomain/responsibilities-tmlus | mgmt:subdomain/enterprise-risk | The Management Team's aggregate people-risk signal (graph relation; journey gap, mgmt-key-person-dependency stage 5) |
| `mgmt-team-management-1` | mgmt:subdomain/responsibilities-tmlus | mgmt:subdomain/workplace-technology-support | Accounts critical to the team's work that only one member holds, for emergency access (graph relation) |
| `mgmt-team-management-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/responsibilities-tmlus | The call for inputs on critical people when the corporate continuity plan is prepared or revised |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether any law bears on recording that a business process depends on one employee, or on passing that fact to an internal risk or continuity function | US federal and the states involved (not listed); Canada federal and provincial | Employment and employee-privacy law; regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | How often the Management Team reviews its key-person dependency, and which changes in people trigger a review. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | Who confirms a listed key-person dependency finding in the Management Team (the Product Team has its Continuity steward agree findings). | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | How Key-person dependency management, Responsibility coverage review and Responsibility deputy cover divide the work, and whether a responsibility with a named deputy can still be a key-person dependency. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | The Management Team has no catalog policy of its own for the decision 'Each team manages its own key-person dependency'; only the Product Team's policy states it. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | Whether an aggregate of the Management Team's key-person dependency can avoid pointing to one person in a team this small. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | mgmt.not-ready.allocation-of-responsibilities-missing is worded for the coverage review; it is now reused by deputy cover and key-person dependency management and its meaning would need widening. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-1` | Role question: who holds the Management Team responsibilities steward role. | ontologies/management/domain-models/domain-map.md (Open questions, 7) |
| `mgmt-team-management-pass2-mgmt` | The two sides of the stage 1 hand-over do not match: issue-continuity-input sends 'Which of the Management Team's responsibilities depend on a single member' (by responsibility) to mgmt:subdomain/enterprise-risk; propose-continuity-plan takes 'The Management Team's own key-person dependency' from 'open', 'by role only', required open. No operation of Corporate continuity planning outputs the call for inputs that issue-continuity-input takes from the coordinator. | ontologies/management/domain-models/reviews/corporate-continuity-plan.md (consolidation of the two tools files and contracts) |
| `mgmt-team-management-pass2-mgmt` | No edge or operation carries an exercise finding about a Management Team single holder back to Key-person dependency management, and no event from Responsibilities & TMLUs signals a change in membership or responsibilities to Enterprise risk, though 'a change in people' is in the journey's trigger. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-pass2-mgmt` | Whether the corporate continuity plan may be drafted or approved without the Management Team's input on critical people (precondition 1 of the continuity contract asks for inputs gathered; the team's input is required open); no scenario covers it. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-team-management-pass2-mgmt` | Question ids use the prefix 'mgmt-keypersoncontinuity-' rather than a bare journey word, to avoid colliding with other agents appending questions for the same journey at the same time. | none (note for the apply step) |
| `sourcing` | Whether one fault-warning workflow should serve Generator, Adopter, Agent tooling and Shared model fault notification, given shared-model warnings were proposed in the semantic model registry. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Backup and recovery tooling is demonstrated in the sandboxes, not in the publishing application; the line with Monitoring tooling provision is open. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether process measures in the team work planning application may show an individual member's work needs Data Management & Security review. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether Technical Team services are reviewed in the service request desk alongside Business Support's. | ontologies/management/domain-models/domain-map.md (open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
