---
id: mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/accounting-financial-reporting
  to: bss:subdomain/product-economics-profit-participation
  carries: "Profit participation rules out; calculated allocations back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/accounting-financial-reporting
  - bss:subdomain/product-economics-profit-participation
  - mgmt:capability/profit-participation-rule-setting
sources:
  - ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting, two-way)
  - ontologies/business-support/domain-models/context-map.md (Management Team; Product economics & profit participation, "profit rules ⇄ allocations")
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the profit participation rules?")
  - mgmt:catalog/capability/profit-participation-rule-setting
  - mgmt:catalog/specification/profit-participation-rule-setting
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
---

# Profit participation rules: cross-domain contract

Accounting & financial reporting makes the profit participation rules in force known to Business Support's Product economics & profit participation, which applies them and returns the calculated allocations. It covers the rules going out; the allocations coming back are named, and their meaning is Business Support's to state.

## Context-map link realized

| Map | Row |
| --- | --- |
| [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) | Business Support Team, Accounting & financial reporting: "Profit participation rules out; calculated allocations back" (Two-way) |
| [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md) | Management Team; Product economics & profit participation: "profit rules ⇄ allocations" (Two-way) |

The two maps word the row differently ("profit participation rules" and "profit rules"; "calculated allocations" and "allocations"). Both are quoted; see open question 1. The Business Support map adds, in its text, that the Management Team "sets the rules Business Support applies (profit rules, ...)".

## Owner

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of the profit participation rules (Management domain map, Decisions from review, "Who owns the profit participation rules?"). Product economics & profit participation (Financial Advisory, Business Support Team) applies them. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/profit-participation-rule-setting`. The link is two-way: who governs the returning half (the calculated allocations) is open question 2.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The profit participation rules in force | The rules, with the period from which each applies. Open: what the rules contain | no | When at least one rule is in force (capability contract, precondition 1 and guarantee 1) |
| A change to the rules in force | The changed rules and the stated period from which they apply | no | When the change is approved and published (outcome of `mgmt:journey/profit-participation-rule-change`) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Calculated allocations | Each team's share as calculated under the rules | no. Open: whether an allocation ever names a member (open question 3) | After the rules are applied. Open: whether and how they are confirmed here |

## Permitted interactions

Kind of interface. *Proposed:* a published constraint of the Management Team that Business Support applies, with the result returned as an agreed message. The maps give only the direction (Two-way), not the kind.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Accounting & financial reporting | Set, change and make known the profit participation rules | Make known as a rule a proposal, a modelled effect, or a rule the Management Team is paid under that the board has not approved (capability contract, guarantees 3 and 7) |
| Accounting & financial reporting | | Calculate a team's share in place of Business Support (capability contract, guarantee 2) |
| Product economics & profit participation | Apply the rules in force when it calculates each team's share, and return the calculated allocations | Decide or change a rule ("Financial Advisory applies the rules and does not decide them", gap text in `bss:journey/profit-participation-query`, stage 5) |
| Product economics & profit participation | | Supply a rule of its own where none covers a case; the case goes back as undecided |

Whether Business Support may question a rule, and where a team's disagreement with a rule or its application goes, is Open (open question 4).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Profit participation | pt | Defined for a Product Team only ("the agreed percentage of a product's net subscription profits"); no glossary defines it for the other three teams |
| Profit participation rules | none | Used in the Management domain map and both context maps; in no glossary (reported for the Management glossary) |
| Calculated allocation | none | Used in the Management context map; in no glossary (reported for the Business Support glossary). Not the same thing as a team's own allocation of its share to marketing, bonuses or R&D |
| Closed period | mgmt | The period whose results a share is calculated from |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The rules are asked for and none is in force | `mgmt.not-ready.profit-participation-rules-not-in-force` | Business Support calculates nothing and waits |
| A case arises that no rule covers, such as the year of a move between teams | `mgmt.undecided.profit-share-apportionment-in-year-of-move` | Business Support stops on that case and the open question is raised |
| A rule turns on a definition that is not set (distributable profit, losses, reserves) | `mgmt.undecided.profit-definitions-not-set` | Business Support stops on that case and the open question is raised |

## Links

- Capability contracts on each side: Accounting & financial reporting: [`profit-participation-rule-setting`](profit-participation-rule-setting.md). Product economics & profit participation: `bss:catalog/contract/profit-participation-calculation` (for Business Support to write).
- Specifications: [`../specifications/profit-participation-rule-setting.feature`](../specifications/profit-participation-rule-setting.feature)
- Rules: [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Decisions: Management domain map, Decisions from review, "Who owns the profit participation rules?"

## Open questions

1. The two context maps word the row differently; neither wording is chosen here.
2. Who governs the returning half. This contract is written by the side that owns the rules; the meaning of a calculated allocation is produced in Business Support, and whether it needs a contract of its own there is open.
3. Whether a calculated allocation is always per team, or can name a member (which would make it personal data). The maps say "each team's share".
4. Whether the Management Team confirms the calculated figures before they are issued, and where a disagreement goes (gaps in `bss:journey/profit-participation-calculation`, stage 4, and `bss:journey/profit-participation-query`, stage 5).
5. How the rules are made known to the teams themselves. The graph relates the capability to the Product Team's Profit participation allocation ("allocation of the team's resulting share"), but no context-map row carries the rules from Accounting & financial reporting to a team; the teams' maps show profit participation coming from Business Support.
