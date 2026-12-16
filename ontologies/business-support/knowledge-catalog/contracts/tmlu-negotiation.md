---
id: bss:catalog/contract/tmlu-negotiation
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-negotiation
graph_nodes: [bss:capability/tmlu-negotiation]
sources:
  - bss:catalog/capability/tmlu-negotiation
  - bss:catalog/specification/tmlu-negotiation
  - bss:catalog/contract/new-member-onboarding
  - bss:catalog/contract/member-selection
  - bss:catalog/contract/tmlu-commitment-negotiation-support
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - tech:catalog/contract/member-transfer-handover
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-051)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-012, bss3-017)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-05)
  - mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures
---

# TMLU negotiation: capability contract

Promises a Business Support Team member and the rest of the team that the member's commitments are negotiated between people, that the negotiated commitments stay in the team's own TMLU records, and that the negotiation needs nobody's approval and no facilitator. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). In `tech:journey/transfer-to-business-support` (stage 6) it is where a member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member whose TMLU is negotiated | That the person is a member of the Business Support Team: handed to the team as its new member, or arrived by transfer with a handover | Membership & hiring (Business Support membership coordinator), same domain | yes; held in Membership & hiring | always |
| That the first TMLU is due | That the new member has been introduced to the team's ways of working and passed on for first responsibilities and the first TMLU. Never the content of a TMLU | Membership & hiring (`bss:capability/new-member-onboarding`, its contract's output 2) | yes | when a first TMLU is negotiated |
| The member's allocated responsibilities | Which responsibilities the member has agreed to take, allocated by the team's consensus | Responsibilities & TMLUs (`bss:capability/responsibility-allocation`) | yes; the team's own record | always for a first TMLU, of a new or transferred member (steward survey, Team Management 5) |
| The team's consensus on the commitments | That the team agrees the negotiated commitments by consensus | Consensus decisions & escalation (`bss:capability/consensus-decision-making`) | yes | always for a first TMLU (steward survey, Team Management 5) and for a renegotiation (open register, bss-118) |
| That a TMLU review has been held | That a review of the commitment between people has been held; never its content beyond the commitment concerned | Responsibilities & TMLUs (`bss:capability/tmlu-review`) | yes | when a missed commitment is renegotiated (steward survey, Team Management 7) |
| The commitments the member proposes | What the member proposes to contribute | The member concerned, in person (no role in the graph stands for a member) | yes; held in the team's own TMLU records | always |
| The rest of the team's side of the negotiation | What the team's members expect of the commitments | The team's members, in person | yes | always |
| Facilitation of the negotiation | That a TMLU facilitator, a Coaching & Advice member not party to the negotiation, supports it (steward survey, Team Management 16) | TMLU facilitation, Coaching & Advice (graph, "facilitation of negotiation when asked"), on the internal row "TMLU facilitation | Responsibilities & TMLUs | TMLU needs, negotiation and reviews for the team's own members, by a member not party" (Business Support context map; open question 3) | no | when the team asks |
| *Proposed.* The TMLU procedures | The TMLU procedures in force and their changes; content not recorded | Governance, Management Team (graph, "the TMLU procedures"): the one event `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`, published once and sent to both TMLU facilitation and Responsibilities & TMLUs, on Governance's cross-domain contract `mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures`; read when a negotiation is opened (open register 2 confirm-apply, Q-051 option B, confirmed by The Board on 10 December 2026; third open register, bss3-012). The content is not in a catalog (open question 4) | no | Open until the content is recorded |
| *Proposed.* The transferred member's earlier TMLU with the Technical Team | Open: whether anything of it comes with the member (open question 1) | Open | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The negotiated commitments | What the member and the rest of the team have negotiated as the member's commitments | Responsibilities & TMLUs: TMLU record keeping (`bss:capability/tmlu-record-keeping`; Business Support TMLU record keeper), for the team's own TMLU records | yes; never leaves the team's own TMLU records |
| That the negotiation is open or has concluded | A fact about the negotiation, never its content | Membership & hiring (Business Support membership coordinator); Project management (Business Support work coordinator; `bss:journey/new-member-onboarding`, stage 6) | yes |
| That a transferred member's first TMLU is pending | That the first TMLU is not yet agreed and has gone to facilitation or escalation; never its content (steward survey, Team Management 6) | Membership & hiring (Business Support membership coordinator), for the report of the transfer; Consensus facilitation & escalation support (Coaching & Advice), for the mediation | yes |

## Preconditions

