# Round 7 apply notes: pt-go-to-market-b

Files changed: 15 of 15. Operations: 54 (proposed 50, decided 4). Events: 8 (proposed 3, decided 5).

Decided operations: `price-setting/request-pricing-advice`, `sales-readiness-confirmation/read-sales-readiness`, `product-positioning/record-positioning`, `sales-target-setting/publish-agreed-sales-targets`.

Decided events: `pt:event/new-account-handover/new-account-handed-over`, `pt:event/opportunity-management/contract-request-and-deal-facts`, `pt:event/price-setting/pricing-advice-requested`, `pt:event/revenue-expectation-forecasting/revenue-expectations-approved`, `pt:event/usage-analysis/usage-insights-reported`.

Short paths: `ops/` is `ontologies/product-team/tools/operations/`; `contracts/` is `ontologies/product-team/knowledge-catalog/contracts/`.

## (a) Changes other files need

**Error vocabulary** (`contracts/errors.md`, line 751, row `pt.undecided.product-marketing-disclosure-gate`; B21). The four operations of this list no longer cite the code (list a removes it from `campaign-management/propose-campaign-plan`). No Product Team contract uses it. The row's last cell: `draft` -> `retired`. Its "used by" cell still names `pt:catalog/contract/product-positioning`, `pt:catalog/contract/marketing-materials-production` and `pt:catalog/contract/campaign-management`, none of which uses the code; the record gives no replacement text for that cell, so none is given here.

