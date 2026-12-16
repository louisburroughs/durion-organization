---
id: mgmt:catalog/contract/government-inquiry-response
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry
  - mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-041)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-01, mgmt4-073)
---

# Government inquiry response: capability contract

Promises the corporation that an inquiry or audit a government agency opens, on any subject, is led in Compliance with one point of contact; that the response states only what the subdomain that knows the subject supplied; that a legal hold is requested directly from Records management & retention, also for Tax & statutory filings; and that nothing goes to the agency except by a role holder's decision. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The notice that opens an inquiry or audit | What the agency has opened, on which subject, and what it asks for | Regulators & government agencies (external party, through Compliance's anti-corruption layer); passed on inside Compliance by `mgmt:capability/regulatory-filings-and-inspections`. *Proposed:* Open: how official mail received in Governance reaches Compliance (no context-map row) | Open: depends on the notice | always |
| Facts and records for a government inquiry | What the subdomain that knows the subject supplies | Tax & statutory filings; Payroll & benefits (context-map rows). *Proposed:* Open, no row: Employment & separation, Governance, Privacy & data protection (Business Support) | *Proposed:* Open: yes where the subject is a person's employment, pay or data (entry, open question 8); the record stays with the subdomain that holds it | to prepare a response |
| The facts for an authority's later inquiry into a breach | What Privacy & data protection knows of the breach and the notice it gave; the notice itself went from Privacy & data protection on the Data protection authorities row | Privacy & data protection (Business Support; `bss:capability/breach-notification`, guarantee 8; steward survey, Business Support, Data Management & Security 7). Open: no context-map row | Open (as that contract's output) | when a data protection authority follows a breach notice with an inquiry |
| A securities regulator's inquiry on an offering filing or periodic disclosure | That the securities regulator has raised an inquiry on a filing or disclosure that New or Existing investor relations submitted; Compliance takes it over and those subdomains supply the facts | New investor relations; Existing investor relations (context-map rows New and Existing investor relations / Compliance, "regulator inquiries handed over"; steward survey Finance & Investor Relations 14) | no | when the securities regulator raises an inquiry |
| A regulator inquiry on a financing | That a regulator has raised an inquiry on a financing; Compliance leads it and Capital planning supplies facts and records | Capital planning (context-map row "A regulator inquiry on a financing"; open point 5, 9 December 2026) | *Proposed:* Open | when a regulator raises an inquiry on a financing |
| *Proposed.* The records handed over | The company records the inquiry calls for, as produced | Records management & retention (Business Support; `bss:capability/records-production`). Open: no context-map row | Open: depends on the records | when records are called for |
| The need for a legal hold | That a tax matter makes it necessary to preserve records | Tax & statutory filings (context-map row "The need for a legal hold") | no | when Tax & statutory filings needs a hold |
| The Compliance officer's judgement on implication | Whether Accounting & financial reporting may be implicated, recorded in the hold request; if it cannot be ruled out the Records manager places the hold, otherwise the Financial controller approves and places it (fourth open register, R-01, mgmt4-073; R-27) | Compliance officer | no | for a hold on finance records |
| Advice on the legal position | The legal constraints that apply to the response | Regulatory & compliance advisory (Business Support; `bss:capability/legal-constraint-explanation`); outside counsel, instructed for the inquiry in Disputes & claims (`mgmt:capability/outside-counsel-instruction`; steward survey Risk & Compliance 14) | no | *Proposed:* Open |
| The privacy review | That the Privacy officer has reviewed records found to hold personal data before they go to Compliance | Privacy & data protection (Business Support; steward survey Risk & Compliance 11; context-map row "Privacy review when personal data is found in an inquiry") | no | only when personal data is found in the records |
| A penalty or settlement decision | That a penalty or settlement with the agency has been decided in Disputes & claims, within delegated limits, by the CEO above a limit, or by the board for a material matter, and signed in Governance | Disputes & claims (`mgmt:capability/dispute-settlement-and-resolution`; same domain; steward survey Risk & Compliance 13) | no | when the outcome is a penalty or settlement |
| That the response has passed the check of what leaves the company | The outcome of Compliance's half of the disclosure gate | Compliance (`mgmt:capability/outbound-disclosure-compliance-check`). Open: whether Governance's half applies | no | before a response is given |
| The decision that a response is given | That the accountable role holder has decided the response goes to the agency | Compliance officer | no | before a response is given |
| *Proposed.* The outcome of the inquiry | What the agency concluded or required | Regulators & government agencies (external party) | Open | to close |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The record of the inquiry | That an inquiry is open, its subject, the agency, what was asked and answered, and its outcome | Held in Compliance; the history of dealings goes to `mgmt:capability/regulator-relationship-management` | Open: no more about a person than the notice requires |
| The legal hold request | That the inquiry needs records preserved, and which; a widening of the hold while facts are gathered; the request to release it at closure | Records management & retention (Business Support; context-map row "Legal hold requests, also on behalf of Tax & statutory filings"; steward survey Risk & Compliance 10) | Open: yes where it names a person whose records are to be preserved |
| The request for outside counsel | That the inquiry needs outside counsel, which Disputes & claims instructs while Compliance leads the inquiry | Disputes & claims (`mgmt:capability/outside-counsel-instruction`; same domain; steward survey Risk & Compliance 14) | no |
| The request for facts and records | What the subject's owner is asked to supply | The subdomain that knows the subject | Open |
| The response | What the corporation states and hands to the agency | Regulators & government agencies (external party, through Compliance's anti-corruption layer) | Open: depends on what the agency asks |
| The outcome, for carrying out | The findings or requirements to be fixed, recorded and reported | Compliance (`mgmt:capability/control-remediation-follow-up`); Enterprise risk (`mgmt:capability/enterprise-risk-register`). *Proposed:* Open, no context-map row: Accounting & financial reporting (provisions), Governance (board reporting) | no |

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
5. Nothing is given to the agency until the accountable role holder has decided it; a drafted response gives nothing ("A response goes to the agency only from the single point of contact").
6. Every response given is recorded with the inquiry, and the inquiry's record goes to the history of dealings with the regulator (same scenario, last Then; `mgmt:journey/government-inquiry-response`, stage 7).
7. No records are preserved, kept or produced here: they stay with the subdomain that holds them and with Records management & retention. No scenario; it follows from the entry, "Where it sits".
8. Compliance may widen a hold it requested while facts are gathered, and requests the release of every hold it requested when the inquiry closes ("A legal hold is widened while gathering and released at closure"; steward survey Risk & Compliance 10).
9. Records reach Compliance for an inquiry after a privacy review only when personal data is found in them; records with none go without waiting for one ("Records go to Compliance with a privacy review only when personal data is found"; steward survey Risk & Compliance 11).
10. Outside counsel for an inquiry is instructed in Disputes & claims, through Corporate purchasing; Compliance still leads the inquiry and stays the single point of contact ("Outside counsel for an inquiry is instructed in Disputes & claims"; steward survey Risk & Compliance 14).
11. No penalty or settlement is agreed with the agency here: it is decided in Disputes & claims within delegated limits, by the CEO above a limit once Governance lists it, or by the board for a material matter, and signed in Governance; Compliance carries out the outcome once decided ("A penalty or settlement with the agency is decided in Disputes & claims, not here"; steward survey Risk & Compliance 13).
12. An AI agent that searches a restricted repository for the inquiry does so only on a time-limited grant recorded on its own identity, with a person accountable for its use (steward survey Risk & Compliance 11). No scenario here: the grant is given under Business Support's identity and access rules.
13. The tax assessment journey is a concrete case of this one: a tax authority's assessment, enquiry or audit is led here as any other inquiry (steward survey Risk & Compliance 10).
14. Compliance asks Records management & retention to lift only a hold Compliance itself requested, through this capability; a hold placed at another requester's request (Disputes & claims, Legal) is never lifted at Compliance's request (steward survey, Business Support, Data Management & Security 13). No scenario of its own.
15. A data protection authority's later inquiry into a breach, and a securities regulator's inquiry on an offering filing or periodic disclosure, are led here as any other inquiry; Privacy & data protection, and New or Existing investor relations, supply the facts and are not the contact (steward survey, Business Support, Data Management & Security 7; steward survey Finance & Investor Relations 14). No scenario of its own.

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md). Codes marked *new* are proposed in this run's notes and are not there yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Something is asked of an inquiry that is not recorded | `mgmt.not-found.inquiry-not-found` (*new*) | Nothing is changed | Checks which inquiry is meant, or has the notice recorded |
| A response is to be given and the facts or records it needs have not been supplied | `mgmt.not-ready.inquiry-facts-not-supplied` (*new*) | Nothing is made up to fill the gap (guarantee 2) | Asks the subdomain that knows the subject |
| A response is to be given and the role holder has not decided it | `mgmt.not-ready.inquiry-response-not-decided` (*new*) | Nothing is given to the agency (guarantee 5) | Takes the drafted response to the Compliance officer |
| A response is to be given and it has not passed the check of what leaves the company | `mgmt.not-ready.disclosure-gate-not-passed` | The response does not leave the company | Takes it through the check |
| Someone other than the single point of contact is to answer the agency | `mgmt.not-permitted.agency-contact-outside-compliance` (*new*) | Nothing is given to the agency from elsewhere (guarantee 1) | Passes what they have to Compliance |
| *Proposed.* It cannot be told whether a notice is routine or opens an inquiry or audit | `mgmt.undecided.routine-notice-or-inquiry` | The notice is not taken up as an inquiry on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Facts or records are needed from a subdomain and no agreed link carries them | `mgmt.undecided.inquiry-facts-handover-not-agreed` (*new*) | Nothing is taken over an assumed link | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The inquiry turns into litigation | `mgmt.undecided.inquiry-turned-litigation` (*new*) | The inquiry stays recorded in Compliance | Stops and raises the open question with Disputes & claims (entry, open question 7) |
| *Proposed.* A response depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question |
| *Proposed.* It must be known whether Governance's half of the disclosure gate applies to a response | `mgmt.undecided.disclosure-gate-scope` | Open | Stops and raises the open question |

