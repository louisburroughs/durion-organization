---
id: mgmt:catalog/contract/termination-decision
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/termination-decision
graph_nodes: [mgmt:capability/termination-decision]
sources:
  - mgmt:catalog/capability/termination-decision
  - mgmt:catalog/specification/termination-decision
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/collective-separation-measures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 1)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (D-05)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 2)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-015)
---

# Termination decision: capability contract

Promises every employee and every team that employment is ended by the corporation only on a recorded decision of the Management Team, made by the CEO and the CTO together by consensus (the board for a C-level executive), and promises termination execution that nothing reaches it as a termination without that decision. It states no law: none is recorded.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The termination case | The employee's identity and what the case rests on. Open: its content (entry, open question 3) | Employment & separation (prepared by the Employment and separation officer); held there | yes | always |
| The original TMLU | The member's original TMLU | Governance (context-map row "Original TMLUs for termination cases"); held there | yes | when the case rests on the member's TMLU. Open: whether always (entry, open question 4) |
| Investigation findings | The findings behind a conduct-based case | Employment & separation (Employee relations investigator); held there | yes | when the case is conduct-based |
| The people affected by a collective measure, passed on | The identity of each affected person | Collective separation measures (Employment & separation) | yes | in a collective separation |
| That the notices and consultation that apply are done | A fact about the measure | Collective separation measures (Employment & separation) | no | in a collective separation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The termination decision | For one employee: employment is to be terminated, or it is not; recorded as a decision of the Management Team | Termination execution (Employment & separation); held in Employment & separation | yes |
| Notice that a termination case has started | Only that a case under the TMLU procedures concerning the member has started and that the original TMLU is to be handed to Governance; never the grounds. Its own message, separate from the departure notice, so a case that ends without termination produces no departure notice (guarantee 8; Q-036, Board answer C-01, second confirmation cycle, 10 December 2026) | The member's own team, on its own context-map row from Employment & separation (in the Product Team map it comes into Responsibilities & TMLUs; the same row for the Business Support and Technical Teams) | yes |
| *Proposed.* What the person's team is told of the decision itself | Open (entry, open question 6). A departure that follows is notified by termination execution when the member is told (Product Team Management 15) | Open | Open |

## Preconditions

1. A termination case about an employee has been prepared and put for decision (graph: the Employment and separation officer prepares the case; "Employment is ended only by a decision of the Management Team").
2. In a collective separation: the notices and consultation that apply are done (`mgmt:capability/collective-separation-measures`, contract guarantee 4; "In a collective separation each termination is its own decision").
3. Where the case rests on the member's TMLU: the original TMLU has been obtained from Governance ("A case that rests on the member's TMLU draws on the original that Governance holds").
4. Before the member's team is told that a case has started, and before the original TMLU is asked for: the member has been told that the case has started (Q-036; Board answer C-01, second confirmation cycle, 10 December 2026).

## Guarantees

