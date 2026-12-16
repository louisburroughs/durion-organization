---
id: mgmt:catalog/contract/financial-statement-preparation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/financial-statement-preparation
graph_nodes: [mgmt:capability/financial-statement-preparation]
sources:
  - mgmt:catalog/capability/financial-statement-preparation
  - mgmt:catalog/specification/financial-statement-preparation
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/due-diligence-support
  - mgmt:catalog/contract/investor-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 12)
---

# Financial statement preparation: capability contract

Promises the rest of Finance & Investor Relations that what is given as the company's financial statements was drawn from closed books and approved by the accountable role holder, and promises the outside auditor answers from the books. It releases nothing outside the company and decides nothing about a raise. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The closed books of the period | Per-team and consolidated accounts of a closed period | Accounting & financial reporting (same subdomain; bookkeeping and the period close) | no by kind. Open: records behind them may show persons (entry, open question 6) | always |
| The approval or the decline of drafted statements | The accountable role holder's decision | Financial controller (`mgmt:role/financial-controller`). Open: whether anyone else approves (entry, open question 3) | no | always, before statements stand |
| That an outside auditor has been arranged | That Governance has arranged the audit engagement | Governance. *Proposed:* Open: no context-map row carries it to Accounting & financial reporting (entry, open question 5) | no | when an audit is supported |
| The auditor's request | Which statements and records the auditor asks for | External auditors (external party, through an anti-corruption layer; context map: "Financial audits") | no | when an audit is supported |
| The wish for statements for a due diligence request | That a due diligence request asks for the statements; an input fact, not a request that is approved here | New investor relations (same domain); Investor relations officer | no | in `mgmt:journey/capital-raise`, stage 4 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted statements, for approval | Statements drafted from the closed books | Financial controller | no |
| The company's financial statements | The approved statements for the period | Existing investor relations (context map: "Financial statements"); New investor relations, for a due diligence answer (same domain; graph, the Financial controller's contribution to due diligence support) | no |
| Financial records | The records filings come from (context map) | Tax & statutory filings (same domain) | Open (entry, open question 6) |
| The board-approved financial statements | The statements once the board has approved them, for a statutory financial filing that needs final figures (Finance & Investor Relations 12) | Tax & statutory filings (statutory financial filing; same domain) | no |
| Answers to the auditor | Statements and records the auditor asked for | External auditors (external party, through an anti-corruption layer) | Open (entry, open question 6) |

The auditor's findings are not an output of this capability: they are reported to the board (context map, External auditors and Governance).

## Preconditions

1. The books of the period are closed (graph, mode reason; made true by `mgmt:capability/period-close`; "The company's financial statements are produced from the closed books", Given).
2. For support of an audit: Governance has arranged an outside auditor (domain map, Decisions from review; "The audit of the statements is supported and its findings go to the board", first Given).
3. For passing statements on: the accountable role holder has approved them ("A drafted statement does not stand until the accountable role holder approves it").

## Guarantees

1. The company's financial statements for a period are drawn from the closed books of that period ("The company's financial statements are produced from the closed books"; "No statement is drafted from books that are not closed").
2. *Proposed.* Nothing is given as the company's financial statements until the accountable role holder has approved it; a draft stands for nothing ("A drafted statement does not stand until the accountable role holder approves it"; rests on the capability's candidate mode).
3. Approved statements are available to Existing investor relations, and the financial records to Tax & statutory filings ("The company's financial statements are produced from the closed books").
4. The outside auditor Governance arranged is answered from the books by the accountable role holder, and the auditor's findings go to the board ("The audit of the statements is supported and its findings go to the board").
5. Supplying statements to New investor relations releases nothing outside the company; a release is approved in due diligence support, after the disclosure gate ("Statements supplied for due diligence leave nothing by themselves").
6. Once the board has approved the statements, they are passed to Tax & statutory filings for any filing that needs final figures ("Board-approved statements reach Tax & statutory filings"; Finance & Investor Relations 12).

## Error behaviour

