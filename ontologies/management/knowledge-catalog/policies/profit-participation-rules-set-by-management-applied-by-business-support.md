---
id: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/profit-participation-rule-setting, mgmt:subdomain/accounting-financial-reporting]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01, P-20, P-42, P-49, R-23)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C-04, C-08, P-12, P-36, P-37, bss4-047)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-03, P-04, P-09, P-29, P-33)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (X6, bss5-051)
---

# Profit participation rules are set by the Management Team and applied by Business Support

Draft. Not agreed until the steward approves it.

The rules under which each team's profit participation is worked out are set in one place and applied in another, and the Management Team's own rules carry a check from outside the team.

1. **Where the rules sit.** The profit participation rules sit in Accounting & financial reporting (Finance & Investor Relations, Management Team).[^1]
2. **Who applies them.** Business Support applies the rules when it calculates each team's share; the calculation sits in its Product economics & profit participation subdomain, and the calculated allocations come back to Accounting & financial reporting.[^2]
3. **The check on the Management Team's own rules.** The Management Team sets the profit rules it is paid under; the board approves them.[^3]
4. **Distributable profit** (draft). For profit participation, a product's distributable profit for a period is its product P&L's operating profit, less a reserve share, with losses carried forward (The Board, fourth open register, 11 December 2026, C-04: Business Support Financial Advisory's definition, which replaces the third register's P-49 wording). Service credits and refunds count in it as costs (point 5). This measure is used for profit participation only. It does not set how revenue, credits and refunds are shown in Durion's financial statements.[^5]
5. **Credits and refunds** (draft). A service credit or refund is booked as a cost in the period the books record it (Product Team decisions, Finance 10), so it lowers that period's profit and participation. The Board kept Finance 10 on 10 December 2026 (K-23); the earlier wording, that it lowers revenue (P-20, P-49), is replaced. The effect on profit is the same. A closed period is never reopened.[^4]
6. **The Management Team's share** (draft). It is a percentage of company-wide distributable profit for the financial year: all products' distributable profit (point 4) minus corporate costs not allocated to a product. It is measured once, before any team's participation is deducted; the Business Support and Technical Team shares use the same base. It is paid once a year, after the year-end close and the outside audit. The Management Team proposes the percentage each year and the board sets it; no percentage is proposed until the first audited yearly accounts (fourth open register, P-12). The Management Team budget steward prepares the proposal and the Financial controller supplies the figures (R-23): the booked results and their confirmation, not the arithmetic. The share is calculated in Business Support's Profit participation calculation and confirmed by Accounting & financial reporting; nothing is calculated until the percentage and the profit definitions are set (bss4-047). The base is measured once, before any team's participation is deducted; the Management Team's, Business Support's and the Technical Team's shares are not charged to the product's profit and loss and do not reduce the Product Team's share (The Board, P-33, fifth open register, 11 December 2026). The percentage is decided later, when the first audited yearly accounts are known (P-04, fifth open register); no figure is set.[^4][^5][^6]
7. **Products not yet profitable** (draft). Each approved product gets its own funding envelope. Capital planning sets the funding envelope for the whole portfolio; Product portfolio management sets each venture's envelope (amount, time box and milestones) within it at the investment decision (C-08, P-36, P-56), released in phases and reviewed at each one. Funding for a product not yet profitable comes from its envelope, counts as a loss carried forward, and is repaid from later profit before any participation is paid (fourth open register, P-37). No figure is set.[^4][^5]
8. **The reserve** (draft). The reserve is a percentage of a product's positive period profit, taken before the team's participation share. The board of directors sets it each year with the operating budget and states the first value at the first operating budget (fourth open register, P-37). No percentage is set: it is decided later, at the first operating budget (The Board, P-03, fifth open register, 11 December 2026).[^5][^6]
9. **Chargebacks and services revenue** (draft). Lost card chargebacks and their fees are costs of the product that made the sale. Revenue from services sold with or for a product is that product's revenue. Both count in the product's profit and loss for participation (The Board, P-09, fifth open register, 11 December 2026). No figure is set.[^6]
10. **How costs are split between products** (draft). A product is charged its direct costs: what the team buys, its members' full cost, and services it orders and is charged for by usage. Corporate costs are not allocated to products, matching point 6's base. The interim method and its "provisional" label stay until The Board adopts the method (The Board, P-29, fifth open register, 11 December 2026). The method is set out by Accounting & financial reporting as an accounting policy and applied the same way to every team; `pt-finance` and `bss-financial-advisory` draft the options with it (X6, by consent). Accounting & financial reporting supplies the closed books' total costs and the costs allocated to products to Product economics & profit participation, which works out the base of point 6 (bss5-051).[^6]
11. **A held portion** (draft). A profit share or bonus portion that is held back stays in the team's profit share and is carried into the team's next allocation, which the team splits by consensus as usual (marketing, bonuses or R&D, under the normal rules). It is not recalculated and does not change the next period's participation. The time limit after which it lapses back to the company is for the board of directors to set; no limit is set (The Board, P-28, fifth open register, 11 December 2026). Needs evidence: holding a bonus portion across years may fall under deferred-pay rules (US federal law and the states where members work; Canada differs); not in the research library.[^6]

