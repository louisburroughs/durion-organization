---
id: mgmt:catalog/contract/tax-return-preparation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/tax-return-preparation
graph_nodes: [mgmt:capability/tax-return-preparation]
sources:
  - mgmt:catalog/capability/tax-return-preparation
  - mgmt:catalog/specification/tax-return-preparation
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/period-close
  - mgmt:catalog/contract/sales-tax-oversight
  - mgmt:catalog/contract/tax-assessment-handling
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
---

# Tax return preparation: capability contract

Promises the corporation that a tax return prepared by the outside tax firm is filed with the tax authority only after the Financial controller has reviewed and approved it, only with figures from the closed books, and that any tax it shows as due is paid through Capital planning's payment run rather than from here. The outside tax firm prepares; this contract describes the hand-over to it, what comes back and Durion's part. The grouping of inputs and outputs is *Proposed*; one outside tax firm prepares the returns (Finance & Investor Relations 11), and how it is engaged is open (entry, open question 2).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a tax return has fallen due | Which return, for which authority and period, and by when. Open: nothing records which returns are due (entry, open question 1) | Compliance ("Tax rules", in the published form of the obligations register); Financial controller | no | always |
| Financial records | The figures of the closed period the return covers ("Filings come from the books") | Accounting & financial reporting (same domain) | no. Open (entry, open question 8) | always |
| *Proposed.* The result of the sales tax check | Whether the provider's sales tax figures agree with the books ([Sales tax oversight](../capabilities/sales-tax-oversight.md); filing cycle, stage 2) | Tax & statutory filings (same subdomain) | no | Open: whether sales tax appears in any return (entry, open question 9) |
| *Proposed.* The prepared return | What the outside tax firm hands back | Outside tax firm (third-party expert service). Open: how it is engaged (entry, open question 2) | Open (entry, open question 8) | always |
| *Proposed.* The approval or the decline of the return | The Financial controller's decision | Financial controller | no | always, before a return is filed |
| Who may sign the return | A signatory on Governance's list | Governance (signing authority register) | yes (the signatory's identity) | when a return must be signed. *Proposed:* Open: who signs (entry, open question 3) |
| *Proposed.* That the return is cleared for release | That it has passed the disclosure gate | Governance and Compliance | no | Open: whether the gate reaches a tax return (disclosure gate policy, open questions) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The instruction to prepare a return | Which return is due and the financial records for it | Outside tax firm (external party; no context-map row, entry open question 2) | Open |
| *Proposed.* The prepared return, for approval | The return as handed back | Financial controller | Open |
| The tax return filed | The approved return | Tax authorities (external party, through an anti-corruption layer; context map: "Filings, assessments") | *Proposed:* Open |
| *Proposed.* The record of the return filed | Which return was filed, for which period, when and with whom (*Proposed* shape) | Tax & statutory filings (kept) | no |
| The tax due or the refund claimed | The amount a filed return shows as payable or refundable, for payment or recording (filing cycle, stage 5) | Capital planning (payment run) and Accounting & financial reporting (same domain). *Proposed:* Open: what is passed on and when (entry, open question 7) | no |

## Preconditions

1. A tax return has fallen due (trigger of `mgmt:journey/tax-and-statutory-filing-cycle`; scenario "A tax return is filed once the Financial controller has approved it"). Open: what is due is not recorded.
2. The period the return covers is closed, and its financial records come from the books ([Period close](../capabilities/period-close.md); journey description "from the closed books"; context map, "Filings come from the books"; scenarios "No return is prepared from books that are not closed" and "The figures in a return come from the books").
3. *Proposed.* For instructing the outside tax firm: how it is engaged is recorded. That one outside tax firm prepares the returns, from the records Durion supplies, is settled (Finance & Investor Relations 11); how it is engaged is not recorded (entry, open question 2).
4. *Proposed.* For filing: the outside tax firm has handed back a prepared return and the Financial controller has approved it (scenarios "A tax return is filed once the Financial controller has approved it", "A prepared return is not filed until it is approved").
5. For filing a return that must be signed: a signatory for the corporation is on Governance's list ([Signing authority is kept in Governance](../policies/signing-authority-kept-in-governance.md)). Open: who signs (entry, open question 3).
6. *Proposed.* For filing: where the disclosure policy reaches the return, it has passed the disclosure gate ([disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md), point 2). Open: whether it reaches a tax return.

## Guarantees