**Hand-written descriptions** (B38; my own domain's, from my findings; the assembled files were not edited).

`ontologies/product-team/tools/permissions.yaml`:

- `pt:permission/product-launch-coordination/record-launch-decision`: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." (contract preconditions 5, guarantee 6; Go-to-Market 10)
- `pt:permission/subscription-order-handling/record-subscription-order`: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." (contract guarantee 7)
- `pt:permission/opportunity-management/record-opportunity-outcome`: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." (contract guarantee 5; Go-to-Market 2)
- `pt:permission/subscription-order-handling/record-subscription-end`: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." (contract guarantee 13; pt5-063)

`ontologies/product-team/tools/access-capabilities.yaml`:

- Bundle labelled "Coordinating a product launch", in the description: "record the go or no-go judgement" -> "record the team's consensus on the launch".
- Bundle labelled "Take and change subscription orders": "Activate agreed orders, carry out changes and endings, and see subscriptions." -> "Take agreed orders and activate them, carry out changes and endings, and see subscriptions."
- Bundle labelled "Product marketing": "Draft and approve the product's positioning, marketing material and campaigns, run approved campaigns and review them; record the positioning the team agreed." -> "Draft the product's positioning, draft and approve marketing material and campaigns, run approved campaigns and review them; record the positioning the team agreed." The campaign part is list a's to confirm.

The three rows the worklist carries on `pt:permission/member-selection-and-hiring/*` are in the Management domain of the Product Team, not in Go-to-Market: not noted here as mine.

**Graph, glossary, context map:** nothing needed by these edits.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `ontologies/business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md`, Required row "The contract request and the deal facts": the personal-data cell reads "Open, as above" and carries no *Proposed* mark, unlike open cells elsewhere. A point for `bss-legal`.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company` still lists a Product Team's own messages as open, though Marketing & Analytics Enablement 9 settled that product marketing passes no disclosure gate (B21; needs agreement from `mgmt-strategy-governance`).
- `ontologies/product-team/knowledge-catalog/capabilities/product-launch-coordination.md`, line 98, still lists the disclosure gate for launch messages as open and names the code to be retired.
- `contracts/sales-target-setting.md`, preamble: the term "draft of the sales targets" is called *Proposed*, while the output row of that name carries the mark only in its personal-data cell. I read the row as the test (A5, A6), so `publish-agreed-sales-targets` is decided; if the preamble is read as marking the row, it is proposed. To confirm.
- `contracts/sales-target-setting.md`, open question 4: the graph's edge to Team budget & P&L "is to be reworded"; not checked here.

## (c) Rows not applied, or applied differently, and why

Every kind 2, 3 and 4 row of my findings on my own files was applied with the row's exact text. Differences:

- **Kind 1 rows withdrawn under A5** (consent file, part 1): `pt:event/new-account-handover/new-account-handed-over`, `sales-target-setting/publish-agreed-sales-targets` and `pt:event/usage-analysis/usage-insights-reported` are decided; the only *Proposed* part of the rows they use is the personal-data cell.
- **Two of the five withdrawals do not hold under A6 strict.** `subscription-order-handling/record-subscription-change` and `subscription-order-handling/read-subscription` use the output row "The active subscription, or the subscription as changed or ended", whose "To" cell is *Proposed* in part ("Open: no row to the latter", Customer success & accounts). My review read only the personal-data cell. Both stay proposed, and `record-subscription-activation` is proposed for the same row as well as "That activation failed".
- **`pt:event/opportunity-management/contract-request-and-deal-facts` is taken as decided** (my findings had it proposed). The Business Support contract is accepted and carries the fact in a row with no *Proposed* mark; only its personal-data cell is open (A5, A7). If a bare "Open" personal-data cell is read as making the row undecided, it is proposed: 4 events, not 3.
- **`pt:event/revenue-expectation-forecasting/revenue-expectations-approved` stays decided.** The only *Proposed* part of its row is inside the personal-data cell (the by-customer case), so A5 covers it and A6 does not reach it.
- **Operations re-read under A6 strict:** the three I had left decided. `price-setting/request-pricing-advice` (guarantees 3 and 11 and the output row carry no *Proposed* mark), `sales-readiness-confirmation/read-sales-readiness` and `product-positioning/record-positioning` (preconditions 1 and 2, guarantees 1 and 2, the rows "The draft positioning", "The team's consensus decision on the draft" and "The team's positioning" carry none). All three stay decided.
- **`contracts/errors.md` row** (my findings, kind 2, "Open"): not my file; the fix is in (a).
- **The seven description rows** on `permissions.yaml` and `access-capabilities.yaml`: not my files to edit; exact text in (a).
- **Worklist row `pt-product-ontology-a:46`** (the consumed published-language event is *Proposed* in part): a kind 1 row; no file change, the event is in the marks.
- **B35.** Lines that only said the flags were unreviewed were replaced with the agreed sentence (`new-account-handover`, `opportunity-management`, `sales-readiness-confirmation`). Lines that state an assumption the flags rest on, where the contract cell is open or *Proposed*, keep the assumption and take the agreed reason (`marketing-materials-production`, `payment-terms-and-service-suspension`, `sales-channel-selection`, `sales-target-setting`, `subscription-order-handling`, `usage-analysis`).
- **A9.** Every unattended operation in the 15 files already has `on_behalf_of: required`. Nothing to fix.
- **A8, B33.** No flag row was written on these files; no personal-data value changed.
- **Not changed, no text in the record:** the four realization notes that name a kind of open-source platform (`marketing-materials-production`, `opportunity-management`, `product-launch-coordination`, `usage-analysis`) and the two that name a card-processing standard (`payment-terms-and-service-suspension`, `subscription-order-handling`) stay as they are; no row gives new wording (B15). `open_questions` items that record a settled point alongside an open one were left.

## (d) `open: true` set to `false`

- `product-positioning/record-positioning` (A4): its note named only the disclosure gate, settled by Marketing & Analytics Enablement 9 (contract open question 2). Decided.
- `new-account-handover/read-new-account-handover` (A3): the point was who else may read (the Onboarding specialist, with no context-map row). Moved to the file's `open_questions`. Still proposed: draft "not found" code and the *Proposed* output row "The same, for onboarding".
- `revenue-expectation-forecasting/read-revenue-expectations` (A3): the point was who else may read (no context-map row to Business Support; contract open question 6). Moved to `open_questions`; the note keeps the settled part (pt4-050). Still proposed: two draft codes.
- `usage-analysis/read-usage-insights` (A3): the point was who else may read (roles of Product Development and Customer Experience; contract open question 3). Moved to `open_questions`. Still proposed: the output row is *Proposed* in part, and two draft codes.

`product-launch-coordination/record-launch` stays `open: true` and proposed: the missing contract between domains is for the row the operation itself takes its input on, so I hold it as the operation's own point (consent file, round 2). If the steward reads it as a missing contract between domains under A3, the point moves to `open_questions` and the operation is decided: nothing else stands against it.
