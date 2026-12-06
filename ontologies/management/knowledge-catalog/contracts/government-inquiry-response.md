---
id: mgmt:catalog/contract/government-inquiry-response
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/government-inquiry-response
graph_nodes: [mgmt:capability/government-inquiry-response]
sources:
  - mgmt:catalog/capability/government-inquiry-response
  - mgmt:catalog/specification/government-inquiry-response
  - mgmt:catalog/policy/compliance-leads-every-government-inquiry
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/contract/legal-hold-handling
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Government inquiry response: capability contract

Promises the corporation that an inquiry or audit a government agency opens, on any subject, is led in Compliance with one point of contact; that the response states only what the subdomain that knows the subject supplied; that a legal hold is requested directly from Records management & retention, also for Tax & statutory filings; and that nothing goes to the agency except by a role holder's decision. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The notice that opens an inquiry or audit | What the agency has opened, on which subject, and what it asks for | Regulators & government agencies (external party, through Compliance's anti-corruption layer); passed on inside Compliance by `mgmt:capability/regulatory-filings-and-inspections`. Open: how official mail received in Governance reaches Compliance (no context-map row) | Open: depends on the notice | always |
| Facts and records for a government inquiry | What the subdomain that knows the subject supplies | Tax & statutory filings; Payroll & benefits (context-map rows). Open, no row: Employment & separation, Governance, Privacy & data protection (Business Support) | Open: yes where the subject is a person's employment, pay or data (entry, open question 8); the record stays with the subdomain that holds it | to prepare a response |
| The records handed over | The company records the inquiry calls for, as produced | Records management & retention (Business Support; `bss:capability/records-production`). Open: no context-map row | Open: depends on the records | when records are called for |
| The need for a legal hold | That a tax matter makes it necessary to preserve records | Tax & statutory filings (context-map row "The need for a legal hold") | no | when Tax & statutory filings needs a hold |
| Advice on the legal position | The legal constraints that apply to the response | Regulatory & compliance advisory (Business Support; `bss:capability/legal-constraint-explanation`). Open: who instructs outside counsel for an inquiry | no | Open |
| That the response has passed the check of what leaves the company | The outcome of Compliance's half of the disclosure gate | Compliance (`mgmt:capability/outbound-disclosure-compliance-check`). Open: whether Governance's half applies | no | before a response is given |
| The decision that a response is given | That the accountable role holder has decided the response goes to the agency | Compliance officer | no | before a response is given |
| The outcome of the inquiry | What the agency concluded or required | Regulators & government agencies (external party) | Open | to close |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The record of the inquiry | That an inquiry is open, its subject, the agency, what was asked and answered, and its outcome | Held in Compliance; the history of dealings goes to `mgmt:capability/regulator-relationship-management` | Open: no more about a person than the notice requires |
| The legal hold request | That the inquiry needs records preserved, and which | Records management & retention (Business Support; context-map row "Legal hold requests, also on behalf of Tax & statutory filings") | Open: yes where it names a person whose records are to be preserved |
| The request for facts and records | What the subject's owner is asked to supply | The subdomain that knows the subject | Open |
| The response | What the corporation states and hands to the agency | Regulators & government agencies (external party, through Compliance's anti-corruption layer) | Open: depends on what the agency asks |
| The outcome, for carrying out | The findings or requirements to be fixed, recorded and reported | Compliance (`mgmt:capability/control-remediation-follow-up`); Enterprise risk (`mgmt:capability/enterprise-risk-register`). Open, no context-map row: Accounting & financial reporting (provisions), Governance (board reporting) | no |

## Preconditions

1. A notice from a government agency that opens an inquiry or audit has reached Compliance (entry, "Starts when"; scenario "An inquiry on any subject is led in Compliance as the single point of contact").
2. To request a legal hold: the inquiry is recorded and makes it necessary to preserve records, or Tax & statutory filings has made known the need for a hold (scenarios "A legal hold is requested directly from Records management & retention" and "A need for a legal hold in Tax & statutory filings is requested through Compliance").
3. To give a response: the inquiry is recorded, and the facts and records the response states have been supplied by the subdomain that knows the subject (scenario "Facts and records come from the subdomain that knows the subject").
4. To give a response: it has passed Compliance's check of what leaves the company (scenario "A response goes to the agency only from the single point of contact", third Given; disclosure-gate policy; `mgmt:capability/outbound-disclosure-compliance-check`).

## Guarantees

1. An inquiry or audit on any subject is recorded in Compliance, and the Compliance officer is the single point of contact with the agency; the subdomain that knows the subject is not the contact ("An inquiry on any subject is led in Compliance as the single point of contact"; policy, point 1).
2. The response states only the facts and records the subdomain that knows the subject supplied; nothing is made up to complete it ("Facts and records come from the subdomain that knows the subject"; policy, point 2).
3. A legal hold the inquiry needs is requested directly from Records management & retention; what the hold covers is set there ("A legal hold is requested directly from Records management & retention"; `bss:catalog/contract/legal-hold-handling`, guarantee 1).
4. A need for a legal hold in Tax & statutory filings reaches Records management & retention as a request from Compliance ("A need for a legal hold in Tax & statutory filings is requested through Compliance"; policy, point 3).
5. Nothing is given to the agency until the accountable role holder has decided it; a drafted response gives nothing ("A response goes to the agency only from the single point of contact"; rests on the capability's candidate mode).
6. Every response given is recorded with the inquiry, and the inquiry's record goes to the history of dealings with the regulator (same scenario, last Then; `mgmt:journey/government-inquiry-response`, stage 7).
7. No records are preserved, kept or produced here: they stay with the subdomain that holds them and with Records management & retention. No scenario; it follows from the entry, "Where it sits".

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md). Codes marked *new* are proposed in this run's notes and are not there yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Something is asked of an inquiry that is not recorded | `mgmt.not-found.inquiry-not-found` (*new*) | Nothing is changed | Checks which inquiry is meant, or has the notice recorded |
| A response is to be given and the facts or records it needs have not been supplied | `mgmt.not-ready.inquiry-facts-not-supplied` (*new*) | Nothing is made up to fill the gap (guarantee 2) | Asks the subdomain that knows the subject |
| A response is to be given and the role holder has not decided it | `mgmt.not-ready.inquiry-response-not-decided` (*new*) | Nothing is given to the agency (guarantee 5) | Takes the drafted response to the Compliance officer |
| A response is to be given and it has not passed the check of what leaves the company | `mgmt.not-ready.disclosure-gate-not-passed` | The response does not leave the company | Takes it through the check |
| Someone other than the single point of contact is to answer the agency | `mgmt.not-permitted.agency-contact-outside-compliance` (*new*) | Nothing is given to the agency from elsewhere (guarantee 1) | Passes what they have to Compliance |
| It cannot be told whether a notice is routine or opens an inquiry or audit | `mgmt.undecided.routine-notice-or-inquiry` | The notice is not taken up as an inquiry on an assumption | Stops and raises the open question (entry, open question 1) |
| Facts or records are needed from a subdomain and no agreed link carries them | `mgmt.undecided.inquiry-facts-handover-not-agreed` (*new*) | Nothing is taken over an assumed link | Stops and raises the open question (entry, open question 5) |
| Facts or records about a named person are to reach Compliance | `mgmt.undecided.personal-data-for-an-inquiry` (*new*) | Open | Stops and raises the open question (entry, open question 8) |
| Outside counsel is needed for the inquiry | `mgmt.undecided.inquiry-counsel-instruction` (*new*) | No counsel is instructed from here on an assumption | Stops and raises the open question (entry, open question 2) |
| A penalty or settlement is to be agreed with the agency | `mgmt.undecided.agency-penalty-or-settlement-authority` (*new*) | Nothing is agreed here | Stops and raises the open question (entry, open question 3) |
| The hold is to be released because the inquiry has closed | `mgmt.undecided.legal-hold-release-not-defined` (*new*) | The hold stays in place | Stops and raises the open question (entry, open question 4) |
| The inquiry turns into litigation | `mgmt.undecided.inquiry-turned-litigation` (*new*) | The inquiry stays recorded in Compliance | Stops and raises the open question with Disputes & claims (entry, open question 7) |
| A response depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question |
| It must be known whether Governance's half of the disclosure gate applies to a response | `mgmt.undecided.disclosure-gate-scope` | Open | Stops and raises the open question |

Records management & retention raises its own codes on a legal hold request (`bss.not-ready.legal-hold-scope-not-approved`, `bss.declined.legal-hold-scope-not-accepted` and others in the Business Support Team's `errors.md`); they are not raised here.

## Rules enforced

- `mgmt:catalog/policy/compliance-leads-every-government-inquiry`: guarantees 1, 2 and 4, and the `not-permitted` error.
- `bss:catalog/policy/who-may-request-a-legal-hold`: guarantees 3 and 4 (Compliance is a direct requester; Tax goes through Compliance).
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 4 and its `not-ready` error.
- Guarantee 5 rests on the graph's mode (candidate), not on a catalog rule.
- No external constraint is enforced: no law on a response, a deadline or preservation is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/government-inquiry-response`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Regulatory filings and inspections (`mgmt:capability/regulatory-filings-and-inspections`) | triggers | Government inquiry response | A notice that opens an inquiry or audit is passed on (that contract, guarantee 3; precondition 1 here) |
| Government inquiry response | triggers | Legal hold handling (`bss:capability/legal-hold-handling`) | The legal hold request starts the hold (guarantee 3; that contract, precondition 1; context-map row) |
| Government inquiry response | requires | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | Precondition 4 holds only because the check produced its outcome (stage 5) |
| Government inquiry response | precedes | Legal constraint explanation (`bss:capability/legal-constraint-explanation`) | Order only: gathering at stage 3 before advice at stage 4 |
| Government inquiry response | precedes | Control remediation follow-up (`mgmt:capability/control-remediation-follow-up`) | Order only: responses at stage 5 before carrying out at stage 6 |
| Government inquiry response | precedes | Regulator relationship management (`mgmt:capability/regulator-relationship-management`) | Order only: the inquiry's record goes to the history at stage 7 (guarantee 6) |

Not reported, because the sources do not show it: `requires` edges to Tax assessment handling, Employee record keeping or Records production at stage 3 (precondition 3 rests on what the subject's owner supplies, but for most owners no context-map row carries it, and those capabilities were being written at the same time); any edge with Corporate records keeping (no row carries official mail to Compliance); any edge with Provision and liability accounting or Board reporting (no row).

## Links

- Capability entry: [`../capabilities/government-inquiry-response.md`](../capabilities/government-inquiry-response.md)
- Specification: [`../specifications/government-inquiry-response.feature`](../specifications/government-inquiry-response.feature)
- Rules: [`../policies/compliance-leads-every-government-inquiry.md`](../policies/compliance-leads-every-government-inquiry.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md), [`who-may-request-a-legal-hold`](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md)
- Decisions: Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?" and "Who may request a legal hold?"
- Cross-domain contracts it relies on: none written. The rows "Tax & statutory filings to Compliance" and "Payroll & benefits to Compliance" (facts and records; the need for a legal hold) are owned on the supplying side. The row "Business Support Team, Compliance, Legal hold requests, also on behalf of Tax & statutory filings" has no contract: which side writes it is open (`bss:catalog/contract/legal-hold-handling`, open question 7), and none was written here.

## Open questions

1. The line between routine and inquiry (entry, open question 1): precondition 1 holds only once a notice is known to open an inquiry or audit.
2. Who instructs outside counsel for an inquiry (entry, open question 2). No operation instructs counsel.
3. Who agrees a penalty or settlement with an agency (entry, open question 3). The contract ends at passing the outcome on; it agrees nothing.
4. The release of the hold (entry, open question 4). No operation asks for a release.
5. The hand-overs with no context-map row (entry, open question 5): official mail from Governance; facts and records from Employment & separation, Governance and Privacy & data protection; the records Records production hands over; the outcome to Accounting & financial reporting and to Governance for board reporting.
6. Personal data in facts and records for an inquiry (entry, open question 8).
7. Which side writes the cross-domain contract for the legal hold request row.
8. Whether the disclosure gate applies to every response and how its two halves combine (entry, open question 11).
9. Guarantee 7 has no scenario; guarantee 5 rests on a candidate mode.
