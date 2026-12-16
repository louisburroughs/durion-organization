---
id: mgmt:catalog/contract/fixed-asset-accounting
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/fixed-asset-accounting
graph_nodes: [mgmt:capability/fixed-asset-accounting]
sources:
  - mgmt:catalog/capability/fixed-asset-accounting
  - mgmt:catalog/specification/fixed-asset-accounting
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - mgmt:catalog/contract/workplace-asset-register
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
---

# Fixed-asset accounting: capability contract

Promises the rest of Finance & Investor Relations that the corporation's assets are held in one financial register, that their acquisition and depreciation are recorded in the books by rule, and that a capitalisation or disposal judgement is in the books only once a role holder has approved it. It buys nothing, plans no spending and changes nothing in the workplace asset register. Written for `mgmt:journey/product-financial-wind-down`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The report of an acquisition | That the corporation has acquired an asset, and at what cost | *Proposed:* Open: Procurement is the "source of the purchases that create assets" and Payables holds the payment records (graph); no context-map row carries the report (entry, open question 3) | no | when an asset is acquired |
| *Proposed.* The report of a device issued, recovered or disposed of | A change to a device that Workplace technology & support tracks physically (graph edge) | Workplace technology & support. Open: no context-map row carries it | no: the device, not its holder | when a device changes |
| The decision to retire, sell or spin off a product | That a product's assets are to be disposed of in the books (journey, stages 1 and 4) | Product portfolio management (Strategy & Governance). Open: what assets a product has (entry, open question 2) | no | in a wind-down |
| The rule in force for the asset | The accounting policy on capitalisation and depreciation. Open: none is recorded (entry, open question 1) | Accounting & financial reporting (accounting policy maintenance) | no | always |
| The approval or the decline of a proposed judgement | A role holder's approval of a proposed disposal. *Proposed:* a decision on a proposed capitalisation, and any decline | Financial controller (`mgmt:role/financial-controller`) for a disposal (specification, "An approved disposal is recorded in the books"). Open: who approves a capitalisation (entry, open question 5) | no | before a judgement is in the books |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The asset in the financial register | The asset as it stands: acquired, depreciated so far, disposed of | Accounting & financial reporting | no |
| The entry in the books | The acquisition, depreciation, capitalisation or disposal as recorded | Accounting & financial reporting (the books; the period close) | no |
| The proposed judgement, awaiting approval | A proposed disposal. *Proposed:* a proposed capitalisation | Financial controller | no |
| Asset and depreciation records | The records returns are prepared from (graph edge; context map, Accounting & financial reporting to Tax & statutory filings: "Financial records") | Tax & statutory filings (same domain) | no |

## Preconditions

