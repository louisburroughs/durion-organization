---
id: pt:catalog/capability/financial-risk-reporting
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/financial-risk-reporting]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice
  - pt:catalog/contract/budget-tracking-and-variance
  - pt:catalog/contract/revenue-and-cost-forecasting
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-028)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-032)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-004)
---

# Financial risk reporting

Identifying the financial risks in the product's budget, forecast and P&L and giving them, once approved, as an input to the team's one risk report per cycle (Team risk reporting, `pt:capability/team-risk-reporting`), which goes to the Management Team's Enterprise risk. In the journey "Reviewing the product portfolio" it is one of the four things collected at stage 1, "Collection of product results and health".

## Where it sits

Subdomain **Team budget & P&L**, in the Product Team's **Finance** domain (`pt:subdomain/team-budget-pl`). The domain map gives the subdomain "The team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books."

The graph relates the capability to one other subdomain, Pricing, budgeting & expense advisory. The `relates_to` edge to Enterprise risk and the `precedes` edge to `mgmt:capability/enterprise-risk-register` are removed (pt-032, 9 December 2026): the Enterprise risk link belongs to the team's risk report, and this capability's one outgoing edge towards it is `precedes` `pt:capability/team-risk-reporting`. The `relates_to` edge to Consensus decisions & escalation is removed too (open register 2, pt2-004, carrying pt-028 through): the input stands on the Team finance steward's approval alone. The two removed links are explained below:

- **Enterprise risk** (Management Team; no edge of this capability's own since pt-032): the enterprise risk register that the team's one risk report reaches. Decided 9 December 2026 (L3): the financial risk no longer goes to Enterprise risk on its own. It is an input to `pt:capability/team-risk-reporting` (Project management, Product Team Management domain), which assembles the team's one risk report per cycle ("no risk" when none), approved by the team's consensus, and sends it to `mgmt:capability/enterprise-risk-register`. Event-driven reports (customer data loss, emergency referral) keep their own routes to Enterprise risk; only the periodic financial risk moves into the team report. This capability does not assemble the report: delivery, key-person and continuity content is not Finance's. Cycle and content are Enterprise risk's policy content.
- **Pricing, budgeting & expense advisory** (Business Support Team): advice on the budget and forecast the risks are read from. Row "Team budget & P&L | expense, budget and funding advice | Two-way" (narrowed from "pricing, expense, budget and funding advice" under open register 2, Q-089, 10 December 2026: pricing advice has its own row to Pricing & subscriptions).
- **Consensus decisions & escalation** (Product Team, Management domain; no edge of this capability's own since pt2-004): decided 9 December 2026 (pt-028), the financial-risk input stands on the Team finance steward's approval alone, with no separate consensus on it; the team's consensus approves the whole risk report in Team risk reporting, and that is where the team's agreement on what it reports and how it responds is reached.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team finance steward (`pt:role/team-finance-steward`).
- **Contributing:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`): financial exposure from the team's vendor commitments, and the team's own vendor risk result (kept in Purchasing & outside services; L3).
- **In "Reviewing the product portfolio", stage 1:** Team finance steward, beside the Continuity steward (Product Team) and the Product economics analyst (Business Support Team).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-led and human-approved.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can find and draft the risks, but a report to Enterprise risk carries the team's accountability and needs approval."

## Starts when

- A budget, forecast or P&L review reveals a financial risk, or a risk-reporting point comes round (trigger of `pt:journey/financial-risk-reporting`). When a reporting point comes round is not recorded (open question 4).
- A portfolio review is due, or the strategy changes (trigger of `mgmt:journey/portfolio-review-cycle`; stage 1 collects the report). How the team learns that a review is due has no row (open question 2).

## Ends when

- The Team finance steward has approved the financial risk report and it is ready as an input to the team's risk report (`pt:capability/team-risk-reporting`). It is not sent to Enterprise risk by this capability (L3).
- Or the drafted report is declined, and nothing is reported.

Reporting a risk decides nothing: the team's budget changes only by the team's consensus ([`consensus-not-voting`](../invariants/consensus-not-voting.md)), and assessing and treating the risk for the corporation sits in Enterprise risk (Management Team).

## Exceptions

- **No separate route to Enterprise risk.** Nothing is passed to Enterprise risk from here: the financial risk reaches it only inside the team's one risk report (L3).
- **The team's own vendor's risk.** The team makes and keeps its own supplier risk result in Purchasing & outside services ([`team-vendor-management`](team-vendor-management.md), [`team-vendor-exit-planning`](team-vendor-exit-planning.md)); nobody outside the team approves it. Any vendor risk is stated in the financial part of the report from that result and goes to Enterprise risk by no route of its own.
- **The team's consensus.** Decided 9 December 2026 (pt-028): the financial-risk input to the team risk report stands on the approval of the Team finance steward alone, with no separate consensus on the input; the team's consensus approves the whole report in Team risk reporting, and nothing reaches Enterprise risk before it has.
- **Advice differs from the team's view.** Advice neither approves nor refuses the report ([`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)).
- **The product has no P&L yet.** A new product's budget and forecast may be all there is to read (domain map, open question 4).

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (`pt`, invariant): a report changes no budget.
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (`bss`, policy).

