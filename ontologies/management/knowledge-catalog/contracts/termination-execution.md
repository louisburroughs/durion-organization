---
id: mgmt:catalog/contract/termination-execution
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/termination-execution
graph_nodes: [mgmt:capability/termination-execution]
sources:
  - mgmt:catalog/capability/termination-execution
  - mgmt:catalog/specification/termination-execution
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/termination-decision
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15)
---

# Termination execution: capability contract

Promises an employee that a termination is carried out only on a recorded decision of the Management Team and that a person, not an AI agent, tells them; and promises offboarding that the person reaches it only after that. It hands over no final pay: offboarding does, for every leaver. It states no law on what is owed at the end of employment: the RAG holds no source.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The termination decision | For one employee: that employment is to be terminated | Termination decision (Employment & separation); held there | yes | always |
| Where the person works | Work location (Management glossary) | Employee record keeping (Employment & separation); held there | yes | Open: needed where what is owed depends on the place (entry, open question 3) |
| The obligations at the end of employment for that place | Obligations and required controls, as published | Compliance. Open: none is published, and no context-map row runs from Compliance to Employment & separation | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The documents and checklist of the termination | Prepared for the accountable person. Open: their content | Employment and separation officer | yes |
| That the employee has been told | A fact about the termination, with who told the person | Employment & separation | yes |
| The person, passed on to offboarding | That the termination has been carried out | Offboarding (Employment & separation) | yes |
| Notice of the departure, to the person's team | The fact of the departure only, never the case or its reason; given when the member is told, never before (Product Team Management 15) | Membership & hiring of the member's own team | yes |

## Preconditions

1. A decision to terminate the person's employment is recorded as a decision of the Management Team (`mgmt:capability/termination-decision`, contract guarantees 1 and 4; "No termination is carried out without a recorded decision").

## Guarantees

1. Nothing is carried out as a termination without a recorded decision; without one the person remains an employee ("No termination is carried out without a recorded decision").
2. A person tells the employee; an AI agent never does ("A decided termination is carried out and a person tells the employee"; graph mode reason, candidate).
3. Carrying out the termination pays nothing, ends no benefit and hands no final pay to Payroll & benefits: offboarding hands over final pay for every leaver, and settlement after a resignation, a retirement or a death is never asked of this capability (steward survey Human Resources 2; "Termination execution hands over no final pay", "Settlement after a resignation or a death is not asked of termination execution").
4. Once the employee has been told, the person is passed on to offboarding ("A person whose termination is carried out is passed on to offboarding"; rests on the order of the candidate journeys).
5. The decision, what it rests on and the documents stay inside Human Resources (entry, Rules it depends on; no scenario).
6. The member's team is told of the departure when the member is told, never before, and is told the fact only (Product Team Management 15; "The team is told when the member is told, never before").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A termination is asked for and no decision to terminate is recorded for the person | `mgmt.not-ready.termination-not-decided` | Nothing is carried out and the person remains an employee (guarantee 1) | Puts a termination case for decision |
| The person is to be passed on and has not been told by a person | `mgmt.not-ready.employee-not-told` | Nobody is passed to offboarding (guarantees 2 and 4) | Has a person tell the employee |
| Whether access is revoked before the person is told is asked | `mgmt.undecided.access-revocation-before-telling` | No order is assumed | Stops and raises the open question (entry, open question 4) |
| The team is to be told before the member has been told | `mgmt.not-ready.employee-not-told` | Nothing is passed to the team (guarantee 6) | Has a person tell the employee first |
| When the employment ends, what is owed by then, or which notice the person must receive is asked for the place where the person works | `mgmt.undecided.separation-obligations-by-work-location` | Nothing is assumed, and the pay benchmark is never used as the place of work | Stops and raises the open question (entry, open question 3) |
| Settlement is asked of this capability after a resignation, a retirement or a death, with no termination decided | `mgmt.not-ready.termination-not-decided` | Nothing is carried out as a termination (guarantee 3) | Has offboarding start for the person |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: precondition 1, guarantee 1 and the error `mgmt.not-ready.termination-not-decided`.
- `mgmt:catalog/policy/employment-and-payroll-records-kept` (external constraint, draft; US federal and Canada federal): the records of the termination and of the final payment are kept in Employment & separation and Payroll & benefits; this contract disposes of none.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 5.
- No external constraint on what is owed at the end of employment is enforced: it is not in the RAG (open question 1).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Termination execution | requires | Termination decision (`mgmt:capability/termination-decision`) | Precondition 1 holds only because a decision is recorded (invariant; `mgmt:journey/collective-separation`, stage 5) |
| Termination execution | triggers | Payroll processing (`mgmt:capability/payroll-processing`) | Graph edge to Payroll & benefits, "settlement of final pay and benefits"; `mgmt:journey/collective-separation`, stage 6. Steward survey Human Resources 2 removes it: final pay is handed over by offboarding (listed for the graph in the knock-on notes) |
| Termination execution | triggers | Benefits administration (`mgmt:capability/benefits-administration`) | Same; to be removed for the same reason |
| Termination execution | precedes | Outplacement support (`mgmt:capability/outplacement-support`) | Order of the journey only (stages 5 and 7) |
| Termination execution | precedes | Offboarding (`mgmt:capability/offboarding`) | Order of the journeys (stages 5 and 8; `mgmt:journey/termination`, stages 5 and 6); offboarding also starts from other departures, so it is not `requires` |

## Links

- Capability entry: [`../capabilities/termination-execution.md`](../capabilities/termination-execution.md)
- Specification: [`../specifications/termination-execution.feature`](../specifications/termination-execution.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/employment-and-payroll-records-kept.md`](../policies/employment-and-payroll-records-kept.md)
- Decisions: Management domain map, Decisions from review: "Who owns employment termination?"
- Cross-domain contracts it relies on: none. The hand-overs to Payroll & benefits and to offboarding stay inside Human Resources.

## Open questions

1. No law on the end of employment is stated: final pay and when it is due, notices to the person, and continuation of benefits, in the US (federal and each state where a person works) and in Canada (federal and provincial), have no source in the RAG.
2. Guarantee 4 rests on the order of candidate journeys, not on a recorded decision.
3. The existing payroll processing and benefits administration contracts were written for a new employee; neither yet covers final pay or the ending of benefits. The `triggers` edges are to be removed (guarantee 3).
4. Settled by steward survey Human Resources 2: offboarding gives the leaver signal and hands over final pay (guarantee 3).
5. Settled by steward survey Human Resources 2: settlement after a resignation or a death starts from offboarding (guarantee 3).
6. Settled by Product Team Management 15 (guarantee 6): the team is told when the member is told. `mgmt.undecided.team-notification-of-departure` is no longer used here. No context-map row carries the notice to the team yet.
