---
id: mgmt:review/open-register-2-confirm-round-1-pt-finance
status: draft
owner: pt-finance
---

# Round 1: pt-finance (Product Team, Finance)

Domain: Finance (Team budget & P&L; Profit participation allocation; Purchasing & outside services). Read: [`../ROUND-1.md`](../ROUND-1.md), [`../QUESTIONS.md`](../QUESTIONS.md), my Step 2 note [`../pt-finance.md`](../pt-finance.md), [`../stage3-product-team.md`](../stage3-product-team.md), the notes of `mgmt-shared-operations`, `pt-product-development`, `bss-procurement-advisory` and `bss-financial-advisory` in the same folder, the Product Team graph and tool designs, and the recorded decisions (Product Team, Business Support and Management `decisions-steward-survey.md`). Items answered: Q-052 (Finance's part), Q-053, Q-061, Q-062, Q-063, Q-089, Q-095, and Q-014, Q-047, Q-126 and Q-130 for codes in my domain. Nothing here is policy content. Where I invent something it is marked **Proposal**.

## Q-052 [T, PT]: Product Team rows with no exact receiving operation

**Answer**, for Finance's part only: the "eight Procurement Advisory events (pt-finance to choose)" are answered event by event under Q-053, rows 1, 6, 8 to 14. Their receiving operations are `pt:operation/product-purchasing/check-purchase-fit`, `pt:operation/product-purchasing/propose-order`, `pt:operation/outside-service-contracting/request-contract`, `pt:operation/team-vendor-exit-planning/propose-vendor-exit-plan` and, for one event, a proposed new operation.

**Stand aside** on every other row in Q-052. They belong to `mgmt-human-resources`, `mgmt-risk-compliance`, `bss-coaching-advice`, `bss-people-enablement`, `bss-legal`, `mgmt-strategy-governance`, `mgmt-shared-operations` and `tech-ai-agent-engineering`, and to the Product Team agents whose tool designs receive them.

## Q-053 [T, PT]: the 17 events my Step 2 note listed as undesigned

Re-checking each emitter's `counterpart` showed that three of the 17 are not addressed to Finance at all. Each event goes on the receiving tool design as an `events` entry with `direction: consumes`, under the cross-domain contract the emitter already names. Every advice event lands on a `conditional` input and is never a precondition (advice is advisory: `bss:catalog/policy/procurement-advice-is-advisory`, `bss:catalog/policy/financial-advice-is-advisory`).

| # | Event | Answer |
| --- | --- | --- |
| 1 | `bss:event/budget-and-limit-guidance/budget-and-limit-guidance` | **Answer:** consumed by `pt:operation/product-purchasing/check-purchase-fit`. Add a conditional input "Budget and limit guidance" from `bss:subdomain/sourcing-purchasing`, with the note "When the team asked for it; advice, never the check of the limit (Finance 11)". This differs from `bss-procurement-advisory`'s pointer to `operating-budget-planning`. The emitter's counterpart is `pt:subdomain/purchasing-outside-services`, not Team budget & P&L, and the fact is planned buying against the budget and the outside-buying limits, which is what this operation checks. The operation already consumes `published-limits`. |
| 2 | `bss:event/delegated-limits-publication/published-limits` | **Already settled:** the Product Team steward applied it on `check-purchase-fit` (`../stage3-product-team.md`, Applied 2). No second consumer is needed in `outside-service-contracting`: `check-signature-limit` calls the one check in `bss:capability/signature-routing` (Finance 11; Service Management 7). |
| 3 | `bss:event/expense-advice/expense-advice` | **Answer:** consumed by `pt:operation/operating-budget-planning/propose-revised-budget` (counterpart `pt:subdomain/team-budget-pl`; contract `bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice`). The existing conditional input "Budget advice" is widened to "Budget or expense advice". |
| 4 | `bss:event/expense-advice/team-budget-for-sourcing` | **Not Finance's event:** its counterpart is `bss:subdomain/sourcing-purchasing`, inside Business Support. It was listed in error in my Step 2 note. Its consumer and `bss.undecided.team-budget-handover-to-sourcing` are for `bss-financial-advisory` and `bss-procurement-advisory`. |
| 5 | `bss:event/funding-and-phasing-options/alternatives-set-out` | **Answer:** consumed by `pt:operation/operating-budget-planning/record-alternative-decision`, whose purpose is to record which funding, phasing, pricing or cost alternative the team takes. It already takes "Budget advice: advice on the draft, or alternatives when the hire does not fit" and already consumes `bss:event/budget-planning-advice/budget-advice`. |
| 6 | `bss:event/purchase-requirements-definition/purchase-requirements-drafts` | **Answer:** consumed by `pt:operation/product-purchasing/propose-order` on its existing conditional input "Sourcing and vendor advice". The team adopts or changes the draft requirements when it states the need. No operation sends a request to vendors; that gap stays in the tool design's open questions. |
| 7 | `bss:event/purchase-requirements-definition/vendor-contract-facts` | **Not Finance's event:** its counterpart is `bss:subdomain/contract-support`, and `bss:operation/contract-drafting/hand-over-drafting-instruction` already consumes it. It was listed in error in my Step 2 note. |
| 8 | `bss:event/quote-comparison/quote-comparison` | **Answer:** consumed by `pt:operation/product-purchasing/propose-order` on "Sourcing and vendor advice". The comparison is read before the order is drafted (the operation's `when_to_use`: "options have been compared"). The existing input "A quote-comparison correction notice" stays as it is (Procurement Advisory 3). |
| 9 | `bss:event/renewal-and-exit-advice/renewal-and-exit-advice` | **Answer, exit side:** consumed by `pt:operation/team-vendor-exit-planning/propose-vendor-exit-plan` on "Business Support's advice on the vendor". Its note already says "For a vendor already failing, Renewal and exit advice". **Renewal side:** no consumer. `team-vendor-management` has no renewal operation until `pt.undecided.vendor-renewal-decision-route` is settled, which is a role question (see Q-130, row 26). |
| 10 | `bss:event/sourcing-options-advice/sourcing-options` | **Answer:** consumed by `pt:operation/product-purchasing/propose-order` on "Sourcing and vendor advice". Product purchasing is where the need and the routes are compared. Outside service contracting begins only once the team has decided to engage a provider. |
| 11 | `bss:event/vendor-dependency-advice/vendor-dependency-advice` | **Answer:** consumed by `pt:operation/team-vendor-exit-planning/propose-vendor-exit-plan` on "Business Support's advice on the vendor" (Finance 15: advice only, never a drafted plan). |
| 12 | `bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance` | **Answer (Proposal):** a new command `pt:operation/team-vendor-management/record-vendor-review` (draft name). It records the team's assessment of a team vendor's performance (stage 1 of `pt:journey/team-vendor-review-and-renewal`), decides nothing about renewal or exit, and consumes this event on a conditional input. It builds on the journey's stage 1 and on the tool design's open question "Performance review and renewal have no operations". To adopt it: The Board confirms, then I write the operation (caller `pt:role/team-purchasing-coordinator`). The alternative, if not adopted, is to leave the event unconsumed until a review operation exists. |
| 13 | `bss:event/vendor-security-requirements-guidance/vendor-check-result` | **Answer:** consumed by `pt:operation/outside-service-contracting/request-contract`. Add a conditional input "The approved result of a vendor check", from `bss:subdomain/vendor-management`. Data Management & Security 12 puts the checks before the team's choice and sends their results to contract drafting as recommended terms the team adopts, so the check result belongs before the request, not on the record entry made after signing. If Q-067 moves the check to another Business Support capability, the event id changes but this receiving operation stays. |
| 14 | `bss:event/vendor-selection-guidance/vendor-selection-guidance` | **Answer:** consumed by `pt:operation/outside-service-contracting/request-contract`. Add a conditional input "Vendor selection guidance", from `bss:subdomain/sourcing-purchasing`. The vendor is chosen before the decision to engage it. |
| 15 | `bss:event/pricing-advice/pricing-options-given` | **No Finance consumer.** Pricing advice belongs in Pricing & subscriptions (see Q-089). The consumer is `pt:capability/price-setting`; the operation is `pt-go-to-market`'s to name, once `bss-financial-advisory` changes the event's counterpart from `pt:subdomain/team-budget-pl` to `pt:subdomain/pricing-subscriptions`. |
| 16 | `bss:event/profit-participation-calculation/calculated-allocation-returned` | **Not Finance's event:** its counterpart is `mgmt:subdomain/accounting-financial-reporting`, and `mgmt:operation/calculated-allocation-confirmation/check-allocation-against-books` already consumes it. It was listed in error in my Step 2 note. Finance receives the issued result (`profit-participation-issued`), which `pt:operation/profit-share-allocation/propose-split` already consumes. |
| 17 | `mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held` | **Answer:** consumed by `pt:operation/product-purchasing/request-order-under-shared-contract` on its existing input "The list of shared vendors and what each shared contract covers, published by Procurement" (pt-085). |

Files touched once adopted (I edit them only when asked): `product-purchasing.yaml`, `outside-service-contracting.yaml`, `operating-budget-planning.yaml`, `team-vendor-exit-planning.yaml` and `team-vendor-management.yaml` (only if the Proposal in row 12 is adopted), all in `ontologies/product-team/tools/operations/`. No context-map row is new: rows 1, 6, 8 to 14 and 17 travel the drawn rows "sourcing and vendor advice", "Vendor management advice" and the Procurement shared-vendor row, and rows 3 and 5 travel the row "pricing, expense, budget and funding advice".

## Q-061 [T, PT]: `team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement`

**Answer:** (a), remove the edge. **I withdraw 8-F2 ("keep as it is") and join `mgmt-shared-operations`' Proposal 8.3(a).**

- Option (b) does not apply. `mgmt-shared-operations` asked whether `team-vendor-exit-planning` covers leaving a shared vendor's service, and it does not. Precondition 2 and guarantees 3 and 7 of `pt:catalog/contract/team-vendor-exit-planning` refuse any plan for a vendor every product depends on (`pt.not-permitted.shared-vendor-exit-planning-stays-with-procurement`). Ending orders under a shared contract is not exit planning in this capability.
- Removing the edge loses nothing. The boundary stays visible through the `governed_by` edge to `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, precondition 2, guarantee 3 and the error's next step, which names Procurement. Since pt2-005 no Procurement result enters a team's own vendor exit.
- What would have kept me on 8-F2: a rule that every subdomain named in an error's next step needs a `relates_to` edge. No such rule is recorded.

## Q-062 [T, PT]: `team-vendor-exit-planning` `relates_to` `mgmt:subdomain/enterprise-risk`

**Answer:** remove the edge (8-F1, unchanged).

- L3 (Product Team `decisions-steward-survey.md`, "What the open points left") sends the team's own vendor risk result to Enterprise risk only inside the team's one risk report, through `pt:capability/team-risk-reporting`. The graph already has `team-vendor-exit-planning` `precedes` `team-risk-reporting`, and stage 5 of `pt:journey/team-vendor-exit` uses `team-risk-reporting`. pt-032 removed the same kind of edge from `financial-risk-reporting` for the same reason.
- `mgmt-shared-operations` cites Shared Operations 8 ("a team vendor's risk goes to Enterprise risk"). L3 is the later decision on how it gets there, and the risk still reaches Enterprise risk, through the team report, so removing the edge does not contradict Shared Operations 8.
- What would change my mind: `mgmt-risk-compliance` naming an event-driven route by which a team vendor's risk reaches Enterprise risk outside the periodic report, as customer data loss and emergency referrals have (L3, Notes). The edge would then stay, with its role narrowed to that event. I need `mgmt-risk-compliance`'s view on that one point; without it, I recommend removal.

## Q-063 [T, PT]: `outside-service-contracting` `precedes` `customer-environment-and-data-migration`

**Answer:** redraw it as `pt:capability/outside-service-contracting` `precedes` `pt:capability/vendor-data-recovery`, with props `basis: "pt:journey/team-vendor-exit stages 3 and 4; open register 2, pt2-051"` and `note: "Stage 3 (contracting of the replacement) before stage 4. Mere order: the recovery does not need the replacement's contract."` This is `pt-product-development`'s Proposal 8c, word for word. **I move from 8-F3 (remove) to 8c.**

- Why I moved: this journey already shows its stage order with mere-order `precedes` edges, for example `reliability-monitoring` `precedes` `team-vendor-exit-planning` ("Stage 1 before stage 2. Mere order") and `reliability-monitoring` `precedes` `bss:capability/vendor-dependency-advice` (Product Team graph, around lines 27155 to 27178). Removing only this one would leave a hole in that chain.
- My earlier point still holds and is written into the note: what the vendor's contract obliges on the return of data reaches Vendor data recovery from Contract support (`team-vendor-management` guarantee 8; bss-037), not from Outside service contracting.
- `pt-product-development` also accepts removal "if The Board prefers no mere-order edges". If The Board sets that as a rule for every journey, I accept removal too. That would be a rule across all journeys, not a choice for this edge alone.

## Q-089 [T, BS]: pricing advice

- **(a) Advice before a Product Team exists (Venture proposer): stand aside.** With no team, there is no Team budget & P&L to receive it. Where the request comes from and where the advice lands is for `bss-financial-advisory` and the owners of venture proposals (`pt-product-evolution`, New product & ontology proposals; `mgmt-strategy-governance`).
- **(b) Answer:** pricing advice gets its own row, Business Support (Pricing, budgeting & expense advisory) to Pricing & subscriptions, two-way (the request out, the advice back). In the Product Team context map, the Business Support table row "Team budget & P&L | pricing, expense, budget and funding advice | Two-way" narrows to "expense, budget and funding advice".
  - Why: the advice is used in Pricing & subscriptions, not in Finance. `pt:capability/price-setting` and `pt:capability/revenue-expectation-forecasting` both take "Pricing advice" as an input. Price setting's entry (open question 4) and `pt.undecided.pricing-inputs-handover-not-agreed` name exactly this missing row. Team budget & P&L sets no price. The financial effect reaches Finance afterwards as the revenue expectations, on the drawn row from Pricing & subscriptions to Team budget & P&L (contract `pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations`).
  - Needs agreement from `pt-go-to-market` (the receiver; it then retires or narrows `pt.undecided.pricing-inputs-handover-not-agreed` for the advice part) and from `bss-financial-advisory` (the counterpart and the cross-domain contract of `bss:event/pricing-advice/pricing-options-given`). The cartographer draws the row in both teams' maps.

## Q-095 [T, BS]: `bss.undecided.disputed-figure-route`

**Answer:** the wide reading. Retire the code on the Product Team side and drop its citation from `product-p-l-review`. **I withdraw my Step 2 position (kept open).**

- Why I moved: the Business Support contract that produces the P&L I review, `bss:catalog/contract/product-results-explanation`, already applies the route to every dispute about an explained figure (input "A team's question or dispute"; guarantee 9; the note under its errors). The team's P&L is that explained P&L (Financial Advisory 3). Where a dispute goes is the provider's to state, and it has stated it.
- What replaces the citation in `pt:catalog/contract/product-p-l-review` (error row, line 78), its tool design (line 99) and its capability entry (line 76): the case is no longer an error. A disputed figure stays as reported (guarantee 4) and the dispute goes to Product economics & profit participation, then to Accounting & financial reporting where it turns on the rules (Financial Advisory 9; `product-results-explanation` guarantee 9). It goes as a question through Service request intake, the input that contract names.
- What would change my mind: the decision text of Financial Advisory 9 speaks of figures that feed pay, and it "needs agreement from `mgmt-finance-investor-relations`". The wide reading extends the second leg, to Accounting & financial reporting, to figures that do not feed pay. If `mgmt-finance-investor-relations` declines that, the narrow reading applies to that leg only, and I would keep a Product Team code for a rules dispute on a figure that does not feed pay.

## Q-014 [T, Mgmt]: `mgmt.undecided.personal-stake-in-decision`

**Stand aside.** No Finance file cites it. `pt:operation/profit-share-allocation` and `bonus-structure-design` raise neither the Management nor the retired Product Team code, and the Product Team's replacement is `pt.not-permitted.member-with-stake-stands-aside`. Whether every member has a stake in a Management or Technical Team profit-share split is for `mgmt-team-management` and `tech-team-management`.

## Q-047 [T, Mgmt]: Management codes kept open

**Stand aside.** `mgmt.undecided.team-budget-not-available-for-spend-report` and `mgmt.undecided.spend-report-readers` are confirmed from the Finance side (Conflicts 5 and 6; my Step 2 note, Error codes). Only Management files cite them, so retiring them is for `mgmt-finance-investor-relations`. The other codes in Q-047 are not Finance's.

## Q-126 [T, Tech]: Technical codes kept open

**Stand aside.** None is in Finance's domain.

## Q-130 [T, PT]: Finance's doubtful codes (Product Team list 1b)

| Row | Code | Answer |
| --- | --- | --- |
| 1 | `pt.undecided.hire-budget-procedures-undefined` | **Not a team question (P).** What the corporate personnel and budget procedures say is policy content (Management 2; Product Team domain map open question 3). |
| 2 | `pt.undecided.bonus-portion-remainder` | **Not a team question (P).** What happens to a remainder of the bonus portion, or in a loss period, is the content of the corporate bonus rules (pt-050, pt-051). |
| 3 | `pt.undecided.corporate-bonus-rules-undefined` | **Not a team question (P).** The rule content is Governance's (`corporate-bonus-rule-setting`; pt-051). |
| 12 | `pt.undecided.forecast-handover-not-agreed` | **Keep open (T, other domains).** Financial Advisory 7 covers the forecast reaching advisors, inside the team's request for advice. Whether capital allocation, succession or pricing need the forecast is for `mgmt-strategy-governance`, `pt-product-evolution` and `pt-go-to-market` to say. Until one of them asks for it on a row, the code stands. |
| 16 | `pt.undecided.budget-comparison-handover-not-agreed` | **Answer (Proposal): retire, with no replacement.** Both destinations in the code's meaning are now settled. Business Support's advisors receive the comparison only as part of the recorded spend the team assembles and sends with its request for advice (Financial Advisory 7; `pt:event/operating-budget-planning/draft-budget-for-advice`). Enterprise risk receives only the team's risk report (L3; pt-031, pt-032). A stated need for more funding goes as a funding request (confirmation 9; `request-extra-funding`). Files: `budget-tracking-and-variance` contract (error row, open question 4) and tool design (line 103), and the Product Team `errors.md`. Needs agreement from `bss-financial-advisory` that Financial Advisory 7 is the only way the comparison reaches advisors. |
| 19 | `pt.undecided.profit-share-split-revision` | **Keep open (T).** Revising a split after the allocations have gone to Payroll touches Payroll & benefits. I need `mgmt-human-resources` to say what a revision after hand-over means for a bonus already in payroll before Finance can design it. |
| 20 | `pt.undecided.profit-share-split-without-distributable-profit` | **Not a team question (P).** A nil or loss period for the split is part of the corporate profit participation rules. |
| 21 | `pt.undecided.profit-share-use-or-remainder-undefined` | **Not a team question (P).** Whether any use beyond the three portions (Finance 1) is allowed, or a remainder may be left, is corporate rule content. |
| 25 | `pt.undecided.vendor-contract-handover-not-agreed` | **Keep open (T, other domains).** The destination of `request-contract` (its open question 2) has no row. It needs the cartographer and `bss-legal` to name the Business Support receiver of a vendor contract request. |
| 26 | `pt.undecided.vendor-renewal-decision-route` | **Not a team question (R).** Who decides a renewal or a renegotiation is a role question. It belongs in Management domain map open question 13 and is not answered with a subdomain. |
| 54 | `pt.undecided.r-d-commitment-beyond-r-d-portion` | **Not a team question (P).** Whether a commitment may exceed the R&D portion is a spending rule within the corporate rules. |
| 55 | `pt.undecided.marketing-commitment-beyond-marketing-portion` | **Not a team question (P).** Same as row 54, for the marketing portion. |

`bss.undecided.p-l-view-readers` stays open for `bss-financial-advisory`. `mgmt.undecided.outside-buying-limit-not-defined` stays open: its value is policy content (P).

## Not in this round (noted only)

Q-059 and Q-065 are B items. My positions are unchanged and on record for The Board. On Q-059 I can live with removal. On Q-065 (8d), I agree to `pt:capability/vendor-data-recovery` `requires` `pt:capability/team-vendor-exit-planning`: it matches the input "The decision to leave the vendor" in the vendor-data-recovery contract (precondition 2), and since Q-063 now redraws the order edge, the two edges together link exit planning, contracting and recovery.