All codes are in `errors.md`. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Statements are asked for a period whose books are not closed | `mgmt.not-ready.period-not-closed` | Nothing is drafted as the company's financial statements (guarantee 1) | Waits for the period close |
| *Proposed.* Statements are asked for and the draft is not approved | `mgmt.not-ready.financial-statements-not-approved` | The draft is given to nobody as the statements (guarantee 2) | Takes the draft to approval |
| *Proposed.* The accountable role holder declines the draft | `mgmt.declined.financial-statements-not-approved` | The draft does not stand | Has the statements drafted again and proposes them |
| *Proposed.* Statements are asked for a period and none has been prepared | `mgmt.not-found.financial-statements-not-prepared` | Nothing is returned as statements | Asks for them to be prepared |
| An audit is to be supported and no outside auditor has been arranged | `mgmt.not-ready.outside-auditor-not-arranged` | Nothing is given to anyone as the auditor | Takes it to Governance, which arranges the auditor |
| *Proposed.* Which statements, to which standards, or for which periods must be chosen | `mgmt.undecided.financial-statement-content-and-standards` | Nothing is assumed | Stops and raises the open question (entry, open questions 1 and 2) |
| *Proposed.* Audited statements are asked for a raise and no audit is complete, or it must be decided whether unaudited statements may be supplied | `mgmt.undecided.audited-statements-for-a-raise` | Nothing is described as audited that is not | Stops and raises the open question (entry, open question 4) |
| *Proposed.* An approved statement is found to be wrong, or a finding calls for a change | `mgmt.undecided.correction-of-approved-statements` | The approved statements are not changed silently | Stops and raises the open question (entry, open questions 5 and 7) |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: point 1; precondition 1 and guarantee 1.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: guarantee 5.
- Management domain map, Decisions from review, "Is there an independent audit of Durion's books and controls?" (no catalog entry): precondition 2 and guarantee 4.
- *Proposed.* The capability's candidate mode (graph): guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Raising capital from new investors* (`mgmt:journey/capital-raise`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Due diligence support (`mgmt:capability/due-diligence-support`) | requires | Financial statement preparation | Its precondition 2 (the information asked for has been supplied) holds, where statements are asked for, only because this capability produced approved statements; both are in stage 4 |
| Financial statement preparation | parallel_with | Corporate records keeping (`mgmt:capability/corporate-records-keeping`) | Both are in stage 4; no source makes one wait for the other |
| Financial statement preparation | precedes | Investor reporting (`mgmt:capability/investor-reporting`) | Order only in this journey: stage 4 before stage 8. Its contract takes financial statements as an input for a periodic report, which is another journey, so no `requires` is reported here |

After Finance & Investor Relations 12, in the graph: Statutory financial filing (`mgmt:capability/statutory-financial-filing`) `requires` Financial statement preparation, for a filing that needs final figures.

No edge is reported to Team and consolidated bookkeeping (stage 7 in this journey, the recording of the capital received): the statements of stage 4 rest on books closed earlier, not on that stage.

## Links

- Capability entry: [`../capabilities/financial-statement-preparation.md`](../capabilities/financial-statement-preparation.md)
- Specification: [`../specifications/financial-statement-preparation.feature`](../specifications/financial-statement-preparation.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "Is there an independent audit of Durion's books and controls?"; "Are the board member, the outside auditor and the registered agent roles?"
- Cross-domain contracts it relies on: none. The links to Existing investor relations, New investor relations and Tax & statutory filings are inside Finance & Investor Relations. External auditors are an external party. No context-map row links Accounting & financial reporting and Governance for the audit.

## Open questions

1. Precondition 2 has no link that carries it: how the audit engagement reaches Accounting & financial reporting, and how findings that call for a change come back from the board, is not recorded (entry, open question 5).
2. Which statements, standards and periods (entry, open questions 1 and 2).
3. Whether anyone beyond the accountable role holder approves (entry, open question 3). Guarantee 2 names the Financial controller only.
4. Audited statements for a raise (entry, open question 4).
5. The personal-data cells marked Open follow from entry open question 6.
