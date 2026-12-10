---
id: mgmt:catalog/contract/member-tmlu-agreement
status: draft
steward: TBD
version: 0.1.0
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
---

# Member TMLU agreement: capability contract

Promises a Management Team member and the rest of the team that, if the proposal that members have TMLUs is ratified, the member's TMLU is agreed between people under the one TMLU framework and stays in the team's own records; and promises everyone that, while the proposal is not ratified, no TMLU is produced here as established practice. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That Management Team members have TMLUs | Whether the operating model's proposal is ratified | Open: no source says where the ratification is recorded (Governance keeps the TMLU procedures) | no | always |
| The member whose TMLU is agreed | That the person is a member of the Management Team | Membership & hiring (Management Team), same domain | yes; held in Membership & hiring | always |
| The member's allocated responsibilities | Which responsibilities the member holds | Responsibilities & TMLUs (`mgmt:capability/responsibility-allocation`) | yes; the team's own record | Open: the journeys put allocation beside or before the TMLU; no source makes it a condition |
| The needs the TMLU must cover | What was identified with the team | TMLU facilitation, Business Support (`bss:capability/tmlu-needs-identification`; journey stage 1), over the context-map row "TMLU facilitation" to Responsibilities & TMLUs, advice only and no approval (open question 2) | yes | Open |
| The commitments the member proposes | What the member proposes to contribute | The member concerned, in person | yes; held in the team's own TMLU records | always |
| The rest of the team's side | What the team's members expect of the commitments | The team's members, in person | yes | always |
| The TMLU procedures | The procedures a TMLU follows; content not recorded | Governance (`mgmt:capability/tmlu-procedure-stewardship`). No context-map row brings them to this subdomain (open question 3) | no | Open |
| Facilitation of the conversation | That a TMLU facilitator supports it | TMLU facilitation, Business Support (graph, "facilitation of TMLU conversations"), over the context-map row "TMLU facilitation", advice only and no approval (open question 2) | no | Open; never a condition |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed TMLU | What the member and the rest of the team have agreed as the member's commitments | Responsibilities & TMLUs, the team's own TMLU records, kept by [Member TMLU record keeping](member-tmlu-record-keeping.md) (open question 1) | yes; never leaves the team's own TMLU records, except the original for a case that leads to termination, which is kept in Governance |
| That the member's TMLU is not yet agreed, under negotiation, or agreed | A fact about the TMLU, never its content | Management Team responsibilities steward; Management Team work coordinator (Project management, "source of members' responsibilities and commitments", graph) | yes |
| A draft of commitments, or a flag that a term is stale | A draft, binding nobody | The member and the team's members | yes; stays in the team's own TMLU records |

## Preconditions

1. The proposal that Management Team members have TMLUs has been ratified (Management domain map, Responsibilities & TMLUs row and open question 2; "No TMLU is agreed as established practice while the proposal is not ratified"). **Not true today.**
2. The person is a member of the Management Team ("A member's TMLU is agreed between the member and the team", Given).

## Guarantees

