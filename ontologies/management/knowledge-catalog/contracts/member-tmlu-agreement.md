---
id: mgmt:catalog/contract/member-tmlu-agreement
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/member-tmlu-agreement
graph_nodes: [mgmt:capability/member-tmlu-agreement]
sources:
  - mgmt:catalog/capability/member-tmlu-agreement
  - mgmt:catalog/specification/member-tmlu-agreement
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - bss:catalog/contract/tmlu-commitment-negotiation-support
  - mgmt:catalog/contract/tmlu-procedure-stewardship
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-035)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-016)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-067)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 4)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - mgmt:catalog/contract/member-tmlu-record-keeping
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-001)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-050)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-013, mgmt3-060, P-27)
---

# Member TMLU agreement: capability contract

Promises a Management Team member and the rest of the team that the member's TMLU is agreed between people under the one TMLU framework and stays in the team's own records. Management Team members have TMLUs, agreed by consensus, with a record-keeping capability in Responsibilities & TMLUs (steward survey decision, Coaching & Advice 13); the earlier condition that the proposal be ratified is met (second confirmation cycle, Q-001, 10 December 2026). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member whose TMLU is agreed | That the person is a member of the Management Team | Membership & hiring (Management Team), same domain | yes; held in Membership & hiring | always |
| *Proposed.* The member's allocated responsibilities | Which responsibilities the member holds | Responsibilities & TMLUs (`mgmt:capability/responsibility-allocation`) | yes; the team's own record | Open: the journeys put allocation beside or before the TMLU; no source makes it a condition |
| *Proposed.* The needs the TMLU must cover | What was identified with the team | TMLU facilitation, Business Support (`bss:capability/tmlu-needs-identification`; journey stage 1), over the context-map row "TMLU facilitation" to Responsibilities & TMLUs, advice only and no approval (open question 2) | yes | Open |
| The commitments the member proposes | What the member proposes to contribute | The member concerned, in person | yes; held in the team's own TMLU records | always |
| The rest of the team's side | What the team's members expect of the commitments | The team's members, in person | yes | always |
| *Proposed.* The TMLU procedures | The procedures a TMLU follows, and their changes, with the version in force; content not recorded | Governance (`mgmt:capability/tmlu-procedure-stewardship`), by the event `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`, of which this capability is a second consumer, at `propose-tmlu-draft` (Q-050, one event with a second consumer in Responsibilities & TMLUs; the form is Governance's to choose), under the cross-domain contract [`governance-to-responsibilities-tmlus-tmlu-procedures`](governance-to-responsibilities-tmlus-tmlu-procedures.md) (open question 3) | no | Open until the procedures' content is recorded |
| The version of the TMLU procedures in force when the negotiation opened | Which version applied when the member and the team began negotiating; read from the same event, which carries "the version now in force" when the procedures change (that contract's Outputs) | Governance, same event | no | always, at `record-tmlu-agreed` (guarantee 6; third open register mgmt3-060) |
| *Proposed.* Facilitation of the conversation | That a TMLU facilitator supports it | TMLU facilitation, Business Support (graph, "facilitation of TMLU conversations"), over the context-map row "TMLU facilitation", advice only and no approval (open question 2) | no | Open; never a condition |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed TMLU | What the member and the rest of the team have agreed as the member's commitments | Responsibilities & TMLUs, the team's own TMLU records, kept by [Member TMLU record keeping](member-tmlu-record-keeping.md) (open question 1) | yes; never leaves the team's own TMLU records, except the original for a case that leads to termination, which is kept in Governance |
| That the member's TMLU is not yet agreed, under negotiation, or agreed | A fact about the TMLU, never its content | Management Team responsibilities steward; Management Team work coordinator (Project management, "source of members' responsibilities and commitments", graph) | yes |
| A draft of commitments, or a flag that a term is stale | A draft, binding nobody | The member and the team's members | yes; stays in the team's own TMLU records |

## Preconditions

1. Management Team members have TMLUs, agreed by consensus, with a record-keeping capability in Responsibilities & TMLUs (steward survey decision, Coaching & Advice 13; Management domain map, open question 2, resolved 7 December 2026). **Met** (second confirmation cycle, Q-001, 10 December 2026).
2. The person is a member of the Management Team ("A member's TMLU is agreed between the member and the team", Given).

## Guarantees

1. *Retired (second confirmation cycle, Q-001, 10 December 2026).* It promised that nothing was agreed while precondition 1 did not hold; precondition 1 is met. The number is kept so that references stay stable.
2. A member's TMLU is agreed between the member and the rest of the team, by the team's consensus, and follows the same TMLU framework as every other team's ("A member's TMLU is agreed between the member and the team"; "A TMLU stands only on the team's consensus"; steward survey decision, Coaching & Advice 13: Management Team members have TMLUs, agreed by consensus; third open register mgmt3-013; domain map, Team Management: "The same TMLU framework applies to every team").
3. The content of the TMLU stays in the team's own TMLU records; only a fact about the TMLU leaves Responsibilities & TMLUs. The original is held in Governance only for a case that leads to termination ("The agreed TMLU stays with the team"; `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`, point 4).
4. A draft or a flag prepared with the help of AI binds nobody; no AI agent proposes a commitment as agreed, negotiates or accepts one ("An AI agent drafts and flags, and commits nobody"; graph mode and mode reason, candidates).
5. The agreement needs no facilitator and nobody's approval from outside the team (`bss:catalog/contract/tmlu-commitment-negotiation-support`, guarantee 5, for the facilitation side; no source names an approver of a TMLU). The team's own consensus (guarantee 2) is not an approval from outside the team.
6. A TMLU recorded as agreed names the version of the TMLU procedures that was in force when the negotiation opened, as received from Governance by the event `tmlu-procedures-in-force` ("The agreed TMLU names the procedures version in force when the negotiation opened"; third open register mgmt3-060, 10 December 2026). The event carries the identifier of the version in force (governance-to-responsibilities-tmlus-tmlu-procedures, Exposed; mgmt3-060, R2-4.15).
7. A member's own TMLU is a personal stake when the team decides on it: the member declares it and may give facts and views; the member does not count when the team consents on the team's side, but still agrees or declines as a party ("The member does not count in the team's consent on the member's own TMLU"; third open register P-27, mgmt3-071, The Board, 10 December 2026; draft, needs evidence).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person is not a member of the Management Team | `mgmt.not-ready.tmlu-person-not-a-management-team-member` | Nothing is opened | Waits until the person has been handed to the team as its member |
| An AI agent is to propose a commitment as agreed, negotiate, accept, or record an agreement | `mgmt.not-permitted.member-tmlu-agreed-by-ai-agent` | Nothing is agreed or recorded | The member and the team's members act themselves |
| The content of a TMLU is asked for outside the team's own TMLU records | `mgmt.not-permitted.member-tmlu-content-stays-in-team-records` | No content is given; the fact in output 2 may be read | Reads the fact only. An original for a termination case is asked of Governance, not here |
| The TMLU procedures are needed and none is in force | `mgmt.not-found.tmlu-procedures-not-in-force` (exists; raised by TMLU procedure stewardship, passed on) | Governance's interim TMLU procedures apply until the full ones are published; drafting is not held back (Strategy & Governance 4) | Drafts and agrees under the interim procedures |
| *Proposed.* The TMLU procedures change while a negotiation is under way | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` (exists; passed on) | Open | Stops and raises the open question |
| *Proposed.* The team asks Business Support to facilitate and no agreed message carries the request | `mgmt.undecided.tmlu-facilitation-for-management-team` | Open; the conversation may go on without facilitation (guarantee 5) | Stops and raises the open question (open question 2) |
| The member and the rest of the team do not reach agreement | `mgmt.not-ready.member-tmlu-not-agreed-by-team` (exists; "Raised by" to be widened) | Nothing stands as the member's TMLU; a facilitation that ends without agreement is not blocked and ends with conflict coaching as the next step (steward survey decision, Strategy & Governance 4) | Takes up conflict coaching, then returns to the agreement |

The row for `mgmt.undecided.management-tmlu-not-ratified` was removed with no replacement (second confirmation cycle, Q-001, 10 December 2026: Management Team members have TMLUs, Coaching & Advice 13).

The row for `mgmt.undecided.management-tmlu-record-keeping-not-modelled` was removed (open register mgmt2-016): the agreed TMLU is kept by [Member TMLU record keeping](member-tmlu-record-keeping.md), whose own codes apply when it is recorded (for example `mgmt.not-ready.member-tmlu-not-agreed-by-team`).

## Rules enforced

- `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`: guarantee 2 (point 2, one framework) and guarantee 3 (point 4, originals for termination cases only).
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: the Product Team's entry for the rule behind guarantee 3; for the Management Team the rule rests on the Management domain map ("teams keep their own records otherwise"), with no Management catalog entry of its own.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: should the conversation be facilitated; guarantees 3 and 5.

Guarantee 4 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `bss:journey/tmlu-establishment-for-new-member` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| TMLU needs identification (`bss:capability/tmlu-needs-identification`) | precedes | Member TMLU agreement | Stage 1 before stage 3. Order only: no context-map row carries the identified needs to the Management Team |
| TMLU procedure guidance (`bss:capability/tmlu-procedure-guidance`) | precedes | Member TMLU agreement | Stage 2 before stage 3. Order only |
| Member TMLU agreement | parallel_with | TMLU commitment negotiation support (`bss:capability/tmlu-commitment-negotiation-support`) | Both in stage 3; the support runs beside the negotiation when asked and is never a condition (its contract, guarantee 5) |
| Member TMLU agreement | precedes | Member TMLU record keeping (`mgmt:capability/member-tmlu-record-keeping`) | The agreement is recorded after it is reached (open register bss-035; that contract's Related capabilities) |

## Links

- Capability entry: [`../capabilities/member-tmlu-agreement.md`](../capabilities/member-tmlu-agreement.md)
- Specification: [`../specifications/member-tmlu-agreement.feature`](../specifications/member-tmlu-agreement.feature)
- Rules: [`../policies/tmlu-procedures-and-originals-sit-in-governance.md`](../policies/tmlu-procedures-and-originals-sit-in-governance.md); [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team); [TMLU facilitation holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support Team)
- Decisions: Management domain map, Decisions from review, "Who owns the TMLU procedures?" and "How do the Management, Business Support and Technical Teams run themselves?"; steward survey decision, Coaching & Advice 13 (Management Team members have TMLUs); second confirmation cycle, Q-001 and Q-050 (10 December 2026)
- Cross-domain contracts it relies on: [`governance-to-responsibilities-tmlus-tmlu-procedures`](governance-to-responsibilities-tmlus-tmlu-procedures.md) (the procedures in force and their changes, consumed at `propose-tmlu-draft` and read at `record-tmlu-agreed`). Business Support's TMLU facilitation contract realizes the row to a Product Team's Responsibilities & TMLUs only.

## Open questions

1. *Settled (open register bss-035, 9 December 2026):* a new capability, [Member TMLU record keeping](member-tmlu-record-keeping.md), keeps the record; output 1 goes to it. This contract and its tool design no longer cite `mgmt.undecided.management-tmlu-record-keeping-not-modelled` (open register mgmt2-016), so it is retired by the mgmt-099 rule.
2. *Settled (open register bss-065, 9 December 2026; drawn):* the row from Business Support's TMLU facilitation to the Management Team's Responsibilities & TMLUs is in the Management context map ("TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support); advice only and no approval"). No cross-domain contract is written for it yet, and `mgmt.undecided.tmlu-facilitation-for-management-team` stays until one says how a request is carried (open register mgmt2-067).
3. *Partly settled (second confirmation cycle, Q-050, 10 December 2026):* the procedures reach this capability by the event `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`, consumed at `propose-tmlu-draft`, under the cross-domain contract `governance-to-responsibilities-tmlus-tmlu-procedures`. `record-tmlu-agreed` also reads from it the version in force when the negotiation opened (guarantee 6, mgmt3-060). Still open: the procedures' content is not recorded (entry, open question 4). The event carries the version identifier (governance-to-responsibilities-tmlus-tmlu-procedures, Exposed).
4. *Settled (steward survey decision, Coaching & Advice 13; third open register mgmt3-013, 10 December 2026):* a TMLU is agreed by the team's consensus (guarantee 2). How the member's own stake is handled in that consensus is guarantee 7 (P-27).
5. *Settled (steward survey decision, Strategy & Governance 4; second open register, Confirmation 16):* when no agreement is reached nothing stands as the member's TMLU and conflict coaching is the next step; `mgmt.undecided.member-tmlu-commitment-disputed` is replaced in the error table by `mgmt.not-ready.member-tmlu-not-agreed-by-team`.
6. *Settled (second confirmation cycle, Q-001, 10 December 2026):* precondition 1 is met; it rests on Coaching & Advice 13, recorded in the Business Support steward-survey decisions.
7. Law on a TMLU as an employment record: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
