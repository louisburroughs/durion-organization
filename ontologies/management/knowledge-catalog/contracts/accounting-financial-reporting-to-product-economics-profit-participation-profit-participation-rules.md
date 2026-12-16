---
id: mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/accounting-financial-reporting
  to: bss:subdomain/product-economics-profit-participation
  carries: "Profit participation rules out; calculated allocations back for confirmation against the books, and the confirmation of each calculated allocation, or its decline with the reason, out; disputes on the rules passed on"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/accounting-financial-reporting
  - bss:subdomain/product-economics-profit-participation
  - mgmt:capability/profit-participation-rule-setting
  - mgmt:capability/calculated-allocation-confirmation
sources:
  - ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting, two-way)
  - ontologies/business-support/domain-models/context-map.md (Management Team; Product economics & profit participation, "profit rules ⇄ allocations")
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the profit participation rules?")
  - mgmt:catalog/capability/profit-participation-rule-setting
  - mgmt:catalog/capability/calculated-allocation-confirmation
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-027)
  - mgmt:catalog/specification/profit-participation-rule-setting
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-006)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-020)
---

# Profit participation rules: cross-domain contract

Accounting & financial reporting makes the profit participation rules in force known to Business Support's Product economics & profit participation, which applies them and returns the calculated allocations. It covers the rules going out; the allocations coming back are named, and their meaning is Business Support's to state.

## Context-map link realized

| Map | Row |
| --- | --- |
| [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) | Business Support Team, Accounting & financial reporting: "Profit participation rules out; calculated allocations back for confirmation against the books, and the confirmation of each calculated allocation, or its decline with the reason, out; disputes on the rules passed on" (Two-way) |
| [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md) | Management Team; Product economics & profit participation: "profit rules ⇄ allocations; calculated figures for confirmation against the books, and the confirmation, or the decline with the reason, back; disputes on the rules passed on; a disputed figure where the books are wrong, passed on for correction at source" (Two-way) |

The two maps word the row differently ("profit participation rules" and "profit rules"; "calculated allocations" and "allocations"). Both are quoted; see open question 1. The Business Support map adds, in its text, that the Management Team "sets the rules Business Support applies (profit rules, ...)".

## Owner

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of the profit participation rules (Management domain map, Decisions from review, "Who owns the profit participation rules?"). Product economics & profit participation (Financial Advisory, Business Support Team) applies them. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/profit-participation-rule-setting`. The link is two-way: who governs the returning half (the calculated allocations) is open question 2.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The profit participation rules in force | The rules, with the period from which each applies. What the rules contain is in the policy `profit-participation-rules-set-by-management-applied-by-business-support`, points 4 to 10 (profit for profit sharing is Financial Advisory's definition, C-04); the reserve's percentage, the percentages and Product Team payout timing are still to be set | no | When at least one rule is in force (capability contract, precondition 1 and guarantee 1) |
| A change to the rules in force | The changed rules and the stated period from which they apply | no | When the change is approved and published (outcome of `mgmt:journey/profit-participation-rule-change`) |
| The confirmation of a calculated allocation | That the allocation was confirmed against the books (the confirmed outcome only); event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed`, consumed by `bss:operation/profit-participation-calculation/issue-profit-participation` | no | When a person in Accounting & financial reporting confirms it (`mgmt:catalog/contract/calculated-allocation-confirmation`; second open register, bss2-020) |
| The decline of a calculated allocation, with its reason | That the allocation was not confirmed, which of the three tests failed and the difference found, naming no person; event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, consumed by `bss:operation/profit-participation-calculation/propose-profit-participation` to start the recalculation | no | When a person in Accounting & financial reporting declines it (second open register, mgmt2-005, mgmt2-006) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Calculated allocations | Each team's share as calculated under the rules, reviewed by a Business Support role | *Proposed:* no. Open: whether an allocation ever names a member (open question 3) | After the rules are applied and before the figures are issued: Accounting & financial reporting confirms them against the books (Business Support decision Financial Advisory 9) |
| A dispute on the rules | A team's disagreement with a rule, after Product economics & profit participation has heard it first (Financial Advisory 9) | no | When a dispute turns on the rules rather than on their application |

## Permitted interactions