1. For recording an acquisition: the acquisition has been reported ("An asset the corporation has acquired is entered in the financial register and the books", second Given).
2. For depreciation or disposal: the asset is in the financial register ("Depreciation is recorded by rule for the assets in the financial register", Given).
3. For a disposal to be in the books: it has been proposed and a role holder has approved it ("An approved disposal is recorded in the books"). *Proposed:* the same for a capitalisation (rests on the capability's candidate mode).
4. A rule is in force for the asset. Open: no accounting policy is recorded (entry, open question 1).

## Guarantees

1. An asset the corporation has acquired, once reported, is in the financial register and its acquisition is recorded in the books ("An asset the corporation has acquired is entered in the financial register and the books").
2. Depreciation is recorded in the books by the rule in force for each asset in the register ("Depreciation is recorded by rule for the assets in the financial register").
3. *Proposed.* A proposed capitalisation or disposal that no role holder has approved changes nothing in the register or the books ("A disposal judgement takes effect only once a role holder has approved it").
4. An approved disposal is recorded in the books and the register shows the asset as disposed of ("An approved disposal is recorded in the books").
5. Nothing recorded here changes the workplace asset register or any device ("The financial register changes nothing in the workplace asset register").
6. Nothing here buys an asset or plans capital spending (entry, Exceptions; no scenario).
7. Nothing is capitalised, depreciated or disposed of on an assumed policy: where no rule is in force the entry stops (entry, open question 1; no scenario).

## Error behaviour

All codes are in `errors.md`. No scenario covers the `undecided` and `not-found` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An acquisition is to be recorded and none has been reported | `mgmt.not-ready.asset-acquisition-not-reported` | Nothing is entered in the register | Has the acquisition reported, then starts again |
| *Proposed.* Depreciation, a disposal or a reading is asked for an asset the financial register does not hold | `mgmt.not-found.asset-not-in-financial-register` | Nothing is recorded | Checks whether the acquisition was recorded |
| *Proposed.* A capitalisation or disposal is to be in the books and no role holder has approved it | `mgmt.not-ready.asset-judgement-not-approved` | The register and the books are unchanged (guarantee 3) | Takes the proposed judgement to approval |
| *Proposed.* The role holder declines a proposed judgement | `mgmt.declined.asset-judgement-not-accepted` | The judgement does not stand; the register and the books are unchanged | Changes the proposal or leaves the asset as it stands |
| *Proposed.* A judgement is approved or declined and none has been proposed | `mgmt.not-found.asset-judgement-not-found` | Nothing is changed | Checks whether a judgement was proposed |
| *Proposed.* An entry needs the capitalisation or depreciation policy and none is recorded | `mgmt.undecided.capitalisation-and-depreciation-policy-not-defined` | Nothing is recorded on an assumed policy (guarantee 7) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A product's assets are to be disposed of and it is not recorded what they are, or how a sale, spin-off or transfer is treated | `mgmt.undecided.product-assets-at-wind-down` | Nothing is disposed of by assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A report of a device or a purchase is needed and no agreed message carries it | `mgmt.undecided.asset-report-handover-not-agreed` | Nothing is taken over an unrecorded link | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The entry belongs to a period that is closed | `mgmt.undecided.entry-for-closed-period` | The closed period's actuals are unchanged | Stops and raises the open question (entry, open question 6) |
| A change to the workplace asset register, or the buying of an asset, is asked for here | `mgmt.not-permitted.not-part-of-fixed-asset-accounting` | Nothing is changed or bought (guarantees 5 and 6) | Takes it to Workplace technology & support or to Procurement |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantees 1, 2 and 4 (the entries are in the books).
- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: guarantee 6.
- Management glossary, "Workplace asset register" (kept in Workplace technology & support): guarantee 5.
- *Proposed.* The capability's candidate secondary mode (graph: "capitalisation and disposal judgements are proposed by AI and approved"): precondition 3 (capitalisation) and guarantee 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Financial wind-down of a retired, sold or transferred product* (`mgmt:journey/product-financial-wind-down`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Fixed-asset accounting | parallel_with | Provision and liability accounting (`mgmt:capability/provision-and-liability-accounting`) | Both are in stage 4; no source makes one wait for the other |
| Fixed-asset accounting | precedes | Period close (`mgmt:capability/period-close`) | Order only: stage 4 before stage 5. The close contract does not state that the asset entries are a precondition, so no `requires` is reported |
| Team purchase payment (`mgmt:capability/team-purchase-payment`) | precedes | Fixed-asset accounting | Order only: stage 3 before stage 4 |
| Company card administration (`mgmt:capability/company-card-administration`) | precedes | Fixed-asset accounting | Order only: stage 3 before stage 4 |

No edge is reported to product succession and retirement or product sale and spin-off (stage 1): no context-map row carries the decision to this capability, and what assets a product has is open.

After Finance & Investor Relations 10, in the graph: Fixed asset accounting `requires` Accounting policy maintenance (`mgmt:capability/accounting-policy-maintenance`), because an entry requires a policy in force (precondition 4). A material policy is in force only once agreed by Management Team consensus and passed to the outside auditor.

## Links

- Capability entry: [`../capabilities/fixed-asset-accounting.md`](../capabilities/fixed-asset-accounting.md)
- Specification: [`../specifications/fixed-asset-accounting.feature`](../specifications/fixed-asset-accounting.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Finance & Investor Relations 10 (entries require an accounting policy in force).
- Cross-domain contracts it relies on: none written; no context-map row carries a report to this capability.

## Open questions

1. The capitalisation and depreciation policy (entry, open question 1). Precondition 4 cannot be met until it is recorded; guarantee 7 holds meanwhile. Confirmed: entries require a policy in force (Finance & Investor Relations 10).
2. A product's assets at a wind-down (entry, open question 2).
3. The missing rows from Workplace technology & support, Procurement and Team budget & profit-share allocation (entry, open question 3).
4. Whether the two registers must agree (entry, open question 4).
5. Who approves a capitalisation, and which entries are judgements (entry, open question 5); the Financial controller approves a disposal.
6. An entry for a closed period (entry, open question 6).
