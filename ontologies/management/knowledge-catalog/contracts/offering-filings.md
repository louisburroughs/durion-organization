---
id: mgmt:catalog/contract/offering-filings
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/offering-filings
graph_nodes: [mgmt:capability/offering-filings]
sources:
  - mgmt:catalog/capability/offering-filings
  - mgmt:catalog/specification/offering-filings
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/term-sheet-negotiation
  - mgmt:catalog/contract/investor-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-023)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-040)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-14)
---

# Offering filings: capability contract

Promises the corporation that an offering filing prepared by the outside legal service reaches the securities regulators only after the accountable role holder has reviewed and approved it, and promises Existing investor relations that an investor handed over has committed and comes with the investor record. The outside legal service prepares; this contract describes the hand-over to it, what comes back and Durion's part. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The offering to be filed | The offering and its terms. Open: whether it is the agreed term sheet (entry, open question 4) | New investor relations (same subdomain; term sheet negotiation) | yes (the investors' identity) | always |
| Securities and offering rules | The rules a filing must meet (context map) | Compliance; in the published form of the obligations register. Open: their content (entry, open question 2) | no | always |
| Financial information required in the filing | The financial information asked for (graph, candidate role edge) | Accounting & financial reporting (same domain); Financial controller | no | when a filing needs it |
| The prepared filing | What the outside legal service hands back | Outside legal service (third-party expert service). Engaged through Corporate purchasing and instructed from New investor relations through `mgmt:capability/financing-counsel-instruction` (conflict 26; point 5; mgmt-056) | Open (entry, open question 6) | always |
| The approval or the decline of the filing | The accountable role holder's decision | Investor relations officer | no | always, before a filing is submitted |
| That the filing is cleared for release | That it has passed the disclosure gate | Governance and Compliance (context map, section 3) | no | always, before a filing is submitted |
| That an investor has committed | The financing documents are signed (Finance & Investor Relations 15) | New investor relations (term sheet negotiation) | yes | before a handover |
| That the investor's capital has been received | The receipt of the capital in full (Finance & Investor Relations 15) | Capital planning (treasury controls administration; same domain) | no | before a handover |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to prepare a filing | What is to be filed and the information for it | Outside legal service (third-party expert service) | Open (entry, open question 6) |
| The prepared filing, for approval | The filing as handed back | Investor relations officer | Open |
| The offering filing submitted | The approved filing, submitted here (Finance & Investor Relations 14) | Securities regulators (external party, through an anti-corruption layer; context map: "Offering filings") | Open |
| A regulator inquiry | Any inquiry from the regulator about a filing, passed on unanswered (Finance & Investor Relations 14) | Compliance (Risk & Compliance) | Open |
| The investor handover | A committed investor and the investor record (context map: "Investor handover once committed") | Existing investor relations (same domain) | yes |

## Preconditions

1. There is an offering to be filed (journey, stages 5 and 6).
2. For instructing the outside legal service: the securities and offering rules that apply are known from Compliance (context map, Compliance to New investor relations). Open: nothing records them.
3. For submitting: the outside legal service has handed back a prepared filing and the accountable role holder has approved it ("An offering filing is submitted once the accountable role holder has approved it", Givens).
4. For submitting: the filing has passed the disclosure gate (disclosure gate policy, points 2 and 3).
5. For a handover: the investor has committed by signing the financing documents, and the investor's capital has been received ("An investor is handed over only after the capital is received"; Finance & Investor Relations 15).
6. For submitting: the outside counsel has prepared the filing and the compliance gate has cleared it (Finance & Investor Relations 14).

## Guarantees

