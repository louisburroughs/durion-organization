---
id: mgmt:catalog/capability/calculated-allocation-confirmation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/calculated-allocation-confirmation]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting: profit participation rules Business Support applies)
  - ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting, profit participation rules and calculated allocations)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/profit-participation-determination, stage 3)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability; none agreed)
  - mgmt:catalog/capability/profit-participation-rule-setting
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-027)
---

# Calculated allocation confirmation

Confirms, against the books, each team's profit share as calculated by Business Support, before the figures are issued to the team.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team (open register item mgmt-077, confirmed 9 December 2026). (A subdomain says where the responsibility lives; it does not act.) The calculation sits in Business Support's Product economics & profit participation subdomain; the rules it applies are set in [Profit participation rule-setting](profit-participation-rule-setting.md); the team's allocation of its resulting share sits in the team's own subdomain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Financial controller (`mgmt:role/financial-controller`) (The Board, 9 December 2026: open register confirmations, point 3). The role itself is a candidate and not agreed.
- Business Support's Profit participation calculator reviews and returns the calculated allocation; it does not confirm.

## How it is done

Candidate. Mode: AI-led and human-approved, with secondary mode deterministic. Provider: in-house (open register item bss-027, confirmed 9 December 2026). A person in Accounting & financial reporting confirms before the figures issue; the comparison of the calculated figures with the books can run by rule.

## Starts when

A Business Support role has reviewed a calculated allocation and returned it to Accounting & financial reporting (Financial Advisory 9; `bss:capability/profit-participation-calculation`, the operation that returns the approved result).

## Ends when

The calculated allocation is confirmed, and Business Support is told, so that it may issue the figures to the team; or the person declines to confirm, nothing is issued and the calculation is made again.

## Exceptions

Settled by a recorded decision:

- Figures that feed people's pay are confirmed here against the books before issue; Business Support issues nothing unconfirmed (Financial Advisory 9).
- A team's dispute of a figure goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9). That dispute is not handled by this capability.

Not settled; each is an open question:

- What "confirmed against the books" tests: no source records the comparison.
- Whether a declined confirmation needs a stated reason, and how long the calculation may be repeated.
- Whether an allocation ever names a member (cross-domain contract, open question 3).
- Whether the Financial controller (accountable, chosen 9 December 2026) also confirms each allocation, or another role does.

## Rules it depends on

- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft).
- No external constraint is linked.

## Used by

- `mgmt:journey/profit-participation-determination`, stage 3, "Confirmation of the shares and recording of the liability" (proposed use; the graph change is listed in the notes of open register item mgmt-077).

## Specification

[`../specifications/calculated-allocation-confirmation.feature`](../specifications/calculated-allocation-confirmation.feature)

## Contract

[`../contracts/calculated-allocation-confirmation.md`](../contracts/calculated-allocation-confirmation.md) (draft)

## Open questions

1. What the confirmation tests against the books, and who confirms as a role.
2. Whether a declined confirmation carries a reason back to Business Support, and what bounds repeated declines.
3. Whether an allocation can name a member, which would make it personal data (contract of the profit participation rules, open question 3).
4. How the confirmation reaches Business Support: the event is named in Business Support's tool design for profit participation calculation, and Accounting & financial reporting's side is in this capability's tool design.
