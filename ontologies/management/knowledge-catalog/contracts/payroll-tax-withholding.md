---
id: mgmt:catalog/contract/payroll-tax-withholding
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/payroll-tax-withholding
graph_nodes: [mgmt:capability/payroll-tax-withholding]
sources:
  - mgmt:catalog/capability/payroll-tax-withholding
  - mgmt:catalog/specification/payroll-tax-withholding
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 7)
---

# Payroll tax withholding: capability contract

Promises that a new employee's tax withholding is set up under the payroll tax and employment rules Compliance has published for the place where the employment record says the person works, with the US federal default where a US employee gives no certificate, that payroll tax registration and state new-hire reporting are done here, and that the set-up decides no rule. It covers the set-up for a new employee only (`mgmt:journey/new-hire-employment`, stage 7). It states no state law: none is in the RAG.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the employment record is open, and where the person works | A fact about the employee, and the work location | Employee record keeping (Employment & separation); held there | yes | always |
| The payroll tax and employment rules that apply where the person works | Published rules (context map: "Payroll tax and employment rules") | Compliance | no | always |
| *Proposed.* The facts the employee must supply for withholding | Open: which facts is set by law that is not in the RAG (entry, open question 1) | The new employee; held in Payroll & benefits | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the employee's withholding is set up | A fact about the employee's payroll set-up; the data stays in Payroll & benefits | Payroll processing (Payroll & benefits) | yes |
| The payroll tax registration for a state | Registration for withholding and state unemployment accounts (steward survey Human Resources 7) | External party: the state's tax and unemployment authorities. *Proposed:* Open: no context-map row connects them to Payroll & benefits | no |
| The state new-hire report | The new hire, reported as Compliance publishes (steward survey Human Resources 7). *Proposed:* Open: content and timing are set by state law not in the RAG | External party: the state agency. *Proposed:* Open: no context-map row | yes |

## Preconditions

1. The employee's employment record is open and states where the person works (`mgmt:capability/employee-record-keeping`, guarantee 1; "A new employee's withholding is set up under the rules published for where the person works").
2. Compliance has published the payroll tax and employment rules that apply where the person works (Management context map, Compliance to Payroll & benefits; same scenario). Open: whether `mgmt:capability/obligations-register-publication` is the published form (entry, open question 4).

## Guarantees

1. The employee's withholding is set up under the published rules for the place where the person works ("A new employee's withholding is set up under the rules published for where the person works").
2. The work location used is the one in the employment record; the pay benchmark is never used as the work location ("The pay benchmark does not decide where tax is withheld").
3. The set-up decides and changes no payroll tax or employment rule; the rules applied are the ones published in Compliance ("Setting up withholding applies the published rules and does not decide them").
4. Where Durion has no payroll tax accounts in the state where the person works, registration for withholding and state unemployment accounts is done here; no other tax registration is ("Payroll tax registration in a new state is done in Payroll & benefits"; steward survey Human Resources 7).
5. A new hire is reported to the state from here where Compliance has published the obligation ("A new employee is reported to the state as Compliance has published").
6. Where a US employee gives no federal withholding certificate, the federal default is applied ("Without a withholding certificate the federal default is applied"; `mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee`).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No employment record is open for the person | `mgmt.not-found.employee-record-not-opened` | No withholding is set up | Asks for the record to be opened (employee record keeping) |
| The record does not state where the person works | `mgmt.not-ready.work-location-not-recorded` | No withholding is set up; no location is assumed (guarantee 2) | Waits for the work location to be recorded |
| *Proposed.* Compliance has not published the rules for the place where the person works | `mgmt.not-ready.payroll-rules-not-published-for-work-location` | No withholding is set up on rules that are not published (guarantees 1 and 3) | Asks Compliance for the rules for that place |
| *Proposed.* The employee does not supply a fact the withholding needs, other than the federal certificate | `mgmt.undecided.withholding-facts-not-given` | Open: what applies then is set by law that is not in the RAG | Stops and raises the open question |
| *Proposed.* The person withdraws before employment starts, after the set-up | `mgmt.withdrawn.selected-person-withdrew` | Open | Open |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay` (point 3): guarantee 2.
- "Pay must be lawful": payroll tax and employment rules from Compliance (Management context map; no catalog rule): precondition 2, guarantees 1 and 3.
- `mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee`: external constraint (US federal and Canada federal only); bears on the input "The facts the employee must supply for withholding" and on guarantee 1.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Payroll tax withholding | requires | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Withholding is set up for the place the record says the person works (precondition 1; the graph: "use of the record, including where each person works, to pay, tax and enrol people") |
| Payroll tax withholding | parallel_with | Benefits administration (`mgmt:capability/benefits-administration`) | Both are in stage 7 of `mgmt:journey/new-hire-employment`; no source orders them |

The edge between Payroll processing and this capability is in the payroll processing contract.

## Links

- Capability entry: [`../capabilities/payroll-tax-withholding.md`](../capabilities/payroll-tax-withholding.md)
- Specification: [`../specifications/payroll-tax-withholding.feature`](../specifications/payroll-tax-withholding.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "How are roles and base pay set?", "Who owns time worked, leave and the record of where people work?"
- Cross-domain contracts it relies on: none exists. The context-map row "Payroll tax and employment rules" (Compliance to Payroll & benefits) has no cross-domain contract; Compliance owns what is exposed.

## Open questions

1. Every legal point (entry, open question 1). Until the evidence is gathered, preconditions and guarantees name "the published rules" and nothing more.
2. Settled by steward survey Human Resources 7 (guarantee 4); which states apply is not known, and no context-map row connects state authorities to Payroll & benefits.
3. Which place's rules apply to a remote employee who lives and works in different places (entry, open question 3).
4. Whether the obligations register is the published form of the rules, and the cross-domain contract for the row (entry, open question 4).
