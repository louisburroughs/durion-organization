---
id: bss:catalog/contract/tmlu-negotiation
status: draft
steward: TBD
version: 0.1.0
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
---

# TMLU negotiation: capability contract

Promises a Business Support Team member and the rest of the team that the member's commitments are negotiated between people, that the negotiated commitments stay in the team's own TMLU records, and that the negotiation needs nobody's approval and no facilitator. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). In `tech:journey/transfer-to-business-support` (stage 6) it is where a member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member whose TMLU is negotiated | That the person is a member of the Business Support Team: handed to the team as its new member, or arrived by transfer with a handover | Membership & hiring (Business Support membership coordinator), same domain | yes; held in Membership & hiring | always |
| That the first TMLU is due | That the new member has been introduced to the team's ways of working and passed on for first responsibilities and the first TMLU. Never the content of a TMLU | Membership & hiring (`bss:capability/new-member-onboarding`, its contract's output 2) | yes | when a first TMLU is negotiated |
| The member's allocated responsibilities | Which responsibilities the member has agreed to take | Responsibilities & TMLUs (`bss:capability/responsibility-allocation`) | yes; the team's own record | Open for a member who arrives by transfer (open question 2) |
| The commitments the member proposes | What the member proposes to contribute | The member concerned, in person (no role in the graph stands for a member) | yes; held in the team's own TMLU records | always |
| The rest of the team's side of the negotiation | What the team's members expect of the commitments | The team's members, in person | yes | always |
| Facilitation of the negotiation | That a TMLU facilitator supports the negotiation | TMLU facilitation, Coaching & Advice (graph, "facilitation of negotiation when asked"). No context-map row; whether Business Support facilitates its own negotiation is undecided (open question 3) | no | Open |
| The TMLU procedures | The procedures a TMLU follows; content not recorded | Governance, Management Team (graph, "the TMLU procedures"). Not in a catalog; no context-map row brings them to Responsibilities & TMLUs (open question 4) | no | Open |
| The transferred member's earlier TMLU with the Technical Team | Open: whether anything of it comes with the member (open question 1) | Open | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The negotiated commitments | What the member and the rest of the team have negotiated as the member's commitments | Responsibilities & TMLUs: TMLU record keeping (`bss:capability/tmlu-record-keeping`; Business Support TMLU record keeper), for the team's own TMLU records | yes; never leaves the team's own TMLU records |
| That the negotiation is open or has concluded | A fact about the negotiation, never its content | Membership & hiring (Business Support membership coordinator); Project management (Business Support work coordinator; `bss:journey/new-member-onboarding`, stage 5) | yes |

## Preconditions

