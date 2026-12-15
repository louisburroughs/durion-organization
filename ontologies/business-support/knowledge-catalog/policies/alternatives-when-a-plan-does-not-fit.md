---
id: bss:catalog/policy/alternatives-when-a-plan-does-not-fit
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes:
  - bss:subdomain/pricing-budgeting-expense-advisory
  - bss:capability/funding-and-phasing-options
  - bss:capability/expense-advice
  - bss:capability/budget-and-limit-guidance
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
---

# When a plan does not fit, alternatives are set out, not a refusal

When a team's plan does not fit its budget, the advice from Financial Advisory does not stop at saying so: it sets out funding, phasing or cost alternatives, so the team has a viable path forward. The choice among them, and the choice to take none, stays with the team.

A plan does not fit when, before a Product Team venture's first operating budget, it exceeds the venture's funding envelope; otherwise when it exceeds the team's operating budget (bss4-046; mgmt5-004 (b)).

This is a draft. It restates recorded text and is not agreed until the steward approves it.

## Where it is recorded

- Business Support domain map, Financial Advisory, Pricing, budgeting & expense advisory: "Advice on pricing within limits, expenses, budgets and funding, phasing or cost alternatives when a plan doesn't fit." (`ontologies/business-support/domain-models/domain-map.md`, "Domains and subdomains").
- Operating model, section 09 (evidence, a working draft): "If a path is blocked, help find a viable path forward. Do not simply say no."; and, in the same section's table, instead of "Finance: 'The budget will not allow it.'", enablement means "Explore funding, phasing, pricing or cost alternatives."

## What it does not change

- The alternatives are advice. [Financial advice is advisory](financial-advice-is-advisory.md) holds: the team decides, and no alternative becomes an approval or a condition.
- An alternative does not set or change anything that is decided elsewhere: a funding envelope (set in the Management Team's capital allocation), the Management Team's limits for pricing, outside buying and delegated signature, or any other non-negotiable financial constraint (see "What it does not change" in [Financial advice is advisory](financial-advice-is-advisory.md)).
- It does not promise that a fitting alternative exists. When none fits, the advice says so and names what is missing (the remaining shortfall, or the inputs, funding or scope it lacked), and it is still not a refusal (bss2-023).

## Classification

`application-policy`: a choice about how Durion works that a recorded decision could change.

## Open questions

- The operating model states "help find a viable path forward" for all of Business Support and the Technical Team (section 09, "Transverse Teams"). This entry is written for Financial Advisory only, because the domain map states it there. Whether one wider rule should replace it is for the steward (the same question is open on `financial-advice-is-advisory`).
- The operating model's list has "pricing" among the alternatives; the domain map's subdomain text has "funding, phasing or cost alternatives". Whether a pricing change is one of the alternatives this rule covers is not settled between the two; the domain map is the later text.