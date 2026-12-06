---
id: mgmt:catalog/contract/statutory-financial-filing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/statutory-financial-filing
graph_nodes: [mgmt:capability/statutory-financial-filing]
sources:
  - mgmt:catalog/capability/statutory-financial-filing
  - mgmt:catalog/specification/statutory-financial-filing
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/period-close
  - mgmt:catalog/contract/financial-statement-preparation
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Statutory financial filing: capability contract

Promises the corporation that a statutory financial filing prepared by the outside filing service reaches the authority it is due to only after the Financial controller has reviewed and approved it, and only with figures from the closed books. The outside filing service prepares; this contract describes the hand-over to it, what comes back and Durion's part. The grouping of inputs and outputs, and the name "outside filing service", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a statutory financial filing has fallen due | Which filing, for which authority and period, and by when. Open: nothing records which filings are due (entry, open question 1) | Compliance ("Tax rules", in the published form of the obligations register); Financial controller | no | always |
| Financial records | The figures of the closed period the filing covers ("Filings come from the books") | Accounting & financial reporting (same domain) | no. Open: records that show persons (entry, open question 8) | always |
| The approved financial statements | The statements of the year, when a filing draws on them | Accounting & financial reporting ([Financial statement preparation](../capabilities/financial-statement-preparation.md)) | no | when a filing draws on them. Open: whether audited and through the board stage first (entry, open question 7) |
| The prepared filing | What the outside filing service hands back | Outside filing service (third-party expert service). Open: how it is engaged (entry, open question 2) | Open (entry, open question 8) | always |
| The approval or the decline of the filing | The Financial controller's decision | Financial controller | no | always, before a filing is submitted |
| Who may sign the filing | A signatory on Governance's list | Governance (signing authority register) | yes (the signatory's identity) | when a filing must be signed. Open: who signs (entry, open question 4) |
| That the filing is cleared for release | That it has passed the disclosure gate | Governance and Compliance | no | Open: whether the gate reaches a statutory filing (disclosure gate policy, open questions) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to prepare a filing | Which filing is due and the financial records for it | Outside filing service (external party; no context-map row, entry open question 2) | Open |
| The prepared filing, for approval | The filing as handed back | Financial controller | Open |
| The statutory financial filing submitted | The approved filing | The authority it is due to (external party, through an anti-corruption layer; context map: Tax authorities, "Filings, assessments". Open: authorities other than tax authorities, entry open question 3) | Open |
| The record of the filing made | Which filing was submitted, for which period, when and to whom (*Proposed* shape) | Tax & statutory filings (kept) | no |

## Preconditions

1. A statutory financial filing has fallen due (trigger of `mgmt:journey/tax-and-statutory-filing-cycle`; scenario "A statutory financial filing is submitted once the Financial controller has approved it"). Open: what is due is not recorded.
2. The period the filing covers is closed, and its financial records come from the books ([Period close](../capabilities/period-close.md); journey description "from the closed books"; context map, "Filings come from the books"; scenarios "No filing is prepared from books that are not closed" and "The figures in a filing come from the books").
3. For instructing the outside filing service: how it is engaged is recorded. Open: nothing records it (entry, open question 2).
4. For submitting: the outside filing service has handed back a prepared filing and the Financial controller has approved it (scenarios "A statutory financial filing is submitted once the Financial controller has approved it", "A prepared filing is not submitted until it is approved").
5. For submitting a filing that must be signed: a signatory for the corporation is on Governance's list ([Signing authority is kept in Governance](../policies/signing-authority-kept-in-governance.md)). Open: who signs (entry, open question 4).
6. For submitting: where the disclosure policy reaches the filing, it has passed the disclosure gate ([disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md), point 2). Open: whether it reaches a statutory filing.

## Guarantees

