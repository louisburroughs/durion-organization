---
id: mgmt:catalog/capability/fixed-asset-accounting
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/fixed-asset-accounting]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Capital planning, "The corporation's own capital spending is planned in the Management Team's own budget, not here")
  - ontologies/management/domain-models/context-map.md (section 1, Payables to Accounting & financial reporting, Accounting & financial reporting to Tax & statutory filings, Procurement to Workplace technology & support)
  - ontologies/management/domain-models/journey-map.md (Financial wind-down of a retired, sold or transferred product, stage 4; Closing the books for a period, stage 3)
  - ontologies/management/knowledge-catalog/glossary.md (Workplace asset register, Asset state, The books, Closed period, Finance system)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - mgmt:catalog/contract/workplace-asset-register
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "proposal"; roles and journeys)
---

# Fixed-asset accounting

Keeps the financial register of the corporation's assets and records their acquisition, depreciation, capitalisation and disposal in the books.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The capability is a proposal of the graph; no domain-map line names it. The financial register kept here is not the [workplace asset register](workplace-asset-register.md), which is kept in Workplace technology & support and records what devices and company software exist, who holds them and their state. The purchases that create assets are placed in Procurement; the corporation's own capital spending is planned in the Management Team's own budget (Team budget & profit-share allocation); the asset and depreciation records go on to Tax & statutory filings for returns (graph edges).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Management Team budget steward (the corporate capital spending plan behind the asset register); Payables specialist (payment records for asset purchases).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-led and human-approved secondary mode. Provider: in-house. Reason given in the graph: the register and depreciation run by rule; capitalisation and disposal judgements are proposed by AI and approved.

## Starts when

An asset of the corporation is acquired, a period's depreciation falls due, or an asset is disposed of. In `mgmt:journey/product-financial-wind-down`, stage 4 ("Provision for remaining obligations and disposal of assets"): a product is being retired, sold or spun off and the assets recorded for it are to be disposed of in the books.

## Ends when

The acquisition, depreciation, capitalisation or disposal is recorded in the books and the financial register shows the asset as it now stands.

## Exceptions

Settled by a map, a decision or a catalog entry:

- Recording in the financial register changes nothing in the workplace asset register and recovers, wipes or disposes of no device (Management glossary, "Workplace asset register").
- Nothing here buys an asset or plans capital spending: buying sits in Procurement and the corporation's own capital spending is planned in the Management Team's own budget ([Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md)).

Rests on the candidate mode, not on a rule:

- A capitalisation or disposal judgement takes effect in the books only once a role holder has approved it.

Not settled; each is an open question:

- The accounting policy on capitalisation and depreciation (what is capitalised, from what amount, over what life).
- What assets a product has in the books, and what "disposal" means when a product is sold, spun off or transferred to another team rather than retired.
- How the reports of devices issued, recovered or disposed of, and of purchases that create assets, reach this capability: no context-map row carries them.
- An entry that belongs to a closed period.

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft).
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft).
- The accounting policies the books follow ([Accounting policy maintenance](accounting-policy-maintenance.md)). None is recorded; an entry requires a policy in force (Finance & Investor Relations 10).

## Used by

- `mgmt:journey/product-financial-wind-down`, stage 4, "Provision for remaining obligations and disposal of assets".
- `mgmt:journey/period-close`, stage 3, "Recording of provisions, accruals and asset entries".
- Also, per the journey map: recording a device loss (stage 5), device receipt and registration (stage 1) and disposal through a vendor (stage 6) in Workplace technology & support's journeys, and recording an asset of the corporation's own capital spending (stage 6); not examined for this entry.

## Specification

[`../specifications/fixed-asset-accounting.feature`](../specifications/fixed-asset-accounting.feature)

## Contract

[`../contracts/fixed-asset-accounting.md`](../contracts/fixed-asset-accounting.md) (draft). No cross-domain contract was written: no context-map row carries anything between this capability and Workplace technology & support, Procurement or Team budget & profit-share allocation; the rows to Tax & statutory filings and from Payables are inside Finance & Investor Relations.

## Personal data

An asset and its value are not personal data. Who holds a device is recorded in the workplace asset register, not here.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states an accounting standard or a tax rule on depreciation. See the run notes, evidence needed.

## Open questions

1. The accounting policy on capitalisation and depreciation is not recorded, and no accounting framework is named for the books.
2. What assets a product has in the books (for example capitalised development or the product's intellectual property, which is owned in Product portfolio management), and how they are treated when the product is retired, sold, spun off or transferred. The journey's stage 4 says "disposal of assets" for all of them.
3. No context-map row carries the device reports from Workplace technology & support, the purchases that create assets from Procurement, or the capital spending plan from Team budget & profit-share allocation.
4. Whether the financial register and the workplace asset register must agree, and what happens when they differ.
5. Who may approve a capitalisation or disposal judgement, and which entries count as a judgement and which run by rule.
6. An asset entry for a period that is closed (the bookkeeping contract stops on the same point).
7. Whether a Product Team's purchases can create assets, and in whose accounts they are held.
8. Outside rules on depreciation for tax and on the records to keep (US federal and state, then Canada) have no source in the RAG.
