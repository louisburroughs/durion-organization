---
id: mgmt:catalog/contract/tax-assessment-handling
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/tax-assessment-handling
graph_nodes: [mgmt:capability/tax-assessment-handling]
sources:
  - mgmt:catalog/capability/tax-assessment-handling
  - mgmt:catalog/specification/tax-assessment-handling
  - mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry
  - mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/contract/legal-hold-handling
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
---

# Tax assessment handling: capability contract

Promises Compliance, which leads the response to a tax authority as the single point of contact, that the facts and records it needs for a tax assessment, enquiry or audit are supplied from Tax & statutory filings once the accountable role holder has approved them, and that the need for a legal hold on the records concerned is made known to it. Promises the corporation that nothing is answered to a tax authority from here and that no legal hold is requested directly. Written for `mgmt:journey/government-inquiry-response`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That an assessment is with Compliance | That a tax authority has raised an assessment, enquiry or audit and Compliance leads the response (Decisions from review) | Compliance. *Proposed:* Open: by which message; the context-map rows run from Tax & statutory filings to Compliance only (open question 1) | no | always |
| What is asked for | Which facts and records the response needs. An input fact, not a request that is approved | Compliance (as above) | *Proposed:* Open | always |
| A notice received here | A notice of an assessment, enquiry or audit that reached Tax & statutory filings | Tax authorities (external party, through an anti-corruption layer; context map: "Filings, assessments"). *Proposed:* Open: entry, open question 1 | *Proposed:* Open | when a notice arrives here |
| Financial records | Records from the books (context map: "Financial records") | Accounting & financial reporting (same domain) | yes where a record names a person; held in Accounting & financial reporting | when asked for |
| Payment and expense records | Records requested by the tax authority (graph, Payables specialist's contribution) | Payables (same domain); Payables specialist | yes where a record names a person; held in Payables | when asked for |
| Billing and sales tax records | Records requested by the tax authority (graph, Billing operations specialist's contribution) | Revenue collection & billing operations (same domain); Billing operations specialist | yes where a record names an individual customer; held in Revenue collection & billing operations | when asked for |
| The approval or the decline | The accountable role holder's decision on what was assembled, or on the need for a legal hold | Financial controller | no | always, before anything goes to Compliance |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The facts and records assembled, for approval | What was assembled for the request. *Proposed:* "supply" is shape only | Financial controller | yes, as the inputs |
| Facts and records for a government inquiry | The approved facts and records (context map: "Facts and records for a government inquiry") | Compliance (Risk & Compliance) | yes, flagged until it is known that none is included |
| The need for a legal hold | That records concerned need preserving, and which (context map: "The need for a legal hold") | Compliance, which may request the hold from Records management & retention | *Proposed:* Open: yes where the need names a person whose records are to be preserved |
| A notice passed on | A notice of an assessment that reached Tax & statutory filings | Compliance. *Proposed:* Open: no context-map row names the notice (open question 1) | *Proposed:* Open |
| That something is not done here | That an answer to the tax authority or a direct legal hold request was asked for | Whoever asked | no |

## Preconditions

1. A tax authority has raised an assessment, enquiry or audit and the matter is with Compliance as the single point of contact ("Facts and records for a tax assessment are supplied to Compliance once the Financial controller has approved them", first two Givens; made true by `mgmt:capability/government-inquiry-response`).
2. For a supply: the facts and records asked for have been assembled from the subdomains that hold them (same scenario, third Given).
3. For a supply: the Financial controller has approved what was assembled (same scenario, When; "Nothing is supplied to Compliance until a role holder has approved it").
4. For the need for a legal hold: records concerned need to be preserved and the Financial controller has approved the need ("A legal hold on the records concerned is asked for through Compliance").

## Guarantees

1. Approved facts and records for a tax assessment, enquiry or audit are supplied to Compliance ("Facts and records for a tax assessment are supplied to Compliance once the Financial controller has approved them").
2. *Proposed.* Nothing is supplied to Compliance until the accountable role holder has approved it; an assembled supply supplies nothing by itself ("Nothing is supplied to Compliance until a role holder has approved it"; rests on the capability's candidate mode).
3. Nothing is answered to the tax authority from Tax & statutory filings; the one who asks is told that the response is led from Compliance ("The tax authority is answered from Compliance and not from Tax & statutory filings").
4. A notice of an assessment, enquiry or audit that reaches Tax & statutory filings is passed to Compliance and is not answered here ("A notice of an assessment that reaches Tax & statutory filings is passed to Compliance").
5. The need for a legal hold is made known to Compliance, and no legal hold is requested from Records management & retention directly ("A legal hold on the records concerned is asked for through Compliance").
6. No fact or record is made up: what a holding subdomain has not supplied is not stated (no scenario; follows from precondition 2).
7. Supplying changes nothing in the books or in the records supplied, records no provision and pays nothing (entry, Exceptions; no scenario).
8. A routine question on a filed tax return is not treated as an assessment: it stays in Tax & statutory filings and does not run the inquiry journey ("A routine question on a filed return stays in Tax & statutory filings"; Risk & Compliance 10).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided`, `not-found` and holder `not-ready` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Facts and records are to be assembled or supplied and no assessment, enquiry or audit is with Compliance | `mgmt.not-ready.tax-assessment-not-with-compliance` (*new*) | Nothing is assembled for or supplied to anyone | Passes the notice to Compliance, or waits until Compliance has taken the matter up |
| A record asked for has not been supplied by the subdomain that holds it | `mgmt.not-ready.tax-records-not-supplied-by-holder` (*new*) | Nothing is made up to fill the gap (guarantee 6) | Asks the holding subdomain's role holder |
| *Proposed.* A supply, or the need for a legal hold, is to go to Compliance and the Financial controller has not approved it | `mgmt.not-ready.tax-facts-and-records-not-approved` (*new*) | Nothing goes to Compliance (guarantee 2) | Takes it to approval |
| *Proposed.* The Financial controller declines what was assembled | `mgmt.declined.tax-facts-and-records-not-approved` (*new*) | The supply does not stand and nothing goes to Compliance | Changes what was assembled and proposes it again |
| An answer to the tax authority is asked for here | `mgmt.not-permitted.answer-to-tax-authority-outside-compliance` (*new*) | Nothing is answered from here (guarantee 3) | Takes it to Compliance, which leads the response |
| A legal hold is to be requested from Records management & retention directly | `mgmt.not-permitted.legal-hold-request-outside-compliance` (*new*) | No hold is requested from here (guarantee 5) | Makes the need known to Compliance |
| *Proposed.* A supply is asked about, approved or declined and none has been assembled | `mgmt.not-found.tax-assessment-supply-not-found` (*new*) | Nothing is returned or changed | Checks whether Compliance asked and whether assembly started |
| *Proposed.* An exchange with a tax authority is neither a question on a filed return nor plainly an assessment, enquiry or audit | `mgmt.undecided.routine-notice-or-inquiry` | Nothing is answered on an assumption | Stops and raises the open question. A question on a filed return is routine and stays in Tax & statutory filings (guarantee 8; Risk & Compliance 10) |
| *Proposed.* It must be settled what passes directly between the tax authority and Tax & statutory filings | `mgmt.undecided.direct-exchange-with-tax-authority-during-assessment` (*new*) | Nothing passes directly on an assumption (guarantee 3) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The assessment is contested and it must be settled whether it becomes a matter for Disputes & claims | `mgmt.undecided.contested-tax-assessment-route` (*new*) | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It must be settled what personal data may be included in a supply | `mgmt.undecided.personal-data-in-tax-records-supply` (*new*) | No personal data is included on an assumption | Stops and raises the open question (entry, open question 9) |
| *Proposed.* An obligation depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question |

## Rules enforced

- Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?" (no Management catalog entry): precondition 1, guarantees 1, 3 and 4.
- `bss:catalog/policy/who-may-request-a-legal-hold` (Management domain map, Decisions from review, "Who may request a legal hold?"): guarantee 5.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 7.
- The capability's candidate mode (graph: "a role holder approves what goes to Compliance because it reaches a tax authority"): guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Responding to a government inquiry or audit* (`mgmt:journey/government-inquiry-response`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Tax assessment handling | requires | Government inquiry response (`mgmt:capability/government-inquiry-response`) | Precondition 1 holds only because the notice was received and the response is led from Compliance (stage 1) |
| Tax assessment handling | parallel_with | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Both are in stage 3, each supplying its own subject's facts and records; no source makes one wait for the other |
| Tax assessment handling | parallel_with | Records production (`bss:capability/records-production`) | Both are in stage 3; no source makes one wait for the other |
| Legal hold handling (`bss:capability/legal-hold-handling`) | precedes | Tax assessment handling | Order only: stage 2 before stage 3. The need for the hold goes from this capability to Compliance, which requests it |
| Tax assessment handling | precedes | Provision and liability accounting (`mgmt:capability/provision-and-liability-accounting`) | Order only: stage 3 before stage 6 |

## Links

- Capability entry: [`../capabilities/tax-assessment-handling.md`](../capabilities/tax-assessment-handling.md)
- Specification: [`../specifications/tax-assessment-handling.feature`](../specifications/tax-assessment-handling.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md`](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md); [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md); otherwise the decisions below.
- Decisions: Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?"; "Who may request a legal hold?"
- Cross-domain contracts it relies on: [`tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry`](tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry.md); [`tax-statutory-filings-to-compliance-the-need-for-a-legal-hold`](tax-statutory-filings-to-compliance-the-need-for-a-legal-hold.md).

## Open questions

1. No context-map row carries anything from Compliance to Tax & statutory filings for an inquiry (that the matter is open, what is asked for), and none carries a notice that arrived in Tax & statutory filings to Compliance. The two rows that exist carry facts and records, and the need for a hold.
2. What passes directly between a tax authority and Tax & statutory filings during an assessment (entry, open question 1).
3. The line between a routine exchange and an assessment is settled for a question on a filed return (Risk & Compliance 10; entry, open question 2). Other kinds of exchange are not named, so the undecided code stays for them.
4. A contested assessment (entry, open question 3) and an outside tax adviser (entry, open question 4).
5. What the need for a legal hold must state, and who asks for the hold's release (entry, open questions 5 and 8).
6. Guarantees 6 and 7 have no scenario; guarantee 2 rests on a candidate mode and a @proposed scenario.
7. The personal-data cells marked Open, and what personal data a supply may hold (entry, open question 9).
