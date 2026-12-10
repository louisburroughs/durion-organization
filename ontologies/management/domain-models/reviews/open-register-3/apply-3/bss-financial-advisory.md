# Apply 3: bss-financial-advisory (Financial Advisory, Business Support)

Step 1 of `APPLY-3.md`. Only Financial Advisory's own files were changed. All paths below are under `ontologies/business-support/` unless stated. Everything stays `status: draft`. No figure was added beyond what a decision states. No validator was run (no shell in this pass). Two new error codes are cited and are not yet in `errors.md`, so `validate_catalog.py` and `validate_tools.py` will fail on them until the steward adds them (see Error codes needed).

## Changed

**Pricing advice** (bss3-029, bss3-032, pt3-027, P-31, P-63, R-31)
- `knowledge-catalog/capabilities/pricing-advice.md`: sources; the rows are drawn and each has one contract (bss3-032). Limit values follow P-31: a discount of up to 20% off the published price, a credit or refund of up to one month's fees, and a dollar cap The Board sets at the first operating budget. Under P-63 a discount counts as a price. Above the limit, the team hands off with no branch: the CEO decides and the Corporate secretary records it (bss3-029, R-31). Open questions 1, 4 and 5 updated. New open question 13 (pt3-027).
- `knowledge-catalog/contracts/pricing-advice.md`: sources; inputs and outputs name the two new cross-domain contracts; precondition 3 updated; note on guarantee 10. New guarantee 11 (pt3-027): an option's effect is given as advice, never as revenue expectations. The `delegated-limit-values` error row is reworded. Open questions 1, 4 and 11 are marked decided. New open question 12: does `bss.undecided.pricing-advice-for-proposed-product` retire?
- `knowledge-catalog/specifications/pricing-advice.feature`: new scenario "The effect of a pricing option is given as advice, not as revenue expectations".
- `tools/operations/pricing-advice.yaml`: P-31 limit note; a new conditional input (the option, from `pt:subdomain/pricing-subscriptions`); guarantee 11 on both operations. Event `pricing-options-given` now names the Pricing & subscriptions contract. New emitted event `bss:event/pricing-advice/proposed-product-pricing-options-given` goes to `pt:subdomain/new-product-ontology-proposals`.
- **Created** `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md` (cross-domain, bss3-032).
- **Created** `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md` (cross-domain, bss3-032).
- `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`: the pricing event no longer uses this contract (bss3-032). The Budget advice row adds P-19. The corporate-procedures error row now reads "None: not an error", and its code retires.

**Budget planning advice** (P-19)
- Contract: new guarantee 11 (P-19). The error row is replaced, the rules line updated and open question 3 marked decided. Open question 7: a hire is costed in full, with a note that no RAG source covers how employer taxes vary by state. E-01 is parked.
- Spec: the scenario "The team decides, whatever the advice says" is reworded so that the team decides its budget so the hire fits, and opens the vacancy only if its own check says the hire fits. New scenario "A hire is advised on against the team's own budget at full cost".
- Tool design: `when_not_to_use` cites P-19; `bss.undecided.corporate-budget-procedures-not-defined` is removed; guarantee 11 is on both operations.
- Entry: rules line; open question 1 decided; open question 4 updated.

**Credit and refund advice** (bss3-031, P-20, P-31, P-64, R-31)
- Entry: exceptions add the above-limit branch (bss3-031, R-31), P-20, and P-31/P-64. Listed as not settled: publication of the limits and the dollar cap, what "one month's fees" means on a yearly plan, and where the 12-month history comes from. Open questions 3 and 5 decided. "Used by" and "Ends when" updated.
- Contract: new input (12-month history). Output on profit participation follows P-20. New guarantee 10 (P-20) and guarantee 11 (P-31/P-64; no scenario). The participation error row becomes "none" and its code retires. The delegated-limit row is reworded.
- Spec: new scenario "A credit or refund counts in profit participation through the P&L".
- Tool design: limit input made conditional. New 12-month history input (`personal_data: true`, `from: open`). Participation code removed. The internal output to Product economics is removed (P-20). Guarantees now run 1 to 11.
- Cross-domain contract to Customer success & accounts: the "Exposed participation" row and the limit meaning are updated.

