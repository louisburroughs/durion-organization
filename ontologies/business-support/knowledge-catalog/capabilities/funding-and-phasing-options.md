---
id: bss:catalog/capability/funding-and-phasing-options
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/funding-and-phasing-options]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/budget-planning-advice
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/capability/funding-envelope-accounting
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-023)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-046, C-08, P-36, P-37)
---

# Funding and phasing options

Works out funding, phasing or lower-cost alternatives when a team's plan does not fit its budget, so the team has a viable path forward. The alternatives are advice; the choice among them stays with the team.

 It was written for `pt:journey/new-product-initial-budget`, stage 2; the capability's other journeys were not examined.

## Where it sits

Subdomain **Pricing, budgeting & expense advisory**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/pricing-budgeting-expense-advisory`). The domain map gives the subdomain "Advice on pricing within limits, expenses, budgets and funding, phasing or cost alternatives when a plan doesn't fit."

The graph relates the capability to one other place: **Team budget & P&L** (Product Team, Finance; `pt:subdomain/team-budget-pl`), with the role "choice among the options".

## Roles

- **Accountable:** Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`).
- **Contributing:** Product economics analyst (`bss:role/product-economics-analyst`), for the modelling of each option's effect on product results; Sourcing advisor (`bss:role/sourcing-advisor`), for lower-cost sourcing alternatives for the plan.
- **On the team's side:** Team finance steward (`pt:role/team-finance-steward`), who keeps the team's operating budget current so the team can decide by consensus.
- **In this journey's stage 2** ("Clarification of the funding envelope") the journey also names the Portfolio steward (`mgmt:role/portfolio-steward`) and the Financial controller (`mgmt:role/financial-controller`). They act in the Management Team's capabilities of the same stage (Capital allocation, Funding envelope accounting), not in this one.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted** (secondary: AI-led and human-approved), provider **in-house**. Reason given there: "Finding a viable path when a plan does not fit needs judgement and discussion with the team and Management; AI models the alternatives."

## Starts when

A team has a plan that does not fit its budget, or, before its first operating budget, what a newly authorized product needs does not fit its funding envelope, and the team asks for alternatives; or budget planning advice has found that a draft does not fit (Budget planning advice entry, "Exceptions"). Decided 11 December 2026 (fourth open register, bss4-046): before a first operating budget, "its budget" means the product's funding envelope (P-01).

In `pt:journey/new-product-initial-budget` the stage is "Clarification of the funding envelope": a new or receiving team that has taken over a newly authorized venture and its business model outline (stage 1) is working towards its first operating budget (stage 3). Here the capability works against the funding envelope (bss4-046). Extra funding is named only as the team's own request to Product portfolio management (bss2-023).

## Ends when

The team has the alternatives set out, each as advice, and the choice among them is with the team (graph: Team budget & P&L, "choice among the options"). The capability ends with alternatives handed over, never with an approval, a refusal or a decision taken for the team. In this journey the team then drafts and agrees its first operating budget by consensus (stage 3, Operating budget planning and Consensus decision-making, Product Team).

## Exceptions

Settled by a recorded source:

- **The team takes none of the alternatives, or decides differently.** The decision stands; the alternatives are advice ([Financial advice is advisory](../policies/financial-advice-is-advisory.md)).
- **An alternative would need a funding envelope to be different.** The alternative changes nothing: a funding envelope is set only by a role holder's decision in Capital allocation (Management Team; `mgmt:catalog/contract/capital-allocation`, guarantee 5), and the books never change one (`mgmt:catalog/contract/funding-envelope-accounting`, guarantee 5).
- **In the hiring journeys:** taking an alternative does not by itself open a vacancy; the vacancy needs the team's own check to give "fits" against the existing budget (decision of 5 December 2026, Management domain map, Decisions from review; `pt:catalog/contract/operating-budget-planning`, guarantee 6). Not examined further here.

