---
id: mgmt:catalog/contract/tmlu-procedure-stewardship
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/tmlu-procedure-stewardship
graph_nodes: [mgmt:capability/tmlu-procedure-stewardship]
sources:
  - mgmt:catalog/capability/tmlu-procedure-stewardship
  - mgmt:catalog/specification/tmlu-procedure-stewardship
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - mgmt:catalog/invariant/only-management-ends-employment
  - tech:catalog/contract/tmlu-record-keeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2, 15, 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036, Q-050)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033, Q-038, Q-051)
---

# TMLU procedure stewardship: capability contract

Promises every team, and Business Support's TMLU facilitation, one set of TMLU procedures in force, changed only on a role holder's approval; promises every member that Governance holds an original TMLU only for a case that leads to termination and supplies it only to that case; and promises a team that recording a TMLU passes nothing to Governance. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proposed change to the TMLU procedures | A draft; never the procedures | Governance (Governance rules steward, `mgmt:role/governance-rules-steward`) | no | when the procedures are set or changed |
| The approval of the change | The Management Team's agreement, followed by publication through Operating procedure documentation (Strategy & Governance 3) | Consensus decisions & escalation (Management Team); Operating procedure documentation (Governance) | no | before a change is in force |
| That a case that may lead to termination is open, and which member it concerns | A fact about the case; never its grounds | Employment & separation (`mgmt:capability/termination-decision`); held there | yes | when an original is taken into custody or supplied |
| The original TMLU of the member concerned | The member's original Team Member Letter of Understanding | The member's own team, Responsibilities & TMLUs (TMLU record keeping). For a Management Team member: `mgmt:capability/member-tmlu-record-keeping`, on the row "Responsibilities & TMLUs -> Governance: the original Management TMLU record when a termination case opens (the team keeps a copy)" (open register 2, mgmt2-065); for a Technical Team member, the row Technical Team -> Governance (Technical Team Management 10). For a Product Team or Business Support member: from that team's own TMLU record keeping, by the same rule (Confirmation 2, 10 December 2026: each team keeps its own originals and hands one over only when a termination case starts); on the rows Product Teams -> Governance and Business Support Team -> Governance (Confirmation 2) | yes; held in Governance once in custody, outside this repository | when a termination case opens |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The TMLU procedures in force | The procedures a TMLU follows; content not recorded. One event, published once and sent to each consumer (Q-050; Q-051 option B) | TMLU facilitation (Business Support Team; context-map row). Business Support's Responsibilities & TMLUs, on the same row "TMLU procedures, out to the team" (`governance-to-bss-responsibilities-tmlus-tmlu-procedures`; second confirmation cycle, Q-051 option B). The Management Team's Responsibilities & TMLUs, for `member-tmlu-agreement` (`governance-to-responsibilities-tmlus-tmlu-procedures`; on that row (Q-050)). The Technical Team's, on the row Technical Team -> Governance "TMLU procedures and their changes". *Proposed:* The Product Teams': Open (open question 2) | no |
| That an original is held | That Governance holds the original TMLU for a case; never its content | Employment & separation | yes |
| The original TMLU, supplied to the case | The original itself | Employment & separation, for the termination decision (context-map row) | yes |

## Preconditions

1. For a change to be in force: the Management Team has agreed it and Operating procedure documentation has published it ("A drafted change to the TMLU procedures is not in force until it is agreed and published"; Strategy & Governance 3).
2. For the procedures to be given: TMLU procedures are in force, the interim procedures until the full ones are published ("Business Support's TMLU facilitation receives the TMLU procedures in force"; "Interim TMLU procedures are in force until the full procedures are published"; Strategy & Governance 4).
3. For an original to be taken into custody or supplied: Employment & separation has opened a case that may lead to termination and it concerns that member ("The original TMLU is held in Governance for a case that leads to termination").
4. For an original to be supplied: Governance holds it ("The original TMLU is held in Governance for a case that leads to termination").

## Guarantees

