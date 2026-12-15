---
id: mgmt:catalog/capability/calculated-allocation-confirmation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/calculated-allocation-confirmation]
sources:
  - "ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting: profit participation rules Business Support applies)"
  - ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting, profit participation rules and calculated allocations)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/profit-participation-determination, stage 3)
  - ontologies/management/knowledge-graph/graph.yaml (capability)
  - mgmt:catalog/capability/profit-participation-rule-setting
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-002)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-003)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-004)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-006)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-018)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-020)
---

# Calculated allocation confirmation

Confirms, against the books, each team's profit share as calculated by Business Support, before the figures are issued to the team.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team (open register item mgmt-077, confirmed 9 December 2026). (A subdomain says where the responsibility lives; it does not act.) The calculation sits in Business Support's Product economics & profit participation subdomain; the rules it applies are set in [Profit participation rule-setting](profit-participation-rule-setting.md); the team's allocation of its resulting share sits in the team's own subdomain.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`) (The Board, 9 December 2026: open register confirmations, point 3). The role itself is a candidate and not agreed.
- Business Support's Profit participation calculator reviews and returns the calculated allocation; it does not confirm.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with secondary mode deterministic. Provider: in-house (open register item bss-027, confirmed 9 December 2026). A person in Accounting & financial reporting confirms before the figures issue; the comparison of the calculated figures with the books can run by rule.

## Starts when

A Business Support role has reviewed a calculated allocation and returned it to Accounting & financial reporting (Financial Advisory 9; `bss:capability/profit-participation-calculation`, the operation that returns the approved result).

## Ends when

The calculated allocation is confirmed, and Business Support is told on the event `calculated-allocation-confirmed`, so that it may issue the figures to the team; or the person declines to confirm, nothing is issued, Business Support is told on the event `calculated-allocation-declined` with the reason, and the calculation is made again (second open register, mgmt2-006, bss2-020, confirmed 10 December 2026).

## What is tested against the books

Decided (second open register, mgmt2-004, confirmed 10 December 2026). The confirmation tests three things and nothing else:

1. Each team's results the calculation used equal that team's closed results for the period in [Team and consolidated bookkeeping](team-and-consolidated-bookkeeping.md).
2. The sum of the teams' shares equals the participation total the rules give on the closed consolidated results.
3. The rules version applied is the one in force for the period in [Profit participation rule-setting](profit-participation-rule-setting.md).

It does not re-judge how the rules were applied to a team; that dispute keeps the Financial Advisory 9 route.

## Exceptions

Settled by a recorded decision:

- Figures that feed people's pay are confirmed here against the books before issue; Business Support issues nothing unconfirmed (Financial Advisory 9).
- A team's dispute of a figure goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9). That dispute is not handled by this capability.
- A decline carries a reason, in words, stating which of the three tests failed and the difference found, with no personal data; it goes to Business Support (`bss:subdomain/product-economics-profit-participation`) with the decline (second open register, mgmt2-005).

Not settled; each is an open question:

- How often a declined calculation may be repeated.
- Whether an allocation ever names a member (cross-domain contract, open question 3).
- Whether the Financial controller (accountable, chosen 9 December 2026) also confirms each allocation, or another role does (a role question).

## Rules it depends on

- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft).
- No external constraint is linked.

## Used by

- `mgmt:journey/profit-participation-determination`, stage 3, "Confirmation of the shares and recording of the liability". The stage's gap reads, as decided (second open register, mgmt2-003): "The shares are confirmed against the books in `mgmt:capability/calculated-allocation-confirmation` before Business Support issues them; a team's dispute of a confirmed share goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9)."
- `bss:journey/profit-participation-calculation`, stage 4, "Return of the calculated allocations to the Management Team"; Business Support's `bss:capability/profit-participation-calculation` `requires` this capability (second open register, bss2-018, Board answer 2).

## Specification

[`../specifications/calculated-allocation-confirmation.feature`](../specifications/calculated-allocation-confirmation.feature)

## Contract

[`../contracts/calculated-allocation-confirmation.md`](../contracts/calculated-allocation-confirmation.md) (draft)

## Open questions

1. Who confirms as a role (a role question, parked under Management open question 13). *What is tested is settled* (mgmt2-004, above).
2. What bounds repeated declines. *That a decline carries a reason is settled* (mgmt2-005).
3. Whether an allocation can name a member, which would make it personal data (contract of the profit participation rules, open question 3).
4. *Settled* (mgmt2-006, bss2-020): the confirmation reaches Business Support on `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` (confirmed outcome only), consumed by `bss:operation/profit-participation-calculation/issue-profit-participation`; a decline on `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, carrying the reason, consumed by `bss:operation/profit-participation-calculation/propose-profit-participation` to start the recalculation.
