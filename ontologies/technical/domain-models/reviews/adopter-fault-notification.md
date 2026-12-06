---
id: tech:domain-model/review/adopter-fault-notification
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Warning adopters of a faulty packaged innovation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/adopter-fault-notification` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-experimentation-innovation-1`, `tech-experimentation-innovation-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Are released MCP generators recorded in the one register of recommendations and adoptions? If not, the generator fault warning cannot reach every adopting team from the lab register. | Specification outcome of tech:capability/generator-fault-notification (guarantee 3) and its proposed group. |
| `sourcing` | Who sets the limits of unattended sandbox upkeep, and where do records still to be kept go when a sandbox is retired? | Specification outcome of tech:capability/sandbox-upkeep (guarantees 2, 4 and 5); without limits the AI-autonomous mode cannot run. |
| `tech-experimentation-innovation-1` | When a faulty packaged innovation has been taken into the maintained reusable set as a shared component, does Adopter fault notification (Packaging & dissemination, stage 4) or Component advisory and withdrawal (Reusable frameworks & components, stage 5) warn the adopting teams, or both? Needs agreement from tech-architecture-standards. | The journey's stages (stages 4 and 5 both warn adopters) and the outcome of both capabilities' specifications. |
| `tech-experimentation-innovation-1` | Does Adopter fault notification cover faulty delivery tooling and ontology validation tooling, which tech:journey/delivery-tooling-fault-response (stage 3) and tech:journey/ontology-quality-tool-fault (stage 3) route to it although they are not packaged innovations? | A specification's outcome (this draft declines anything not a packaged innovation) and the stages of those two journeys. |
| `tech-experimentation-innovation-1` | Does a security-relevant fault in a packaged innovation also go to Business Support's Data Management & Security, and by what path (journey stage 4 gap)? | The journey's stages (a hand-over or a Business Support capability in stage 4) and the specification's outcome for security-relevant faults. |
| `tech-experimentation-innovation-pass2-tech` | When the faulty packaged innovation was never taken into the maintained reusable set, which capability corrects or withdraws it? Both stage 5 capabilities (Component maintenance and release, Component advisory and withdrawal) require a shared component in the maintained reusable set (precondition 1 of each; tech.declined.advisory-only-for-shared-components), so the journey's outcome 'a corrected or withdrawn component is released' cannot be reached for such an innovation. Needs agreement from tech-architecture-standards. | The journey's stage 5 (a capability in Packaging & dissemination or Generalization & validation to correct or withdraw a packaged innovation, or a narrower journey outcome) and the outcome of the stage 5 capabilities' specifications. |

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
| `tech-experimentation-innovation-1` | pt:subdomain/product-engineering (or pt:subdomain/customer-support) | tech:subdomain/packaging-dissemination | An adopting team's report of a fault in a packaged innovation (journey stage 1 gap; pt:catalog/capability/incident-intake-and-reporting open question 10). |
| `tech-experimentation-innovation-1` | tech:subdomain/reusable-frameworks-components | tech:subdomain/packaging-dissemination | The adopting teams of a packaged innovation, from the one register (the only row between them runs the other way, 'reusable components'). |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | pt:subdomain/product-engineering | The adopter fault warning with guidance; the row 'packaged reusable assets' is not recorded as carrying it. |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | bss:subdomain/security-operations-incident-response | A security-relevant confirmed fault in a packaged innovation (journey stage 4 gap). |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | tech:subdomain/reusable-frameworks-components | That a warning was issued and to which teams, so that stage 5 (correction or withdrawal) can follow; no row carries it. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether any law or customer contract requires notice of a defect or vulnerability in software to those who use it, or to the customers of a product built on it. | US federal and the states involved (not listed); Canada federal and provincial | Statute or regulator guidance (for example consumer-protection or product-safety rules as they apply to software) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | tech:journey/adopter-fault-notification stage 1 uses pt:capability/incident-intake-and-reporting (Customer support) for an adopting team's report of a fault in a Technical Team asset, but that capability's description covers customer reports only (pt:catalog/capability/incident-intake-and-reporting open question 10; owner pt-customer-experience). Report, not resolved; would change the journey's stage 1 capability. |
| `tech-experimentation-innovation-1` | The graph relates re-testing and confirmation of the fault to Generalization & validation and the journey uses tech:capability/cross-context-validation in stage 2, but that capability's contract is about validating an innovation beyond its origin and states nothing about confirming a fault in an adopted one. Inside the Technical Team (same domain); would change no stage, only that capability's contract; park in the Technical domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether one fault-warning workflow should serve Generator, Adopter, Agent tooling and Shared model fault notification, given shared-model warnings were proposed in the semantic model registry. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Backup and recovery tooling is demonstrated in the sandboxes, not in the publishing application; the line with Monitoring tooling provision is open. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether process measures in the team work planning application may show an individual member's work needs Data Management & Security review. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether Technical Team services are reviewed in the service request desk alongside Business Support's. | ontologies/management/domain-models/domain-map.md (open questions) |
| `tech-experimentation-innovation-1` | What the guidance in the warning says, and whether, or by when, an adopting team must act. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a second notice follows once stage 5 releases a corrected or withdrawn component. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How teams that use a packaged innovation without a recorded adoption are reached (same gap as for component advisories and agent tooling). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No period for sending a warning, and what follows a warning later found wrong. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | The graph mode reason says 'a role holder approves the advice given' without naming the role; this draft takes the accountable Innovation disseminator. Who holds the role is a role question. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Three near-identical undecided codes for adopters outside the register (component advisory, agent tooling, packaged innovation) and two for security referral are candidates for merging into one each. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Extend the 'Raised by' of tech.declined.vulnerability-handling-sits-in-security-operations to tech:catalog/contract/adopter-fault-notification; its meaning names Component advisory and withdrawal only. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | No capability is recorded as making the fault confirmation true: tech:capability/cross-context-validation only precedes the warning and its contract has no guarantee about confirming a fault (same point as the review's cross-team conflict on that contract). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | The warning only precedes Component maintenance and release and Component advisory and withdrawal, while the advisory triggers the corrected release; the record that a warning was issued goes to no stage 5 capability, so nothing starts stage 5 from this warning. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | Adopter fault notification has no parallel_with edge to bss:capability/vulnerability-tracking, whereas Component advisory and withdrawal has one; to be added or not once the security referral question is answered. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
