---
id: pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/product-roadmap-improvement
  to: mgmt:subdomain/product-portfolio-management
  carries: product results ⇄ portfolio decisions, funding, capacity
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/product-roadmap-improvement, mgmt:subdomain/product-portfolio-management]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, pt:catalog/capability/product-results-reporting, pt:catalog/specification/product-results-reporting, pt:catalog/contract/product-results-reporting, pt:catalog/invariant/consensus-not-voting, mgmt:catalog/contract/investment-case-management, "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)", "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11)", "ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)"]
---

# Product roadmap & improvement to Product portfolio management, product results: cross-domain contract

Promises Product portfolio management that the product results a Product Team sends are the ones the team's accountable role approved; and promises the team that the portfolio decisions, funding and capacity that come back are held as they were passed. This contract covers the product results the Product Team exposes; what comes back is described only as far as the team needs it (open question 2).

## Context-map link realized

- Product Team context map, Management Team: "Product roadmap & improvement | product results ⇄ portfolio decisions, funding, capacity | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, Product Teams: "Product Teams (Positivity, Product B, Product C) | Product portfolio management | Portfolio decisions, funding, capacity; product results back | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently, and the Management map names "Product Teams" as a whole where the Product Team map names the subdomain. The front matter copies the Product Team's row; neither wording is chosen over the other (open question 1).

## Owner

Product roadmap & improvement (Product Team, Product Evolution) owns the meaning of what it exposes: the product results. The meaning of what comes back, the portfolio decisions, funding and capacity, is owned on the Management Team's side, where the portfolio is held in Product portfolio management and funding envelopes are set in Capital planning (Management domain map; Management context map, "Capital planning | Product portfolio management | Funding envelopes"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The product results report | A product's results, as the Roadmap steward approved them. It carries the team's health and financial risk (Strategy & Governance 11). *Proposed:* Open: which other results, and for which period (open question 3) | *Proposed:* no (*Proposed:* it names no customer or person) | When the Roadmap steward has approved the draft (`pt:catalog/contract/product-results-reporting`, precondition 1). *Proposed:* Open: how often (open question 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Portfolio decisions | What the Management Team has decided about the product in its portfolio | no | *Proposed:* Open: nothing says a decision follows each report, or by when (open question 4) |
| Funding | The funding the Management Team has set for the product and team | no | *Proposed:* Open (open question 4) |
| Capacity | The capacity the Management Team has agreed for the product and team | *Proposed:* no (*Proposed:* it names no person; open question 6) | *Proposed:* Open (open question 4) |

## Permitted interactions

Outward this is an **agreed message**: the team reports, and the report is not a request for approval of the team's own work. Inward it carries **decisions the Management Team holds** (the portfolio, and capital for it); they are not a routine approval gate on the team's roadmap or budget. Whether a portfolio decision binds the roadmap is not recorded (open question 5).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product roadmap & improvement (Product Team) | Send a product results report its accountable role has approved; hold portfolio decisions, funding and capacity as received | Send a draft that is not approved; make, change or interpret a portfolio decision, funding or capacity; treat funding received as a revised operating budget before the team agrees one by consensus |
| Product portfolio management (Management Team) | Use the results it receives (for the investment case: `mgmt:catalog/contract/investment-case-management`, precondition 2); pass portfolio decisions, funding and capacity to the team | *Proposed:* Open: whether it may ask for a report to be changed or redone, and whether it may use this link to approve or decline a team's roadmap or budget (open question 5) |

A request by the team for funding beyond its budget is not carried by this contract: it is a separate funding request to Product portfolio management, where it is decided with Capital planning (decisions from the steward survey, Finance 9).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Product results | Management Team | Defined there as what a Product Team sends back to Product portfolio management. The Business Support glossary defines the same words as the product's actual figures (the product-level P&L view); the Product Team glossary has no entry. One meaning or two is open (open question 8) |
| *Proposed.* Product results report | Product Team | Proposed term; not yet in a glossary |
| *Proposed.* Portfolio decision | Management Team | Not yet in the Management glossary. The Business Support glossary has only "Portfolio decision (on a product's ending)" |
| Funding envelope | Management Team | In the glossary. Whether the "funding" of this row is the product's and team's funding envelope is not recorded |
| *Proposed.* Capacity (portfolio) | Management Team | Proposed term; not yet in a glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The Roadmap steward has not approved the draft | `pt.not-ready.product-results-report-not-approved` | Nothing: nothing is sent |
| *Proposed.* The team has sent no results | `mgmt.not-ready.product-results-missing` (Management Team's code) | Obtain the results from the Product Team; no investment case is drafted on assumed results |
| Something not from Product portfolio management is put forward as a portfolio decision, funding or capacity | `pt.not-permitted.portfolio-decision-not-from-portfolio-management` | Nothing: it is not recorded as received |
| *Proposed.* It cannot be said which results the report must hold | `pt.undecided.product-results-content-undefined` | Nothing until the open question is answered |
| *Proposed.* The team disagrees with a portfolio decision | `pt.undecided.portfolio-decision-contested-by-team` | Nothing until the open question is answered; the decision is held as received |
| *Proposed.* Product portfolio management cannot pass on a decision, funding or capacity | Open: the code belongs to the Management Team's side | Open |

## Links

- Capability contracts on each side: [`product-results-reporting.md`](product-results-reporting.md); Management side: [`investment-case-management`](../../../management/knowledge-catalog/contracts/investment-case-management.md) takes the results in. Which Management capability passes portfolio decisions, funding and capacity to the team is open in that contract (its open question 3).
- Specifications: [`../specifications/product-results-reporting.feature`](../specifications/product-results-reporting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Strategy & Governance 11; Finance & Investor Relations 1; Product Team Finance 9. Product Team domain map, Product Evolution row "Product roadmap & improvement"; Management domain map, Product portfolio management row.

## Open questions

1. The two context maps word what crosses differently, and one names the team where the other names the subdomain; which wording stands is not chosen here.
2. The inward half (portfolio decisions, funding, capacity) is the Management Team's to define. No Management capability is recorded as passing it to the team (`mgmt:catalog/contract/investment-case-management`, open question 3), and funding envelopes travel to the team through Product portfolio management (Finance & Investor Relations 1), on this row's inward half; which Management capability sends them is still open (`mgmt:catalog/capability/capital-allocation`, open question 3). Needs agreement from `mgmt-strategy-governance` and `mgmt-finance-investor-relations`.
3. Which results are reported, for which period and how often. Settled in part (Strategy & Governance 11): the report carries the team's health and financial risk.
4. Whether a portfolio decision, funding or capacity is due after a report, and by when.
5. Whether a portfolio decision binds the team's roadmap, and what Product portfolio management may ask of a report.
6. What "capacity" means on this link and whether it can name a person.
7. *Settled (Finance 9):* a team asks for funding beyond its budget by a separate funding request to Product portfolio management, where it is decided with Capital planning; the request does not cross this link.
8. "Product results": one meaning or two across the Business Support and Management glossaries.
9. Other journeys send a referral of a reserved change, a risk report and a report of a completed retirement through the same capability; whether those cross under this row is not recorded. This contract does not cover them.
