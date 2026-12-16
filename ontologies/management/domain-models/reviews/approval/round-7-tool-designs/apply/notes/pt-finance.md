# Round 7 apply notes: pt-finance

Files changed: 10 of 14 (`bonus-structure-design`, `budget-tracking-and-variance`, `operating-budget-planning`, `outside-service-contracting`, `product-p-l-review`, `product-purchasing`, `profit-share-allocation`, `purchase-submission-for-payment`, `team-vendor-exit-planning`, `team-vendor-management`). Not changed: `financial-risk-reporting`, `marketing-fund-allocation`, `r-d-fund-allocation`, `revenue-and-cost-forecasting`.

After the edits: 67 operations (55 proposed, 12 decided); 35 event entries (19 proposed, 16 decided). The findings counted 33 events, 13 proposed. The difference is two new entries (B20, both decided) and six events re-read as proposed (below).

## Re-read under the one reading (A5, A6, A7)

No operation changed standing. Six events I had counted decided are now marked proposed, because the *Proposed* part of their row in the contract between domains is the "when it is available" cell, which follows A6 and not A5:

- `mgmt:event/team-spend-reporting/spend-report` (`mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget`, row "The spend report": "*Proposed:* The schedule and the period are Open").
- `bss:event/budget-planning-advice/budget-advice`, `bss:event/funding-and-phasing-options/alternatives-set-out`, `bss:event/expense-advice/expense-advice` (`bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice`, rows "Budget advice", "Funding advice (the alternatives themselves)", "Expense advice": "*Proposed:* Service level: Open").
- `pt:event/operating-budget-planning/agreed-budget-handed-over` (`pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget`, row "The agreed budget": "*Proposed:* and the record is approved as matching that agreement"). The other side (`team-and-consolidated-bookkeeping.yaml`, Finance & Investor Relations) should carry the same standing.
- `bss:event/profit-participation-calculation/profit-participation-issued` (`bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation`, row "The team's profit participation": "*Proposed:* When and how often: Open", and "*Proposed:* The profit participation statement that would carry it is not defined"). The worklist row `mgmt-team-management-b:39` reads this event as decided, naming only the personal-data part; the row has two other *Proposed* parts, so I did not follow it. The other side (`profit-participation-calculation.yaml`, Financial Advisory) should carry the same standing.

If the coordinator reads a *Proposed* "when available" cell differently for events, these six move back to decided and nothing else in my files changes.

Events left decided on the personal-data cell alone (A5): `pt:event/bonus-structure-design/bonus-structure-agreed` (so the worklist row `pt-management-b:53` is not followed: its only *Proposed* part is the personal-data cell), `bss:event/product-results-explanation/team-p-l-explained`, `pt:event/team-vendor-exit-planning/vendor-exit-plan-approved`, `pt:event/product-purchasing/budget-and-limit-guidance-request`, `pt:event/revenue-expectation-forecasting/revenue-expectations-approved`.

## (a) Changes other files need

1. **Assembled files** (`ontologies/product-team/tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`): reassemble with `python3 scripts/generate_tools.py`. What changed in the operations files: one personal-data flag (`outside-service-contracting/check-signature-limit`, input "The record of the agreed terms", `false` -> `true`); the error code `pt.not-permitted.member-with-stake-stands-aside` added to `bonus-structure-design/propose-bonus-structure`, `bonus-structure-design/record-bonus-structure` and `profit-share-allocation/record-agreed-split`; one input's `required` (`product-p-l-review/read-explained-p-l`, "The product-level P&L view", `open` -> `always`).
2. **Hand-written descriptions (B38):** I have no fix to give for a Finance permission or access capability. I did not read the Finance descriptions in this apply step, and my review did not read them in full (consent file, section 1), so they are not reviewed. None of the worklist's rows on the assembled files is in the Finance domain.
3. **Management side of the purchase for payment** (`ontologies/management/tools/operations/team-purchase-payment.yaml`, consumes entry for `pt:event/purchase-submission-for-payment/purchase-for-payment`, for Finance & Investor Relations): `fact`: "that the team made a purchase within its limits and received it" -> "that the team made a purchase within its limits, or above them with the Management Team's recorded decision, and received it".
4. **Management contract** `mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors`: the line that says the Product Team's consuming operation is not named can now name `pt:operation/outside-service-contracting/request-contract` and `pt:operation/product-purchasing/propose-order` (later work; see (b)).
5. **Error vocabulary, glossary, graph, context map:** nothing needed from my edits. `pt.not-permitted.member-with-stake-stands-aside` is defined and accepted in `ontologies/product-team/knowledge-catalog/contracts/errors.md`.

## (b) Stale text met in accepted contracts or entries (not changed)