1. There is one set of TMLU procedures in force, kept in Governance, and it is what is given to whoever asks ("Business Support's TMLU facilitation receives the TMLU procedures in force"; policy, points 1 to 3).
2. A drafted change is never given as the procedures ("A drafted change to the TMLU procedures is not in force until it is agreed and published").
3. Governance holds no original and no copy of a TMLU that is in no case that leads to termination; a newly agreed TMLU stays in the team's own TMLU records ("A newly agreed TMLU stays in the team's own TMLU records"; policy, point 4; `pt:catalog/policy/team-keeps-its-own-tmlu-records`).
4. For a case that leads to termination, the original TMLU is held in Governance ("The original TMLU is held in Governance for a case that leads to termination"; policy, point 4).
5. An original is supplied to Employment & separation for the termination case, and nothing of it to anyone else ("An original TMLU is supplied to the termination case only"; policy, point 5).
6. Stewardship negotiates, agrees and changes no TMLU and decides nothing about a case: the TMLU is the member's and the team's, the decision Employment & separation's (entry, Where it sits).
7. Interim TMLU procedures are in force until the full procedures are published; they say that a negotiated TMLU is agreed by the member and the colleagues affected and confirmed by the team's consensus, that a facilitation without agreement ends as one with conflict coaching next, and that in a rebuild the formed members hold the team's side and TMLUs are agreed before hiring returns to the team. Negotiation and facilitation are not held back meanwhile ("Interim TMLU procedures are in force until the full procedures are published"; "The interim procedures say how a negotiated TMLU becomes agreed"; "In a rebuild, TMLUs are agreed before hiring returns to the team"; Strategy & Governance 4).
8. For a Management Team member, custody of the original passes to Governance only when a termination case opens, at stage 2 of `mgmt:journey/termination-tmlu-custody`, in one hand-over from Responsibilities & TMLUs; the member's team, the Management Team, keeps a copy and records only the fact of the hand-over. Governance is the Management Team's own subdomain, not a separate team, so both the copy and the original stay with the Management Team ("A Management TMLU original passes to Governance when a termination case opens"; open register 2, mgmt2-065, Board answer 10).
9. The original is never collected or kept by the person it concerns. Where the member whose employment is ending holds the governance role, the person newly covering that role collects and stores the original ("The holder of the governance role never keeps their own original"; Board answer 10). The Corporate secretary covers the role; if one person holds both roles, the team names another member by consensus (The Board, R-41, 10 December 2026).
10. Every team keeps its own original TMLUs, Product Teams and Business Support included; Governance receives an original only when a termination case starts, from the member's own team, and the person covering the governance role stores it. Business Support follows the same rule ("Any team's original passes to Governance only when a termination case starts"; Confirmation 2 of the second open register, The Board, 10 December 2026).
11. Governance sends no routine request for an original. The member is told when a termination case starts; Employment & separation then tells the member's team, in its own message, that a case under the TMLU procedures concerning the member has started and that the original is to be handed to Governance, never the grounds. Governance acts only if the original does not arrive, and then only after the member has been told the case has started; its follow-up carries the request alone and names no grounds ("Governance follows up only when an original does not arrive"; The Board, second confirmation cycle, C-01; Q-036 agreed wording, items 1 to 3).
12. The member's team keeps a copy of an original it hands to Governance, marked as a copy, with the fact and date of the hand-over; Governance holds the original only. A copy is never offered or accepted in place of the original, and a termination case never rests on a copy ("A copy is never taken in place of the original"; Q-033 agreed wording, confirmed by The Board, second confirmation cycle).

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md); `mgmt.undecided.management-tmlu-not-ratified` exists, the others are new with this contract. `mgmt.undecided.tmlu-procedure-change-authority` is no longer used (Strategy & Governance 3).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The procedures are asked for and none is in force | `mgmt.not-found.tmlu-procedures-not-in-force` | No draft is given in their place (guarantee 2) | Governance issues the interim procedures (guarantee 7); negotiation and facilitation are not held back |
| A drafted change is to be put in force and the Management Team has not agreed it, or it has not been published | `mgmt.not-ready.tmlu-procedure-change-not-approved` | The procedures in force stand | Takes the draft to the Management Team, then to Operating procedure documentation |
| *Proposed.* The procedures change while a negotiation is under way | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` | Open | Stops and raises the open question |
| A TMLU, or a copy of one, is offered to or asked of Governance and no case that may lead to termination is open for the member | `mgmt.declined.original-tmlu-for-termination-cases-only` | Governance holds nothing of it (guarantee 3) | The team keeps the TMLU in its own records |
| An original is asked for and Governance holds none for the member | `mgmt.not-found.original-tmlu-not-held` | Nothing is supplied | Once the member has been told the case has started, follow up with the member's own team for the original; the follow-up names no grounds (guarantees 8, 10 and 11) |
| Anyone other than Employment & separation, for the termination case, asks for an original or its content | `mgmt.not-permitted.original-tmlu-outside-termination-case` | Nothing of the original is given (guarantee 5) | Asks the member's own team for a fact about its record, never the content |
| *Proposed.* The case does not lead to termination, or is closed, and no rule says what happens to the original | `mgmt.undecided.original-tmlu-after-case` | The original stays held | Stops and raises the open question (entry, open question 7) |
| The original is to be collected or kept by the person it concerns (the member whose employment is ending holds the governance role) | `mgmt.not-permitted.original-tmlu-kept-by-person-concerned` (*new*, open register 2 notes) | Nothing is taken into custody by that person (guarantee 9) | The person newly covering the governance role collects and stores it |
| A copy, marked or not, is offered in custody as the original TMLU | `mgmt.declined.copy-not-accepted-as-original-tmlu` (*new*, open register 3, mgmt3-049) | Nothing is recorded as held; the case does not rest on the copy (guarantee 12) | Follow up with the member's own team for the original, naming no grounds (guarantee 11) |

No longer raised here: `mgmt.undecided.management-tmlu-not-ratified` (Management Team members have TMLUs: Management domain map, open question 2, resolved 7 December 2026; retired under Confirmation 15 of the second open register) and `mgmt.undecided.original-tmlu-custody-transfer` (the route from every team is decided: guarantee 10, Confirmation 2; retired under Confirmation 16).

## Rules enforced

- `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`: guarantees 1, 3, 4 and 5; preconditions 3 and 4.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 3 and the Personal data columns.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: the procedures go to TMLU facilitation, never a TMLU.
- `mgmt:catalog/invariant/only-management-ends-employment`: the case an original is held for is decided in Employment & separation (guarantee 6).
- Guarantee 2 rests on Strategy & Governance 3 and its decided scenario, not on a catalog rule.
- No external constraint is enforced: no law on a TMLU as an employment record is in the RAG.

## Related capabilities

Edges inside `tech:journey/first-tmlu-agreement`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| TMLU procedure guidance (`bss:capability/tmlu-procedure-guidance`) | requires | TMLU procedure stewardship | Business Support can explain only the TMLU procedures that have reached TMLU facilitation from Governance (context-map row "TMLU procedures"; guarantee 1) |
| TMLU commitment negotiation support (`bss:capability/tmlu-commitment-negotiation-support`) | requires | TMLU procedure stewardship | That contract's precondition 3: the TMLU procedures have reached TMLU facilitation from Governance |

No edge to TMLU record keeping (`tech:capability/tmlu-record-keeping`) inside that journey, which shares stage 4: its contract lists the TMLU procedures as an input that is Open, and no context-map row carries them to the Technical Team. No edge to TMLU negotiation (`tech:capability/tmlu-negotiation`) for the same reason.

Edges for the hand-over of an original (Q-038 agreed wording, confirmed by The Board in the second confirmation cycle), one props text in each of the three graphs: condition "Only when a termination case concerning the member starts: the team hands the original before Governance records custody"; basis "open-register-2 CONFIRMATIONS.md (2)".

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| TMLU record keeping (`pt:capability/tmlu-record-keeping`) | precedes | TMLU procedure stewardship | `pt:operation/tmlu-record-keeping/hand-over-tmlu-original`, then `record-original-custody` (guarantee 10) |
| TMLU record keeping (`bss:capability/tmlu-record-keeping`) | precedes | TMLU procedure stewardship | `bss:operation/tmlu-record-keeping/hand-over-tmlu-original`, then `record-original-custody` (guarantee 10) |
| TMLU record keeping (`tech:capability/tmlu-record-keeping`) | precedes | TMLU procedure stewardship | `tech:operation/tmlu-record-keeping/hand-over-tmlu-original` (a draft Proposal, kept under C-05), then `record-original-custody` (guarantee 10) |

## Links

- Capability entry: [`../capabilities/tmlu-procedure-stewardship.md`](../capabilities/tmlu-procedure-stewardship.md)
- Specification: [`../specifications/tmlu-procedure-stewardship.feature`](../specifications/tmlu-procedure-stewardship.feature)
- Rules: [`../policies/tmlu-procedures-and-originals-sit-in-governance.md`](../policies/tmlu-procedures-and-originals-sit-in-governance.md), [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md), [TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who owns the TMLU procedures?"; "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: [`governance-to-tmlu-facilitation-tmlu-procedures`](governance-to-tmlu-facilitation-tmlu-procedures.md), [`governance-to-bss-responsibilities-tmlus-tmlu-procedures`](governance-to-bss-responsibilities-tmlus-tmlu-procedures.md), [`governance-to-responsibilities-tmlus-tmlu-procedures`](governance-to-responsibilities-tmlus-tmlu-procedures.md), [`governance-to-employment-separation-original-tmlus`](governance-to-employment-separation-original-tmlus.md).

## Open questions

1. What stage 4 of `tech:journey/first-tmlu-agreement` asks of this capability beyond guarantee 3 (entry, open question 1). The contract promises only that the procedures in force can be read and that nothing passes to Governance.
2. No context-map row carries the procedures to the Product Team's Responsibilities & TMLUs. The Technical Team's row exists (row 445); Business Support's Responsibilities & TMLUs receives them on row 339 (Q-051 option B); the Management Team's Responsibilities & TMLUs receives them on the row "Governance | Responsibilities & TMLUs | The TMLU procedures in force and their changes" (Q-050). The Management row "Responsibilities & TMLUs -> Governance" for an original is decided (open register 2, mgmt2-065); an original from a Product Team's or Business Support's Responsibilities & TMLUs comes on the rows Product Teams -> Governance and Business Support Team -> Governance (Confirmation 2).
3. The content of the full procedures and retention of originals (entry, open questions 2 and 7). Who decides a change is settled (Strategy & Governance 3); custody for every team's members is settled (guarantees 8 and 10; Confirmation 2). Who covers the governance role when its holder is in a termination case is settled (guarantee 9; R-41). A team's marked copy is kept exactly as long as the team's TMLU record it belongs to, under the same schedule and hold check, and disposed of with it (The Board, P-44); that is the team's record keeping, not Governance's.
4. The capability joins two different things, a published rule and the custody of personal records; the graph gives it a secondary deterministic mode for the custody. Whether they are one capability is not questioned by any source; noted for the steward only if the custody journey is written.
