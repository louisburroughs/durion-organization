---
id: mgmt:catalog/contract/periodic-regulatory-disclosure
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/periodic-regulatory-disclosure
graph_nodes: [mgmt:capability/periodic-regulatory-disclosure]
sources:
  - mgmt:catalog/capability/periodic-regulatory-disclosure
  - mgmt:catalog/specification/periodic-regulatory-disclosure
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy
  - mgmt:catalog/contract/offering-filings
  - mgmt:catalog/contract/investor-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-040)
---

# Periodic regulatory disclosure: capability contract

Promises the corporation that a periodic disclosure prepared by the outside securities service reaches the securities regulators only after the accountable role holder has reviewed and approved it and it has passed the disclosure gate, and that its financial content is what Accounting & financial reporting supplied. The outside service prepares; this contract describes the hand-over to it, what comes back and Durion's part. Written for `mgmt:journey/investor-reporting-cycle`, stage 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* That a periodic disclosure is due | Which disclosure, to which regulator, by when | Open: no obligation is published and no row carries securities rules to Existing investor relations (entry, open question 1) | no | always |
| The disclosure policy | What may be said outside the company (context map: "Disclosure policy") | Governance (cross-domain contract `governance-to-existing-investor-relations-disclosure-policy`) | no | always |
| Financial content | The financial content of the disclosure (graph, Financial controller's contribution; context map: "Financial statements") | Accounting & financial reporting (same domain); Financial controller. Open: whether it is the approved statements (entry, open question 6) | no | when a disclosure needs it |
| *Proposed.* What is disclosed about investors | Facts about the company's investors (graph description) | Existing investor relations (the investor record) | yes: identity and holdings of investors who are individuals; held in Existing investor relations. Open: what a disclosure holds (entry, open question 5) | Open |
| The prepared disclosure | What the outside securities service hands back | Outside securities service (third-party expert service). *Proposed:* Open: how it is engaged (entry, open question 3) | Open | always |
| The approval or the decline of the disclosure | The accountable role holder's decision | Investor relations officer | no | always, before a disclosure is submitted |
| That the disclosure is cleared for release | That it has passed the disclosure gate | Governance and Compliance (context map, section 3). *Proposed:* Open: by which link | no | always, before a disclosure is submitted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to prepare a disclosure | What is to be disclosed and the information for it | Outside securities service (third-party expert service) | Open (entry, open question 5) |
| The prepared disclosure, for approval | The disclosure as handed back | Investor relations officer | Open |
| The periodic disclosure submitted | The approved disclosure (context map: "Periodic disclosures") | Securities regulators (external party, through an anti-corruption layer), submitted by Existing investor relations (Finance & Investor Relations 14) | Open |
| *Proposed.* That the prepared disclosure does not stand | That it was declined | Existing investor relations | no |
| A regulator inquiry | Any inquiry from the regulator about a disclosure, passed on unanswered (Finance & Investor Relations 14) | Compliance (Risk & Compliance) | Open |

## Preconditions

1. A periodic disclosure to the securities regulators is due ("A periodic disclosure is submitted to the securities regulators once the Investor relations officer has approved it", first Given). Open: nothing records which disclosures are due (entry, open question 1).
2. For instructing the outside service with financial content: Accounting & financial reporting has supplied it ("The financial content of a disclosure comes from Accounting & financial reporting").
3. For submitting: the outside service has handed back a prepared disclosure and the accountable role holder has approved it (first scenario, second Given and When; "A prepared disclosure is not submitted until it is approved").
4. For submitting: the disclosure has passed the disclosure gate (first scenario, third Given; "A disclosure that has not passed the disclosure gate is not submitted"; disclosure gate policy, points 2 and 3).

## Guarantees

1. An approved periodic disclosure that has passed the disclosure gate is submitted to the securities regulators ("A periodic disclosure is submitted to the securities regulators once the Investor relations officer has approved it").
2. *Proposed.* A disclosure is never submitted until the accountable role holder has reviewed and approved it; a prepared disclosure submits nothing by itself ("A prepared disclosure is not submitted until it is approved"; rests on the capability's candidate mode).
3. A disclosure that has not passed the disclosure gate is not submitted ("A disclosure that has not passed the disclosure gate is not submitted").
4. The financial content handed to the outside service is what Accounting & financial reporting supplied, and no financial figure is made up ("The financial content of a disclosure comes from Accounting & financial reporting").
5. *Proposed.* A declined disclosure does not stand and nothing is submitted ("A declined disclosure does not stand").
6. *Proposed.* Nothing here states what the law requires of a periodic disclosure: the judgement is the outside service's, and no duty is assumed where none is recorded (entry, Exceptions and open question 1; no scenario).
7. *Proposed.* Preparing and submitting a disclosure changes neither the books nor the investor record (no scenario; mirrors investor reporting contract, guarantee 5).
8. Existing investor relations submits the disclosure itself, after outside counsel prepares it and the compliance gate clears it; it answers no regulator inquiry, which Compliance takes over ("A regulator inquiry about a disclosure goes to Compliance"; Finance & Investor Relations 14).

## Error behaviour

All codes are in `errors.md`. No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* It must be settled whether a periodic disclosure is due, which, to which regulator or by when | `mgmt.undecided.periodic-disclosure-requirements` | Nothing is disclosed or left undisclosed on an assumption (guarantee 6) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The outside securities service is to be instructed and nothing records how it is engaged | `mgmt.undecided.securities-service-engagement-for-disclosure` | Nothing is handed over on an unrecorded link | Stops and raises the open question (entry, open question 3) |
| The financial content a disclosure needs has not been supplied | `mgmt.not-ready.disclosure-financial-content-not-supplied` | Nothing is handed over with a figure made up (guarantee 4) | Asks Accounting & financial reporting, then starts again |
| *Proposed.* The outside service has not handed back the prepared disclosure | `mgmt.provider-unavailable.periodic-disclosure-not-prepared` | Nothing is submitted. Open: what follows when a date is at risk | Asks the service again; Open |
| *Proposed.* A disclosure is to be submitted and it is not approved | `mgmt.not-ready.periodic-disclosure-not-approved` | Nothing is submitted (guarantee 2) | Takes the prepared disclosure to approval |
| *Proposed.* The accountable role holder declines the disclosure | `mgmt.declined.periodic-disclosure-not-approved` | The prepared disclosure does not stand (guarantee 5) | Instructs the outside service again |
| *Proposed.* A disclosure is asked about, approved, declined or submitted and none exists for the date | `mgmt.not-found.periodic-disclosure-not-found` | Nothing is returned or changed | Starts with the instruction |
| A disclosure is to be submitted and has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing is submitted (guarantee 3) | Takes it through the disclosure gate |
| *Proposed.* A signature for the company is needed and nothing records who signs | `mgmt.undecided.periodic-disclosure-signatory` | Nothing is signed or submitted on an assumed authority | Stops and raises the open question (entry, open question 4) |
| The regulator questions or does not accept the disclosure | `mgmt.not-permitted.regulator-inquiry-answered-outside-compliance` | Nothing is answered here (guarantee 8) | Passes the inquiry to Compliance, which takes it over |
| *Proposed.* The figures are for a period that is not closed | `mgmt.undecided.open-period-figures-in-periodic-disclosure` | Open: no rule says whether they may be disclosed | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The disclosure depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 4 and guarantee 3.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1 (a disclosure that binds the corporation would be published in the obligations register; none is).
- Management domain map, Decisions from review, legal advice from a third-party expert service (no catalog entry): guarantees 2 and 6.
- Management context map, Accounting & financial reporting to Existing investor relations ("Financial statements"; no catalog entry): precondition 2 and guarantee 4.
- *Proposed.* The capability's candidate mode: guarantees 2 and 5. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Reporting to investors and shareholders* (`mgmt:journey/investor-reporting-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Periodic regulatory disclosure | requires | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | Precondition 4 holds only because the disclosure was cleared against obligations, Compliance's half of the gate (stage 4) |
| Periodic regulatory disclosure | requires | Disclosure policy (`mgmt:capability/disclosure-policy`) | Precondition 4 needs Governance's half of the gate and the policy itself (stage 4; context map, Governance to Existing investor relations) |
| Periodic regulatory disclosure | parallel_with | Investor reporting (`mgmt:capability/investor-reporting`) | Both are in stage 5; no source says the delivery of the report waits for the disclosure or the other way round |
| Financial statement preparation (`mgmt:capability/financial-statement-preparation`) | precedes | Periodic regulatory disclosure | Order only: stage 1 before stage 5. Not `requires`: no source says the financial content is the statements (entry, open question 6) |
| Periodic regulatory disclosure | precedes | Investor feedback handling (`mgmt:capability/investor-feedback-handling`) | Order only: stage 5 before stage 6 |

## Links

- Capability entry: [`../capabilities/periodic-regulatory-disclosure.md`](../capabilities/periodic-regulatory-disclosure.md)
- Specification: [`../specifications/periodic-regulatory-disclosure.feature`](../specifications/periodic-regulatory-disclosure.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Does the Management Team get its legal advice in-house or from an outside expert service?"; "How is a capability's degree of automation recorded?"
- Cross-domain contracts it relies on: [`governance-to-existing-investor-relations-disclosure-policy`](governance-to-existing-investor-relations-disclosure-policy.md) (owned in Governance). Securities regulators are an external party. No row links an outside expert to Existing investor relations, and none carries securities rules from Compliance to it.

## Open questions

1. Precondition 1 has no content: no source states that any periodic disclosure is due (entry, open question 1). `mgmt.undecided.periodic-disclosure-requirements` marks it.
2. Settled: Existing investor relations submits, after outside counsel prepares and the compliance gate clears; Compliance answers the regulator (Finance & Investor Relations 14). Which disclosures are due stays parked as policy content (survey, Parked).
3. How the outside securities service is engaged (entry, open question 3).
4. Who signs, and whether anyone beyond the accountable role holder approves (entry, open question 4). No operation records a signature.
5. The personal-data cells marked Open follow from entry open question 5.
6. Whether the financial content is the approved statements, and open-period figures (entry, open question 6).
7. Guarantees 6 and 7 have no scenario; guarantees 2 and 5 rest on a candidate mode.
8. How the disclosure reaches the two halves of the gate: no context-map row carries material from Existing investor relations to Compliance for the check, or the outcome back.