No recorded statement says a Product Team must report financial risk, what counts as one, or when. The nearest recorded decision is about other risk: "Each Product Team reports its own agents' risk to Enterprise risk, as it does other product risk" (domain map, Decisions from review). It is not turned into a rule here.

No legal point is stated here. Whether any financial risk a team reports must be disclosed outside the corporation (US federal and Delaware; Canada) sits with the Management Team and is not in the RAG for this capability.

## Used by

| Journey | Stage |
| --- | --- |
| `mgmt:journey/portfolio-review-cycle`, Reviewing the product portfolio | 1, Collection of product results and health |
| `pt:journey/financial-risk-reporting`, Identifying and reporting the product's financial risks | 1, Identification of financial risks |
| Product Team journey ending in a report of risk to the Management Team | 6, Report of risk to the Management Team |
| Business Support and Product Team budget journeys | named as what the journey leads to |

## Specification

[`../specifications/financial-risk-reporting.feature`](../specifications/financial-risk-reporting.feature)

## Contract

[`../contracts/financial-risk-reporting.md`](../contracts/financial-risk-reporting.md) (draft)

## Open questions

1. Settled (L3): financial risk goes to Enterprise risk only inside the team's one risk report, assembled by `pt:capability/team-risk-reporting` (Project management). Settled (third open register, R-34, The Board, 10 December 2026): the Work coordinator sends the team's report; the reporting cycle is quarterly (P-32). The context-map change is the cartographer's (see the notes file).
2. **Where the portfolio review collects the report from**: from the team directly (stage 1, with no row to Product portfolio management for it) or from the enterprise risk register (stage 2). Needs agreement from `mgmt-strategy-governance` and `mgmt-risk-compliance`.
3. Settled (pt-028, 9 December 2026; carried through as pt2-004): the input stands on the Team finance steward's approval alone; the team's consensus approves the whole report in Team risk reporting, and the capability's `relates_to` edge to Consensus decisions & escalation is removed. (Open question 2 above, on the portfolio review, is not affected.)
4. **What counts as a financial risk, and when a reporting point comes round.** No threshold, list or period is recorded.
5. **What the report contains**: the risk alone, or also the team's response (the Product Team journey's outcome is "The risk and the team's response are recorded").
6. **Personal data.** A risk read from people costs could show a member's own pay; whether a report may do so is not recorded.
7. **The P&L as an input.** Business Support reports and explains the product P&L; it arrives as the one message "team P&L explained", which lands in Team budget & P&L (Financial Advisory 3). The context-map row now ends in Team budget & P&L (bss2-021; Q-089).