1. An approved offering filing is submitted to the securities regulators ("An offering filing is submitted once the accountable role holder has approved it").
2. *Proposed.* A filing is never submitted until the accountable role holder has reviewed and approved it; a prepared filing submits nothing by itself ("A prepared filing is not submitted until it is approved"; rests on the capability's candidate mode).
3. The financial information in a filing is what Accounting & financial reporting supplied ("The financial information in a filing comes from Accounting & financial reporting").
4. A committed investor is handed over to Existing investor relations with the investor record, which continues from first contact ("A committed investor is handed over to existing investor relations").
5. A prospective investor who has not committed is not handed over ("An investor who has not committed is not handed over").
6. Nothing here states what the law requires of an offering: the legal judgement is the outside legal service's, and the rules are Compliance's (entry, Rules it depends on; no scenario).
7. New investor relations submits the offering filing itself, after outside counsel prepares it and the compliance gate clears it; it answers no regulator inquiry, which Compliance takes over ("A regulator inquiry goes to Compliance"; Finance & Investor Relations 14).
8. An investor counts as committed once the financing documents are signed; the investor is handed to Existing investor relations only after the capital is received, and stays with New investor relations if capital falls short. The filing's timing follows the law, not the receipt (Finance & Investor Relations 15).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* It must be settled which filings an offering needs, with which regulators or by when | `mgmt.undecided.offering-filing-requirements` (*new*) | Nothing is filed or left unfiled on an assumption (guarantee 6) | Stops and raises the open question with Compliance (entry, open question 2) |
| (Settled, point 5, and open register item mgmt-056: counsel is engaged through Corporate purchasing and instructed by the one named Finance & Investor Relations subdomain, through `mgmt:capability/financing-counsel-instruction`; Legal advises and does not instruct) | No code: the code that once stood here is retired (open register item mgmt-023) | The engagement is made through Corporate purchasing and recorded with the instructing subdomain | None |
| *Proposed.* The outside legal service has not handed back the prepared filing | `mgmt.provider-unavailable.offering-filing-not-prepared` (*new*) | Nothing is submitted. Open: what follows when a date is at risk | Asks the service again; Open |
| *Proposed.* A filing is to be submitted and it is not approved | `mgmt.not-ready.offering-filing-not-approved` (*new*) | Nothing is submitted (guarantee 2) | Takes the prepared filing to approval |
| *Proposed.* The accountable role holder declines the filing | `mgmt.declined.offering-filing-not-approved` (*new*) | The prepared filing does not stand | Instructs the outside legal service again |
| *Proposed.* A filing is asked for and none exists for the offering | `mgmt.not-found.offering-filing-not-found` (*new*) | Nothing is returned as a filing | Starts with the instruction |
| A filing is to be submitted and has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing is submitted | Takes it through the disclosure gate |
| The regulator questions or does not accept the filing | `mgmt.not-permitted.regulator-inquiry-answered-outside-compliance` | Nothing is answered here (guarantee 7) | Passes the inquiry to Compliance, which takes it over |
| An investor is to be handed over and has not signed the financing documents | `mgmt.not-ready.investor-not-committed` | The prospective investor stays with New investor relations (guarantee 5) | Waits for the signing |
| *Proposed.* An investor is to be handed over and the capital has not been received, or has fallen short | `mgmt.undecided.capital-receipt-not-matched` | The investor stays with New investor relations (guarantee 8) | Waits for the receipt; follows up the shortfall |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 4.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 2.
- Management domain map, Decisions from review, legal advice from a third-party expert service (no catalog entry): guarantees 2 and 6.
- Management context map, New investor relations to Existing investor relations (no catalog entry): precondition 5, guarantees 4 and 5.

## Related capabilities

Edges to other capabilities of the journey *Raising capital from new investors* (`mgmt:journey/capital-raise`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Offering filings | requires | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | The gate clears the filing before it is submitted (precondition 6; steward survey Finance & Investor Relations 14) |
| Offering filings | requires | Treasury controls administration (`mgmt:capability/treasury-controls-administration`) | The handover (stage 8) requires the capital received (stage 7) (steward survey Finance & Investor Relations 15). Replaces the earlier `precedes` |
| Offering filings | precedes | Investor reporting (`mgmt:capability/investor-reporting`) | Order only: stage 6 before stage 8. The handover follows the receipt of the capital (Finance & Investor Relations 15) |

The edge from Term sheet negotiation (`precedes`) is in that capability's contract. No edge is reported to Financial statement preparation: the Financial controller supplies "financial information", and no source says it is the statements.

## Links

- Capability entry: [`../capabilities/offering-filings.md`](../capabilities/offering-filings.md)
- Specification: [`../specifications/offering-filings.feature`](../specifications/offering-filings.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Does the Management Team get its legal advice in-house or from an outside expert service?"; "How is a capability's degree of automation recorded?"
- Cross-domain contracts it relies on: none written. Securities regulators are an external party. The row "Compliance to New investor relations, Securities and offering rules" is for Compliance to write. The link to External legal counsel is a two-way external-party link through the anti-corruption layer (leftover L5), not a cross-domain contract.

## Open questions

1. Settled: New investor relations submits; Compliance takes over any regulator inquiry (Finance & Investor Relations 14).
2. Precondition 2 has no content: no source states the securities and offering rules (entry, open question 2).
3. Settled (conflict 26 and point 5, confirmed 9 December 2026): the outside legal service is engaged through Corporate purchasing, and New investor relations is the one instructing subdomain for an offering to new investors; Finance & Investor Relations decides which subdomain applies and records it for each engagement; Legal advises and does not instruct. A financing that becomes a dispute is handed to Disputes & claims; a regulator inquiry is led by Compliance, with New investor relations supplying facts and records (entry, open question 3). Leftover L5 (confirmed 9 December 2026): the context map draws a two-way link through the anti-corruption layer from New investor relations (and from Capital planning and Existing investor relations) to External legal counsel, replacing the one-way row from counsel; the engagement stays on Procurement's Suppliers row. Which role instructs is answered (R-14): the Investor relations officer for shareholder matters, the Treasurer for a credit facility or other planned capital.
4. Settled: committed on signing; handover after receipt, in stage 8 (Finance & Investor Relations 15). What follows a shortfall that is never made good is not recorded.
5. Who approves and signs beyond the accountable role holder (entry, open question 7).
6. The personal-data cells marked Open follow from entry open question 6.
