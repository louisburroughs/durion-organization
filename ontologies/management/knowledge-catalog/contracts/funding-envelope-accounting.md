---
id: mgmt:catalog/contract/funding-envelope-accounting
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/funding-envelope-accounting
graph_nodes: [mgmt:capability/funding-envelope-accounting]
sources:
  - mgmt:catalog/capability/funding-envelope-accounting
  - mgmt:catalog/specification/funding-envelope-accounting
  - mgmt:catalog/contract/capital-allocation
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1, 2, 3)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C-08)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-001, mgmt5-004)
  - mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope
---

# Funding envelope accounting: capability contract

Promises Capital planning and Existing investor relations, inside Finance & Investor Relations, that each funding envelope of a decided capital allocation is in the books against its product and team, and that after each close the spending and results of each product and team stand against its envelope, calculated from the books and nothing else. It never sets or changes an envelope.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The funding envelope for a product and team | Funding envelope, from the decided capital allocation. Open: what it contains (entry, open question 1) | Capital planning (same domain; capital allocation contract, Outputs, "for recording in the books") | no | always |
| The venture envelope set at authorization (amount, time box, milestones) | Funding envelope of a Product Team venture, as Product portfolio management set it; event `mgmt:event/new-venture-authorization/venture-envelope-set` (fifth open register, mgmt5-001 (a), draft) | Product portfolio management (Strategy & Governance; the existing row "Product portfolio management to Accounting & financial reporting", widened), under `mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope` | no | for a Product Team venture only (mgmt5-004 (b)) |
| The accounts of the product and team in the books | That the product and team has its own accounts (domain map: "per-team and consolidated accounts") | Accounting & financial reporting (same subdomain) | no | always |
| That the period is closed | The period's books are closed and final (`mgmt:journey/period-close`, outcome) | Accounting & financial reporting (same subdomain) | no | when spending and results are tracked for a period |
| The closed actuals of the product and team | Spending and results from the books, by product and team | Accounting & financial reporting (same subdomain) | no | when spending and results are tracked for a period |
| Which product and team, and which period | What the use of capital is asked for | Capital planning or Existing investor relations (same domain) | no | when the use of capital is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The funding envelope as recorded in the books | Funding envelope, held against its product and team | Accounting & financial reporting (held there) | no |
| Spending and results against each funding envelope | The period's actuals set against the envelope (context map: "Actuals"; "Plans are tracked against actuals") | Capital planning (same domain) | no |
| The use of capital and returns | The same tracking, for investor reporting (graph description) | Existing investor relations (same domain; only disclosed figures leave the domain). Open: the context-map row for "Use of capital, returns" runs from Capital planning (entry, open question 4) | no |
| *Proposed.* Funded-product results for the investment cases | Open: no context-map row carries it (entry, open question 2) | Open (the graph names Product portfolio management) | no |
| *Proposed.* Spending against the envelope, to a team or to Business Support | Open: no context-map row carries it (entry, open question 3) | Open | no |

## Preconditions

1. *Proposed.* The capital allocation is decided and the product and team has a funding envelope (`mgmt:capability/capital-allocation`, contract guarantees 1 and 5; specification, "A decided funding envelope is recorded in the books for its product and team").
2. The product and team has its accounts in the books (domain map, Accounting & financial reporting; `mgmt:journey/venture-financial-setup`, stage 3; specification, same scenario).
3. For tracking a period: the period is closed (`mgmt:journey/period-close`; trigger of `mgmt:journey/team-spend-and-results-reporting`; specification, "Spending and results are tracked against the funding envelope from the closed books").

## Guarantees

1. *Proposed.* Each funding envelope handed over from a decided capital allocation is in the books against its product and team, as it was set ("A decided funding envelope is recorded in the books for its product and team").
2. After a period is closed, the period's spending and results of each product and team that has a funding envelope stand against that envelope, calculated from the closed books with no judgement added ("Spending and results are tracked against the funding envelope from the closed books").
3. The use of capital and returns against each funding envelope are available to Capital planning and to Existing investor relations; nothing leaves Finance & Investor Relations through this capability ("Capital planning and investor reporting have the use of capital and returns").
4. *Proposed.* No funding envelope is ever shown, recorded or made up for a product and team that has none from a decided capital allocation; that includes the corporation's own capital spending ("Nothing is tracked as an envelope where none was set").
5. The tracking never changes a funding envelope or the actuals in the books ("Tracking never changes a funding envelope or the books").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An envelope is to be recorded and the capital allocation is not decided | `mgmt.not-ready.capital-allocation-not-decided` | Nothing is recorded as a funding envelope (guarantee 4) | Wait for the decision in Capital planning |
| The product and team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | No envelope is recorded and nothing is tracked for it | Have the accounts opened in Accounting & financial reporting, then start again |
| Spending and results are to be tracked or read for a period that is not closed | `mgmt.not-ready.period-not-closed` | Nothing is given as the period's use of capital. Open: whether figures for an open period may ever be given (entry, open question 7) | Wait for the period close |
| The use of capital is asked for a product and team that has no funding envelope | `mgmt.not-found.funding-envelope-not-set` | Nothing is returned as an envelope or as use against one (guarantee 4) | Ask Capital planning whether an envelope was set |
| The corporation's own capital spending is put forward to be recorded or tracked as an envelope | `mgmt.not-permitted.corporate-own-capital-spending` | Nothing is recorded or tracked for it here (guarantee 4) | Take it to Team budget & profit-share allocation |
| *Proposed.* An envelope already in the books is to be changed, released or transferred | `mgmt.undecided.funding-envelope-change-between-rounds` | The envelope in the books stays as it was (guarantee 5) | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The tracking shows spending beyond the funding envelope | `mgmt.undecided.spend-beyond-funding-envelope` | The figures stand as calculated; nothing else follows, because no rule says what does | Stops and raises the open question (entry, open question 5) |
| *Proposed.* An envelope cannot be compared with the books because what it contains is not defined | `mgmt.undecided.funding-envelope-content-not-defined` | Open | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The tracking is asked for from a subdomain or team that no context-map row names as receiving it | `mgmt.undecided.funding-envelope-recipient-not-agreed` | Nothing leaves the domain on an unrecorded link (guarantee 3) | Stops and raises the open question (entry, open questions 2 and 3) |