1. *Proposed.* An approved tax return is filed with the tax authority, and a record that it was filed is kept in Tax & statutory filings ("A tax return is filed once the Financial controller has approved it").
2. *Proposed.* A return is never filed until the Financial controller has reviewed and approved it; a prepared return files nothing by itself ("A prepared return is not filed until it is approved"; candidate mode).
3. The figures in a return are those Accounting & financial reporting supplied from the books, and nothing in the books is changed here ("The figures in a return come from the books"; books policy).
4. No return is prepared as the corporation's return from books that are not closed ("No return is prepared from books that are not closed").
5. No tax is paid from here: tax due is paid through Capital planning's payment run ("Tax due on a filed return is paid through the payment run, not from here"; journey, stage 5).
6. Nothing is answered to a tax authority's assessment, enquiry or audit from here, and no legal hold is requested except through Compliance (entry, Exceptions; domain map, Decisions from review; no scenario, covered by [Tax assessment handling](tax-assessment-handling.md)).
7. No return is filed, or left unfiled, on an assumption about what the law requires: which returns are due rests on Compliance's published rules *Proposed:* and the outside tax firm's expertise (entry, Rules it depends on; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Which tax returns are due, to which authorities or by when must be settled | `mgmt.undecided.tax-return-requirements` (*new*) | Nothing is filed or left unfiled on an assumption (guarantee 7) | Stops and raises the open question with Compliance (entry, open question 1) |
| *Proposed.* The outside tax firm is to be instructed and how it is engaged is not recorded (that one is used is settled: Finance & Investor Relations 11) | `mgmt.undecided.outside-tax-firm-engagement` (*new*) | Nothing is handed over on an unrecorded link | Stops and raises the open question (entry, open question 2) |
| The books of the period are not closed | `mgmt.not-ready.period-not-closed` | No return is prepared for the period (guarantee 4) | Waits for the period close |
| The financial records for the return have not been supplied | `mgmt.not-ready.financial-records-for-filing-not-supplied` (*new*) | Nothing is made up to fill the gap (guarantee 3) | Asks Accounting & financial reporting for the records |
| *Proposed.* The outside tax firm has not handed back the prepared return | `mgmt.provider-unavailable.tax-return-not-prepared` (*new*) | Nothing is filed. Open: what follows when a date is at risk | Asks the firm again |
| *Proposed.* A return is asked for, approved or declined and none exists | `mgmt.not-found.tax-return-not-found` (*new*) | Nothing is returned as a return | Starts with the instruction |
| *Proposed.* The Financial controller declines the prepared return | `mgmt.declined.tax-return-not-approved` (*new*) | The prepared return does not stand | Instructs the outside tax firm again |
| *Proposed.* A return is to be filed and it is not approved | `mgmt.not-ready.tax-return-not-approved` (*new*) | Nothing is filed (guarantee 2) | Takes the prepared return to approval |
| *Proposed.* A return must be signed and nobody is named to sign for the corporation | `mgmt.undecided.filing-signatory-not-named` | Nothing is filed unsigned where a signature is needed | Stops and raises the open question with Governance |
| *Proposed.* A return is to be filed and has not passed the disclosure gate, where the gate reaches it | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing is filed | Takes it through the gate |
| *Proposed.* A return draws on the year's results and it is not settled whether it waits for the audit report and the board stage | `mgmt.undecided.filing-before-audit-and-board-stage` (*new*) | Nothing is filed on the strength of an assumption | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A return is late, or the tax authority rejects it or asks for more | `mgmt.undecided.tax-or-statutory-filing-late-or-rejected` (*new*) | Open | Stops and raises the open question; an assessment, enquiry or audit goes to Compliance (guarantee 6) |
| *Proposed.* A filed return is found to be wrong | `mgmt.undecided.correction-of-filed-return` (*new*) | Open; nothing is filed again on an assumption | Stops and raises the open question (entry, open question 6) |
| *Proposed.* Tax due or a refund is to be passed on and what is passed on, or when, is not recorded | `mgmt.undecided.tax-payment-or-refund-handover` (*new*) | No payment is made from here (guarantee 5) | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: precondition 2, guarantee 3.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1, guarantee 7.
- `mgmt:catalog/policy/signing-authority-kept-in-governance`: precondition 5.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 6.
- Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?" and "Who may request a legal hold?" (no Management catalog entry): guarantee 6.
- Management domain map, Capital planning ("payment runs") and Tax & statutory filings ("sales tax is handled by the billing provider") (no catalog entry): guarantee 5; the sales tax input.

## Related capabilities

Edges to other capabilities of the journey *Producing the annual financial statements and their audit* (`mgmt:journey/annual-financial-statements-and-audit`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Tax return preparation | requires | Period close (`mgmt:capability/period-close`) | Precondition 2 holds only because the period close has closed the books the return covers |
| Board reporting (`mgmt:capability/board-reporting`) | precedes | Tax return preparation | Order only: stage 4 before stage 5. Not `requires`: whether a return waits for the board stage is a journey gap |
| Tax return preparation | parallel_with | Statutory financial filing (`mgmt:capability/statutory-financial-filing`) | Both are in stage 5 here and in stage 3 of the filing cycle; no source orders them |
| Tax return preparation | parallel_with | Investor reporting (`mgmt:capability/investor-reporting`) | Both are in stage 5; no source orders them |

Outside this journey, in `mgmt:journey/tax-and-statutory-filing-cycle`: Sales tax oversight precedes Tax return preparation (stage 2 before stage 3) and Tax return preparation precedes Payment run planning (stage 4 before stage 5). They are reported in the run notes for that journey's run, not as edges of this one.

## Links

- Capability entry: [`../capabilities/tax-return-preparation.md`](../capabilities/tax-return-preparation.md)
- Specification: [`../specifications/tax-return-preparation.feature`](../specifications/tax-return-preparation.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md), [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "How is a capability's degree of automation recorded?"; "Who leads when a government agency opens an inquiry or audit?"; "Who may request a legal hold?"
- Cross-domain contracts it relies on: none written. The row "Compliance to Tax & statutory filings, Tax rules" is for Compliance to write. Tax authorities are an external party. No row links an outside tax firm to Tax & statutory filings.

## Open questions

1. Precondition 1 has no content: no source states which returns are due (entry, open question 1).
2. Settled: one outside tax firm prepares the returns and advises on planning; Durion supplies the records and a Finance role approves (Finance & Investor Relations 11). The graph's `provider: third-party` stands; the filing cycle's stage 4 gap is closed. Still open: how the firm is engaged and the context-map row to it.
3. Who signs, and whether anyone beyond the Financial controller approves (entry, open question 3).
4. Whether a return waits for the audit report and the board stage (entry, open question 4).
5. What follows a late, rejected or wrong return (entry, open questions 5 and 6). A routine question on a filed return stays in Tax & statutory filings (Risk & Compliance 10).
6. What is passed on for payment or a refund, and when (entry, open question 7).
7. The personal-data cells marked Open follow from entry open question 8.
