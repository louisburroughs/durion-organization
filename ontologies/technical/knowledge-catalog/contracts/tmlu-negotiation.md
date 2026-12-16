---
id: tech:catalog/contract/tmlu-negotiation
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/tmlu-negotiation
graph_nodes: [tech:capability/tmlu-negotiation]
sources:
  - tech:catalog/capability/tmlu-negotiation
  - tech:catalog/specification/tmlu-negotiation
  - tech:catalog/contract/responsibility-allocation
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - mgmt:catalog/capability/common-consensus-decision-making
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
---

# TMLU negotiation: capability contract

Promises a Technical Team member and the team that the member's commitments are negotiated between people, that the negotiated commitments stay in the team's own TMLU records, and that nothing stands as the member's TMLU on the negotiation alone. It sits in **Responsibilities & TMLUs** (Technical Team, Team Management domain). In `tech:journey/new-hire-onboarding-and-assessment` (stage 7) it is where a new member's first TMLU is negotiated. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member whose TMLU is negotiated | That the person is a member of the Technical Team | Responsibilities & TMLUs. In the journey, the new member arrives from Onboarding & capability assessment; no context-map row carries it (open question 1) | yes; held in the team's own records | always |
| The member's allocated responsibilities | Which responsibilities the member has agreed to take | Responsibilities & TMLUs (`tech:capability/responsibility-allocation`) | yes; the team's own record | when a first TMLU is negotiated; *Proposed:* Open otherwise |
| The commitments the member proposes | What the member proposes to contribute | The member concerned, in person (no role in the graph stands for a member) | yes; held in the team's own TMLU records | always |
| The team's side of the negotiation | What the team's members expect of the commitments | The team's members, with the Consensus facilitator (graph, "Facilitation of the team's side of each negotiation") | yes | always |
| Facilitation of the conversation | That a TMLU facilitator supports the negotiation | TMLU facilitation, Business Support Team (graph, "facilitation of TMLU conversations on request"). Decided to serve the Technical Team, with a row in both maps (Team Management 9); Technical context map row "TMLU facilitation (... commitment-negotiation support ...)" | no | when the team asks for it |
| The TMLU procedures | The procedures a TMLU follows | Governance, Management Team, which records them in the Management catalog and tells the team's Responsibilities & TMLUs directly (Team Management 10). Not yet in a catalog (open question 4); Technical context map row "TMLU procedures and their changes" | no | once in force; a first TMLU may be negotiated and agreed before then (Team Management 9) |
| The development plan | The new member's agreed development plan; its goals limit the first commitments, and the member and affected colleagues weigh them when they negotiate (Talent Development 9) | Mentoring & skill growth (`tech:capability/development-planning`). No context-map row inside the team carries it yet | yes; the team's own record | for a first TMLU |
| The mentor match | That a mentor has been matched to the new member; the mentor may advise on the first commitments (Talent Development 9) | Mentoring & skill growth (`tech:capability/mentor-matching`). No context-map row inside the team carries it yet | yes | for a first TMLU |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The negotiated commitments | What the member and the team have negotiated as the member's commitments | Responsibilities & TMLUs (the team's own TMLU records; TMLU steward) | yes; never leaves the team's own records |
| That the negotiation has concluded | A fact about the negotiation, never its content | The member and affected colleagues, for their agreement; Consensus decisions & escalation only for a dispute (Team Management 1) | yes |

## Preconditions

1. The person whose TMLU is negotiated is a member of the Technical Team ("A new member's first TMLU is negotiated between the member and the team"; `tech:journey/first-tmlu-agreement`, trigger). A person the Management Team places is a member only once the Technical Team has admitted the person by consensus (Talent Development 7).
2. For a first TMLU: the member's first responsibilities have been allocated (same scenario; made true by `tech:capability/responsibility-allocation`, its contract's guarantee 1); allocation comes first (Talent Development other 12).
3. For a first TMLU: the member's development plan is agreed and a mentor is matched (Talent Development 9: the TMLU stage requires the plan and mentor matching; made true by `tech:capability/development-planning` and `tech:capability/mentor-matching`).

## Guarantees

