---
id: mgmt:catalog/contract/member-departure-handover
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/member-departure-handover
graph_nodes: [mgmt:capability/member-departure-handover]
sources:
  - mgmt:catalog/capability/member-departure-handover
  - mgmt:catalog/specification/member-departure-handover
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/contract/responsibility-coverage-review
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Conflict 2; Shared Operations 14; Human Resources 16)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Member departure handover: capability contract

Promises the Management Team that when a member leaves or is absent for a long period, every responsibility the member held ends with another member or is reported as a gap, and the member's open commitments reach Project management; and promises that the handover touches nothing of the member's employment, leave or access. The grouping of inputs and outputs, and the term *handover inventory*, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a member has resigned | That a Management Team member's resignation has been received in the team | Membership & hiring (`mgmt:capability/member-resignation-intake`); Management Team membership steward | yes; held in Membership & hiring | when the member leaves by resignation |
| *Proposed.* That a member's employment is ending otherwise | That the member is leaving for a reason other than resignation. Open: no capability and no context-map row carries it (entry, open questions 2 and 6) | Open (Employment & separation) | yes | when the member leaves that way |
| That a member is or will be absent for a long period | The fact of the long absence and of the return, fact only. *Proposed:* Open: what makes an absence long; whether the expected length is told (entry, open question 5) | Payroll & benefits (Leave administration), at the start of the absence and at return, on the row "Payroll & benefits -> Responsibilities & TMLUs" (steward survey decision, Human Resources 16) | yes | when cover is planned for a long absence |
| The allocation of responsibilities | Which responsibilities the member holds | Responsibilities & TMLUs (Responsibility allocation) | yes; held in Responsibilities & TMLUs | always |
| The member's open commitments | What the member has under way or has promised | Project management (the work plan); Management Team work coordinator. The member's TMLU record is not read (third open register mgmt3-061, option B) | yes; held in Project management | always |
| The member's knowledge | What the member knows that the responsibilities need, documented or passed on in person | The departing or absent member; where the member cannot hand over in person, what is documented (steward survey decision, Team Management 5) | yes | when the member can give it |
| Who takes each responsibility | The allocation the team decided by consensus | Responsibilities & TMLUs (`mgmt:capability/responsibility-allocation`), same subdomain (steward survey decision, Team Management 5) | yes | before the handover is carried out |
| *Proposed.* The confirmation of the handover | That a person has confirmed the handover is done | Management Team responsibilities steward (candidate owner) | yes | always, before the handover is recorded as done (rests on the candidate mode) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The handover inventory (*proposed term*) | The member's responsibilities, open commitments and documented knowledge, listed for the handover | Responsibilities & TMLUs; Management Team responsibilities steward | yes; held in Responsibilities & TMLUs |
| Who holds each responsibility afterwards, or covers it during the absence | For each responsibility: the member who takes it on or covers it, as decided in Responsibility allocation and carried out here (steward survey decision, Team Management 5) | Responsibilities & TMLUs | yes; held in Responsibilities & TMLUs |
| The open commitments to replan | Which commitments of the member need replanning | Project management; Management Team work coordinator | yes; held in Project management |
| A gap | Which responsibility nobody in the team takes on; it names no person | Responsibility allocation first; only a gap reallocation has not closed goes to Membership & hiring (Membership needs assessment); Management Team membership steward (steward survey decision, Team Management 5) | no |
| Undocumented knowledge | That knowledge the responsibilities need is not documented, where the member cannot hand over in person | Membership & hiring, same domain (steward survey decision, Team Management 5) | no |
| Access nobody else holds | That an account or access the member held is held by nobody else in the team | Workplace technology & support (Shared Operations), on the context-map row "Responsibilities & TMLUs -> Workplace technology & support: access a departing member holds that nobody else holds" (Team Management 5). No cross-domain contract yet | yes |

## Preconditions

