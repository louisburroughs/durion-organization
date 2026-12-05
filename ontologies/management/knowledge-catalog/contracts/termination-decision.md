---
id: mgmt:catalog/contract/termination-decision
status: draft
steward: TBD
version: 0.1.0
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
---

# Termination decision: capability contract

Promises every employee and every team that employment is ended by the corporation only on a recorded decision of the Management Team, made by people, and promises termination execution that nothing reaches it as a termination without that decision. It states no law and names no decider: neither is recorded.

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
| What the person's team is told | Open (entry, open question 6) | Open | Open |

## Preconditions

1. A termination case about an employee has been prepared and put for decision (graph: the Employment and separation officer prepares the case; "Employment is ended only by a decision of the Management Team").
2. In a collective separation: the notices and consultation that apply are done (`mgmt:capability/collective-separation-measures`, contract guarantee 4; "In a collective separation each termination is its own decision").
3. Where the case rests on the member's TMLU: the original TMLU has been obtained from Governance ("A case that rests on the member's TMLU draws on the original that Governance holds").

## Guarantees

1. A decision to terminate is a decision of the Management Team, made by people, and is recorded as such ("Employment is ended only by a decision of the Management Team"; graph mode, candidate).
2. A team's removal of a member is never treated as a termination decision: without a decision the person remains an employee ("A team's removal of a member is not a termination decision").
3. In a collective separation each termination is its own decision; the measure implies none ("In a collective separation each termination is its own decision").
4. Nothing is passed to termination execution except a recorded decision to terminate (same scenario; "Employment is ended only by a decision of the Management Team").
5. A case that rests on the member's TMLU is decided on the original that Governance holds, not on a copy held elsewhere ("A case that rests on the member's TMLU draws on the original that Governance holds").
6. The case and the decision are held in Employment & separation and stay inside Human Resources (entry, Rules it depends on; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A team, or anyone acting outside the Management Team's decision, asks for a person's employment to be ended or records it as ended | `mgmt.not-permitted.termination-reserved-to-management-team` | No decision is recorded and the person remains an employee (guarantees 1 and 2) | Puts a termination case for decision |
| A decision is asked for and no termination case has been prepared | `mgmt.not-ready.termination-case-not-prepared` | No decision is recorded | Has the case prepared in Employment & separation |
| In a collective separation, the notices and consultation that apply are not done | `mgmt.not-ready.notices-and-consultation-not-done` (existing) | No decision is recorded for a person passed on by the measure | Completes the notices and consultation |
| The case rests on the member's TMLU and the original has not been obtained from Governance | `mgmt.not-ready.original-tmlu-not-obtained` | No decision is recorded on a copy (guarantee 5) | Asks Governance for the original TMLU |
| A decision is to be made and nobody is named to make it | `mgmt.undecided.termination-decider-not-named` | Nothing is recorded as a decision of the Management Team | Stops and raises the open question (entry, open question 1) |
| The grounds for a termination, or the steps that must come first, are asked | `mgmt.undecided.termination-grounds-and-process` | Nothing is assumed | Stops and raises the open question (entry, open question 3) |
| A recorded decision is asked for and none exists for the person | `mgmt.not-found.termination-decision-not-made` | Nothing is returned as a decision | Checks whether a case has been put for decision |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantees 1 to 4 and the error `mgmt.not-permitted.termination-reserved-to-management-team`.
- Governance holds the original TMLUs for cases that lead to termination (Management domain map and context map; no catalog rule): precondition 3 and guarantee 5.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 6.
- No external constraint is enforced: the law on ending a person's employment is not in the RAG (open question 1).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Collective separation measures (`mgmt:capability/collective-separation-measures`) | precedes | Termination decision | In `mgmt:journey/collective-separation` the measure passes the people affected on once the notices and consultation are done (stages 4 and 5). Not `requires`: outside a collective separation a decision needs no measure |

The edge from termination execution to this capability is in that contract.

## Links

- Capability entry: [`../capabilities/termination-decision.md`](../capabilities/termination-decision.md)
- Specification: [`../specifications/termination-decision.feature`](../specifications/termination-decision.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who owns employment termination?", "Who owns the TMLU procedures?", "Where is a team member's resignation handled?"
- Cross-domain contracts it relies on: none written. The context-map row Governance to Employment & separation ("Original TMLUs for termination cases") has no cross-domain contract; Governance owns what is exposed, so it is not written here.

## Open questions

1. No law is stated. The grounds and process for ending a person's employment in the US (federal and each state where a person works) and in Canada (federal and provincial) have no source in the RAG.
2. Who decides (entry, open question 1): guarantee 1 says only that the decision is the Management Team's and is made by people.
3. Whether a decision in a collective separation is made person by person (entry, open question 2): guarantee 3 says only that the measure implies none.
4. Precondition 2 rests on the collective-measures contract, whose order rests on a candidate journey.
5. How the original TMLU fits "personal data stays inside this domain", since Governance is in another domain (entry, Rules it depends on).
6. What the team is told (Outputs).