- **The product has no product results and the team has no forecast** (the usual case for a newly authorized product). The alternatives still go out, as partial advice on the budget effect alone, naming the missing inputs; the forecast is used when the team has one and is not required (open register bss-053, 9 December 2026; the same rule as Budget planning advice and Expense advice, Financial Advisory 5). Needs agreement from `pt-finance`.
- **No fitting alternative can be found.** The capability still hands over advice: it states that no funding, phasing or lower-cost alternative makes the plan fit and names what is missing (the remaining shortfall, or the inputs, funding or scope it lacked). It is never a refusal. The team decides by its own consensus what to do next (decided 10 December 2026, open register 2, bss2-023, with `pt-finance`).
- **More funding is what the plan needs.** The advice names the route: a separate funding request from the team to Product portfolio management (Management Team), which decides with Capital planning (Product Team decisions, Finance 9; open register 2, bss2-023). The advice does not make the request; the team decides whether to make it.

Not settled; an open question:

- The funding envelope is not known in Pricing, budgeting & expense advisory.

## Rules it depends on

- [When a plan does not fit, alternatives are set out, not a refusal](../policies/alternatives-when-a-plan-does-not-fit.md) (`bss:catalog/policy/alternatives-when-a-plan-does-not-fit`, draft; written with this entry from the domain map and the operating model, section 09).
- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the team decides; advice never becomes approval; advice is given within the Management Team's limits.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the team's choice among the alternatives, and its budget, are decided by consensus.
- [Portfolio capital is planned apart from the corporation's own capital spending](../../../management/knowledge-catalog/policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): where funding envelopes are set. This capability does not set one.

Not a rule entry, but recorded in the domain map: Business Support is funded by an agreed percentage of total company profits, so teams are not charged for this advice (scope decision "Funding").

## Used by

- `pt:journey/new-product-initial-budget`, "Funding and first budget for a newly authorized product", **stage 2**, "Clarification of the funding envelope", with Capital allocation and Funding envelope accounting (Management Team). The stage carries a gap: "Funding for products that are not yet profitable is an open question in the Product Team domain map (open question 4, profit definitions)."
- Also, in the graphs, not examined for this draft: `bss:journey/plan-does-not-fit` (stage 4, its home journey), `bss:journey/budget-planning-advice` (stage 4), `bss:journey/spend-variance-advice` (stage 4), `bss:journey/over-limit-purchase-advice` (stage 2), `pt:journey/operating-budget-setting` (stage 4), `pt:journey/budget-revision` (stage 2), `pt:journey/new-product-proposal` (stage 4) and `mgmt:journey/portfolio-capital-allocation` (stage 3).

## Specification

[`../specifications/funding-and-phasing-options.feature`](../specifications/funding-and-phasing-options.feature)

## Contract

[`../contracts/funding-and-phasing-options.md`](../contracts/funding-and-phasing-options.md) (draft). Cross-domain: [`../contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`](../contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md) (draft; its "Funding advice" rows are still marked Open there).

## Personal data

None. A plan, a shortfall, a funding envelope and an alternative are facts about a product and a team, never about a person. Whether a plan handed over can show a named member's pay is not recorded (the same point is open on Budget planning advice).

## Evidence

No outside evidence is in the RAG for this capability, and nothing in this entry states a legal rule. See Open questions, 12.

## Open questions

1. *Decided 11 December 2026 (fourth open register, bss4-046):* **what this capability does at "Clarification of the funding envelope".** It applies: before a first operating budget, "its budget" means the product's funding envelope (P-01). Scenario "A new product's needs do not fit its funding envelope". The envelope is never changed by the advice, and extra funding is named only as the team's own request (bss2-023). Who sets a venture's envelope is now settled (C-08: Capital planning sets the portfolio envelope; Product portfolio management sets each venture's envelope within it at the investment decision); how the envelope reaches this subdomain is still open question 4.
2. *Partly decided 11 December 2026 (fourth open register, P-37, P-36):* **funding for products that are not yet profitable** comes from the product's P-01 envelope, counts as a loss carried forward, and is repaid from later profit before any participation is paid (P-37). Each venture's envelope, time box and milestones are set when it is authorized; a review (never automatic closure) opens when losses exceed the envelope for two consecutive quarters or a milestone is missed by more than one quarter, unless the authorization says otherwise (P-36; the agents' note stands: figures are Proposals not checked against a Durion number). Still open: no envelope figure exists, so the alternatives can be named only against an envelope once it is set. *Decided 11 December 2026 (fifth open register, mgmt5-004 (b)):* only Product Team ventures have a funding envelope; the Business Support, Technical and Management Teams work from their operating budgets, so for them the alternatives are always set against the operating budget.
3. *Decided 9 December 2026 (open register bss-053):* **no product results or forecast.** The alternatives go out as partial advice on the budget effect alone, naming the missing inputs; the Product economics analyst models each option's effect on product results only where the team has results. Whether the business model outline or the investment case is also used as the plan is a separate point (open question 7).
4. **How the funding envelope is known here.** No context-map row carries a funding envelope from Capital planning, or the envelope as recorded in the books from Accounting & financial reporting, to Pricing, budgeting & expense advisory or to a Product Team. The maps carry funding to Product Teams only through Product portfolio management ("portfolio decisions, funding, capacity", to Product roadmap & improvement). *Partly decided (open register 3, P-01):* each approved product gets its own funding envelope, an amount and a period drawn from its costed business model; the Management Team sets it at the investment decision, and it is released in phases and reviewed at each one. No figure is set. *Decided 11 December 2026 (fifth open register, pt5-040):* the envelope is a separate funding record, not a line in the operating budget: Product portfolio management sets and owns the record; Accounting & financial reporting keeps the copy it receives and tracks spending against it; the first operating budget cites it by venture. Still open: which row carries the envelope to this subdomain or to the team, and what conditions, if any, it carries beyond amount, period and phases. Needs agreement from `mgmt-finance-investor-relations` and `mgmt-strategy-governance`.
5. *Decided (Product Team decisions, Finance 9; restated in open register 2, bss2-023, 10 December 2026):* **an alternative that needs more funding.** Extra funding is a separate funding request from the team to Product portfolio management, which decides with Capital planning; the advice names that route and does not make the request. The request is the team's (its row is Team budget & P&L to Product portfolio management, "Funding requests; the decision back", Product Team context map; open register 2, pt2-027); Financial Advisory sends no funding case of its own.
6. *Decided 10 December 2026 (open register 2, bss2-023):* **no fitting alternative.** The advice still goes out, says no option fits and names what is missing (the remaining shortfall, or the inputs, funding or scope it lacked); it is never a refusal, and the team decides by its own consensus what to do next.
7. **The business model outline.** The journey starts from it, and it sets out "what it would need before it pays for itself" (Product Team glossary). Whether it is handed to this capability as the plan, and by which link, is not recorded (no context-map row carries it to Team budget & P&L either: Product business model outline entry, open question 5).
8. **Lower-cost sourcing alternatives.** The graph has the Sourcing advisor contribute them. The only context-map row between the two subdomains runs the other way (Pricing, budgeting & expense advisory to Sourcing & purchasing advice, "team budgets").
9. **Pricing as an alternative.** The operating model lists "funding, phasing, pricing or cost alternatives"; the domain map's subdomain text and the graph description list funding, phasing and cost (lower-cost) alternatives. Whether a pricing alternative belongs here or in pricing advice is not settled.
10. **Which teams may use it, whether the alternatives are recorded and for how long, and the service level.** The same three points are open on Budget planning advice (entry, open questions 3, 6 and 7).
11. **The mode and the role names are candidates.** The secondary mode (AI-led and human-approved) would add an approval before alternatives reach the team; nothing decides when it applies.
12. **Outside evidence.** Whether any accounting or tax rule bears on how a phased plan or a funding alternative is presented to a team (US first, federal and the states involved, which are not listed; then Canada) has no source in the RAG. Nothing is stated about it here.