1. A departure or a long absence of a Management Team member is known to the team: a resignation received in Membership & hiring (`mgmt:capability/member-resignation-intake`), a departure made known by Employment & separation, or a long absence (entry, "Starts when"; scenarios' Given).
2. An allocation of responsibilities among the Management Team's members exists (specification, Background; made true by `mgmt:capability/responsibility-allocation`).

## Guarantees

1. Every responsibility the member held is held by another member of the team or is reported as a gap; none is left without one or the other ("Every responsibility of a departing member is accounted for").
2. The member's open commitments are passed to Project management for replanning; the handover replans no work, and the commitments are matched only once the new allocation is recorded ("Open commitments pass to Project management for replanning"; steward survey decision, Team Management 5).
3. A gap goes back to Responsibility allocation; only a gap reallocation has not closed is passed to Membership & hiring. The handover states no membership need and opens no vacancy ("A gap goes back to allocation before it goes to Membership & hiring"; Management domain map, Decisions from review, 5 December 2026; steward survey decision, Team Management 5).
4. For a long absence, each responsibility the absent member holds has cover planned or is reported as uncovered; the leave is administered in Payroll & benefits and never by the handover ("Cover is planned for a long absence and the leave stays in Payroll & benefits"; Decisions from review, "Where does a team member's long absence sit?").
5. The handover ends, settles and changes nothing of the member's employment, closes no account and grants or revokes no access ("The handover touches neither the employment nor access").
6. *Proposed.* The handover is recorded as done only when a person has confirmed it; an inventory drafted with AI help is not a handover (entry, "How it is done"; no scenario; rests on the candidate mode).
7. The handover decides nothing about who takes a responsibility: it lists the responsibilities for Responsibility allocation and carries out the team's decision ("The handover lists the responsibilities and Responsibility allocation decides who takes them"; steward survey decision, Team Management 5).
8. Where the member cannot hand over in person, undocumented knowledge is reported to Membership & hiring and access nobody else holds to Workplace technology & support; the handover itself still changes no access ("A member who cannot hand over in person"; same decision).
9. The handover is planned to finish before the departure takes effect; the member's access is revoked when the departure takes effect and the handover does not delay it; an unfinished handover continues from preserved records and break-glass custody. A shared secret or account only the member holds is not passed to another member by the handover: it goes to break-glass custody in Workplace technology & support (steward survey decisions, Conflict 2, Shared Operations 14 and Team Management 5; second open register, Confirmation 16).

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A handover is asked for and no departure or long absence of the member is known to the team | `mgmt.not-ready.no-departure-or-long-absence-known` | No handover starts and nothing about the member is listed | Has the resignation received in Membership & hiring, or waits until the departure or absence is made known |
| No allocation of responsibilities exists to work from | `mgmt.not-ready.allocation-of-responsibilities-missing` (existing; worded for the coverage review, would need widening) | No handover inventory is drafted | Has the responsibilities allocated (Responsibility allocation), then starts again |
| *Proposed.* The handover is to be recorded as done and no person has confirmed it | `mgmt.not-ready.handover-not-confirmed` | The handover is not recorded as done (guarantee 6) | Takes the handover to the responsibilities steward for confirmation |
| *Proposed.* A handover is asked about and none has been started for the member | `mgmt.not-found.departure-handover-not-started` | Nothing is returned | Starts the handover, if a departure or long absence is known |
| The handover is asked to end or settle the member's employment, administer the leave, close an account or grant or revoke access | `mgmt.not-permitted.employment-leave-or-access-outside-handover` | Nothing of the employment, the leave or access changes (guarantees 4 and 5) | Takes it to Employment & separation, Payroll & benefits, Workplace technology & support or Business Support's Identity & access management |
| *Proposed.* Whether an absence counts as long is asked | `mgmt.undecided.long-absence-not-defined` | No cover is planned on an assumed length | Stops and raises the open question (entry, open question 5) |
| *Proposed.* How the team learns of a departure other than a resignation, or what it is told, is asked | `mgmt.undecided.team-notification-of-departure` (existing) | Nothing about the person is assumed | Stops and raises the open question (entry, open question 6) |

The row for `mgmt.undecided.management-tmlu-not-ratified` was removed with no replacement (second confirmation cycle, Q-001, 10 December 2026): Management Team members have TMLUs (Coaching & Advice 13).

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5 and the error `mgmt.not-permitted.employment-leave-or-access-outside-handover`.
- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: guarantee 5 (accounts are closed in Workplace technology & support).
- Management domain map, Decisions from review (no catalog policy states them yet): "Where does a team member's long absence sit?" (guarantee 4); the split of accounts and access, 4 December 2026, and break-glass access (guarantee 5); the hiring decisions of 5 December 2026 (guarantee 3).
- Guarantees 1 and 2 rest on the decided scenarios "Every responsibility of a departing member is accounted for" and "Open commitments pass to Project management for replanning"; guarantee 6 rests on the graph's candidate mode.

## Related capabilities

Edges to capabilities of `bss:journey/person-access-lifecycle` only.

None is reported. The journey places this capability at stage 6, after the leaver signal and revocation (stage 5: Access revocation, Offboarding, Termination execution, Joiner and leaver setup), while two Management journeys place the handover before accounts are closed (entry, open question 4). The sources disagree on the order, so no `precedes` edge is given; and no precondition of this capability is made true by another capability of this journey. The edge from Member resignation intake to this capability belongs to `mgmt:journey/voluntary-separation` and is in that contract.

## Links

- Capability entry: [`../capabilities/member-departure-handover.md`](../capabilities/member-departure-handover.md)
- Specification: [`../specifications/member-departure-handover.feature`](../specifications/member-departure-handover.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review: "Where is a team member's resignation handled?"; "Where does a team member's long absence sit?"; "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"; the split of accounts and access (4 December 2026); the hiring decisions of 5 December 2026.
- Cross-domain contracts it relies on: none. What passes to Membership & hiring and Project management stays inside the Team Management domain, where subdomains may share a model. Context-map rows carry the long-absence facts from Payroll & benefits and the report of access nobody else holds to Workplace technology & support; no cross-domain contract exists for either. No row carries a departure notice from Employment & separation or anything to Business Support's Identity & access management.

## Open questions

1. *Settled (steward survey decision, Team Management 5):* Responsibility allocation decides; guarantee 7.
2. The hand-overs with no context-map row: the notice of a departure other than a resignation (entry, open question 2). The notice of a long absence (Human Resources 16) and the report of access nobody else holds (Team Management 5) now have context-map rows but no cross-domain contract.
3. *Settled (Conflict 2; Shared Operations 14; Team Management 5; second open register, Confirmation 16):* guarantee 9; `mgmt.undecided.access-and-shared-secrets-in-handover` is no longer raised. The order with access revocation in `bss:journey/person-access-lifecycle` (Related capabilities) now follows guarantee 9: the handover is planned before the departure takes effect and may continue after it.
4. *Settled (steward survey decision, Team Management 5):* guarantee 8.
5. What makes an absence long, and the return from it (entry, open questions 5 and 9).
6. Who confirms the handover: the responsibilities steward is the candidate owner; whether the members who take the responsibilities on confirm too is not recorded.
7. *Settled (third open register mgmt3-061, option B, 10 December 2026):* the handover reads open commitments from the work plan only; it does not read the member's TMLU record (entry, open question 8, closed).