1. The member's commitments are negotiated between the member and the team, and the negotiated commitments are ready for the team's agreement ("A new member's first TMLU is negotiated between the member and the team").
2. Nothing stands as the member's TMLU on the negotiation alone: the agreement of those affected (the member and affected colleagues) and the recording in TMLU record keeping follow; whole-team consensus in Consensus decision-making is needed only for a dispute (same scenario; `tech:journey/first-tmlu-agreement`, stages 3 and 4; Team Management 1).
3. Where the team asks, Business Support's TMLU facilitator supports the conversation; the negotiated commitments are held in the Technical Team's own TMLU records and Business Support holds no TMLU record ("Facilitation is given on request and the record stays with the team").
4. *Proposed.* No AI agent proposes, negotiates or accepts a commitment ("No AI agent takes part in a negotiation").
5. Only a fact about the negotiation leaves Responsibilities & TMLUs, never its content (capability entry, Exceptions; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 4).
6. A first TMLU may be negotiated and agreed while no TMLU procedures are in force; Governance takes no part in it ("A first TMLU is negotiated before the TMLU procedures are in force"; Team Management 9 and 10).
7. A first TMLU is negotiated with the development plan as an input: the member and affected colleagues weigh the plan's goals, which limit the first commitments, and the matched mentor may advise; the mentor agrees nothing on the team's behalf (Talent Development 9).
8. The Technical Team keeps its own rule for a renegotiation: a renegotiation after a held TMLU review needs the agreement of those affected (the member and affected colleagues), recorded in `tech:capability/tmlu-record-keeping`, with whole-team consensus only for a dispute; a dispute the team cannot settle follows the Technical route: Business Support's consensus facilitation (a Coaching & Advice member, outside the debate, helps the team reach consensus), then the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03); the decision cannot stand in for a member's own agreement to a TMLU, which is not agreed until the member agrees (K-05); the team never sends the matter to the board of directors itself ("A renegotiation after a held review needs the agreement of those affected"; "A dispute the team cannot settle follows the Technical route"; The Board's escalation answers E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`, which supersede the route's last steps in open register 2, tech2-017, and open register tech-066; conflict 20; Team Management 1 and 3). Business Support's own rule for its members (FINAL-SET bss-118) does not apply to the Technical Team (Board answer 8).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). `tech.not-ready.person-not-a-team-member` is new with the Responsibility allocation contract and used here; `tech.not-ready.development-plan-not-agreed` and `tech.not-ready.member-has-no-mentor` are reused from Mentoring & skill growth, widened to a first TMLU (open register 2, tech2-034); the other three are new with this contract. After the steward survey (Talent Development 7 and 9), `tech.undecided.development-plan-and-first-tmlu-relation` is no longer used here. What follows when no negotiated commitments are reached is decided (open register 2, tech2-017); `tech.undecided.tmlu-negotiation-not-concluded` is retired and the row reuses `tech.not-ready.tmlu-not-agreed-by-team` (second confirmation cycle, 10 December 2026, Q-005).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person is not a member of the Technical Team, including a person the Management Team has placed and the team has not yet admitted by consensus | `tech.not-ready.person-not-a-team-member` | No negotiation is opened | Wait until the person has joined the team as a member (Talent Development 7) |
| A first TMLU is to be negotiated and the member's first responsibilities have not been allocated | `tech.not-ready.first-responsibilities-not-allocated` | No negotiation is opened | Have the first responsibilities allocated (Responsibility allocation), then start again |
| *Proposed.* An AI agent is to propose, negotiate or accept a commitment, or to open or conclude a negotiation | `tech.not-permitted.tmlu-negotiation-by-ai-agent` | Nothing is proposed, negotiated, accepted or recorded | The member and the team's members act themselves |
| A first TMLU is to be negotiated and the member's development plan is not agreed | `tech.not-ready.development-plan-not-agreed` (open register 2, tech2-034) | No negotiation is opened | Have the plan agreed in Mentoring & skill growth, then start again (Talent Development 9) |
| A first TMLU is to be negotiated and no mentor is matched to the member | `tech.not-ready.member-has-no-mentor` (open register 2, tech2-034) | No negotiation is opened | Have the mentor matched in Mentoring & skill growth, then start again (Talent Development 9) |
| The member and the team do not reach negotiated commitments | `tech.not-ready.tmlu-not-agreed-by-team` (second confirmation cycle, Q-005; replaces `tech.undecided.tmlu-negotiation-not-concluded`) | Nothing stands as the member's TMLU; a current TMLU stands (guarantee 2) | Take the dispute to the team's consensus (Team Management 1); a dispute the team cannot settle follows the Technical route: Business Support's consensus facilitation, then the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) (guarantee 8; E-0 to E-3) |