1. An approved statutory financial filing is submitted to the authority it is due to, and a record that it was made is kept in Tax & statutory filings ("A statutory financial filing is submitted once the Financial controller has approved it").
2. A filing is never submitted until the Financial controller has reviewed and approved it; a prepared filing submits nothing by itself ("A prepared filing is not submitted until it is approved"; candidate mode).
3. The figures in a filing are those Accounting & financial reporting supplied from the books, and nothing in the books is changed here ("The figures in a filing come from the books"; books policy).
4. No filing is prepared as the corporation's filing from books that are not closed ("No filing is prepared from books that are not closed").
5. No offering filing is made here; it is left to New investor relations ("An offering filing is not made as a statutory financial filing"; domain map).
6. Nothing is answered to an authority's inquiry, assessment or audit from here, and no legal hold is requested except through Compliance (entry, Exceptions; domain map, Decisions from review; no scenario, covered by [Tax assessment handling](tax-assessment-handling.md)).
7. No filing is made, or left unmade, on an assumption about what the law requires: which filings are due rests on Compliance's published rules and the outside filing service's expertise (entry, Rules it depends on; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Which statutory financial filings are due, to which authorities or by when must be settled | `mgmt.undecided.statutory-filing-requirements` (*new*) | Nothing is filed or left unfiled on an assumption (guarantee 7) | Stops and raises the open question with Compliance (entry, open question 1) |
| The outside filing service is to be instructed and nothing records how it is engaged | `mgmt.undecided.outside-filing-service-engagement` (*new*) | Nothing is handed over on an unrecorded link | Stops and raises the open question (entry, open question 2) |
| The books of the period are not closed | `mgmt.not-ready.period-not-closed` | No filing is prepared for the period (guarantee 4) | Waits for the period close |
| The financial records for the filing have not been supplied | `mgmt.not-ready.financial-records-for-filing-not-supplied` (*new*) | Nothing is made up to fill the gap (guarantee 3) | Asks Accounting & financial reporting for the records |
| The outside filing service has not handed back the prepared filing | `mgmt.provider-unavailable.statutory-filing-not-prepared` (*new*) | Nothing is submitted. Open: what follows when a date is at risk | Asks the service again |
| A filing is asked for, approved or declined and none exists | `mgmt.not-found.statutory-filing-not-found` (*new*) | Nothing is returned as a filing | Starts with the instruction |
| The Financial controller declines the prepared filing | `mgmt.declined.statutory-filing-not-approved` (*new*) | The prepared filing does not stand | Instructs the outside filing service again |
| A filing is to be submitted and it is not approved | `mgmt.not-ready.statutory-filing-not-approved` (*new*) | Nothing is submitted (guarantee 2) | Takes the prepared filing to approval |
| A filing must be signed and nobody is named to sign for the corporation | `mgmt.undecided.filing-signatory-not-named` | Nothing is submitted unsigned where a signature is needed | Stops and raises the open question with Governance |
| A filing is to be submitted and has not passed the disclosure gate, where the gate reaches it | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing is submitted | Takes it through the gate |
| A filing draws on the annual statements and it is not settled whether it waits for the audit report and the board stage | `mgmt.undecided.filing-before-audit-and-board-stage` (*new*) | Nothing is submitted on the strength of an assumption | Stops and raises the open question (entry, open question 7) |
| A filing is late, or the authority rejects it or asks for more | `mgmt.undecided.tax-or-statutory-filing-late-or-rejected` (*new*) | Open | Stops and raises the open question; an inquiry goes to Compliance (guarantee 6) |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: precondition 2, guarantee 3.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1, guarantee 7.
- `mgmt:catalog/policy/signing-authority-kept-in-governance`: precondition 5.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 6.
- Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?" and "Who may request a legal hold?" (no Management catalog entry): guarantee 6.

## Related capabilities

Edges to other capabilities of the journey *Producing the annual financial statements and their audit* (`mgmt:journey/annual-financial-statements-and-audit`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Statutory financial filing | requires | Period close (`mgmt:capability/period-close`) | Precondition 2 holds only because the period close has closed the books the filing covers |
| Board reporting (`mgmt:capability/board-reporting`) | precedes | Statutory financial filing | Order only: stage 4 before stage 5. Not `requires`: whether the board approves the statements, and whether a filing waits for it, is a journey gap |
| Statutory financial filing | parallel_with | Tax return preparation (`mgmt:capability/tax-return-preparation`) | Both are in stage 5 here and in stage 3 of the filing cycle; no source orders them |
| Statutory financial filing | parallel_with | Investor reporting (`mgmt:capability/investor-reporting`) | Both are in stage 5; no source orders them |

No edge is reported from Financial statement preparation: the filing rests on the books, and whether a filing needs the approved statements is open (entry, open question 7).

## Links

- Capability entry: [`../capabilities/statutory-financial-filing.md`](../capabilities/statutory-financial-filing.md)
- Specification: [`../specifications/statutory-financial-filing.feature`](../specifications/statutory-financial-filing.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md), [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "How is a capability's degree of automation recorded?"; "Who leads when a government agency opens an inquiry or audit?"; "Who may request a legal hold?"
- Cross-domain contracts it relies on: none written. The row "Compliance to Tax & statutory filings, Tax rules" is for Compliance to write. Authorities are external parties. No row links an outside filing service to Tax & statutory filings.

## Open questions

1. Precondition 1 has no content: no source states which statutory financial filings are due (entry, open question 1).
2. How the outside filing service is engaged (entry, open question 2).
3. Authorities other than tax authorities have no external-party row (entry, open question 3).
4. Who signs, and whether anyone beyond the Financial controller approves (entry, open question 4).
5. Whether a filing waits for the audit report and the board stage (entry, open question 7).
6. What follows a late, rejected or questioned filing (entry, open question 9).
7. The personal-data cells marked Open follow from entry open question 8.
