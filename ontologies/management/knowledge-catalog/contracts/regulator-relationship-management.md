---
id: mgmt:catalog/contract/regulator-relationship-management
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/regulator-relationship-management
graph_nodes: [mgmt:capability/regulator-relationship-management]
sources:
  - mgmt:catalog/capability/regulator-relationship-management
  - mgmt:catalog/specification/regulator-relationship-management
  - mgmt:catalog/contract/regulatory-filings-and-inspections
  - mgmt:catalog/contract/government-inquiry-response
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
---

# Regulator relationship management: capability contract

Promises Compliance, and the capabilities that have dealings with a regulator or government agency, one history of those dealings per regulator, kept from what they pass on and reviewed afterwards by the Compliance officer. It conducts no dealing and sends nothing to a regulator. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The record of a filing, a notice or an inspection | What was filed, received or inspected, with which regulator and when | Compliance (`mgmt:capability/regulatory-filings-and-inspections`, Outputs) | no | when such a dealing took place |
| The record of an inquiry | That an inquiry or audit was opened, answered or closed, with which agency, and its outcome | Compliance (`mgmt:capability/government-inquiry-response`, Outputs) | Open: no more about a person than that record holds | when such a dealing took place |
| Dealings had outside Compliance | Dealings with tax authorities, securities regulators or data protection authorities | Open: Tax & statutory filings (graph: "sharing of its dealings with tax authorities"); no context-map row carries any of them (entry, open question 2) | Open | Open |
| The regulator's contacts | Who the corporation deals with at the regulator or agency | Open: learned in the dealings; what is kept is not recorded (entry, open question 4) | yes: a contact person's identity and contact details; held in Compliance | Open |
| The review | That the Compliance officer has reviewed an entry | Compliance officer | no | afterwards |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The regulators and agencies the corporation deals with | Which they are, and on which subjects | Compliance. Open: who else may read (entry, open question 5) | no |
| The history of dealings with a regulator | The dealings recorded, in order, each reviewed or not yet reviewed | Compliance (`mgmt:capability/obligations-register-publication` uses it when an obligation is identified, `mgmt:journey/obligation-adoption`, stage 1) | Open, as the inputs |
| Entries awaiting review | What was recorded and not yet reviewed | Compliance officer | no |

## Preconditions

1. A dealing with a regulator or government agency has taken place and its record has been passed on, and the record says which regulator and which capability had the dealing (scenarios "The outcome of an inquiry is recorded in the history of dealings with the agency" and "A filing or an inspection is recorded in the history of dealings with the regulator").

## Guarantees

1. A dealing passed on is recorded in the history of dealings with that regulator or agency, as it was passed on (first and second scenarios).
2. A regulator or agency not yet recorded is added to those the corporation deals with when its first dealing is recorded ("A regulator the corporation has not dealt with before is added to those it deals with").
3. What was recorded is reviewed afterwards by the Compliance officer, and the history shows which entries have been reviewed ("What was recorded is reviewed afterwards by the Compliance officer"; rests on the capability's candidate mode).
4. No dealing is conducted here: nothing is filed, hosted, answered or sent to a regulator from the history, and the one who brings such a matter is told which capability has it ("The history conducts no dealing"; graph description).
5. Nothing is recorded that no capability passed on: the history holds no dealing on an assumption. No scenario; it follows from precondition 1.

## Error behaviour

All codes are *new*, proposed in this run's notes and not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A record is passed on that does not say which regulator, or which capability had the dealing | `mgmt.not-ready.regulator-dealing-source-not-stated` | Nothing is recorded (guarantee 5). *Proposed shape:* no scenario covers it | States them and passes the record on again |
| A history is asked for and the regulator or agency is not recorded | `mgmt.not-found.regulator-not-recorded` | The absence is not a statement that the corporation has no dealings with it | Checks which regulator is meant, or asks the subdomain that deals with it |
| A matter still to be filed, hosted or answered is brought here | `mgmt.declined.regulator-dealing-not-conducted-here` | Nothing is sent to a regulator (guarantee 4) | Takes it to Regulatory filings and inspections or Government inquiry response |
| A dealing had outside Compliance is to be recorded and no agreed link carries it | `mgmt.undecided.regulator-dealings-link-not-agreed` | Nothing is recorded over an assumed link | Stops and raises the open question (entry, open question 2) |
| Something is to be delivered to a regulator from here | `mgmt.declined.regulator-dealing-not-conducted-here` | Nothing is delivered (guarantee 4; steward survey Risk & Compliance 10) | Takes it to Regulatory filings and inspections or Government inquiry response |
| It must be known what the review afterwards tests, or what happens to an entry found wrong | `mgmt.undecided.regulator-history-review-not-defined` | The entry stands as recorded and shows as not reviewed | Stops and raises the open question (entry, open question 3) |
| A fact about a contact person is to be kept and no rule says what may be kept | `mgmt.undecided.regulator-contact-details-kept` | Open | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- No policy or invariant of its own: none is recorded for how the history is kept.
- `mgmt:catalog/policy/compliance-leads-every-government-inquiry`: the record of an inquiry comes from Compliance (Inputs).
- Guarantee 3 rests on the graph's mode (candidate), not on a catalog rule.

## Related capabilities

Edges inside `mgmt:journey/government-inquiry-response`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Government inquiry response (`mgmt:capability/government-inquiry-response`) | precedes | Regulator relationship management | Order only: the inquiry's record is passed on at stage 7 (that contract, guarantee 6). Reported once, in that contract |
| Regulator relationship management | parallel_with | Board reporting (`mgmt:capability/board-reporting`) | Both are used at stage 7; no source orders them |
| Regulator relationship management | parallel_with | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Both are used at stage 7; no source orders them |

## Links

- Capability entry: [`../capabilities/regulator-relationship-management.md`](../capabilities/regulator-relationship-management.md)
- Specification: [`../specifications/regulator-relationship-management.feature`](../specifications/regulator-relationship-management.feature)
- Rules: [`../policies/compliance-leads-every-government-inquiry.md`](../policies/compliance-leads-every-government-inquiry.md)
- Decisions: steward survey Risk & Compliance 10 (`ontologies/management/domain-models/decisions-steward-survey.md`): the record only.
- Cross-domain contracts it relies on: none. The dealings it records in this journey come from capabilities in the same subdomain; regulators and government agencies are an external party, not a domain.

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 10):* nothing is delivered to a regulator from here; this capability keeps the record only, and routine filings and health and safety reports go through Regulatory filings and inspections. Such a call is declined (`mgmt.declined.regulator-dealing-not-conducted-here`).
2. How dealings had outside Compliance reach the history (entry, open question 2).
3. What the review afterwards tests and the limits the AI works within (entry, open question 3).
4. What is kept about a contact person (entry, open question 4). The contacts input stays open, and no operation records a contact's details until it is decided.
5. Who may read the history (entry, open question 5).
6. Guarantee 5 has no scenario; guarantee 3 rests on a candidate mode.