1. A decision to terminate is a decision of the Management Team, made by people, and is recorded as such ("Employment is ended only by a decision of the Management Team"; graph mode, candidate).
2. A team's removal of a member is never treated as a termination decision: without a decision the person remains an employee ("A team's removal of a member is not a termination decision").
3. In a collective separation each termination is its own decision; the measure implies none ("In a collective separation each termination is its own decision").
4. Nothing is passed to termination execution except a recorded decision to terminate (same scenario; "Employment is ended only by a decision of the Management Team").
5. A case that rests on the member's TMLU is decided on the original that Governance holds, not on a copy held elsewhere ("A case that rests on the member's TMLU draws on the original that Governance holds").
6. The case and the decision are held in Employment & separation and stay inside Human Resources (entry, Rules it depends on; no scenario).
7. A termination of an employee below C-level is decided by the CEO and the CTO together, by consensus; if they cannot agree they seek advice, neither decides alone, and nothing is recorded until they agree. A C-level executive's termination goes to the board (steward survey Human Resources 1; "The CEO and the CTO decide a termination together by consensus", "Without agreement between the CEO and the CTO no termination is decided", "A C-level executive's termination goes to the board").
8. When a termination case concerning a member starts, the member is told first; then Employment & separation tells the member's own team that a case under the TMLU procedures concerning the member has started and that the original TMLU is to be handed to Governance. The notice names no grounds and is a message of its own, never the departure notice. Governance sends no routine request for the original; it follows up only if the original does not arrive (under the `not-held` row of `tmlu-procedure-stewardship`), and that follow-up also waits until the member has been told. A team that prefers a request after the notice may have one, sent only after the notice has reached it, carrying only the request and naming no grounds (Q-036, agreed wording of round 3; Board answer C-01, second confirmation cycle, 10 December 2026). Precondition 3 and guarantee 5 are unchanged: no decision before the original is held, never on a copy.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A team, or anyone acting outside the Management Team's decision, asks for a person's employment to be ended or records it as ended; or a decision is recorded without the agreement of both the CEO and the CTO (the board for a C-level executive) | `mgmt.not-permitted.termination-reserved-to-management-team` | No decision is recorded and the person remains an employee (guarantees 1, 2 and 7) | Puts a termination case for decision to both, and seeks advice if they cannot agree |
| A decision is asked for and no termination case has been prepared | `mgmt.not-ready.termination-case-not-prepared` | No decision is recorded | Has the case prepared in Employment & separation |
| In a collective separation, the notices and consultation that apply are not done | `mgmt.not-ready.notices-and-consultation-not-done` (existing) | No decision is recorded for a person passed on by the measure | Completes the notices and consultation |
| The case rests on the member's TMLU and the original has not been obtained from Governance | `mgmt.not-ready.original-tmlu-not-obtained` | No decision is recorded on a copy (guarantee 5) | Once the member has been told the case has started (precondition 4), asks Governance for the original TMLU. Governance receives it from the member's own team (whichever team), which is told by Employment & separation's notice that the case has started (guarantee 8), and the person covering the governance role stores it (second open register, Confirmation 2, 10 December 2026) |
| *Proposed.* The grounds for a termination, or the steps that must come first, are asked | `mgmt.undecided.termination-grounds-and-process` | Nothing is assumed | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A recorded decision is asked for and none exists for the person | `mgmt.not-found.termination-decision-not-made` | Nothing is returned as a decision | Checks whether a case has been put for decision |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantees 1 to 4 and the error `mgmt.not-permitted.termination-reserved-to-management-team`.
- Governance holds the original TMLUs for cases that lead to termination (Management domain map and context map; `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance`): precondition 3 and guarantee 5. Each team keeps its own originals; Governance receives one only when a termination case starts, from the member's team (Business Support follows the same rule), and the person covering the governance role stores it (second open register, Confirmation 2, 10 December 2026).
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 6.
- No external constraint is enforced: the law on ending a person's employment is not in the RAG (open question 1).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Collective separation measures (`mgmt:capability/collective-separation-measures`) | precedes | Termination decision | In `mgmt:journey/collective-separation` the measure passes the people affected on once the notices and consultation are done (stages 4 and 5). Not `requires`: outside a collective separation a decision needs no measure |
| Termination decision | triggers | Member TMLU record keeping (`mgmt:capability/member-tmlu-record-keeping`) | The case-start notice to the member's team, never the grounds (open register 3 FINAL-SET, mgmt3-015; C-01, D-05, D-08) |
| Termination decision | triggers | TMLU record keeping (`pt:capability/tmlu-record-keeping`) | Same case-start notice, for a Product Team member (open register 3 FINAL-SET, mgmt3-015 and pt3-013) |
| Termination decision | triggers | TMLU record keeping (`bss:capability/tmlu-record-keeping`) | Same case-start notice, for a Business Support Team member (open register 3 FINAL-SET, mgmt3-015 and bss3-015) |
| Termination decision | triggers | TMLU record keeping (`tech:capability/tmlu-record-keeping`) | Same case-start notice, for a Technical Team member (open register 3 FINAL-SET, mgmt3-015 and tech3-015) |

The edge from termination execution to this capability is in that contract.

## Links

- Capability entry: [`../capabilities/termination-decision.md`](../capabilities/termination-decision.md)
- Specification: [`../specifications/termination-decision.feature`](../specifications/termination-decision.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who owns employment termination?", "Who owns the TMLU procedures?", "Where is a team member's resignation handled?"; "Who decides a termination?" (steward survey Human Resources 1); Q-036 and Board answer C-01; D-05; third open register mgmt3-015; second open register Confirmation 2
- Cross-domain contracts it relies on: [`governance-to-employment-separation-original-tmlus`](governance-to-employment-separation-original-tmlus.md) (draft; Governance owns what is exposed) for the row Governance to Employment & separation ("Original TMLUs for termination cases"). The case-start notice (guarantee 8) goes out under one contract per receiving team, with one event, `mgmt:event/termination-decision/case-start-notified` (third open register, mgmt3-015): [`employment-separation-to-responsibilities-tmlus-case-start-notice`](employment-separation-to-responsibilities-tmlus-case-start-notice.md) (Management Team), [`employment-separation-to-pt-responsibilities-tmlus-case-start-notice`](employment-separation-to-pt-responsibilities-tmlus-case-start-notice.md), [`employment-separation-to-bss-responsibilities-tmlus-case-start-notice`](employment-separation-to-bss-responsibilities-tmlus-case-start-notice.md), [`employment-separation-to-tech-responsibilities-tmlus-case-start-notice`](employment-separation-to-tech-responsibilities-tmlus-case-start-notice.md).

## Open questions

1. No law is stated. The grounds and process for ending a person's employment in the US (federal and each state where a person works) and in Canada (federal and provincial) have no source in the RAG.
2. Who decides: closed by steward survey Human Resources 1 (guarantee 7). Who advises when the CEO and the CTO cannot agree is not recorded.
3. Whether a decision in a collective separation is made person by person (entry, open question 2): guarantee 3 says only that the measure implies none.
4. How the original TMLU fits "personal data stays inside this domain", since Governance is in another domain (entry, Rules it depends on).
5. What the team is told. Settled for the start of a case (guarantee 8; Q-036, Board answer C-01, 10 December 2026). The operation that sends the notice is notify-team-of-case-start (The Board, D-05, 10 December 2026); its event and the four cross-domain contracts are written (third open register, mgmt3-015; see Links). Not settled: what the team is told of the decision itself beyond the departure notice termination execution gives.
