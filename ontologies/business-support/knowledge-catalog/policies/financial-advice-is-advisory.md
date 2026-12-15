---
id: bss:catalog/policy/financial-advice-is-advisory
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes:
  - bss:domain/financial-advisory
  - bss:capability/budget-planning-advice
  - bss:capability/operating-budget-management
  - bss:capability/funding-and-phasing-options
  - bss:capability/product-p-l-reporting
  - bss:capability/expense-advice
  - bss:capability/budget-and-limit-guidance
  - bss:capability/cost-allocation
  - bss:capability/pricing-advice
  - bss:capability/cost-driver-analysis
  - bss:capability/product-results-explanation
  - bss:capability/credit-and-refund-advice
  - mgmt:capability/common-operating-budget-planning
  - pt:capability/operating-budget-planning
  - pt:capability/revenue-and-cost-forecasting
  - pt:capability/revenue-expectation-forecasting
  - pt:capability/budget-tracking-and-variance
  - pt:capability/profit-share-allocation
  - pt:capability/financial-risk-reporting
  - pt:capability/price-setting
  - pt:capability/service-credit-and-refund-decisions
  - pt:capability/product-p-l-review
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
---

# Financial advice is advisory

Advice given from Financial Advisory is advice; the team advised decides (a Product Team, or another Durion team on its own budget). Advice on pricing, expenses and budgets never becomes approval: a team does not need agreement from Financial Advisory to take a decision that is the team's to take, and giving the advice does not give Business Support a routine veto.

This is a draft. It restates recorded text and is not agreed until the steward approves it.

## Where it is recorded

- Business Support domain map, Financial Advisory: "Advice that helps each Product Team run its business; the Product Team decides." (`ontologies/business-support/domain-models/domain-map.md`, "Domains and subdomains", Financial Advisory).
- Business Support context map, "Between domains", Financial Advisory → Product Teams (open host service): "The team decides; advice never becomes approval." (`ontologies/business-support/domain-models/context-map.md`).
- Operating model, section 09 (evidence, a working draft): the Business Support Team's role is "to help Product Teams achieve their objectives in financially sound and legally compliant ways, not to restrict or review them by default. It advises and the Product Team decides"; and section 10: enablers "do not acquire routine veto authority by providing expertise."

## What it does not change

Stated in the same sources, and not weakened by this rule:

- "Non-negotiable legal, security, financial and contractual constraints still apply. Enablers explain the reasons, help teams meet requirements and escalate reserved decisions when necessary." (operating model, section 10).
- The limits for pricing, outside buying and delegated signature are set by the Management Team and published in the service catalog (Business Support domain map, Decisions from review). Advice is given within them; this rule does not let a team go beyond them.

## Classification

`application-policy`: a choice about how Durion works that a recorded decision could change, not something that must always hold by law or by definition. The steward may prefer `invariant`; that is for the steward to settle.

## Open questions

- What counts as a "non-negotiable financial constraint" that a team must accept as it is has no list in the repository.
- The rule is written for Financial Advisory because that is where the sources state it. Whether one Business Support-wide rule should replace the per-domain rules (this one and `screening-is-advisory`) is for the steward.
