---
id: mgmt:catalog/capability/funding-envelope-accounting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/funding-envelope-accounting]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting and Capital planning; Decisions from review, the corporation's own capital spending)
  - ontologies/management/domain-models/context-map.md (section 1, links of Accounting & financial reporting, Capital planning and Existing investor relations; section 2, Finance & Investor Relations)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-catalog/glossary.md (Funding envelope; Capital allocation)
  - mgmt:catalog/capability/capital-allocation
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 3)
---

# Funding envelope accounting

Tracks each product's and team's spending and results against its funding envelope in the books, giving capital planning and investor reporting the use of capital and returns.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The funding envelope itself is set in Capital planning ([Capital allocation](capital-allocation.md)); here it is recorded in the books and tracked, never set or changed.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Treasurer (the funding envelopes set in capital planning); Portfolio steward (use of funded-product results in the investment cases).
- In the journey *Authorizing and establishing a new venture*, stage 4 ("Funding envelope") names only the Treasurer (journey map). The decision of 7 December 2026 (Finance & Investor Relations 1) has the stage name its owner, the Financial controller; the journey map still needs the change.

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: tracking spend and results against each envelope is a calculation from the books with no judgement.

## Starts when

Either of two things happens (both candidates, from the journey maps):

- A capital allocation is decided and its funding envelopes are to be recorded in the books (`mgmt:journey/portfolio-capital-allocation`, stage 6; for a new venture, `mgmt:journey/venture-financial-setup`, stage 3, and `mgmt:journey/new-venture-to-running-team`, stage 4).
- A period is closed (trigger of `mgmt:journey/team-spend-and-results-reporting`; `mgmt:journey/period-close`, stage 6).

## Ends when

The funding envelope is in the books against its product and team; and, after each close, the period's spending and results of each product and team stand against its funding envelope, and Capital planning and investor reporting have the use of capital and returns (graph description; Management context map, Accounting & financial reporting to Capital planning, "Actuals": "Plans are tracked against actuals").

## Exceptions

Settled by a recorded decision, a map or a catalog entry:

- A product and team has no funding envelope: nothing is tracked as an envelope for it, and none is made up here. An envelope comes only from the decided capital allocation (Management glossary, "Funding envelope"; [capital allocation contract](../contracts/capital-allocation.md), guarantee 5).
- The corporation's own capital spending: it has no funding envelope, so it is not tracked here. It is planned in Team budget & profit-share allocation ([Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md)).
- The capital allocation is not decided: nothing is recorded as an envelope. It is decided only once the Management Team has agreed it by consensus and the board has approved it (Finance & Investor Relations 2); a finance system change for it is made only after that, and only when an envelope needs new accounts or forms (Finance & Investor Relations 3).

Not settled; each is an open question:

- Spending goes beyond the funding envelope.
- An envelope changes, is released or is transferred between planning rounds.
- Figures are asked for a period that is not closed.
- What a funding envelope contains, so what "against the envelope" compares.

## Rules it depends on

- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft).
- "Only disclosed figures leave the domain" (Management context map, section 2, Finance & Investor Relations). Recorded on the map; no catalog entry exists, because the disclosure policy it rests on sits in Governance and is not in the catalog. This capability gives its figures to subdomains of its own domain; what investors are told sits in Existing investor relations.
- No policy or invariant of its own was written: no domain map, decision or operating-model line states a rule for tracking against an envelope (see Open questions).

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 4, "Funding envelope".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/portfolio-capital-allocation` (stage 6, "Recording of envelopes in the books and notice to teams"), `mgmt:journey/investor-reporting-cycle` (stage 1), `mgmt:journey/venture-financial-setup` (stage 3), `mgmt:journey/period-close` (stage 6), `mgmt:journey/team-spend-and-results-reporting` (stage 2, "Comparison against funding envelopes"), `mgmt:journey/portfolio-review-cycle` (stage 4); in the Business Support graph `bss:journey/plan-does-not-fit` (stage 6) and `bss:journey/new-product-economics` (stage 3); and in the Product Team graph `pt:journey/new-product-initial-budget` (stage 2) and `pt:journey/product-results-and-portfolio-exchange` (stage 4).

## Specification

[`../specifications/funding-envelope-accounting.feature`](../specifications/funding-envelope-accounting.feature)

## Contract

[`../contracts/funding-envelope-accounting.md`](../contracts/funding-envelope-accounting.md) (draft). No cross-domain contract was written: what this capability gives to Capital planning and Existing investor relations stays inside Finance & Investor Relations, and no context-map row carries anything from it to another domain or team (Open questions 2 and 3).

## Personal data

None. A funding envelope is set for a product and team, never for a person, and the tracking is by product and team. Payroll costs enter each team's books from Payroll & benefits (context map); whether tracking by team could expose one person's pay in a very small team is not recorded (Open questions 10).

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or accounting-standard rule. Points still needed are in Open questions 11.

## Open questions

1. **What a funding envelope contains** (an amount, a period, conditions, phasing) is not defined (Management glossary; capital allocation entry, open question 4). Until it is, "spending and results against the envelope" cannot be stated more exactly, Whether the Business Support, Technical and Management Teams have an envelope is settled: they do not; only Product Team ventures have one, and the other three teams work from their operating budgets (fifth open register, mgmt5-004 (b), draft). A venture's envelope reaches the books from Product portfolio management as a separate funding record, which Product portfolio management owns and of which this capability keeps a copy (mgmt5-001, pt5-040).
2. **How the tracking reaches Product portfolio management.** The graph ties this capability to Product portfolio management ("destination of funded-product results for the investment cases") and several journeys use it beside Investment case management, but no context-map row runs from Accounting & financial reporting to Product portfolio management. Whether the results go directly or through Capital planning is not recorded.
3. **How the tracking reaches a team or Business Support: partly settled.** The funding envelope itself reaches teams and Financial Advisory through Product portfolio management, and Payables sends one spend report to the team and to Financial Advisory (Finance & Investor Relations 1). Whether spend against an envelope also travels from here, or only through Product portfolio management, is not stated.
4. **Which subdomain gives investor reporting the use of capital.** The graph says this capability does; the context map's row "Use of capital, returns" runs from Capital planning to Existing investor relations, and the row from Accounting & financial reporting carries "Financial statements". Both are inside the domain, so no contract depends on it, but the two should say the same.
5. What happens when spending goes beyond a funding envelope: who is told, and whether anything stops. No rule exists.
6. How a changed, released or transferred envelope is recorded in the books (capital allocation entry, open question 6).
7. Whether figures may be given for a period that is not closed, and how they are marked. The journeys start the comparison when a period is closed.
8. What "results" and "returns" mean for a product that is not yet profitable (Product Team domain map, open question 4, profit definitions).
9. The Financial controller is to be named on stage 4 of *Authorizing and establishing a new venture* (Finance & Investor Relations 1; graph change pending). That journey has no stage for opening the new team's accounts, which `mgmt:journey/venture-financial-setup` places at its stage 3; how the two journeys join is not recorded.
10. Whether tracking by team needs a safeguard where a team is small enough for payroll costs to show one person's pay. For Business Support's Data management & security to say; nothing is recorded.
11. Outside evidence is missing (US first, Delaware for the entity; then Canada): whether the accounting standards the books follow, investor agreements or credit facility covenants require the use of capital to be tracked or reported in a set way, and how long the records must be kept. None of these is in the RAG.