Facilitation that is not asked for, or not available, is not an error: the negotiation is the member's and the team's.

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the Technical domain map states the same for this team): shows as guarantees 3 and 5 and in the Personal data column.
- The TMLU procedures sit in Governance (Management domain map, Decisions from review); not in a catalog. Would show as how a negotiation is run and accepted; Open until they are.
- `mgmt:catalog/capability/common-consensus-decision-making` governs the team's agreement that follows: shows as guarantee 2.

Guarantee 4 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `tech:journey/new-hire-onboarding-and-assessment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/tmlu-negotiation` | parallel_with | `bss:capability/tmlu-commitment-negotiation-support` | Both are in stage 7, and in stage 2 of `tech:journey/first-tmlu-agreement`; the graph relates this capability to TMLU facilitation, "facilitation of TMLU conversations on request". Only where the team asks |

`tech:capability/responsibility-allocation` precedes this capability; that edge is reported in its own contract. It is not reported as `requires`: precondition 2 holds for a first TMLU only, and this capability is used in `tech:journey/tmlu-commitment-shortfall` without it. Talent Development 9 implies `tech:capability/tmlu-negotiation` requires `tech:capability/mentor-matching` and `tech:capability/development-planning` for a first TMLU (precondition 3); the edges are in the graph.

## Links

- Capability entry: [`../capabilities/tmlu-negotiation.md`](../capabilities/tmlu-negotiation.md)
- Specification: [`../specifications/tmlu-negotiation.feature`](../specifications/tmlu-negotiation.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md); [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "Is placement in the team part of hiring a Technical Team member?" (5 December 2026). Management domain map, Decisions from review: "Who owns the TMLU procedures?". Business Support domain map, Decisions from review: "Who keeps TMLU records?".
- Capability contract it follows: [`responsibility-allocation.md`](responsibility-allocation.md).
- Cross-domain contracts it relies on: none exists, and none was written. The Technical context map carries TMLU facilitation (Business Support Team) and the TMLU procedures and their changes (Governance) into Responsibilities & TMLUs; no context-map row links it with Onboarding & capability assessment for the new member (open question 1).

## Open questions

1. *Closed (Talent Development 7):* a person the Management Team places is a member only once the team admits the person by consensus. No context-map row carries the new member from Onboarding & capability assessment (Talent Development) into Responsibilities & TMLUs.
2. *Closed (Talent Development 9):* the development plan is an input to the first TMLU, its goals limit the first commitments, the mentor may advise, and the stage requires the plan and mentor matching. No context-map row inside the team carries the plan and the match here yet.
3. *Closed (Team Management 9):* the Technical context map carries Business Support's TMLU facilitation to the Technical Team (row "TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support, ...)").
4. The TMLU procedures are not in a catalog yet; Governance will tell the team directly (Team Management 10). What they require of a negotiation (who takes part, how commitments are accepted) is Open.
5. *Closed (open register 2, tech2-017; Board answer 8):* when the member and the team do not reach negotiated commitments, nothing stands as the member's TMLU; a dispute goes to the team's consensus (Team Management 1), and one the team cannot settle follows the Technical route: Business Support's consensus facilitation, then the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) (guarantee 8; The Board's escalation answers E-0 to E-3, 10 December 2026). A renegotiation after a held review needs the agreement of those affected, with whole-team consensus only for a dispute; the Technical Team keeps this rule and does not take Business Support's (bss-118).
6. *Closed (Team Management 1, 7 December 2026):* a TMLU needs the agreement of those affected (the member and affected colleagues); whole-team consensus is kept for a dispute.
7. Guarantee 5 has no scenario of its own in the specification.
8. Employment-record and employment-agreement law for a TMLU: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