1. The person whose TMLU is negotiated is a member of the Business Support Team ("A new member's first TMLU is negotiated between the member and the rest of the team", Given; for a new hire made true by `bss:capability/hiring-under-corporate-procedures` and `mgmt:capability/new-hire-intake`, as `bss:catalog/contract/new-member-onboarding` precondition 1 records). For a member who arrives by transfer: the Business Support Team has selected the member and the member has moved with a handover ("A member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; `tech:catalog/contract/member-transfer-handover`, guarantee 1).
2. For a first TMLU: the new member has been passed on from onboarding for the first TMLU (first scenario, Given; `bss:catalog/contract/new-member-onboarding`, guarantee 1).

That first responsibilities have been allocated is the order `bss:journey/new-member-onboarding` gives (stage 3 before stage 4). It is not written as a precondition: the transfer journey's stage 6 uses no allocation capability and no source makes it a condition (open question 2).

## Guarantees

1. The member's commitments are negotiated between the member and the rest of the team, and the negotiated commitments are passed on to be recorded in the team's own TMLU records ("A new member's first TMLU is negotiated between the member and the rest of the team"; "A member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team").
2. The negotiated commitments are held in the Business Support Team's own TMLU records; only a fact about the negotiation leaves Responsibilities & TMLUs, never its content ("The negotiated commitments stay in the team's own TMLU records"; domain map, Decisions from review, "Who keeps TMLU records?"). The second half is *Proposed* shape, as point 4 of `pt:catalog/policy/team-keeps-its-own-tmlu-records` is there.
3. The negotiation needs nobody's approval and no facilitator ("The member and the team negotiate without facilitation"; `bss:catalog/contract/tmlu-commitment-negotiation-support`, guarantee 5).
4. No AI agent proposes, negotiates or accepts a commitment ("No AI agent takes part in a negotiation"; graph mode and mode reason, candidates).
5. The capability records no TMLU itself and closes none: recording is TMLU record keeping's (first scenario, Then; `bss:journey/new-member-onboarding`, stage 4).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person is not a member of the Business Support Team | `bss.not-ready.own-person-not-a-team-member` | No negotiation is opened | Wait until the person has been handed to the team, or has moved to it with a handover |
| A first TMLU is to be negotiated and the new member has not been passed on from onboarding | `bss.not-ready.new-member-not-passed-on-for-first-tmlu` | No negotiation is opened | Have the new member introduced and passed on (New member onboarding), then start again |
| An AI agent is to propose, negotiate or accept a commitment, or to open or conclude a negotiation | `bss.not-permitted.own-tmlu-negotiation-by-ai-agent` | Nothing is proposed, negotiated, accepted or recorded | The member and the team's members act themselves |
| The capability is asked to supply the negotiated commitments outside the team's own TMLU records | `bss.not-permitted.own-tmlu-content-stays-in-team-records` | No content is given; the fact that the negotiation is open or concluded may be read (guarantee 2) | Read the fact only. What the Management Team receives in a case that leads to termination is Governance's and is not handled here |
| A member who arrives by transfer has no allocated first responsibilities and it matters to the caller whether the negotiation may start | `bss.undecided.first-responsibilities-of-transferred-member` | Open | Stop and raise the open question (open question 2) |
| Something of the member's earlier TMLU with the Technical Team is to be brought into, or to limit, the negotiation | `bss.undecided.transferred-member-earlier-tmlu` | Open; nothing of it is asked for | Stop and raise the open question (open question 1) |
| The team asks its own TMLU facilitation to facilitate the negotiation | `bss.undecided.tmlu-facilitation-of-own-team` (exists) | Open; the negotiation may go on without facilitation (guarantee 3) | Stop and raise the open question (open question 3) |
| It must be known what the TMLU procedures require of the negotiation | `bss.undecided.own-tmlu-procedures-not-available` | Open: the procedures are not in a catalog and no row brings them to the team | Stop and raise the open question with Governance (open question 4) |
| The member and the rest of the team do not reach negotiated commitments | `bss.undecided.own-tmlu-negotiation-not-concluded` | Open; nothing is passed on for recording | Stop and raise the open question (open question 6) |

Facilitation that is not asked for is not an error: the negotiation is the member's and the team's.

## Rules enforced

No policy or invariant in the Business Support catalog states the record-keeping rule for the team's own TMLUs.

- Business Support domain map, Decisions from review, "Who keeps TMLU records?", and the Responsibilities & TMLUs row: guarantees 2 and 5 and the Personal data column. `pt:catalog/policy/team-keeps-its-own-tmlu-records` is the Product Team's entry for the same rule.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: should the negotiation be facilitated, the facilitation holds no record and decides no commitment; shows as guarantee 3.
- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 1 for a member who arrives by transfer.
- The TMLU procedures sit in Governance (Management domain map, Decisions from review, "Who owns the TMLU procedures?"); not in a catalog. Would show as how a negotiation is run and accepted; Open until they are.

Guarantee 4 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `tech:journey/transfer-to-business-support` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/new-member-onboarding` | precedes | `bss:capability/tmlu-negotiation` | Onboarding introduces the new member and passes the member on for the first TMLU (its contract, guarantees 1 and 2 and output 2); both are in stage 6, and `bss:journey/new-member-onboarding` puts onboarding at stage 2 and negotiation at stage 4. Not `requires`: precondition 2 holds for a first TMLU only, and this capability is used in the review and reallocation journeys without onboarding |

Not reported, because the sources do not show more than the order of the stages: an edge from `bss:capability/member-selection` (stage 3; precondition 1 rests on the selection for a transfer only, and the journey notes that the capability "does not mention members made available by the Technical Team"), from `tech:capability/member-transfer-handover` (stage 4; its hand-over reaches Membership & hiring, not this capability), or to `tech:capability/advancement-and-transfer-reporting` and `mgmt:capability/advancement-outcome-intake` (stage 7; nothing from this capability reaches them).

## Links

- Capability entry: [`../capabilities/tmlu-negotiation.md`](../capabilities/tmlu-negotiation.md)
- Specification: [`../specifications/tmlu-negotiation.feature`](../specifications/tmlu-negotiation.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team, for comparison); [`tmlu-facilitation-holds-no-tmlu-record`](../policies/tmlu-facilitation-holds-no-tmlu-record.md); [`transfer-needs-selection-by-the-receiving-team`](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "How does Business Support run itself?"; Management domain map, Decisions from review, "Who owns the TMLU procedures?".
- Capability contracts it follows: [`new-member-onboarding.md`](new-member-onboarding.md); the Technical Team's [`member-transfer-handover.md`](../../../technical/knowledge-catalog/contracts/member-transfer-handover.md).
- Cross-domain contracts it relies on: none exists, and none was written. [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) realizes the row to a Product Team's Responsibilities & TMLUs only. No context-map row links the Business Support Team's own Responsibilities & TMLUs with TMLU facilitation, with Governance for the TMLU procedures, or with the Technical Team for a transferred member.

## Open questions

1. What becomes of a transferred member's earlier TMLU with the Technical Team, and whether anything of it comes with the member (entry, open question 1).
2. Whether first responsibilities are allocated before the negotiation for a member who arrives by transfer; the transfer journey's stage 6 uses no allocation capability (entry, open question 2).
3. Facilitation of the team's own negotiation: no context-map row, and Business Support facilitating its own negotiation is undecided (entry, open question 3).
4. The TMLU procedures are not in a catalog and no row brings them to Responsibilities & TMLUs (entry, open question 4).
5. With whom the member negotiates beyond "the rest of the team", and whether the team agrees a TMLU by consensus before it is recorded (entry, open question 5). Guarantee 1 follows the Business Support journeys, which have no agreement stage.
6. What happens when the member and the rest of the team do not reach negotiated commitments (entry, open question 6).
7. No context-map row carries the transferred member, or the Technical Team's hand-over, to the Business Support Team; the Technical Team's contracts record the same (member transfer handover, open questions 2 and 9).
8. The hand-overs from Membership & hiring and to TMLU record keeping and Project management stay inside Team Management, where a model may be shared; whether they need an agreed message is not decided.
9. Employment-record and employment-agreement law for a TMLU when an employee moves between teams: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