Points 4 to 8 are The Board's answers of 10 and 11 December 2026; none rests on an outside source. Points 4, 5, 7 and 8 were proposed by other domains' agents (`pt-finance`, `bss-financial-advisory`, `pt-product-evolution`) and are written here because the rules sit in this subdomain. P-12 and P-37 in points 6 to 8 are the fourth register's numbers, not the third's. Points 9 to 11, and the additions to points 6 and 8, are The Board's answers of 11 December 2026 in the fifth open register (P-03, P-04, P-09, P-28, P-29, P-33); none rests on an outside source.

## Classification

`application-policy`: choices recorded by decision, which a later decision could change.

## Open questions

- Who approves the profit participation rules for the Product Team, Business Support Team and Technical Team shares is not stated (gap in `mgmt:journey/profit-participation-rule-change`, stage 3). Point 3 covers only the rules the Management Team is paid under.
- *Answered* (point 6): how the Management Team's share is set and who agrees it (P-42, R-23), and its base and timing (fourth open register, P-12). The percentage itself waits on the first audited yearly accounts.
- *Answered for the Management Team's share* (bss4-047): Accounting & financial reporting confirms the calculated share. Whether it confirms every other team's calculated allocation before it is final, and how a team questions one, is still not stated (gaps in `mgmt:journey/profit-participation-determination`, stage 3, and `bss:journey/profit-participation-calculation`, stage 4).
- Distributable profit, credits and refunds, the reserve rule and funding for products not yet profitable are now drafted (points 4, 5, 7 and 8). *Answered since* (fifth open register): chargebacks and services revenue (point 9), how costs are split (point 10) and what the shares are measured on (point 6). Still open: the reserve's percentage (set at the first operating budget, P-03), payout timing for the Product Teams' shares, the percentages (Product Team domain map, open question 4; the Management Team's waits for the first audited yearly accounts, P-04), and whether P-29's answer is itself the adoption that ends the interim method's "provisional" label. These are policy content for The Board.
- Parked (fourth open register, C20; needs evidence): the financial statements may show credits and refunds as lower revenue under US GAAP while point 5 books them as a cost for participation. Profit is the same either way. Parked in the Management domain map's open questions until the FASB Codification text is cited.

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Accounting & financial reporting row; Decisions from review, "Who owns the profit participation rules?".
[^2]: Same decision ("Business Support applies them"); `ontologies/management/domain-models/context-map.md`, Business Support Team and Accounting & financial reporting, "Profit participation rules out; calculated allocations back"; `ontologies/business-support/domain-models/domain-map.md`, Product economics & profit participation row.
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "The Management Team sets the profit rules it is paid under. Is there a check?".
[^4]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`: point 4 was P-49 (pt3-054), point 5 is P-20 (bss3-068), point 6 is P-42 (mgmt3-082) and R-23 (mgmt3-100), point 7 is P-01 (bss3-049).
[^5]: `ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md` and `BOARD-ANSWERS.md`: point 4 is C-04; point 6 is P-12 (mgmt4-072) and bss4-047; point 7 is C-08 (C39), P-36 (pt4-077) and P-37 (pt4-078); point 8 is P-37 (pt4-078). The Board accepted the recommended options and answered C-04 on 11 December 2026.
[^6]: `ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md` and `FINAL-SET.md`: P-03 (mgmt5-043), P-04 (mgmt5-044), P-09 (mgmt5-049), P-28 (pt5-073), P-29 (pt5-074), P-33 (pt5-078); X6 and bss5-051 settled by consent.
