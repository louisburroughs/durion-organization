---
id: bss:catalog/contract/responsibility-allocation
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/responsibility-allocation
graph_nodes: [bss:capability/responsibility-allocation]
sources:
  - bss:catalog/capability/responsibility-allocation
  - bss:catalog/specification/responsibility-allocation
  - bss:catalog/contract/new-member-onboarding
  - bss:catalog/contract/tmlu-negotiation
  - bss:catalog/contract/member-departure-handover
  - bss:catalog/policy/access-follows-access-policy
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5)
  - bss:catalog/contract/tmlu-needs-identification
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-17)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-32, mgmt3-041)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-06)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-039; W row mgmt4-018)
  - mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access
  - mgmt:catalog/contract/break-glass-access-custody
---

# Responsibility allocation: capability contract

Promises a Business Support Team member and the rest of the team that a responsibility is allocated only to a member who has agreed to carry it, that people and not an AI agent decide it, and that the allocation is held where the negotiation of the member's TMLU and the team's work planning can rely on it. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). In `bss:journey/new-member-onboarding` it is used at stage 4, after the identification of needs at stage 3 (open register 2, bss2-001). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member concerned | That the person is a member of the Business Support Team | Membership & hiring (Business Support membership coordinator), same domain | yes; held in Membership & hiring | always |
| That first responsibilities are due | That the new member has been introduced and passed on for the allocation of first responsibilities | Membership & hiring (`bss:capability/new-member-onboarding`, its contract's second output) | yes | when first responsibilities are allocated |
| *Proposed.* The team's responsibilities | Which responsibilities the team has to carry | Open: no source names where the list comes from (open question 3) | no | Open |
| The team's identified needs | The needs the team identified, with TMLU facilitation's support where the team asked for it | TMLU facilitation, Coaching & Advice (`bss:capability/tmlu-needs-identification`). No context-map row for this input (open question 7) | no | before responsibilities are allocated, in every journey, where the team asked for the support (steward survey, Coaching & Advice 5) |
| *Proposed.* The current spread and gaps | Which member carries which responsibility, and which responsibility no member carries | Responsibilities & TMLUs (the team's own records) | yes; held in Responsibilities & TMLUs | always |
| The member's agreement | That the member agrees to carry the responsibility | The member concerned, in person (no role in the graph stands for a member) | yes | always, before an allocation is recorded |
| The team's consensus on the allocation | That the team agrees the allocation by consensus | Consensus decisions & escalation (`bss:capability/consensus-decision-making`) | yes | always: for first responsibilities, of a new or transferred member (steward survey, Team Management 5), and for every other allocation, since an allocation binds the team (Team Management 4; for a departing member, Data Management & Security 8) |
| A critical account whose holder is unavailable | Which registered critical account the team depends on, that the member who holds it is absent or has left, and that the team's cover plan needs it | Responsibilities & TMLUs (the team's own records; `bss:capability/responsibility-cover-planning`, `bss:capability/member-departure-handover`) | yes (who holds the account) | for a break-glass request (The Board, R-06, fourth open register) |
| The record of the use back | That emergency access was used for the team's critical account, handed to the authorised holder and reset afterwards | Workplace technology & support, Management Team, on `mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access`. Event `mgmt:event/break-glass-access-custody/emergency-access-used` (fifth open register, mgmt5-008), taken in by `bss:operation/responsibility-allocation/record-emergency-access-use` (a Proposal) | yes | after a use |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The allocation | Which member has agreed to carry which responsibility | Responsibilities & TMLUs (Business Support TMLU record keeper; TMLU negotiation, `bss:capability/tmlu-negotiation`, its input "The member's allocated responsibilities") | yes; held in Responsibilities & TMLUs |
| The allocation, for work planning | Which member carries which responsibility | Project management (Business Support work coordinator; graph, "Matching of allocated responsibilities to the team's planned work") | yes |
| *Proposed.* The responsibilities no member carries | Which responsibilities are not allocated | Business Support TMLU record keeper; Business Support work coordinator | no |
| The request to use emergency access | Which registered critical account, that its holder is absent or has left and the cover plan needs it, and who asks (the holder of the Business Support TMLU record keeper's role) | Workplace technology & support, Management Team (`mgmt:capability/break-glass-access-custody`, `request-emergency-access-use`), on the row "Responsibilities & TMLUs | Request for emergency (break-glass) access ... | Two-way" and `mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access`, as `bss:event/responsibility-allocation/emergency-access-requested` | yes |

## Preconditions

1. The person to whom a responsibility is allocated is a member of the Business Support Team (specification, all scenarios, Given; for a new hire made true as `bss:catalog/contract/new-member-onboarding` precondition 1 records).
2. For first responsibilities: the new member has been passed on from onboarding for the allocation of first responsibilities, or has arrived by transfer ("A new member's first responsibilities are allocated by the team's consensus", Given; `bss:catalog/contract/new-member-onboarding`, guarantee 1; steward survey, Team Management 5).
3. The team has agreed the allocation by consensus: for first responsibilities ("First responsibilities are not allocated without the team's consensus"; steward survey, Team Management 5) and for any other allocation, which binds the team (steward survey, Team Management 4; Data Management & Security 8 for a departing member's responsibilities); made true by `bss:capability/consensus-decision-making`.
4. For a break-glass request: a member who holds a critical account registered for emergency access is absent or has left, and the team's cover plan needs the account (The Board, R-06, fourth open register; mgmt3-041).

## Guarantees

1. *Proposed.* A responsibility recorded as allocated is carried by a member who agreed to carry it, and the allocation is held in Responsibilities & TMLUs, where TMLU negotiation and work planning can rely on it ("A new member's first responsibilities are allocated by the team's consensus").
2. *Proposed.* Nothing is recorded as allocated to a member who has not agreed; the responsibility is shown as not allocated ("Nothing is allocated to a member who has not agreed to carry it"; graph mode reason, a candidate).
3. *Proposed.* No AI agent decides or records an allocation; showing the current spread and gaps changes nothing ("No AI agent decides an allocation"; graph mode and mode reason, candidates).
4. The allocation negotiates and records no TMLU commitment: that is TMLU negotiation's and TMLU record keeping's ("An allocation negotiates no TMLU and grants no access"; `bss:journey/new-member-onboarding`, stages 3 and 4).
5. The allocation grants, moves and removes no access (same scenario; `bss:catalog/policy/access-follows-access-policy`).
6. A new or transferred member's first responsibilities are recorded only on the team's consensus, and the first TMLU is negotiated only after that allocation ("First responsibilities come before the first TMLU, for a transferred member too"; "First responsibilities are not allocated without the team's consensus"; steward survey, Team Management 5).
7. Responsibilities are allocated after the team's needs are identified, in every journey, a rebuilt team included; where the team asked TMLU facilitation for support, the allocation follows it ("The team's needs are identified before responsibilities are allocated"; steward survey, Coaching & Advice 5).
8. Any allocation, not only first responsibilities, is recorded only on the team's consensus (precondition 3; steward survey, Team Management 4). No scenario yet for an allocation other than first responsibilities.
9. A responsibility no present member can or will take stays not allocated and is shown so until the team has decided by consensus between a staffing need passed to Membership & hiring and outside help within its limits, after its own budget check (steward survey, Team Management 9). No scenario yet.
10. A request to use emergency (break-glass) access to a critical account is made only by the holder of the Business Support TMLU record keeper's role (`bss:role/bss-tmlu-record-keeper`), who never authorises its own request. The use is authorised by the team's consensus, recorded by the Business Support consensus steward, a holder of a different role; Workplace technology & support carries the use out and records it, and the record comes back to the team. The request carries no credentials, recovers nothing itself and reallocates no responsibility (The Board, R-06, option A, fourth open register; R-32; C-17; pt4-039; `mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access`). Scenario "Break-glass access is asked for by the record keeper and authorised by the team".

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A responsibility is to be allocated to a person who is not a member of the Business Support Team | `bss.not-ready.own-allocation-person-not-a-team-member` | Nothing is allocated | Wait until the person has been handed to the team as its member |
| First responsibilities are to be allocated and the new member has not been passed on from onboarding | `bss.not-ready.own-new-member-not-passed-on-for-first-responsibilities` | Nothing is allocated | Have the new member introduced and passed on (New member onboarding), then start again |
| *Proposed.* An allocation is to be recorded and the member has not agreed to carry the responsibility | `bss.not-ready.own-allocation-member-not-agreed` | Nothing is recorded; the responsibility is shown as not allocated (guarantee 2) | The member and the rest of the team agree, or another member takes it. If no present member can or will take it, the team decides by consensus between a staffing need and outside help, after its own budget check (guarantee 9; steward survey, Team Management 9) |
| *Proposed.* An AI agent is to decide or record an allocation | `bss.not-permitted.own-responsibility-allocation-by-ai-agent` | Nothing is decided or recorded (guarantee 3) | The members act themselves |
| The allocation is asked to grant, move or remove access | `bss.declined.own-allocation-changes-no-access` | No access is changed (guarantee 5) | Take it to Identity & access management (Access provisioning, Access revocation) |
| An allocation (first responsibilities or any other) is to be recorded and the team has not agreed it by consensus | `bss.declined.own-consensus-not-reached` (exists) | Nothing is recorded; for first responsibilities, the first TMLU does not start (guarantees 6 and 8) | Take the allocation to the team's consensus decision |
| *Proposed.* The member and the rest of the team do not agree on the member's first responsibilities | `bss.undecided.own-first-responsibilities-not-agreed` | Open; nothing is recorded, and the first TMLU has no allocation to rely on | Stop and raise the open question (open question 2) |
| *Proposed.* The list of the team's responsibilities is needed and no source says where it comes from | `bss.undecided.own-responsibilities-list-source` | Open | Stop and raise the open question (open question 3) |
| *Proposed.* Responsibilities are to be returned to a member who comes back from a long absence | `bss.undecided.return-from-long-absence` (exists) | Open; the cover stands | Stop and raise the open question (open question 6) |
| Emergency access is asked for an account not registered for it | `mgmt.not-found.critical-account-not-registered` (exists; Management) | Nothing is used | Have the account registered; registration has no row yet (Management contract) |
| Emergency access is to be used and the team's consensus, recorded by a holder of a different role, is not on record, or the requester would authorise its own request | `mgmt.not-ready.emergency-access-not-authorised`, `mgmt.not-permitted.emergency-access-self-authorisation` (exist; raised by Workplace technology & support) | Nothing is recovered (guarantee 10) | Take the use to the team's consensus; the consensus steward records it |

## Rules enforced

No policy or invariant in a catalog governs the allocation itself.

- `bss:catalog/policy/access-follows-access-policy`: guarantee 5 and the error `bss.declined.own-allocation-changes-no-access`.
- Business Support domain map, Responsibilities & TMLUs row: the capability as a whole.

Guarantees 2 and 3 rest on the graph's mode and mode reason, which are candidates. Guarantee 6 rests on the steward survey, Team Management 5; guarantee 7 on Coaching & Advice 5; guarantee 8 on Team Management 4 (an allocation binds the team; confirmed for this code by open register 2, confirmation point 16); guarantee 9 on Team Management 9. `bss.undecided.own-allocation-consensus` and `bss.undecided.responsibility-no-member-takes` are no longer used here and are retired (point 16).

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-needs-identification` | precedes | `bss:capability/responsibility-allocation` | Guarantee 7: the team's needs are identified before responsibilities are allocated (steward survey, Coaching & Advice 5; the same row is in the TMLU needs identification contract). Mere order, and only where the team asks for the support; in `bss:journey/new-member-onboarding` needs identification is stage 3 and allocation stage 4 (open register 2, bss2-001) |
| `bss:capability/new-member-onboarding` | precedes | `bss:capability/responsibility-allocation` | Onboarding passes the new member on for the allocation of first responsibilities (its contract, guarantee 1; stage 2 before stage 4). Not `requires`: precondition 2 holds for first responsibilities only, and this capability is used in seven other journeys without onboarding |
| `bss:capability/responsibility-allocation` | precedes | `bss:capability/tmlu-negotiation` | Stage 4 before stage 5; the allocation is an input of the negotiation. For a first TMLU the order is now decided (guarantee 6; steward survey, Team Management 5); whether the edge becomes `requires` is listed for the graph |
| `bss:capability/responsibility-allocation` | requires | `bss:capability/consensus-decision-making` | Precondition 3: first responsibilities are allocated by the team's consensus (steward survey, Team Management 5). Now in the graph |
| `bss:capability/responsibility-allocation` | precedes | `bss:capability/team-work-planning` | Stage 4 before stage 6; the work coordinator matches allocated responsibilities to the team's planned work (graph, contributing role) |

Not reported: an edge to `bss:capability/work-to-commitment-matching` (it matches work to TMLU commitments, not to the allocation) or to `bss:capability/tmlu-record-keeping` (nothing of the allocation is shown to reach the TMLU record except through the negotiation).

## Links

- Capability entry: [`../capabilities/responsibility-allocation.md`](../capabilities/responsibility-allocation.md)
- Specification: [`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)
- Rules: [`access-follows-access-policy`](../policies/access-follows-access-policy.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?" and "Where does a team member's long absence sit?".
- Capability contracts it follows or feeds: [`new-member-onboarding.md`](new-member-onboarding.md), [`tmlu-negotiation.md`](tmlu-negotiation.md), [`member-departure-handover.md`](member-departure-handover.md).
- Cross-domain contracts it relies on: [`workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md) (Management catalog; mgmt4-018), for the break-glass request. The other hand-overs stay inside Team Management, where the context map records no links.

## Open questions

1. Settled; no longer open: every allocation needs the team's consensus, first responsibilities (Team Management 5) and any other (Team Management 4; guarantee 8). Journeys that use this capability without a consensus stage are listed for the graph.
2. Settled in part: when no member takes a responsibility, the team decides by consensus between a staffing need and outside help, after its own budget check (guarantee 9; Team Management 9). Still open: what happens when the member and the rest of the team do not agree on the member's first responsibilities (`bss.undecided.own-first-responsibilities-not-agreed`; Team Management 6 names the route for a first TMLU only).
3. Where the list of the team's responsibilities comes from; no link to the service catalog is recorded.
4. In what record the allocation is kept, and whether it is anything apart from the member's TMLU.
5. Where this capability ends and Member departure handover starts when a member leaves or is on long absence.
6. How responsibilities are returned after a long absence.
7. Whether the hand-overs inside Team Management need an agreed message.
8. Guarantee 5 has a scenario but no source that an allocation was ever meant to carry access; it is stated so that nobody reads an allocation as an access grant. Guarantee 10 is not an access grant either: the team asks, and Workplace technology & support carries out and records the use.
9. Settled: the break-glass request is made from this capability (accepted entry, Where it sits; pt4-039 mirror). The record of the use comes back as `mgmt:event/break-glass-access-custody/emergency-access-used` (fifth open register, mgmt5-008) and is taken in by `record-emergency-access-use` (a Proposal named by `bss-team-management`).