1. While precondition 1 does not hold, no TMLU is agreed here as established practice and the open question is raised ("No TMLU is agreed as established practice while the proposal is not ratified").
2. A member's TMLU is agreed between the member and the rest of the team, and follows the same TMLU framework as every other team's ("A member's TMLU is agreed between the member and the team"; domain map, Team Management: "The same TMLU framework applies to every team").
3. The content of the TMLU stays in the team's own TMLU records; only a fact about the TMLU leaves Responsibilities & TMLUs. The original is held in Governance only for a case that leads to termination ("The agreed TMLU stays with the team"; `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`, point 4).
4. A draft or a flag prepared with the help of AI binds nobody; no AI agent proposes a commitment as agreed, negotiates or accepts one ("An AI agent drafts and flags, and commits nobody"; graph mode and mode reason, candidates).
5. The agreement needs no facilitator and nobody's approval from outside the team (`bss:catalog/contract/tmlu-commitment-negotiation-support`, guarantee 5, for the facilitation side; no source names an approver of a TMLU). *Proposed* reading for the Management Team; see open question 4.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A TMLU is asked for and the proposal is not ratified | `mgmt.undecided.management-tmlu-not-ratified` (exists) | Guarantee 1 | Stops and raises the open question |
| The person is not a member of the Management Team | `mgmt.not-ready.tmlu-person-not-a-management-team-member` | Nothing is opened | Waits until the person has been handed to the team as its member |
| An AI agent is to propose a commitment as agreed, negotiate, accept, or record an agreement | `mgmt.not-permitted.member-tmlu-agreed-by-ai-agent` | Nothing is agreed or recorded | The member and the team's members act themselves |
| The content of a TMLU is asked for outside the team's own TMLU records | `mgmt.not-permitted.member-tmlu-content-stays-in-team-records` | No content is given; the fact in output 2 may be read | Reads the fact only. An original for a termination case is asked of Governance, not here |
| The TMLU procedures are needed and none is in force | `mgmt.not-found.tmlu-procedures-not-in-force` (exists; raised by TMLU procedure stewardship, passed on) | Open | Stops; what a team does meanwhile is open |
| The TMLU procedures change while a negotiation is under way | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` (exists; passed on) | Open | Stops and raises the open question |
| The team asks Business Support to facilitate and no agreed message carries the request | `mgmt.undecided.tmlu-facilitation-for-management-team` | Open; the conversation may go on without facilitation (guarantee 5) | Stops and raises the open question (open question 2) |
| The member and the rest of the team do not reach agreement | `mgmt.not-ready.member-tmlu-not-agreed-by-team` (exists; "Raised by" to be widened) | Nothing stands as the member's TMLU; a facilitation that ends without agreement is not blocked and ends with conflict coaching as the next step (steward survey decision, Strategy & Governance 4) | Takes up conflict coaching, then returns to the agreement |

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
- Decisions: Management domain map, Decisions from review, "Who owns the TMLU procedures?" and "How do the Management, Business Support and Technical Teams run themselves?"; open question 2 (not ratified)
- Cross-domain contracts it relies on: none exists, and none was written. [`governance-to-tmlu-facilitation-tmlu-procedures`](governance-to-tmlu-facilitation-tmlu-procedures.md) carries the procedures to Business Support only; Business Support's TMLU facilitation contract realizes the row to a Product Team's Responsibilities & TMLUs only.

## Open questions

1. *Settled (open register bss-035, 9 December 2026):* a new capability, [Member TMLU record keeping](member-tmlu-record-keeping.md), keeps the record; output 1 goes to it. This contract and its tool design no longer cite `mgmt.undecided.management-tmlu-record-keeping-not-modelled` (open register mgmt2-016), so it is retired by the mgmt-099 rule.
2. *Settled (open register bss-065, 9 December 2026; drawn):* the row from Business Support's TMLU facilitation to the Management Team's Responsibilities & TMLUs is in the Management context map ("TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support); advice only and no approval"). No cross-domain contract is written for it yet, and `mgmt.undecided.tmlu-facilitation-for-management-team` stays until one says how a request is carried (open register mgmt2-067).
3. No context-map row brings the TMLU procedures from Governance to this subdomain, and their content is not recorded (entry, open question 4).
4. Whether a TMLU is a consensus decision of the team before it stands (entry, open question 5). Guarantee 2 follows the journeys, which have a negotiation and an agreement and name no consensus decision.
5. *Settled (steward survey decision, Strategy & Governance 4; second open register, Confirmation 16):* when no agreement is reached nothing stands as the member's TMLU and conflict coaching is the next step; `mgmt.undecided.member-tmlu-commitment-disputed` is replaced in the error table by `mgmt.not-ready.member-tmlu-not-agreed-by-team`.
6. Where the ratification is recorded, so that precondition 1 can be checked.
7. Law on a TMLU as an employment record: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
