---
id: bss:catalog/contract/resignation-receipt
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/resignation-receipt
graph_nodes: [bss:capability/resignation-receipt]
sources:
  - bss:catalog/capability/resignation-receipt
  - bss:catalog/specification/resignation-receipt
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/offboarding
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Resignation receipt: capability contract

Promises the Business Support Team that a member's resignation received in the team is passed to Employment & separation for the employment side, by a person. Promises the Management Team that the team ends no employment and settles nothing of the employment side. It sits in **Membership & hiring** (Business Support Team, Team Management domain) and is used at stage 1 of `mgmt:journey/voluntary-separation`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member's resignation | That a Business Support Team member has told the team the member is resigning. *Proposed:* What else it holds is Open (open question 1) | The member, received in Membership & hiring by the Business Support membership coordinator (no role in the graph stands for a member) | yes; held in Membership & hiring | always |
| The team's membership | That the person is a member of the Business Support Team | Membership & hiring. *Proposed:* Where it is recorded is Open (open question 6) | yes; held in Membership & hiring | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The resignation, passed on for the employment side | That a Business Support Team member has resigned | Employment & separation, Management Team (Employment and separation officer; context maps, "A team member's resignation, passed on for the employment side") | yes; held in Membership & hiring, and in Employment & separation once passed on |
| Notice that a member is leaving | That the member's responsibilities need reallocating | Responsibilities & TMLUs (Business Support TMLU record keeper; graph, "reallocation of the departing member's responsibilities"). *Proposed:* When it is given is Open (open question 3) | yes |

## Preconditions

1. The person concerned is a member of the Business Support Team ("A resignation starts in the member's own team"; Business Support domain map, Decisions from review, "Where is a team member's resignation handled?").
2. To pass a resignation on: the member has told the team the member is resigning, and a person holding the Business Support membership coordinator role has received it ("A member's resignation is received in the team and passed on for the employment side"; `bss:journey/member-resignation`, stage 1).

## Guarantees

1. A resignation received in the team is passed to Employment & separation for the employment side ("A member's resignation is received in the team and passed on for the employment side"; Business Support domain map, Decisions from review, "Where is a team member's resignation handled?").
2. The capability ends no employment and settles nothing of the employment side: the ending of the employment, final pay and benefits are handled in the Management Team ("The team does not handle the employment side of a resignation"; `mgmt:catalog/invariant/only-management-ends-employment`).
3. Nothing is passed to Employment & separation for a person who is not a member of the Business Support Team ("A resignation starts in the member's own team").
4. *Proposed.* A resignation is received and passed on by a person holding the Business Support membership coordinator role; no AI agent receives it or passes it on ("A resignation is received by a person"; graph mode human-only, a candidate).
5. The capability reallocates nothing and closes no TMLU record: the reallocation of the departing member's responsibilities is left to Responsibilities & TMLUs, which is given notice that the member is leaving so that the Business Support TMLU record keeper can track it ("The departing member's responsibilities are left to be reallocated in the team"; graph relation of the capability and edge from `bss:role/bss-tmlu-record-keeper`). When the notice is given is Open (open question 3).

## Error behaviour

Codes with the prefix `bss` are defined in the Business Support Team's [`errors.md`](errors.md); the six below are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person concerned is not a member of the Business Support Team | `bss.not-found.person-not-a-team-member` | Nothing is passed on (guarantee 3) | Take it to the person's own team, where a resignation starts |
| A resignation is to be passed on and none has been received in the team | `bss.not-ready.resignation-not-received` | Nothing is passed to Employment & separation | The Business Support membership coordinator receives the resignation from the member first |
| The capability is asked to end, settle or change the employment side (ending the employment, final pay, benefits, equipment, access) | `bss.not-permitted.employment-side-outside-the-team` | Nothing of the employment side is changed (guarantee 2) | Employment & separation (Management Team) |
| *Proposed.* A member withdraws a resignation that has been passed on | `bss.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded | Open; tell Employment & separation and raise the open question (open question 4) |
| *Proposed.* A member leaves by a route the capability does not describe and no source assigns to it (a retirement) | `bss.undecided.departure-route-not-defined` | Open; nothing is passed on by this capability | Stop and raise the open question (open question 5). A termination, transfer or other separation is `bss:journey/member-departure-other-separation`, not this capability |
| *Proposed.* The member who resigns holds the Business Support membership coordinator role, or nobody holds it | `bss.undecided.resignation-receiver-not-defined` | Open: no source says who receives the resignation | Stop and raise the open question (open question 2) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 2 and the error `bss.not-permitted.employment-side-outside-the-team`.

Guarantees 1 and 3 rest on a recorded decision ("Where is a team member's resignation handled?"), which has no catalog entry. Guarantee 5 rests on graph edges. No rule stands behind guarantee 4; it rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/voluntary-separation` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/offboarding` | requires | `bss:capability/resignation-receipt` | For a Business Support member who resigns: offboarding's precondition 1 (the departure is established by "a resignation passed on by the member's team") and its guarantee 5 ("A resignation reaches offboarding only as passed on by the member's own team") hold only because this capability passed the resignation on (`mgmt:catalog/contract/offboarding`). Not for a termination, retirement or death, nor for another team's member |
| `bss:capability/resignation-receipt` | triggers | `bss:capability/member-departure-handover` | Graph relation of Member departure handover to Membership & hiring: "receipt of the resignation that starts a departure handover"; `bss:journey/member-resignation`, stages 1 to 3 |

Not reported: edges to the other teams' capabilities in stage 1 (`mgmt:capability/member-resignation-intake`, `pt:capability/member-departure-handling`, `tech:capability/membership-change-handling`): each receives its own team's resignation, and no source relates them. No edge to the later stages (pay, access, exit feedback, the employee record): nothing from this capability reaches them except through Employment & separation.

## Links

- Capability entry: [`../capabilities/resignation-receipt.md`](../capabilities/resignation-receipt.md)
- Specification: [`../specifications/resignation-receipt.feature`](../specifications/resignation-receipt.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Business Support domain map and Management domain map, Decisions from review: "Where is a team member's resignation handled?"
- Cross-domain contracts it relies on: [`membership-hiring-to-employment-separation-team-members-resignation.md`](membership-hiring-to-employment-separation-team-members-resignation.md) (the resignation passed on). None for the notice to Responsibilities & TMLUs: it stays inside the Team Management domain.

## Open questions

1. What a resignation passed on holds, whether the member's reason is ever taken in, and any time within which it is passed on.
2. Who in the team takes a resignation, including when the member who resigns holds the receiving role (role question, parked in the Management domain map's open questions; `mgmt:journey/voluntary-separation`, stage 1, gap).
3. What "in confidence" (graph mode reason) covers: who in the team may know, and when Responsibilities & TMLUs and the rest of the team are told. Guarantee 5 states no moment.
4. A withdrawn resignation.
5. Whether a member's retirement is received and passed on here (`mgmt:journey/voluntary-separation` covers "a resignation or retirement"; the capability's description names a resignation only).
6. Where the team's membership is recorded. A tool design elsewhere proposes a team register Durion builds, not decided.
7. What Employment & separation tells the team afterwards; no context-map row carries anything back.
8. Law on resignation: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
