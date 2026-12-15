---
id: bss:catalog/policy/procurement-advice-is-advisory
status: accepted
steward: bss:role/sourcing-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes:
  - bss:domain/procurement-vendors
  - bss:capability/budget-and-limit-guidance
  - bss:capability/sourcing-options-advice
  - bss:capability/quote-comparison
  - bss:capability/purchase-requirements-definition
  - bss:capability/vendor-selection-guidance
  - bss:capability/vendor-performance-review-guidance
  - bss:capability/renewal-and-exit-advice
  - bss:capability/vendor-security-requirements-guidance
  - bss:capability/vendor-dependency-advice
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
---

# Procurement advice is advisory: the team buys

Procurement Advisory gives advice and guidance only. A Product Team places its own orders and manages its own vendors within its limits, and the Management Team's Payables pays. Giving the advice places no order, pays nothing, chooses no vendor for the team and is never a routine approval of a purchase.

This is a draft. It restates recorded text and is not agreed until the steward approves it.

## Where it is recorded

- Business Support domain map, Procurement Advisory: "Advice and guidance; the Product Team buys. A team places its own orders and manages its own vendors within its limits, and the Management Team's Payables pays. The Management Team buys for the corporation." (`ontologies/business-support/domain-models/domain-map.md`, "Domains and subdomains").
- The same map, Scope decisions, "Procurement": "**Advice and guidance only.** Product Teams place their own orders and manage their own vendors within their limits. The Management Team buys for the corporation and pays suppliers."
- The same map, Decisions from review, "Who buys, and who advises?": "a Product Team places its own orders and manages its own vendors, with Business Support's advice, and the Management Team's Payables pays."
- Business Support context map, design principle 2, "Enable, don't gate": "Interfaces carry advice, options and services." (`ontologies/business-support/domain-models/context-map.md`).

## What it does not change

- The limits for outside buying, delegated signature and team pricing are set by the Management Team and published by Business Support in the service catalog (domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?"). Advice is given within them. This rule does not let a team go beyond them, and it does not let Procurement Advisory set, change or waive one.
- A purchase above the outside-buying limit takes the above-limit route: the Management Team decides it in Governance (`mgmt:capability/above-limit-purchase-decision`; Management decisions C-15, Q-024, D-06 and D-07), and the advice says that the purchase is above the limit. Which Governance role decides stays open (Management open question 13).
- Buying a service from outside is "Allowed, within limits" (domain map, Scope decisions, "Buying services from outside").
- The non-negotiable legal, security, privacy and financial constraints still apply, with an explanation and help to meet them (context map, design principle 2).

## Classification

`application-policy`: a choice about how Durion works that a recorded decision could change.

## Open questions

- Whether one Business Support-wide rule should replace the per-domain rules (this one, `financial-advice-is-advisory` and `screening-is-advisory`) is for the steward; the same question is open on those entries.
- The sources state the rule for Product Teams. Whether Procurement Advisory also advises the Technical Team or Business Support's own buying is not recorded.