Kind of interface. *Proposed:* a published constraint of the Management Team that Business Support applies, with the result returned as an agreed message. The maps give only the direction (Two-way), not the kind.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Accounting & financial reporting | Set, change and make known the profit participation rules | Make known as a rule a proposal, a modelled effect, or a rule the Management Team is paid under that the board has not approved (capability contract, guarantees 3 and 7) |
| Accounting & financial reporting | | Calculate a team's share in place of Business Support (capability contract, guarantee 2) |
| Accounting & financial reporting | Confirm the calculated figures against the books before they are issued, and take a dispute on the rules (Financial Advisory 9) | Let figures that feed people's pay be issued unconfirmed |
| Product economics & profit participation | Apply the rules in force when it calculates each team's share, and return the calculated allocations | Decide or change a rule ("Financial Advisory applies the rules and does not decide them", gap text in `bss:journey/profit-participation-query`, stage 5) |
| Product economics & profit participation | | Supply a rule of its own where none covers a case; the case goes back as undecided |

A team's dispute goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9; agreed by Finance & Investor Relations in pass 2 of the survey knock-on).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Profit participation | pt | Defined for a Product Team only ("the agreed percentage of a product's net subscription profits"); no glossary defines it for the other three teams |
| Profit participation rules | none | Used in the Management domain map and both context maps; in no glossary (reported for the Management glossary) |
| Calculated allocation | bss | Used in the Management context map and defined in the Business Support glossary. Not the same thing as a team's own allocation of its share to marketing, bonuses or R&D |
| Closed period | mgmt | The period whose results a share is calculated from |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The rules are asked for and none is in force | `mgmt.not-ready.profit-participation-rules-not-in-force` | Business Support calculates nothing and waits |
| A case arises that no rule in force covers, the year of a move included until Accounting & financial reporting publishes the time-split rule (Human Resources 14) | `mgmt.not-ready.profit-participation-rules-not-in-force` (replaces the retired `mgmt.undecided.profit-share-apportionment-in-year-of-move`; open register 2, Confirmation 16) | Business Support calculates nothing for that case, returns it to Accounting & financial reporting as undecided, and waits for the rule |
| Calculated figures are to be issued before Accounting & financial reporting has confirmed them against the books | `mgmt.not-ready.calculated-allocation-not-confirmed` (open register item mgmt-077) | Business Support holds the figures until they are confirmed |
| Accounting & financial reporting declines to confirm a calculated allocation | `mgmt.declined.calculated-allocation-not-confirmed` (open register item mgmt-077; reason carried, second open register mgmt2-005) | Business Support corrects what the reason names and calculates again |
| *Proposed.* A rule turns on a definition that is not set (the reserve's percentage, set at the first operating budget, P-37; the percentages; Product Team payout timing) | `mgmt.undecided.profit-definitions-not-set` | Business Support stops on that case and the open question is raised |

## Links

- Capability contracts on each side: Accounting & financial reporting: [`profit-participation-rule-setting`](profit-participation-rule-setting.md). Product economics & profit participation: [`profit-participation-calculation`](../../../business-support/knowledge-catalog/contracts/profit-participation-calculation.md).
- Specifications: [`../specifications/profit-participation-rule-setting.feature`](../specifications/profit-participation-rule-setting.feature)
- Rules: [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Decisions: Management domain map, Decisions from review, "Who owns the profit participation rules?"

## Open questions

1. The two context maps word the row differently; neither wording is chosen here.
2. Who governs the returning half. This contract is written by the side that owns the rules; the meaning of a calculated allocation is produced in Business Support, and whether it needs a contract of its own there is open.
3. Whether a calculated allocation is always per team, or can name a member (which would make it personal data). The maps say "each team's share".
4. *Settled* (Business Support decision Financial Advisory 9): a Business Support role reviews the figures that feed pay and Accounting & financial reporting confirms them against the books before issue; a dispute goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules. *Settled* (open register items mgmt-077 and bss-027, confirmed 9 December 2026): the confirming capability is `mgmt:capability/calculated-allocation-confirmation`, `part_of` Accounting & financial reporting, mode ai-led-human-approved (secondary deterministic), provider in-house; its entry, specification, contract and tool design are written ([contract](calculated-allocation-confirmation.md)). *Settled* (second open register, mgmt2-006 and bss2-020, confirmed 10 December 2026): the confirmation and the decline travel back on two events, both carried by this contract (Exposed); the context-map rows carry it.
5. How the rules are made known to the teams themselves. The graph relates the capability to the Product Team's Profit participation allocation ("allocation of the team's resulting share"), but no context-map row carries the rules from Accounting & financial reporting to a team; the teams' maps show profit participation coming from Business Support.