Records management & retention raises its own codes on a legal hold request (`bss.not-ready.legal-hold-scope-not-approved`, `bss.declined.legal-hold-scope-not-accepted` and others in the Business Support Team's `errors.md`); they are not raised here.

## Rules enforced

- `mgmt:catalog/policy/compliance-leads-every-government-inquiry`: guarantees 1, 2 and 4, and the `not-permitted` error.
- `bss:catalog/policy/who-may-request-a-legal-hold`: guarantees 3 and 4 (Compliance is a direct requester; Tax goes through Compliance).
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 4 and its `not-ready` error.
- Guarantee 5 rests on the decided scenario "A response goes to the agency only from the single point of contact", not on a catalog rule.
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
- Cross-domain contracts it relies on: [`tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry`](tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry.md) and [`tax-statutory-filings-to-compliance-the-need-for-a-legal-hold`](tax-statutory-filings-to-compliance-the-need-for-a-legal-hold.md) (Tax & statutory filings). The row "Payroll & benefits to Compliance" (facts and records) is owned on the supplying side and has no contract yet. The row "Business Support Team, Compliance, Legal hold requests, also on behalf of Tax & statutory filings" has no contract: which side writes it is open (`bss:catalog/contract/legal-hold-handling`, open question 7), and none was written here.

## Open questions

1. The line between routine and inquiry (entry, open question 1): precondition 1 holds only once a notice is known to open an inquiry or audit. Decided for tax (steward survey Risk & Compliance 10): routine questions on a filed return stay in Tax & statutory filings; an assessment, enquiry or audit is led here.
2. *Decided (steward survey Risk & Compliance 14):* Disputes & claims instructs outside counsel for an inquiry (guarantee 10). The operation `request-inquiry-counsel` asks for counsel (open register, mgmt-041).
3. *Decided (steward survey Risk & Compliance 13):* a penalty or settlement is decided in Disputes & claims, not here (guarantee 11). No operation here takes in that decision yet.
4. *Decided (steward survey Risk & Compliance 10):* Compliance requests the release at closure, and may widen a hold while gathering (guarantee 8). The operations `request-legal-hold-widening` and `request-legal-hold-release` widen and release a hold (open register, mgmt-041). The codes this contract used for these four undecided points are no longer raised; refusals for them have no codes yet (steward-survey knock-on notes).
5. The hand-overs with no context-map row (entry, open question 5): official mail from Governance; facts and records from Employment & separation, Governance and Privacy & data protection; the records Records production hands over; the outcome to Accounting & financial reporting and to Governance for board reporting.
6. Personal data in facts and records for an inquiry (entry, open question 8). *Decided (steward survey Risk & Compliance 11):* a privacy review only when personal data is found (guarantee 9).
7. Which side writes the cross-domain contract for the legal hold request row.
8. Whether the disclosure gate applies to every response and how its two halves combine (entry, open question 11).
9. Guarantee 7 has no scenario.
