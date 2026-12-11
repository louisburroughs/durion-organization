---
id: mgmt:catalog/capability/regulator-relationship-management
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/regulator-relationship-management]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance)
  - "ontologies/management/domain-models/context-map.md (section 3, External parties: Regulators & government agencies and Compliance; Tax authorities and Tax & statutory filings)"
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/government-inquiry-response, stage 7; mgmt:journey/regulatory-filing, stage 5; mgmt:journey/regulatory-inspection, stage 6)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, basis proposal; roles and journeys; none agreed)
  - mgmt:catalog/contract/regulatory-filings-and-inspections
  - mgmt:catalog/contract/government-inquiry-response
---

# Regulator relationship management

Keeps track of which regulators and government agencies the corporation deals with, who its contacts are and the history of its dealings with each, beyond single filings, inspections and inquiries.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph marks the capability as a proposal of the domain agent (`basis: proposal`), not as something the domain map names. The dealings themselves are had elsewhere: a routine filing, inspection or notice in `mgmt:capability/regulatory-filings-and-inspections`, an inquiry or audit in `mgmt:capability/government-inquiry-response`, both in this subdomain. Dealings with tax authorities are had in Tax & statutory filings and dealings with securities regulators in New investor relations and Existing investor relations (context map, section 3).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: Trade compliance officer (`mgmt:role/trade-compliance-officer`), "dealings with sanctions and export-control authorities".

## How it is done

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: as described this is keeping a record of regulators, contacts and dealings, which AI can maintain with later review.

## Starts when

A dealing with a regulator or government agency has taken place and is to be recorded: a filing submitted, an inspection closed, an inquiry answered or closed (`mgmt:journey/regulatory-filing`, stage 5; `mgmt:journey/regulatory-inspection`, stage 6; `mgmt:journey/government-inquiry-response`, stage 7).

## Ends when

The dealing is in the history of dealings with that regulator, and the Compliance officer has reviewed what was recorded (graph, mode; candidate).

## Exceptions

Settled by the sources:

- A filing, an inspection or an inquiry is not conducted here: this capability keeps the history "beyond single filings, inspections and inquiries" (graph description).
- What is recorded is reviewed afterwards by a role holder, not approved beforehand (graph, mode; candidate).

Not settled; each is an open question:

- How Tax & statutory filings shares its dealings with tax authorities (the graph names the sharing; no context-map row carries it).
- Whether anything is delivered to a regulator from here: `mgmt:journey/emergency-communications`, stage 5, and a Business Support breach-notification journey use the capability in stages named "Delivery".
- What the review afterwards tests, and what happens to an entry found wrong.
- What is kept about a contact at a regulator, who is a person.

## Rules it depends on

- [Compliance leads every government inquiry or audit as the single point of contact](../policies/compliance-leads-every-government-inquiry.md) (Management Team, draft): an inquiry's record comes from Compliance.
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): `mgmt:journey/obligation-adoption`, stage 1, uses the history when an obligation is identified.
- No rule in a domain map, a decision or the operating model states how the history is kept. No external constraint is linked, and no law is stated here.

## Used by

- `mgmt:journey/government-inquiry-response`, stage 7, "Report of the outcome and release of the hold".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/regulatory-filing` (stage 5), `mgmt:journey/regulatory-inspection` (6), `mgmt:journey/obligation-adoption` (1), `mgmt:journey/emergency-communications` (5), and a Business Support journey on breach notification (5).

## Specification

[`../specifications/regulator-relationship-management.feature`](../specifications/regulator-relationship-management.feature)

## Contract

[`../contracts/regulator-relationship-management.md`](../contracts/regulator-relationship-management.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 10):* the capability keeps the record only and delivers nothing to a regulator. The "Delivery" stages of emergency communications and breach notification that use it are to be served by another capability (steward-survey knock-on notes).
2. How dealings had outside Compliance reach the history: Tax & statutory filings (tax authorities), New and Existing investor relations (securities regulators), Business Support's Privacy & data protection (data protection authorities). No context-map row carries any of them.
3. What the review afterwards tests, how soon it happens, and what happens to an entry found wrong. The limits the AI works within are not set.
4. What is kept about a regulator's contact person, and under which retention and privacy rule. Needs a privacy requirement from `bss-data-management-security`.
5. Who may read the history. The journeys name the Compliance officer only; the graph adds the Trade compliance officer.
6. Whether the capability stands at all: its basis is a proposal, and the record could be part of the two capabilities that have the dealings.
7. Stage 7 of the inquiry journey is named for the release of the hold, which no capability covers (journey gap); nothing here releases a hold.
