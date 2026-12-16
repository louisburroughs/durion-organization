---
id: pt:catalog/contract/member-departure-handling
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/member-departure-handling
graph_nodes: [pt:capability/member-departure-handling]
sources:
  - pt:catalog/capability/member-departure-handling
  - pt:catalog/specification/member-departure-handling
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - mgmt:catalog/contract/offboarding
  - bss:catalog/contract/access-revocation
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-074)
---

# Member departure handling: capability contract

Promises the Product Team that a member's resignation received in the team is passed to Employment & separation for the employment side, and that the roles who handle the team's side of the departure are told. Promises the Management Team and Business Support that the team ends no employment, passes no team removal on as a resignation, and removes no access and recovers no device through this capability. It sits in **Membership & hiring** (Product Team, Management domain) and is used at stage 5 of `bss:journey/person-access-lifecycle`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member's resignation | That a Product Team member has told the team the member is resigning. *Proposed:* What else it holds is Open (open question 3) | The member, received in Membership & hiring by the Membership coordinator (no role in the graph stands for a member) | yes; held in Membership & hiring | when a resignation starts it |
| A departure that is not a resignation | That a member leaves by termination, retirement, death or any other departure; in a termination, told when the member is told, never before | Employment & separation, Management Team (steward survey, Management 15; context map, "Notice of any departure (in a termination, when the member is told)", into Membership & hiring) | yes | when a departure other than a resignation starts it |
| The team's membership | Who the members of the Product Team are | Membership & hiring. *Proposed:* Where it is recorded is Open (open question 6) | yes; held in Membership & hiring | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The resignation, passed on for the employment side | That a Product Team member has resigned | Employment & separation, Management Team (Employment and separation officer; context maps, "A team member's resignation, passed on for the employment side") | yes; held in Membership & hiring, and in Employment & separation once passed on |
| Notice that a member is leaving, for reallocation | That the member's responsibilities need reallocating | Responsibilities & TMLUs (TMLU steward; graph, "Reallocation of the departing member's responsibilities"). Same domain, shared model | yes |
| Notice that a member is leaving, for continuity | That a departure may affect the product's continuity | Product succession & continuity (Continuity steward; graph, "Assessment of the departure's effect on product continuity"). No context-map row carries it (open question 1) | yes |


The team sends **no** signal for the removal of access: the leaver signal is not an output of this capability (steward survey, Management 15).

## Preconditions

1. The person concerned is a member of the Product Team (specification, all scenarios, Given).
2. To pass a resignation on: the member has told the team the member is resigning, and the Membership coordinator has received it ("A member's resignation is received in the team and passed on for the employment side"; `pt:journey/member-resignation`, stage 1).
3. For a departure other than a resignation: Employment & separation has told the team of it; in a termination, not before the member is told (steward survey, Management 15).

## Guarantees

1. A resignation received in the team is passed to Employment & separation for the employment side ("A member's resignation is received in the team and passed on for the employment side"; Product Team domain map, Decisions from review, "Where is a team member's resignation handled?").
2. The capability ends no employment and settles nothing of the employment side: the ending of the employment, final pay and benefits are handled in the Management Team ("The team does not handle the employment side of a resignation"; `mgmt:catalog/invariant/only-management-ends-employment`).
3. When a member is leaving, the TMLU steward is told, so that the member's responsibilities can be reallocated (first scenario; graph edge from `pt:role/tmlu-steward`). The capability reallocates nothing itself.
4. When a member is leaving, the Continuity steward is told, so that the effect on the product's continuity can be assessed (first scenario; graph edge from `pt:role/continuity-steward`). The capability assesses nothing itself.
5. A team's removal of a member is never passed on as a resignation ("A team's removal of a member is not passed on as a resignation"; `mgmt:catalog/invariant/only-management-ends-employment`; `mgmt:catalog/contract/offboarding`, guarantee 4).
6. The capability removes no access, closes no account and recovers no device ("The member's access and devices are not removed or recovered by the team's handling of the departure"; `mgmt:catalog/contract/offboarding`, guarantee 3; `bss:catalog/contract/access-revocation`).
7. The capability changes and closes no TMLU, and passes on nothing of a TMLU's content with the resignation (same scenario; `pt:catalog/policy/team-keeps-its-own-tmlu-records`).
8. *Proposed.* No resignation is passed on with no person present: a person holding the Membership coordinator role does it, with or without AI help (entry, How it is done; graph mode AI-assisted, a candidate; no scenario).
9. Every departure is covered: for a termination, a retirement, a death or any other departure learned from Employment & separation, the TMLU steward and the Continuity steward are told as for a resignation (guarantees 3 and 4), and nothing is passed back to Employment & separation (scenario "A departure other than a resignation is learned from Employment & separation"; steward survey, Management 15).
10. The team sends no leaver signal for the removal of access, to Identity & access management or to Workplace technology & support (scenario "The team sends no leaver signal"; steward survey, Management 15).

## Error behaviour