1. The person whose TMLU is negotiated is a member of the Business Support Team ("A new member's first TMLU is negotiated between the member and the rest of the team", Given; for a new hire made true by `bss:capability/hiring-under-corporate-procedures` and `mgmt:capability/new-hire-intake`, as `bss:catalog/contract/new-member-onboarding` precondition 1 records). For a member who arrives by transfer: the Business Support Team has selected the member and the member has moved with a handover ("A member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; `tech:catalog/contract/member-transfer-handover`, guarantee 1).
2. For a first TMLU: the new member has been passed on from onboarding for the first TMLU (first scenario, Given; `bss:catalog/contract/new-member-onboarding`, guarantee 1).

3. For a first TMLU, of a new or transferred member: the member's first responsibilities have been allocated by the team's consensus ("A new member's first TMLU is negotiated between the member and the rest of the team", Given; steward survey, Team Management 5; made true by `bss:capability/responsibility-allocation`).
4. To renegotiate a commitment missed by its agreed date: a TMLU review of it has been held ("A missed commitment is renegotiated only after a held review"; steward survey, Team Management 7; made true by `bss:capability/tmlu-review`).

## Guarantees

1. The member's commitments are negotiated between the member and the rest of the team, and the negotiated commitments are passed on to be recorded in the team's own TMLU records ("A new member's first TMLU is negotiated between the member and the rest of the team"; "A member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team").
2. The negotiated commitments are held in the Business Support Team's own TMLU records; only a fact about the negotiation leaves Responsibilities & TMLUs, never its content ("The negotiated commitments stay in the team's own TMLU records"; domain map, Decisions from review, "Who keeps TMLU records?"). The second half is *Proposed* shape, as point 4 of `pt:catalog/policy/team-keeps-its-own-tmlu-records` is there.
3. The negotiation needs nobody's approval and no facilitator ("The member and the team negotiate without facilitation"; `bss:catalog/contract/tmlu-commitment-negotiation-support`, guarantee 5).
4. *Proposed.* No AI agent proposes, negotiates or accepts a commitment ("No AI agent takes part in a negotiation"; graph mode and mode reason, candidates).
5. The capability records no TMLU itself and closes none: recording is TMLU record keeping's (first scenario, Then; `bss:journey/new-member-onboarding`, stage 5).
6. A first TMLU is passed on for recording only once the team has agreed it by consensus ("A first TMLU is not recorded without the team's consensus"; steward survey, Team Management 5).
7. A transferred member's first TMLU that the member and the team cannot agree leaves the transfer standing: the TMLU is marked pending for the report of the transfer, goes to facilitation by a Coaching & Advice member who steps outside the debate, then, if it is still not agreed, the Business Support consensus steward sends it to the Management Team for a decision and records it; the decision does not stand in for the member's own agreement, and the first TMLU is recorded only once the member and the team agree it by consensus (K-05) ("A transferred member's first TMLU that cannot be agreed leaves the transfer standing"; steward survey, Team Management 6, as changed by The Board, E-0 to E-3, 10 December 2026).
8. No renegotiation of a missed commitment is opened before a TMLU review of it has been held ("A missed commitment is renegotiated only after a held review"; steward survey, Team Management 7).
9. Facilitation of the team's own negotiation, when asked, is by a Coaching & Advice member not party to the negotiation ("The team's own negotiation may be facilitated by a member not party to it"; steward survey, Team Management 16).
10. A renegotiated TMLU, after a held review, is passed on for recording in Responsibilities & TMLUs only once the member and the team have agreed it by consensus ("A renegotiation needs the consensus of the member and the team"; open register, bss-118).
11. A renegotiation the member and the team cannot agree leaves the current TMLU standing and follows the escalation path: facilitation by a Coaching & Advice member who steps outside the debate, then, if it is still not agreed, the Business Support consensus steward sends it to the Management Team for a decision, which does not stand in for the member's own agreement; the renegotiated TMLU is recorded only once the member and the team agree it by consensus (K-05) ("A renegotiation that cannot be agreed follows the escalation path"; open register, bss-118, as changed by The Board, E-0 to E-3, 10 December 2026).
12. A new hire's first TMLU that the member and the team cannot agree is not recorded until the matter is settled, and follows the same path: facilitation by a Coaching & Advice member who steps outside the debate, then the Management Team for a decision, which does not stand in for the member's own agreement: the TMLU is not agreed until the member agrees (K-05) (steward survey, Team Management 6; open register, bss-118; E-0 to E-3; context map, Business Support internal row "Responsibilities & TMLUs | Consensus facilitation & escalation support | a first TMLU not agreed, for mediation by a member outside the debate" and the Management Team row "Consensus decisions & escalation | A first TMLU still not agreed after Business Support's facilitation ... to Governance for the Management Team's decision", neither limited to a transfer). No scenario yet.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person is not a member of the Business Support Team | `bss.not-ready.own-person-not-a-team-member` | No negotiation is opened | Wait until the person has been handed to the team, or has moved to it with a handover |
| A first TMLU is to be negotiated and the new member has not been passed on from onboarding | `bss.not-ready.new-member-not-passed-on-for-first-tmlu` | No negotiation is opened | Have the new member introduced and passed on (New member onboarding), then start again |
| *Proposed.* An AI agent is to propose, negotiate or accept a commitment, or to open or conclude a negotiation | `bss.not-permitted.own-tmlu-negotiation-by-ai-agent` | Nothing is proposed, negotiated, accepted or recorded | The member and the team's members act themselves |
| The capability is asked to supply the negotiated commitments outside the team's own TMLU records | `bss.not-permitted.own-tmlu-content-stays-in-team-records` | No content is given; the fact that the negotiation is open or concluded may be read (guarantee 2) | Read the fact only. What the Management Team receives in a case that leads to termination is Governance's and is not handled here |
| A first TMLU is to be negotiated and the member's first responsibilities have not been allocated by the team's consensus | `bss.not-ready.own-new-member-not-passed-on-for-first-responsibilities` (exists) | No negotiation is opened (precondition 3) | Have the first responsibilities allocated by consensus (Responsibility allocation), then start again |
| A first TMLU is to be passed on for recording and the team has not agreed it by consensus | `bss.declined.own-consensus-not-reached` (exists) | Nothing is passed on for recording (guarantee 6). For a transferred member the transfer stands and the TMLU is marked pending (guarantee 7) | Take it to the team's consensus; if still not agreed, for a new hire as for a transferred member, to facilitation by a Coaching & Advice member who steps outside the debate, then to the Management Team for a decision, which does not stand in for the member's own agreement (K-05) (guarantees 7 and 12; E-0 to E-3) |
| A renegotiated TMLU is to be passed on for recording and the member and the team have not agreed it by consensus | `bss.declined.own-consensus-not-reached` (exists) | Nothing is passed on for recording; the current TMLU stands (guarantees 10 and 11) | Take it to the team's consensus; if still not agreed, to facilitation by a Coaching & Advice member, then to the Management Team for a decision, which does not stand in for the member's own agreement (K-05) (guarantee 11) |
| A missed commitment is to be renegotiated and no TMLU review of it has been held | `bss.not-ready.own-tmlu-review-not-held` (exists) | No renegotiation is opened (guarantee 8) | Hold the review (TMLU review), then start again |
| *Proposed.* Something of the member's earlier TMLU with the Technical Team is to be brought into, or to limit, the negotiation | `bss.undecided.transferred-member-earlier-tmlu` | Open; nothing of it is asked for | Stop and raise the open question (open question 1) |
| *Proposed.* It must be known what the TMLU procedures require of the negotiation | `bss.undecided.own-tmlu-procedures-not-available` | Open: the procedures reach Responsibilities & TMLUs on Governance's contract (Q-051 B; bss3-012), but their content is not in a catalog | Stop and raise the open question with Governance (open question 4). Reviewed for retirement in the third open register: kept, narrowed to the content not being recorded |

Facilitation that is not asked for is not an error: the negotiation is the member's and the team's.

## Rules enforced

No policy or invariant in the Business Support catalog states the record-keeping rule for the team's own TMLUs.

- Business Support domain map, Decisions from review, "Who keeps TMLU records?", and the Responsibilities & TMLUs row: guarantees 2 and 5 and the Personal data column. `pt:catalog/policy/team-keeps-its-own-tmlu-records` is the Product Team's entry for the same rule.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: should the negotiation be facilitated, the facilitation holds no record and decides no commitment; shows as guarantee 3.
- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 1 for a member who arrives by transfer.
- The TMLU procedures sit in Governance (Management domain map, Decisions from review, "Who owns the TMLU procedures?"); not in a catalog. Would show as how a negotiation is run and accepted; Open until they are.

Guarantee 4 rests on the graph's mode and mode reason, which are candidates. Guarantees 6 to 9 and preconditions 3 and 4 rest on the steward survey, Team Management 5, 6, 7 and 16; guarantee 12 on Team Management 6 and bss-118 and the two context-map rows it names (Conflict 20 applies to the other teams, Board answer 8); no catalog entry states them. `bss.undecided.own-tmlu-negotiation-not-concluded` is no longer used here and is retired (open register 2, confirmation point 16); `bss.undecided.first-responsibilities-of-transferred-member` is settled by Team Management 5 (precondition 3) and retired with it.

## Related capabilities

Edges to capabilities of `tech:journey/transfer-to-business-support` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/new-member-onboarding` | precedes | `bss:capability/tmlu-negotiation` | Onboarding introduces the new member and passes the member on for the first TMLU (its contract, guarantees 1 and 2 and output 2); both are in stage 6, and `bss:journey/new-member-onboarding` puts onboarding at stage 2 and negotiation at stage 5 (stage 4 before open register 2, bss2-001). Not `requires`: precondition 2 holds for a first TMLU only, and this capability is used in the review and reallocation journeys without onboarding |

Not reported, because the sources do not show more than the order of the stages: an edge from `bss:capability/member-selection` (stage 3; precondition 1 rests on the selection for a transfer only, and the journey notes that the capability "does not mention members made available by the Technical Team"), from `tech:capability/member-transfer-handover` (stage 4; its hand-over reaches Membership & hiring, not this capability), or to `tech:capability/advancement-and-transfer-reporting` and `mgmt:capability/advancement-outcome-intake` (stage 7; nothing from this capability reaches them).

## Links

- Capability entry: [`../capabilities/tmlu-negotiation.md`](../capabilities/tmlu-negotiation.md)
- Specification: [`../specifications/tmlu-negotiation.feature`](../specifications/tmlu-negotiation.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team, for comparison); [`tmlu-facilitation-holds-no-tmlu-record`](../policies/tmlu-facilitation-holds-no-tmlu-record.md); [`transfer-needs-selection-by-the-receiving-team`](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "How does Business Support run itself?"; Management domain map, Decisions from review, "Who owns the TMLU procedures?".
- Capability contracts it follows: [`new-member-onboarding.md`](new-member-onboarding.md); the Technical Team's [`member-transfer-handover.md`](../../../technical/knowledge-catalog/contracts/member-transfer-handover.md).
- Cross-domain contracts it relies on: none exists, and none was written. [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) realizes the row to a Product Team's Responsibilities & TMLUs only. No context-map row links the Business Support Team's own Responsibilities & TMLUs with the Technical Team for a transferred member. For the TMLU procedures: [`governance-to-bss-responsibilities-tmlus-tmlu-procedures`](../../../management/knowledge-catalog/contracts/governance-to-bss-responsibilities-tmlus-tmlu-procedures.md) (Management catalog; Q-051 B; bss3-012). TMLU facilitation of the team's own negotiation is an internal row (Business Support context map), inside one team, so it has no cross-domain contract.

## Open questions

1. What becomes of a transferred member's earlier TMLU with the Technical Team, and whether anything of it comes with the member (entry, open question 1).
2. Settled; no longer open: first responsibilities are allocated by consensus before the negotiation, for a transferred member too (precondition 3; steward survey, Team Management 5). The transfer journey's stage 6 still uses no allocation capability (listed for the Technical Team's graph).
3. Settled; no longer open: Business Support may facilitate its own negotiation by a member not party to it (guarantee 9; steward survey, Team Management 16), and the internal row "TMLU facilitation | Responsibilities & TMLUs" carries it (Business Support context map; third open register, bss3-017).
4. The TMLU procedures are not in a catalog (entry, open question 4). Settled since: how they reach Responsibilities & TMLUs. Governance's one event `tmlu-procedures-in-force` has a consumer here, `record-negotiation-opened`, on `mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures` (Q-051 option B; bss3-012). `bss.undecided.own-tmlu-procedures-not-available` was reviewed for retirement and is kept, narrowed: the contract now exists but the procedures' content is still not recorded.
5. With whom the member negotiates beyond "the rest of the team" (entry, open question 5). Settled for a first TMLU: the team agrees it by consensus before it is recorded (guarantee 6). Settled for a renegotiated TMLU: it needs the consensus of the member and the team (guarantee 10; open register, bss-118).
6. What happens when the member and the rest of the team do not reach negotiated commitments. Settled for a transferred member's first TMLU (guarantee 7; steward survey, Team Management 6) and for a renegotiation (guarantee 11; open register, bss-118). Settled since for a new hire's first TMLU (guarantee 12; open register 2, confirmation point 16, which retires `bss.undecided.own-tmlu-negotiation-not-concluded`). No error code is defined for a first TMLU marked pending (none is added: Team Management 6 is a state; open register, bss-073).
7. No context-map row carries the transferred member, or the Technical Team's hand-over, to the Business Support Team; the Technical Team's contracts record the same (member transfer handover, open questions 2 and 9).
8. The hand-overs from Membership & hiring and to TMLU record keeping and Project management stay inside Team Management, where a model may be shared; whether they need an agreed message is not decided.
9. Employment-record and employment-agreement law for a TMLU when an employee moves between teams: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
10. Settled; no longer open: a Management Team decision does not stand in for the member's own agreement; the TMLU is not agreed until the member agrees (The Board, K-05).