**Profit participation calculation** (R-01, P-20, P-37, P-42, P-49, R-23, bss3-035, R2-4.5)
- Entry: R-01 in Roles; exceptions add bss3-035, P-20 and P-37; open question 2 (P-49) and open question 8 (P-42, R-23, bss3-035, R2-4.5) updated; open question 9 decided.
- Contract: the credit/refund input is no longer separate. New guarantee 9 (R-01: issue is approved by someone other than the calculator) and guarantee 10 (P-20: a credit or refund counts in the period the books record it). New error row `bss.not-permitted.issue-approved-by-calculator`.
- Spec: two new scenarios, one for each new guarantee.
- Tool design: credit/refund input removed; guarantee 10 on the propose operation; guarantee 9 and the new code on the issue operation; `what_is_approved` names a different person (R-01).

**Product P&L reporting** (R-10)
- Contract: new guarantee 9 (only named readers outside Financial Advisory). The error row is replaced by the new code `bss.not-permitted.p-l-view-reader-not-named`. Open question 9 updated.
- Entry: open question 7 decided.
- Spec: Scenario Outline "Only the named readers outside Financial Advisory read the view".
- Tool design (read operation): new error code; callers add `mgmt:role/financial-controller` and `mgmt:role/portfolio-steward`; guarantee 9.

**Product results explanation** (bss3-035)
- Contract: the error row for questions from other teams becomes "none" and its code retires; new guarantee 11. A misplaced table row (`bss.not-found.no-results-explanation-given`) is moved back into the table.
- Spec: new scenario "Another team's question on its share is a profit participation query".
- Tool design: `bss.undecided.results-explanation-for-other-teams` removed; guarantee 11; `when_not_to_use` updated.
- Entry: exception text; P-31 limits.

**Expense advice** (bss3-034)
- Contract: output row reworded; new guarantee 10 (only what the team shares of its budget reaches sourcing advice); team-budget hand-over error row removed.
- Spec: new scenario "Only what the team shares of its budget reaches sourcing advice".
- Tool design: the `hand-over-team-budget` operation now carries only the budget line and amount the team shares (no preconditions; guarantees 2, 6 and 10; no errors).
- Entry: open question 7 decided.
- **Rewritten** `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md` (version 0.2.0; no error raised; open questions renumbered 1 to 4).

**Funding and phasing options** (P-01)
- Entry, contract and tool design: the funding envelope is described as P-01 states it: the product's own amount and period, from its costed business model, set by the Management Team at the investment decision, released in phases and reviewed at each. No figure. Still open: which row carries the envelope here, and whether the capability applies when needs do not fit the envelope. Sources added.

## Graph changes needed

- `bss:journey/pricing-advice`, stage 5: remove the gap. Add a hand-off "Above-limit price decision (`mgmt-strategy-governance`), requested by the team", with no branch (bss3-029).
- `bss:journey/profit-participation-query`, stage 3: remove the gap (bss3-030).
- `bss:journey/credit-refund-financial-effect`: add branch `above-limit-credit-or-refund` at stage 4, with a branched `uses` edge to `mgmt:capability/above-limit-price-decision` that rejoins at stage 5. Reword the outcome; a suggested wording (an invention, for the steward to confirm) is "the team decides within the limit, or requests a recorded exception above it, knowing its financial effect". The deciding role follows R-31: the CEO decides and the Corporate secretary records it (bss3-031).
- New `Document` nodes, with sources:
  - `bss:contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`
  - `bss:contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice`