Codes with the prefix `pt` are defined in the Product Team's [`errors.md`](errors.md); the first eight below are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person concerned is not a member of the Product Team | `pt.not-found.person-not-a-team-member` | Nothing is passed on and nobody is told | Take it to the person's own team, where a resignation starts |
| A resignation is to be passed on and none has been received in the team | `pt.not-ready.resignation-not-received` | Nothing is passed to Employment & separation | The Membership coordinator receives the resignation from the member first |
| The capability is asked to end or settle the employment side (ending the employment, final pay, benefits) | `pt.not-permitted.employment-side-outside-the-team` | Nothing of the employment side is changed (guarantee 2) | Employment & separation handles it once the resignation is passed on |
| A team's removal of a member is offered to be passed on as a resignation | `pt.not-permitted.team-removal-not-a-resignation` | Nothing is passed on; the member remains an employee (guarantee 5) | Member removal from team for the removal; the Management Team for any employment question |
| The capability is asked to remove the member's access, close an account or recover a device | `pt.not-permitted.access-and-devices-outside-membership-hiring` | No access is removed and nothing is recovered here (guarantee 6) | Identity & access management (Business Support Team) for access; Workplace technology & support (Management Team) for accounts and devices |
| *Proposed.* A member withdraws a resignation that has been passed on | `pt.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded | Open; tell Employment & separation and raise the open question (open question 5) |
| A departure other than a resignation is to be handled and Employment & separation has not told the team of it | `pt.not-ready.departure-not-notified` | Nothing is handled; the team acts on no departure it has not been told of (precondition 3) | Wait for Employment & separation's notice |
| The team is asked to give a signal that a member is leaving, so that access is removed | `pt.not-permitted.access-and-devices-outside-membership-hiring` | No leaver signal is sent (guarantee 10) | Identity & access management and Workplace technology & support act on Offboarding's signal |
| The content of the member's TMLU is asked for with the resignation | `pt.not-permitted.tmlu-content-stays-in-team` (existing) | Nothing of the TMLU is passed on (guarantee 7) | Ask for a fact about it only; originals for termination cases are Governance's (Management Team) |

The earlier rows for `pt.undecided.departure-route-not-defined` and `pt.undecided.team-leaver-signal-not-defined` were removed by the steward survey decision Management 15 (7 December 2026).

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantees 2 and 5 and the errors `pt.not-permitted.employment-side-outside-the-team` and `pt.not-permitted.team-removal-not-a-resignation`.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 7 and the error `pt.not-permitted.tmlu-content-stays-in-team`.

Guarantees 1, 3 and 4 rest on a recorded decision and two graph edges, cited above. Guarantee 6 rests on where the other teams' contracts put access and devices; no Product Team rule states it. No rule stands behind guarantee 8; it rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `bss:journey/person-access-lifecycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/offboarding` | requires | `pt:capability/member-departure-handling` | For a Product Team member who resigns only: Offboarding's precondition 1 (a resignation passed on by the member's team) holds because of guarantee 1 here (`mgmt:catalog/contract/offboarding`, precondition 1 and guarantee 5). Not for a termination, a retirement or a death, nor for another team's member |
| `pt:capability/member-departure-handling` | precedes | `bss:capability/access-revocation` | The team's hand-over comes first; the team sends no leaver signal (open register pt-074, `FINAL-SET.md`: stage 5 of `bss:journey/person-access-lifecycle` uses Access revocation, and `bss-data-management-security` adds this edge). Order only |

Not reported, because the sources do not show it: an edge to `mgmt:capability/joiner-and-leaver-setup` (same stage; no signal from the team to either is described, open question 2, and the Management catalog has the leaver signal come from Offboarding); an edge to `mgmt:capability/termination-execution` (nothing of a termination reaches the team by a recorded route, open question 4); an edge to `pt:capability/responsibility-allocation` (guarantee 3 tells the TMLU steward, and `pt:journey/member-resignation` puts reallocation after the passing-on, but that journey is not this one and Responsibility allocation's contract names no such input).

## Links

- Capability entry: [`../capabilities/member-departure-handling.md`](../capabilities/member-departure-handling.md)
- Specification: [`../specifications/member-departure-handling.feature`](../specifications/member-departure-handling.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Product Team domain map and Management domain map, Decisions from review: "Where is a team member's resignation handled?".
- Cross-domain contracts it relies on: [`membership-hiring-to-employment-separation-team-members-resignation.md`](membership-hiring-to-employment-separation-team-members-resignation.md) (the resignation passed on). None for the notice to Product succession & continuity or for a signal for the removal of access: no context-map row carries them (open questions 1 and 2).

## Open questions

1. No context-map row links Membership & hiring with Product succession & continuity. The continuity row of the Outputs table rests on the graph only.
2. Settled: the team sends no leaver signal (guarantee 10; steward survey, Management 15). What this capability does at stage 5 of `bss:journey/person-access-lifecycle` is then only to tell the team's own roles; settled (open register, pt-074): stage 5 of `bss:journey/person-access-lifecycle` no longer uses it; it uses `mgmt:capability/joiner-and-leaver-setup` and `bss:capability/access-revocation`, and `bss-data-management-security` alone adds the edge `pt:capability/member-departure-handling` precedes `bss:capability/access-revocation`.
3. What a resignation passed on holds, whether the member's reason is ever taken in, and any time within which it is passed on.
4. Settled: every departure is covered, learned from Employment & separation; in a termination the team is told when the member is told, never before (precondition 3, guarantee 9; steward survey, Management 15). The context map carries the notice ("Notice of any departure", into Membership & hiring); `mgmt.undecided.team-notification-of-departure` on the Management side is that team's to close.
5. A withdrawn resignation.
6. Where the team's membership is recorded, and whether this capability records that the person is no longer a member.
7. What Employment & separation tells the team afterwards. No row carries anything back.
8. Which capability asks for the product's own production and provider access held by the departing member to be removed (`pt:journey/production-access` leads here).
9. Law on resignation: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