## Rules enforced

- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: guarantee 4 and the error `mgmt.not-permitted.corporate-own-capital-spending`.
- "Only disclosed figures leave the domain" (Management context map, section 2; no catalog entry yet): guarantee 3.

## Related capabilities

Edges to other capabilities of the journey *Authorizing and establishing a new venture*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Funding envelope accounting | requires | Capital allocation (`mgmt:capability/capital-allocation`) | Precondition 1 holds only because Capital allocation has decided the allocation and set the envelope (capital allocation contract, guarantees 1 and 5, and its output to the books) |
| Funding envelope accounting | precedes | Venture establishment (`mgmt:capability/venture-establishment`) | Order only: the funding envelope is at stage 4 and the forming of the first members at stage 5 (journey map). No source makes the recording in the books a condition of establishment |

## Links

- Capability entry: [`../capabilities/funding-envelope-accounting.md`](../capabilities/funding-envelope-accounting.md)
- Specification: [`../specifications/funding-envelope-accounting.feature`](../specifications/funding-envelope-accounting.feature)
- Rules: [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Management domain map, Decisions from review, "Who plans the corporation's own capital spending?"
- Cross-domain contracts it relies on: [`product-portfolio-management-to-accounting-financial-reporting-venture-envelope`](product-portfolio-management-to-accounting-financial-reporting-venture-envelope.md), for a Product Team venture's envelope (fifth open register, mgmt5-001). It takes the portfolio envelope from [`capital-allocation`](capital-allocation.md) inside the domain; the link [`capital-planning-to-product-portfolio-management-funding-envelopes`](capital-planning-to-product-portfolio-management-funding-envelopes.md) is Capital planning's.

## Open questions

1. What a funding envelope contains, so what the tracking compares (entry, open question 1). Guarantee 2 holds whatever it contains; the error `mgmt.undecided.funding-envelope-content-not-defined` marks it.
2. No context-map row carries the tracking to Product portfolio management, to a team or to Business Support (entry, open questions 2 and 3). Those outputs are Open.
3. The inputs and outputs with Capital planning and Existing investor relations stay inside Finance & Investor Relations, which may share a model; no cross-domain contract is needed for them. Which of the two subdomains gives investor reporting the use of capital is worded differently in the graph and the context map (entry, open question 4).
4. What follows when spending goes beyond an envelope, and how a changed envelope is recorded (entry, open questions 5 and 6).
5. Whether figures for a period that is not closed may be given (entry, open question 7). Precondition 3 rests on the journeys' trigger, not on a recorded rule.
6. **Who sets the envelope this capability books** (The Board, fourth open register, C-08, 11 December 2026, draft): Capital planning sets the portfolio envelope; Product portfolio management sets each venture's envelope (amount, time box and milestones) within it at the investment decision. Precondition 1 and guarantees 1 and 4 still read "from a decided capital allocation". A venture's envelope therefore reaches the books from Product portfolio management, but no context-map row carries it from Product portfolio management to Accounting & financial reporting, and no message is named. Until one is agreed, the preconditions are not reworded; the row is listed in this domain's apply notes as a context-map link to agree with `mgmt-strategy-governance`. **Settled in part** (fifth open register, 11 December 2026, by consent, draft): the envelope travels on the existing row "Product portfolio management to Accounting & financial reporting", widened to carry "The venture envelope set at authorization (amount, time box, milestones)", as the event `mgmt:event/new-venture-authorization/venture-envelope-set`, consumed here (mgmt5-001 (a)). It is a separate funding record, not a budget line: "Product portfolio management sets and owns the record; Accounting & financial reporting keeps the copy it receives on the mgmt5-001 row and tracks spending against it; the first operating budget cites it by venture" (pt5-040). Only Product Team ventures have a funding envelope; the Business Support, Technical and Management Teams work from their operating budgets (mgmt5-004 (b)). The row's cross-domain contract now exists (`mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope`, written by Product portfolio management as sender). Still open: the rewording of precondition 1 and guarantees 1 and 4; no source gives the wording.