- Product Team graph (pt3-021, for the Product Team's steward): edge `pt:capability/operating-budget-planning` `relates_to` `bss:subdomain/pricing-budgeting-expense-advisory`, `props.role: "expense, budget and funding advice"`.
- To review (open, P-20): whether `bss:role/service-credit-financial-advisor` still `relates_to` `bss:capability/profit-participation-calculation`.
- No roles were added.

## Error codes needed

**Retire:**
- `bss.undecided.credit-and-refund-effect-on-profit-participation` (P-20; no replacement).
- `bss.undecided.corporate-budget-procedures-not-defined` (P-19). Still cited by `bss-team-management`: operating-budget-management contract line 84 and tool design line 69.
- `bss.undecided.team-budget-handover-to-sourcing` (bss3-034). Still cited by `bss-procurement-advisory`: budget-and-limit-guidance contract line 77 and yaml lines 66 and 121; sourcing-options-advice contract line 80 and yaml line 97.
- `bss.undecided.results-explanation-for-other-teams` (bss3-035).
- `bss.undecided.p-l-view-readers` (R-10; replaced by the new code below).
- Possibly `bss.undecided.pricing-advice-for-proposed-product` (pricing-advice contract open question 12).

**Add:**
- `bss.not-permitted.issue-approved-by-calculator`: the person who calculated a profit participation cannot also approve its issue (R-01). Raised by the profit-participation-calculation contract. Next step: another role holder approves. Retry after that change.
- `bss.not-permitted.p-l-view-reader-not-named`: someone outside Financial Advisory who is not a named reader asked for the product P&L view (R-10). Raised by product-p-l-reporting. Next step: none unless the reader is named. Do not retry.

**Narrow:**
- `bss.undecided.delegated-limit-values`: now means only "limits not yet published with their values, or dollar cap not yet set" (P-31). It is shared, so it is not retired.
- `bss.undecided.plan-against-funding-envelope`: the envelope's content is decided (P-01). Still undecided: whether this capability applies when needs do not fit the envelope, and which row carries it.

## Context-map links implied

- Business Support context map, line 329 (Product economics & profit participation ⇄ Accounting & financial reporting): widen the label with "a disputed figure where the books are wrong, passed on for correction at source". Mirror the change in the Management map (bss3-030).
- Business Support internal row, line 80 (Pricing, budgeting & expense advisory → Sourcing & purchasing advice): reword to "only the budget line and amount a team shares with its request for sourcing advice; nothing automatically" (bss3-034).
- R2-4.5: add a row Management Team Budget & profit-share allocation ⇄ Business Support, label "profit participation query", in both maps. R2-4.5 names Pricing, budgeting & expense advisory. I would place the query in Product economics & profit participation. To confirm.
- R2-4.12 (pt3-048): a row from Revenue collection & billing operations (Management) to Business analytics (Product Team), using the `mgmt-finance-investor-relations` wording. I consented to it in round 3. The row belongs to the Management and Product Team maps.
- R-10: the Financial controller and the Portfolio steward read the P&L view. No row is named for this; see Open points.
- New pricing contracts: check that Pricing, budgeting & expense advisory → Pricing & subscriptions and → New product ontology proposals each have a row in both maps (bss3-032).

## Other domains' files

- `ontologies/product-team/tools/operations/price-setting.yaml` (`pt-go-to-market`): the consumes entry should name `bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`; update open question line 217.
- `ontologies/product-team/tools/operations/product-business-model-outline.yaml` (`pt-product-evolution`), near line 174: add a consumes entry for `bss:event/pricing-advice/proposed-product-pricing-options-given`.
- Product Team revenue-expectation-forecasting contract (`pt-go-to-market`, pt3-027): add the matching guarantee and the code `pt.declined.option-effect-not-revenue-expectations`, if that team agrees.
- `pt.undecided.credit-or-refund-against-pricing-limit` (`pt-customer-experience`): settled by P-64.
- Business Support budget-and-limit-guidance and sourcing-options-advice (`bss-procurement-advisory`): remove the retired team-budget code.
- Business Support operating-budget-management (`bss-team-management`): apply P-19 and remove the retired corporate-procedures code.
- Management hiring-within-corporate-procedures policy: content from P-19.
- Management profit-participation rules (`mgmt-finance-investor-relations`): P-20, P-49 and P-37.
- `ontologies/business-support/domain-models/competency-questions.md`, lines 388, 396, 533, 758, 1088–1089 and 1806, cite codes retired here. Not retested (bss3-009).

## Collisions with points to confirm

- Budget planning spec: the old scenario said the team could go ahead with a hire whatever the advice. The new wording follows P-19 and the 5 December decision (open the vacancy only if the team's own check says the hire fits).
- R-31 (CEO decides, Corporate secretary records) versus bss3-031's "deciding role stays a gap". I followed R-31.
- R-10: the Portfolio steward reads the view on a condition that has no check and no context-map row.
- P-31: the dollar cap is still pending, so the limits relative to the published price and the monthly fee are written without a dollar figure.
- E-01 is parked, and it affects how employer taxes are costed in budget planning.

## Open points

- One event, several contracts: whether `profit-participation-issued` also needs a Technical Team contract (bss3-033, mgmt3-050). Not applied.
- Whether the Service credit financial advisor still contributes to profit participation calculation after P-20.
- What "one month's fees" means for a yearly plan.
- Where the 12-month credit and refund history comes from.
- Whether the Management Team's own share is calculated in this capability (P-42).
- bss3-008: the generated descriptions marked TODO were not written in this pass.
- bss3-009: competency questions not retested.
- The ids of the request events on the Product Team's side are theirs to set.
- `funding-and-phasing-options`: whether the capability applies to a plan set against a funding envelope with no budget yet (entry, open question 1).
