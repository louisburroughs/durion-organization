---
id: pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion
status: accepted
steward: pt:role/retirement-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/product-succession-continuity
  to: mgmt:subdomain/product-portfolio-management
  carries: the report that a retirement's steps are done; the confirmation that the retirement is complete back
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/product-succession-continuity, mgmt:subdomain/product-portfolio-management]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-030)
  - ontologies/management/domain-models/reviews/open-register-5/ (pt5-028)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 12)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-139)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-038; R-43, pt3-083)
  - pt:catalog/contract/product-retirement-execution
  - mgmt:catalog/contract/product-succession-and-retirement
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
---

# Product succession & continuity to Product portfolio management, retirement completion: cross-domain contract

Promises Product portfolio management that, once a retirement it decided has been carried out, the product's team tells it so, once, when the last step of the retirement plan is recorded. Promises the team that the confirmation that the retirement is complete comes back on the same link, so the team can record the retirement as complete. Written for the third open register, pt3-038 option B (10 December 2026): the report alone, with no separate team consensus on completion. Which role confirms is R-43 (pt3-083): the Portfolio steward, on the Retirement coordinator's report. *Proposed:* the contract id and the grouping of what is exposed and required.

## Context-map link realized

- Product Team context map, Management Team: "Product succession & continuity | The report that a retirement's steps are done, to Product portfolio management; its confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as done) back (Q-139) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, Product Teams: "Product Teams | Product portfolio management | The report from the team's Product succession & continuity that a retirement's steps are done; Product portfolio management's confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as done) back (Q-139) | Two-way" (`ontologies/management/domain-models/context-map.md`).

## Owner

Product succession & continuity (Product Team, Product Evolution) owns the meaning of the report. The meaning of the confirmation sits in Product portfolio management (Management Team, Strategy & Governance); the Portfolio steward gives it at the close of the product in the portfolio (Legal 12; Q-139). The retirement and its completion stay reserved to the Management Team (`mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The report that the team's steps are done | That every step of the retirement plan has been recorded as done where it sits (customers given notice, data returned or deleted under the data rules, data kept under a legal hold or the retention schedule counted as done, contracts and vendors ended, the product switched off). Event `pt:event/product-retirement-execution/retirement-steps-done`, emitted by `pt:operation/product-retirement-execution/record-retirement-step` | no | When the last step of the plan is recorded |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The confirmation that the retirement is complete | Product portfolio management's confirmation, given by the Portfolio steward (R-43) in `mgmt:operation/product-succession-and-retirement/record-succession-decision`, which consumes the report. Sent as `mgmt:event/product-succession-and-retirement/retirement-completion-confirmed` (the id Management named, fourth open register pt4-030; confirmed under pt5-028) and consumed by `record-retirement-complete` (fifth open register pt5-028) | no | Before `pt:operation/product-retirement-execution/record-retirement-complete` records the retirement as complete |

## Permitted interactions

The report is an **agreed message** and the confirmation is the answer on the same two-way link. Neither is an approval gate on the team's work: every step is already done when the report goes.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product succession & continuity (Product Team) | Send the report once the last step is recorded; record the retirement as complete once the confirmation is back | Record the retirement as complete before the confirmation; close the product in the portfolio |
| Product portfolio management (Management Team) | Confirm that the retirement is complete; *Proposed:* or say which step it does not accept as done | Carry out a step of the retirement in the team's product |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Retirement plan | Product Team | *Proposed* term in `pt:catalog/contract/product-retirement-execution`; in the glossary as a proposed name |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The report is to be sent and a step of the plan is not recorded as done | `pt.not-ready.retirement-steps-not-complete` | Nothing: nothing is sent |
| *Proposed.* A retirement is looked for and none exists for the product | `pt.not-found.product-retirement-not-found` | Nothing |

## Links

- Capability contracts: [`product-retirement-execution.md`](product-retirement-execution.md) (Product Team); [`product-succession-and-retirement.md`](../../../management/knowledge-catalog/contracts/product-succession-and-retirement.md) (Management).
- Rules: [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)
- Decisions: Legal 12 (Business Support); open register 2, Q-139; third open register pt3-038 and R-43.

## Open questions

1. *Settled (fourth open register pt4-030; fifth open register pt5-028, 11 December 2026):* `mgmt-strategy-governance` named the event id of the confirmation back, `mgmt:event/product-succession-and-retirement/retirement-completion-confirmed`, and `record-retirement-complete` consumes it.2. What Product portfolio management does when it does not accept a step as done is not recorded.
