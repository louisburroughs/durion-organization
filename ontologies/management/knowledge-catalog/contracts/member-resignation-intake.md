---
id: mgmt:catalog/contract/member-resignation-intake
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/member-resignation-intake
graph_nodes: [mgmt:capability/member-resignation-intake]
sources:
  - mgmt:catalog/capability/member-resignation-intake
  - mgmt:catalog/specification/member-resignation-intake
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/contract/member-departure-handover
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
---

# Member resignation intake: capability contract

Promises a Management Team member who resigns, and Employment & separation, that the resignation received in the team is passed on for the employment side; and promises that the intake ends nothing of the employment and passes nothing on as a resignation that is not the member's own act. It states no law on resignation: the RAG holds no source. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member's resignation | That a Management Team member has told the team the member is resigning. *Proposed:* Open: which further facts (an intended last day, reasons) are taken in (entry, open question 1) | The resigning member, to the Management Team membership steward (candidate; who takes it is a parked role question) | yes; held in Membership & hiring | always |
| That the member retires | A retirement, received as a resignation is (steward survey decision, Human Resources 2) | The retiring member, to the Management Team membership steward (candidate) | yes; held in Membership & hiring | when the member retires |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A Management Team member's resignation (context-map row) | That the member has resigned, passed on for the employment side. *Proposed:* Open: which further facts | Employment & separation (Offboarding); Employment and separation officer | yes; held in Employment & separation once passed on |
| That the member's responsibilities need reallocating | That the member is leaving the team; nothing more of the resignation | Responsibilities & TMLUs (Member departure handover); Management Team responsibilities steward | yes; held in Responsibilities & TMLUs |
| *Proposed.* What the rest of the team is told | Open (entry, open question 8) | Open | Open |

## Preconditions

1. The person is a member of the Management Team (graph description: "a Management Team member's resignation"). A resignation of a member of another team is received in that team (Decisions from review, "Where is a team member's resignation handled?").
2. The member has told the team that the member is resigning: the resignation is the member's own act ("A member's resignation is received in the team and passed on for the employment side"; `mgmt:catalog/invariant/only-management-ends-employment`).

## Guarantees

1. A resignation received in the team is passed to Employment & separation for the employment side ("A member's resignation is received in the team and passed on for the employment side"). *Proposed:* Any time limit is Open.
2. The team's side stays with the team: the responsibilities steward is told that the member's responsibilities need reallocating, and nothing more about the resignation is passed to Responsibilities & TMLUs ("The resigning member's responsibilities are taken up in the team").
3. The intake ends, settles and changes nothing of the member's employment; the member is still an employee until Employment & separation has handled the employment side ("Receiving a resignation ends nothing of the employment").
4. Nothing is passed on as a resignation unless the member has resigned; a team's removal of a member is not a resignation ("A team's removal of a member is not a resignation").
5. The intake is not an approval: no source gives the team or Employment & separation a decision on whether a member may resign (invariant wording, "the member's own act"; no scenario).
6. *Proposed.* The resignation is received by a person; no AI agent receives, records or passes it on (entry, "How it is done"; no scenario; rests on the candidate mode).
7. A retirement is received and passed on as a resignation is ("A retirement follows the resignation route"; steward survey decision, Human Resources 2).
8. A C-suite member's resignation is received in the team and passed to Employment & separation like any other; for the CEO and CTO founder roles, Governance also takes it to the board, which sets the C-level roles. This capability does not take it to the board ("A C-suite member's resignation starts in the team"; same decision, as amended in review). *Proposed:* How it reaches Governance is Open. A founder is not hired: the board then chooses and appoints the successor (Governance), the Management Team's hiring journey assisting by stating the need, describing the role, and screening and proposing candidates with its view by consensus (Board answer 1, open register mgmt2-011; second open register, Confirmation 1, 10 December 2026); none of that is this capability's.

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A resignation is to be passed on and none has been received from the member | `mgmt.not-ready.resignation-not-received` | Nothing is passed on (guarantee 4) | Nothing, until the member resigns. For a removal from the team: takes the case to the termination decision, if a termination is sought |
| *Proposed.* A resignation is asked about and none is recorded for the member | `mgmt.not-found.resignation-not-recorded` | Nothing is returned | Nothing; no resignation has been received |
| The person named is not a member of the Management Team | `mgmt.not-permitted.resignation-of-another-teams-member` | Nothing is received here | The person's own team receives the resignation, in its Membership & hiring |
| The intake is asked to end, settle or change the member's employment | `mgmt.not-permitted.employment-side-outside-membership-hiring` | Nothing of the employment changes (guarantee 3) | Employment & separation handles it |
| *Proposed.* The member withdraws a resignation | `mgmt.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded (entry, open question 3) | Tells Employment & separation if it has been passed on, and raises the open question |
| *Proposed.* What a resignation passed on holds, or within what time it is passed on, has to be known | `mgmt.undecided.resignation-content-and-timing` | Only the fact that the member has resigned is passed on | Stops and raises the open question (entry, open questions 1 and 4) |
| *Proposed.* The resigning member holds the role that takes resignations | `mgmt.undecided.resignation-recipient-not-named` | Nothing is assumed about who receives it | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: precondition 2, guarantees 3, 4 and 5, and the errors `mgmt.not-ready.resignation-not-received` and `mgmt.not-permitted.employment-side-outside-membership-hiring`.
- Management domain map, Decisions from review, "Where is a team member's resignation handled?" (no catalog policy of its own): precondition 1, guarantees 1 and 2.
- Guarantee 6 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/voluntary-separation` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Member resignation intake | triggers | Offboarding (`mgmt:capability/offboarding`) | Guarantee 1; context-map row "A Management Team member's resignation"; offboarding specification, "A resignation reaches offboarding from the member's own team"; journey stages 1 and 2 |
| Member resignation intake | triggers | Member departure handover (`mgmt:capability/member-departure-handover`) | Guarantee 2; graph relation to Responsibilities & TMLUs, "reallocation of the resigning member's responsibilities"; handover contract, precondition 1; journey stages 1 and 3 |

`triggers`, not `requires`: offboarding and the handover also start from departures that are not resignations.

## Links

- Capability entry: [`../capabilities/member-resignation-intake.md`](../capabilities/member-resignation-intake.md)
- Specification: [`../specifications/member-resignation-intake.feature`](../specifications/member-resignation-intake.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Where is a team member's resignation handled?"; "Who owns employment termination?"
- Cross-domain contracts it relies on: [`membership-hiring-to-employment-separation-management-team-members-resignation`](membership-hiring-to-employment-separation-management-team-members-resignation.md) (draft, written with this contract). What goes to Responsibilities & TMLUs stays inside the Team Management domain, where subdomains may share a model.

## Open questions

1. What a resignation holds when it is passed on, and any time within which it is passed on (entry, open questions 1 and 4).
2. *Settled (steward survey decision, Human Resources 2):* a retirement is received here (guarantee 7); `mgmt.undecided.retirement-intake` is no longer used.
3. A withdrawn resignation (entry, open question 3).
4. Who receives the resignation: the parked role question and the case where the role holder resigns (entry, open question 5). A C-suite member's resignation is settled (guarantee 8); how a founder-role resignation reaches Governance is open, and `mgmt.undecided.resignation-recipient-not-named` narrows to the role-holder case.
5. What Employment & separation tells the team afterwards, and when and by whom the rest of the team is told (entry, open questions 7 and 8).
6. The receiving side: the offboarding contract (cross-domain links) says the four rows that carry a resignation into Employment & separation "have no cross-domain contract"; the Technical Team's and this one now exist, and that line would need updating by its owner.
