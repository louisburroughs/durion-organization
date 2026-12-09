---
id: bss:catalog/contract/member-departure-handover
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/member-departure-handover
graph_nodes: [bss:capability/member-departure-handover]
sources:
  - bss:catalog/capability/member-departure-handover
  - bss:catalog/specification/member-departure-handover
  - mgmt:catalog/invariant/only-management-ends-employment
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/contract/access-revocation
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
---

# Member departure handover: capability contract

Promises the Business Support Team that, when one of its members leaves or starts a long absence, each of the member's responsibilities and commitments is carried by a remaining member who agreed to take it and the work in progress is handed over; and promises the Management Team and Identity & access management that the handover ends no employment, administers no leave and changes no access. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). In `bss:journey/person-access-lifecycle` it is used at stage 6. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a member is leaving the team | That a Business Support Team member has resigned, or is leaving for another reason. Never the reason | For a resignation: Membership & hiring (Business Support membership coordinator; graph, "Receipt of the resignation that starts the handover"). For another departure: Open; no context-map row brings it from Employment & separation (open question 2) | yes; held in Membership & hiring | when a departure starts it |
| That a member has started a long absence | That the member is absent and, if known, until when. Never the reason | Open: the leave is administered in Payroll & benefits (Management Team); no context-map row brings a notice to the team (open question 2) | yes | when a long absence starts it |
| The member's responsibilities and commitments | Which of the team's responsibilities the member carries and what the member has committed to | Responsibilities & TMLUs (the team's own records and its own TMLU records) | yes; held in Responsibilities & TMLUs | always |
| The member's work in progress | Which of the team's work the member has open | Project management (Business Support work coordinator) | yes | always |
| The remaining members' agreement | That a remaining member agrees to take a responsibility, a commitment or a piece of work, for good or for the absence | The remaining members, in person (no role in the graph stands for a member) | yes | always |
| The team's consensus on the reallocation | That the team agrees by consensus how a departing member's responsibilities are reallocated | Consensus decisions & escalation (`bss:capability/consensus-decision-making`), same domain | yes | when a member leaves or moves (steward survey, Data Management & Security 8); for a long absence, Open (open question 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The list of open responsibilities, commitments and work | What the departing or absent member carries that has no taking member yet | Business Support TMLU record keeper; the remaining members | yes; held in Responsibilities & TMLUs |
| The reallocation | Which remaining member has agreed to take which responsibility or commitment, and whether for good or for the absence | Responsibilities & TMLUs (Business Support TMLU record keeper) | yes; held in Responsibilities & TMLUs |
| The work in progress, handed over | That each piece of the member's open work has been handed to the member who takes it | Project management (Business Support work coordinator; graph, "replanning of the team's work around the change") | yes |
| That the handover is complete | A fact about the handover, never a commitment's content | Responsibilities & TMLUs, for the closing of the TMLU record (`bss:journey/member-resignation`, stage 4). Access revocation for a leaver or a move comes after the handover (steward survey, Data Management & Security 8); whether Identity & access management is told by this fact or by the leaver signal from joiner and leaver setup is Open (open questions 1 and 3) | yes |
| What is handed over at the "handover of shared secrets" | Open (open question 3) | Open: Identity & access management; no context-map row | Open |

## Preconditions

1. The person concerned is a member of the Business Support Team (specification, all scenarios, Given).
2. The team knows that the member is leaving or has started a long absence (specification, Given of each scenario; for a resignation, made true by `bss:capability/resignation-receipt`, graph relation to Membership & hiring). Open for a departure the team did not start and for an absence (open question 2).

## Guarantees

1. Each of the member's responsibilities and commitments that is recorded as reallocated is carried by a remaining member who agreed to take it ("A departing member's responsibilities and commitments are taken by remaining members").
2. The member's work in progress is handed over to the members who take it (same scenario).
3. Nothing is recorded as reallocated on a list alone: AI may list the open work and commitments, and a responsibility stays open until a remaining member has agreed to take it ("Nothing is reallocated until a remaining member has agreed to take it"; graph mode and mode reason, candidates).
4. For a long absence, the member's responsibilities are covered by remaining members for the absence ("Cover is planned in the team for a member's long absence").
5. The capability administers no leave and learns no reason for an absence: the leave is administered in Payroll & benefits (same scenario; domain map, Decisions from review, "Where does a team member's long absence sit?").
6. The capability ends no employment and settles nothing of the employment side ("The handover does not end the employment or change the member's access"; `mgmt:catalog/invariant/only-management-ends-employment`).
7. The capability removes, grants and moves no access: the member's access is removed in Identity & access management, under the access policy (same scenario; `bss:catalog/policy/access-follows-access-policy`).
8. What is still open, and what was reallocated to whom, can be read afterwards in Responsibilities & TMLUs (Outputs; *Proposed* shape, no scenario covers it).
9. For a member who leaves or moves, the team plans its handover to finish before the departure takes effect, and access revocation in Identity & access management follows; revocation is not held back by an unfinished handover, which continues from preserved records and break-glass custody (steward survey, Data Management & Security 8; conflict 2).
10. A departing member's responsibilities are recorded as reallocated only on the team's consensus; the team, not Identity & access management, keeps its responsibilities, and the membership change is recorded in Membership & hiring, not here ("A departing member's responsibilities are reallocated by the team's consensus"; steward survey, Data Management & Security 8).

## Error behaviour

All codes below are new with this contract, except where marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A handover is asked for and no departure or long absence of a member of the team is known to the team | `bss.not-ready.departure-or-absence-not-known` | No handover starts; nothing is listed or reallocated | For a resignation, have it received in Membership & hiring (Resignation receipt); otherwise wait until the team is told |
| A responsibility, commitment or piece of work is to be recorded as reallocated and no remaining member has agreed to take it | `bss.not-ready.taking-member-not-agreed` | It stays open; nothing is recorded as reallocated (guarantee 3) | The remaining members agree who takes it |
| The capability is asked to end or settle the employment side, or to administer or explain the leave | `bss.not-permitted.employment-side-not-handled-in-team` | Nothing of the employment or the leave is changed or disclosed (guarantees 5 and 6) | Employment & separation for a departure; Payroll & benefits for a leave (Management Team) |
| The capability is asked to remove, grant or move the member's access | `bss.declined.access-not-changed-in-departure-handover` | No access is changed (guarantee 7) | Take it to Identity & access management (Access revocation, Access provisioning) |
| The team is to learn of a departure it did not start, or of a long absence, and no source says how or what it is told | `bss.undecided.departure-or-absence-notice-to-team` | Open | Stop and raise the open question (open question 2) |
| No remaining member agrees to take a responsibility or a commitment | `bss.undecided.responsibility-no-member-takes` | Open; it stays open and is shown as open (guarantee 8) | Stop and raise the open question (open question 6) |
| Something is to be handed to Identity & access management as "shared secrets", or access is to be transferred to a taking member, and no source says what or how | `bss.undecided.shared-secrets-handover` | Open; no access is changed here (guarantee 7) | Stop and raise the open question (open question 3) |
| The member cannot take part in the handover | `bss.undecided.handover-without-the-member` | Open | Stop and raise the open question (open question 7) |
| Responsibilities are to be returned to a member who comes back from a long absence | `bss.undecided.return-from-long-absence` | Open; the cover stands | Stop and raise the open question (open question 8) |
| A departing member's responsibilities are to be recorded as reallocated and the team has not agreed the reallocation by consensus | `bss.declined.own-consensus-not-reached` (exists) | Nothing is recorded as reallocated; the responsibilities stay open and are shown so (guarantee 10) | Take the reallocation to the team's consensus decision |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6 and the error `bss.not-permitted.employment-side-not-handled-in-team`.
- `bss:catalog/policy/access-follows-access-policy`: guarantee 7 and the error `bss.declined.access-not-changed-in-departure-handover`.
- Business Support domain map, Decisions from review, "Where does a team member's long absence sit?": guarantees 4 and 5. "Where is a team member's resignation handled?": precondition 2 and guarantee 6. Neither is a catalog entry for the Business Support Team yet.

Guarantee 3 rests on the graph's mode and mode reason, which are candidates. Guarantees 9 and 10 rest on the steward survey, Data Management & Security 8 (7 December 2026). `bss.undecided.handover-and-revocation-order` is no longer used here.

## Related capabilities

Edges to capabilities of `bss:journey/person-access-lifecycle`, and the consensus edge the steward survey adds (Data Management & Security 8).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/member-departure-handover` | parallel_with | `bss:capability/identity-lifecycle-management` | Both are used at stage 6, "Retirement of the identity and handover of shared secrets"; no source orders them or makes either a condition of the other |
| `bss:capability/member-departure-handover` | parallel_with | `bss:capability/privileged-access-register` | Same stage; no source orders them |

| `bss:capability/member-departure-handover` | precedes | `bss:capability/access-revocation` | Guarantee 9: the team's handover comes first, then revocation (steward survey, Data Management & Security 8). Not yet in the graph; `bss:journey/person-access-lifecycle` still puts revocation (stage 5) before the handover (stage 6), which the decision reverses; listed for the graph |
| `bss:capability/member-departure-handover` | requires | `bss:capability/consensus-decision-making` | Guarantee 10: a departing member's responsibilities are reallocated by the team's consensus (steward survey, Data Management & Security 8). Not yet in the graph; listed for it |

Not reported, because the sources do not show it:

- An edge with `mgmt:capability/member-departure-handover`: it is the Management Team's capability for its own members; the two are used in the same stage for different teams' members, not for one case.
- An edge from `mgmt:capability/offboarding`, `mgmt:capability/termination-execution` or `pt:capability/member-departure-handling` (stage 5): no context-map row or source carries a notice from them to Responsibilities & TMLUs (open question 2).

## Links

- Capability entry: [`../capabilities/member-departure-handover.md`](../capabilities/member-departure-handover.md)
- Specification: [`../specifications/member-departure-handover.feature`](../specifications/member-departure-handover.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`access-follows-access-policy`](../policies/access-follows-access-policy.md)
- Decisions: Business Support domain map, Decisions from review, "Where is a team member's resignation handled?", "Where does a team member's long absence sit?", "Who holds the company-wide view of key-person dependency?", "Who keeps TMLU records?" and "Where does granting a new employee's access to company systems sit" (4 December 2026).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Responsibilities & TMLUs with Identity & access management, Employment & separation or Payroll & benefits. The row "Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team" belongs to Resignation receipt.

## Open questions

1. No context-map row carries anything between Responsibilities & TMLUs and Identity & access management, Employment & separation or Payroll & benefits; the graph's relations are candidates (entry, open question 1).
2. How the team learns of a departure it did not start or of a long absence, and what it is told. Precondition 2 cannot be checked for those cases until it is decided (entry, open question 2).
3. What the "handover of shared secrets" asks of the team, and whether a taking member is given the access a reallocated responsibility needs through this capability or by a request of their own (entry, open question 3).
4. Settled; no longer open: the handover is planned first and revocation takes effect with the departure (guarantee 9; steward survey, Data Management & Security 8, 7 December 2026; conflict 2).
5. The line between this capability, Responsibility allocation and Responsibility cover planning; and how a reallocated commitment reaches the taking member's TMLU (entry, open questions 5 and 6). Settled for a member who leaves or moves: the reallocation is a consensus decision of the team (guarantee 10; steward survey, Data Management & Security 8); still open for cover in a long absence (entry, open question 7). The hand-overs to them stay inside Team Management, where a model may be shared.
6. No remaining member takes a responsibility, and whether that states a staffing need (entry, open question 8).
7. The member cannot take part in the handover (entry, open question 9).
8. The return from a long absence, and what length makes an absence long (entry, open question 10).
9. Law on leave and on what a team may be told of a departure or an absence: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