- `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check`, Required, row "The request for a vendor check": still marks the event `pt:event/outside-service-contracting/vendor-check-requested` as *Proposed* (draft name), though both tool designs now mirror it. The event stays proposed until the row is settled.
- `mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors`: says the Product Team's consuming operation for the list of shared vendors is not named; two consumes entries now name it (item 4 above).
- The seven Procurement Advisory contracts that still call the row "sourcing and vendor advice" one-way (pt4-052 made it two-way), listed under B19 and B37.
- `pt:catalog/contract/budget-tracking-and-variance`, Error behaviour, defines `pt.not-ready.actuals-not-received` for precondition 4, while `record-budget-comparison` does not list the code and its `open_note` says such a code "is needed in errors.md". No row gave a fix and I did not check the vocabulary for the code, so the operation is unchanged; later work.
- `pt:catalog/contract/operating-budget-planning`, open question 3 and the Inputs row "The cost of the planned hire" (P-19) overlap with the tool design's seventh open question; see (c).

## (c) Rows not applied, and why

- `findings/pt-finance.md`, `operating-budget-planning` `open_questions`, seventh item ("How a planned hire is costed ..."): the row says "open" and gives no text. Unchanged.
- `findings/pt-finance.md`, `team-vendor-exit-planning/approve-vendor-exit-plan`: the sentence "the graph's journey-stage roles are not yet changed" was not checked against round 4b (the row says open). It stays in the `open_note`; the rest of the row is applied.
- `findings/pt-finance.md`, last row (which contract between domains carries the five vendor advice events): open under B19. No file change; the five events stay proposed.
- Worklist rows `pt-management-b:53` and `mgmt-team-management-b:39`: not followed, for the reasons given above under "Re-read".
- B20, the above-limit words in the purchase-for-payment fact: applied as `CHANGES.md` says. Shared Operations' consent file calls this wording open; `CHANGES.md` governs. The event stays proposed either way.
- B35: applied to seven `open_questions` lines. Where a line said more than "unreviewed", only that clause was replaced and the rest kept (`bonus-structure-design`, `outside-service-contracting`, `product-purchasing`, `purchase-submission-for-payment`, `team-vendor-exit-planning`, `team-vendor-management`). Two lines that wait on an open cell had only the reason reworded (`budget-tracking-and-variance`, `product-p-l-review`). Not touched: the input note in `outside-service-contracting/request-vendor-check` ("set false until Data Management & Security says otherwise"), which is an input note on an open cell, not a line about the review.
- A3 not applied to `team-vendor-exit-planning/read-vendor-exit-plan`, `team-vendor-management/list-team-vendors` and `financial-risk-reporting/read-financial-risk-report`: their open point is who outside the team may read, but each operation itself raises a draft `undecided` code for that point, so I read the point as the operation's own. They stay `open: true` and proposed.
- `pt:event/operating-budget-planning/draft-budget-for-advice`: kept proposed as in my findings. Its facts are decided rows of the contract between domains (A7 would make it decided), but no operation of the file emits it and the contract does not name the event. For the coordinator to confirm.
- B1, B12, B14: nothing in a Finance file to change.

## (d) `open: true` set to `false`

Under A4 (the note names only settled points):

- `pt:operation/operating-budget-planning/hand-over-agreed-budget`: Finance 8; open register 2, pt2-027; contract guarantee 10. The Management Team's Team and consolidated bookkeeping consumes the event. Decided.
- `pt:operation/outside-service-contracting/request-vendor-check`: fourth open register, bss4-029; contract guarantee 11. Decided.
- `pt:operation/product-purchasing/request-budget-and-limit-guidance`: fourth open register, pt4-052; contract guarantee 13. Decided.
- `pt:operation/team-vendor-exit-planning/approve-vendor-exit-plan`: third open register, R-37 and R-34; K-14; fourth open register, pt4-027. Stays proposed for its draft code.
- `pt:operation/team-vendor-management/record-vendor-renewal-decision`: R-37; fourth open register, pt4-053 and pt4-054. Stays proposed for its draft code.

Under A3 (the open point is not the operation's own; it is now in the file's `open_questions`):

- `pt:operation/team-vendor-management/record-vendor-incident-summary`: the missing context-map row from Business Support (pt-082) moved to a new `open_questions` item. Stays proposed for its draft code.
- `pt:operation/product-purchasing/request-order-under-shared-contract`: Procurement's receiving operation and the one-way context-map row (pt2-026) are in the first `open_questions` item, which was widened to hold the row's direction. Stays proposed for precondition 4 and its draft code.

A9: no Finance operation has `ai_agent: unattended` with `on_behalf_of: not_applicable`.
