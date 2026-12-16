---
id: mgmt:catalog/contract/regulatory-filings-and-inspections
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/regulatory-filings-and-inspections
graph_nodes: [mgmt:capability/regulatory-filings-and-inspections]
sources:
  - mgmt:catalog/capability/regulatory-filings-and-inspections
  - mgmt:catalog/specification/regulatory-filings-and-inspections
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
---

# Regulatory filings and inspections: capability contract

Promises the corporation that a routine compliance filing is submitted only with content its owning subdomains supplied and only once a role holder has approved it, that a routine inspection's findings are passed on for follow-up, and that a notice opening an inquiry or audit is passed to the government inquiry response and not answered here. It makes no tax, statutory financial or offering filing, and it states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The filing that falls due | Which routine compliance filing or notice is due, to which regulator and when | Compliance (the published version of the obligations register, `mgmt:capability/obligations-register-publication`) | no | for a filing |
| The content of the filing | The facts the filing states | The subdomain that holds them. `mgmt:journey/regulatory-filing`, stage 2, names Organizational well-being (health and safety), Employment & separation (employee records) and Governance (corporate records). *Proposed:* Open: only the first has a context-map row | *Proposed:* Open: employee records are named (entry, open question 8) | for a filing |
| That the filing has passed the disclosure gate | The outcome of both halves of the gate | Compliance (`mgmt:capability/outbound-disclosure-compliance-check`); Governance (`mgmt:capability/disclosure-policy`). One decision, given in Disclosure policy (steward survey Strategy & Governance 10) | no | *Proposed:* for a filing, before it is submitted (the gate's scope is open; open question 6) |
| A notice or the announcement of an inspection | What a regulator or government agency has sent or announced | Regulators & government agencies (external party, through Compliance's anti-corruption layer). *Proposed:* Open: how official mail received in Governance reaches Compliance | Open: depends on the notice | for an inspection or a notice |
| The approval | That the accountable role holder has approved the whole filing (one approval, health and safety reports included), the triage of a notice, or the record of an inspection | Compliance officer | no | always |
| A health and safety report due | The report the obligations require, drawn from day-to-day records, identifying no person | Compliance (`mgmt:capability/health-and-safety-obligation-tracking`; same domain), from Organizational well-being (context-map row "Compliance to Organizational well-being, Health and safety obligations; reporting back") | no: named records stay inside Human Resources (steward survey Risk & Compliance 7) | when a health and safety report falls due |
| *Proposed.* The signature | That an authorized signatory has signed the filing | Open: who signs is not recorded (entry, open question 3) | yes: the signatory's identity; the list is held in Governance | when a filing must be signed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared filing, for approval | The filing as drafted; never the filing as submitted | Compliance officer | Open, as the content |
| The filing as submitted | The routine compliance filing or notice | Regulators & government agencies (external party, through Compliance's anti-corruption layer) | Open, as the content |
| The record of the filing, the notice or the inspection | What was filed, received or inspected, and when | Compliance (`mgmt:capability/regulator-relationship-management`, the history of dealings with the regulator) | no |
| A notice that opens an inquiry or audit | The notice, passed on | Compliance (`mgmt:capability/government-inquiry-response`) | Open: depends on the notice |
| The findings of an inspection | What the regulator found | Compliance (`mgmt:capability/control-remediation-follow-up`) | no |

## Preconditions

1. A routine compliance filing or notice falls due under a published obligation, or a regulator or government agency has announced an inspection or sent a notice (entry, "Starts when"; scenarios "A routine compliance filing that falls due is submitted and recorded" and "The findings of a routine inspection are passed on for follow-up").
2. For a filing: the subdomains that hold its content have supplied it (first scenario, second Given; `mgmt:journey/regulatory-filing`, stage 2).
3. For a filing: it has passed the disclosure gate (first scenario, third Given; disclosure-gate policy, point 2; `mgmt:capability/outbound-disclosure-compliance-check` and `mgmt:capability/disclosure-policy`).

## Guarantees

1. A routine compliance filing that falls due is submitted with the content its owning subdomains supplied ("A routine compliance filing that falls due is submitted and recorded"). The journey's outcome adds "on time"; no rule says what follows when it is not (open question 4).
2. Nothing is submitted to a regulator or government agency until the accountable role holder has approved it; a prepared filing submits nothing ("Nothing is submitted until a role holder has approved it").
3. A notice that opens an inquiry or audit is passed to the government inquiry response and is not answered here ("A notice that opens an inquiry or audit is passed to the government inquiry response"; Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?").
4. No tax return, statutory financial filing or offering filing is prepared or submitted here; *Proposed:* the one who brought it is told which subdomain keeps it ("Tax, statutory financial and offering filings are not made here").
5. The findings of a routine inspection are passed on for control remediation follow-up ("The findings of a routine inspection are passed on for follow-up").
6. Every filing submitted, notice received and inspection held is recorded in the history of dealings with the regulator (first and last scenarios, last Then).
7. *Proposed.* No content is made up to complete a filing: what an owning subdomain has not supplied is not stated. No scenario; it follows from precondition 2.
8. Every routine compliance filing, a health and safety report included, is submitted to the authority from here, with one approval of the whole filing; Health and safety obligation tracking supplies the report and submits nothing itself, and Regulator relationship management only keeps the record ("A health and safety report is submitted here with one approval of the whole filing"; steward survey Risk & Compliance 10).
9. A routine question on a filed tax return is not answered here: it stays in Tax & statutory filings. A tax authority's assessment, enquiry or audit is passed to the government inquiry response, as any other inquiry ("A routine question on a filed tax return stays in Tax & statutory filings"; steward survey Risk & Compliance 10).

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md). Codes marked *new* are proposed in this run's notes and are not there yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A filing is to be submitted and the role holder has not approved it | `mgmt.not-ready.filing-not-approved` (*new*) | Nothing is submitted (guarantee 2) | Takes the prepared filing to approval |
| The role holder does not accept the prepared filing | `mgmt.declined.prepared-filing-not-accepted` (*new*) | Nothing is submitted; the prepared filing does not stand | Changes the filing and proposes it again |
| Content the filing needs has not been supplied by the subdomain that holds it | `mgmt.not-ready.filing-content-not-supplied` (*new*) | Nothing is made up to fill the gap (guarantee 7) | Asks the subdomain that holds it. Open: by which link |
| A filing is to be submitted and it has not passed the disclosure gate | `mgmt.not-ready.disclosure-gate-not-passed` | The filing does not leave the company | Takes it through the disclosure gate |
| The filing brought is a tax return, a statutory financial filing or an offering filing | `mgmt.declined.filing-kept-in-another-subdomain` (*new*) | It is not prepared or submitted here (guarantee 4) | Takes it to Tax & statutory filings or to New investor relations |
| A status is asked for and no filing, notice or inspection of that kind is recorded | `mgmt.not-found.filing-or-inspection-not-found` (*new*) | Nothing is returned | Checks which filing or notice is meant |
| No filing obligation is published for the subject and place | `mgmt.not-found.obligation-not-in-register` | Nothing is returned, and the absence is not a statement that no filing is due | Asks Compliance to have the subject identified |
| *Proposed.* A filing depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question |
| *Proposed.* Nobody is named to sign the filing for the corporation | `mgmt.undecided.filing-signatory-not-named` (*new*) | The filing is not submitted unsigned where a signature is needed | Stops and raises the open question with Governance, which keeps the list (entry, open question 3) |
| *Proposed.* It cannot be told whether a notice is routine or opens an inquiry or audit | `mgmt.undecided.routine-notice-or-inquiry` (*new*) | The notice is not answered as routine on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A filing is late, or the regulator rejects it or asks for more | `mgmt.undecided.filing-late-or-rejected` (*new*) | Open | Stops and raises the open question (entry, open question 5) |

`mgmt.undecided.compliance-part-in-offering-filing` is retired here (second confirmation cycle, Q-047, 10 December 2026): a call beside Offering filings in a capital raise is an offering filing brought here and is declined with `mgmt.declined.filing-kept-in-another-subdomain` (guarantee 4). Only that stop is retired: the compliance gate's clearance of offering material and the takeover of a regulator inquiry on a financing stay as they are (Finance & Investor Relations 14).

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1 (the filing due comes from the published obligations).
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 3 and the `not-ready` error on the gate (point 2).
- `mgmt:catalog/policy/signing-authority-kept-in-governance`: the signature input (point 1); who signs is open.
- Guarantee 3 rests on a recorded decision (Management domain map, Decisions from review) with no catalog entry yet.
- Guarantee 2 rests on the decided scenario "Nothing is submitted until a role holder has approved it", not on a catalog rule.
- No external constraint is enforced: no law on a filing, a deadline or a signature is in the RAG.

## Related capabilities

The typed edges the graph holds around `mgmt:journey/capital-raise`, and only those. The graph has no `uses` edge from the capital raise to this capability, and none is added: this capability prepares and submits nothing for the offering filing in stage 6 (open question 1), and no edge to Offering filings is claimed (third open register, mgmt3-052 (b); conflict A12). The two order edges below stay as the graph has them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Term sheet negotiation (`mgmt:capability/term-sheet-negotiation`) | precedes | Regulatory filings and inspections | Order only: stage 5 before stage 6 |
| Regulatory filings and inspections | precedes | Treasury controls administration (`mgmt:capability/treasury-controls-administration`) | Order only: stage 6 before stage 7 |

No edge is reported to Outbound disclosure compliance check or Disclosure policy inside this journey: precondition 3 rests on them for a routine filing, but the capital raise places them at stage 3 for the pitch materials, and no source says the stage 6 filing passes the gate again.

## Links

- Capability entry: [`../capabilities/regulatory-filings-and-inspections.md`](../capabilities/regulatory-filings-and-inspections.md)
- Specification: [`../specifications/regulatory-filings-and-inspections.feature`](../specifications/regulatory-filings-and-inspections.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md), [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?"
- Cross-domain contracts it relies on: none written. Regulators and government agencies are an external party, not a domain. The row "Compliance to New investor relations, Securities and offering rules" carries rules from the obligations register, not a filing.

## Open questions

1. *Decided (second confirmation cycle, Q-047, 10 December 2026; Finance & Investor Relations 14):* beside Offering filings in the capital raise this capability prepares and submits nothing; Compliance's part in an offering is the securities and offering rules on the row "Compliance to New investor relations" and the compliance gate, and a regulator inquiry on a financing is taken over by the government inquiry response. `mgmt.undecided.compliance-part-in-offering-filing` is retired. *Decided (third open register, mgmt3-052 (b)):* the graph does not change; it has no stage 6 `uses` of this capability, and the `parallel_with` row to Offering filings is removed here. The separate Proposal to add `outbound-disclosure-compliance-check` at stage 6 is not decided (parked).
2. The line between routine and inquiry (entry, open question 2): guarantee 3 holds only once a notice is known to open an inquiry or audit. Decided for tax (steward survey Risk & Compliance 10): a routine question on a filed return stays in Tax & statutory filings, and an assessment, enquiry or audit runs the inquiry journey (guarantee 9). The line for other authorities stays open.
3. *Decided (steward survey Risk & Compliance 10):* health and safety reports are submitted here with one approval of the whole filing (guarantee 8). No context-map row is needed inside Compliance.
4. "On time" is in the journey's outcome and in no rule; no deadline is stated and nothing is promised for a late or rejected filing.
5. Who signs (entry, open question 3). The signature input stays open, and no operation records a signature.
6. Whether the disclosure gate applies to every routine filing: the routine-filing journey puts it at stage 3 and the policy says "anything leaving the company", but the gate's scope is itself open (`mgmt.undecided.disclosure-gate-scope`).
7. No context-map row carries a regulator's notice from Governance (official mail) to Compliance, or a filing's content from Employment & separation or Governance to Compliance (entry, open questions 6 and 7).
8. Guarantee 7 has no scenario.
