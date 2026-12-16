# Round 6 apply notes: bss-financial-advisory

done: bss:catalog/contract/budget-planning-advice, 4 marked proposed, 5 changes
done: bss:catalog/contract/cost-allocation, 5 marked proposed, 8 changes
done: bss:catalog/contract/cost-driver-analysis, 10 marked proposed, 7 changes
done: bss:catalog/contract/credit-and-refund-advice, 12 marked proposed, 4 changes
done: bss:catalog/contract/expense-advice, 11 marked proposed, 4 changes
done: bss:catalog/contract/funding-and-phasing-options, 11 marked proposed, 7 changes
done: bss:catalog/contract/pricing-advice, 12 marked proposed, 5 changes
done: bss:catalog/contract/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect, 9 marked proposed, 7 changes (with pt-customer-experience-b:169 and :170 merged into rows 123 and 129)
done: bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice, 6 marked proposed, 7 changes (pt-product-evolution-b:195 to 197 merged; CHANGES (d) applied to the Team pricing limit note)
done: bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice, 10 marked proposed, 5 changes (pt-go-to-market-b:188, :189 merged; CHANGES (d) applied)
done: bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets, 1 marked proposed, 5 changes (bss-procurement-advisory:160 to 162 applied; :162 settled by CHANGES B4)
done: bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice, 11 marked proposed, 7 changes (pt-finance-b:95 to :97 applied; row 158 is a cross-team point, no text)
done: bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation, 9 marked proposed, 12 changes (pt-finance-b:98 to :101 merged)
done: bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation, 3 marked proposed, 4 changes (mgmt-team-management-b:165 merged)
done: bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation, 4 marked proposed, 3 changes (bss-team-management-b:140, :141 merged)
done: bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation, 4 marked proposed, 6 changes (tech-team-management-b:147 to :149 merged; sources added)
done: bss:catalog/contract/product-p-l-reporting, 7 marked proposed, 7 changes
done: bss:catalog/contract/product-results-explanation, 15 marked proposed, 9 changes
done: bss:catalog/contract/profit-participation-calculation, 17 marked proposed, 11 changes (R2-4 applied to Error behaviour row 3 and open question 4)

## Graph changes (for the steward; not made)

- Remove `bss:capability/credit-and-refund-advice` parallel_with `pt:capability/service-credit-and-refund-decisions` and parallel_with `mgmt:capability/refund-and-credit-issuance` (BSS graph, note "Same stage 2 of pt:journey/budget-tracking-and-variance"): the capability left that stage (Product Team, Finance 10). Source row: bss-financial-advisory:55. Needs agreement from `pt-customer-experience` and `mgmt-finance-investor-relations`. The contract's Related capabilities table keeps both rows until then.
- Confirm the reason on `bss:capability/profit-participation-calculation` precedes `bss:capability/product-results-explanation` (now listed in the contract's Related capabilities, Why marked *Proposed:*). Source row: bss-financial-advisory:173.

## Glossary changes (for the steward; not made)

- Business Support glossary, "Financial effect (of a service credit or refund)" (line ~302) says "revenue"; K-23 and bss5-017 say it is booked as a cost. Fix to "costs". Source row: bss-financial-advisory:124.
- Product Team glossary, "Profit participation" (line ~14, "net subscription profits") predates C-04 (profit for profit sharing is Financial Advisory's: operating profit less a reserve share, losses carried forward). Fix is `pt-finance`'s. Source row: bss-financial-advisory:180. The contract note now adds "Profit is as C-04 defines it (fourth open register)".

## Cross-team points (no text; not made)

- Product Team entry `operating-budget-planning`, open question 8, still says whether Business Support services are charged to a team is "not recorded"; the Business Support domain map's scope decision "Funding" says teams are not charged. For `pt-finance`. Source row: bss-financial-advisory:158.

## Knock-on of CHANGES B4 (not on this worklist; not made)

- B4: a team carries its own budget line with its request to Procurement Advisory; Financial Advisory passes nothing on. The "May" cell of `pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets` is reworded. Still saying Financial Advisory passes the shared budget line on: that contract's lead paragraph, Owner and Exposed row ("The budget line and amount the team shared"); `expense-advice` Outputs row "The budget line and amount the team shares, for sourcing advice" (To: Sourcing & purchasing advice) and guarantee 10 ("only the budget line and amount the team shares ... are passed on"); the expense-advice specification scenario "Only what the team shares of its budget reaches sourcing advice"; and the Business Support context-map row (Pricing, budgeting & expense advisory -> Sourcing & purchasing advice, line ~82), which may need to become a team-to-Procurement row instead. For the steward and the cartographer.

## Stale text left as is (not on the worklist)

- `product-results-explanation`, Links: "its 'Team P&L explained' row is marked Open and can now be filled from this contract (it was not edited in this run)". That row is now filled (round 6).
- `product-economics-profit-participation-to-profit-participation-allocation-profit-participation`, "Re-pointed" paragraph and the Q-089 paragraph still name Pricing & subscriptions as a reader / "(cartographer)".
- `profit-participation-calculation`, Error behaviour row 3 still reads "until the rules carry The Board's definition of profit, C-04" (C-04 is a Board answer; R2-4 changed only the two reserve-setter phrases).
