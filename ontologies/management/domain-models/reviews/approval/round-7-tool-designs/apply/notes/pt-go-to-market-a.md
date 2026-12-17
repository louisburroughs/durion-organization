# Round 7 apply notes: pt-go-to-market-a

Files edited: all 16 on the worklist. After the edits: 59 operations (54 proposed, 5 decided) and 6 events (2 proposed, 4 decided).

Decided operations: `analytics-data-preparation/record-analysis-question`, `contract-signature-routing/check-contract-against-signature-limit`, `contract-signature-routing/request-delegated-signature`, `contract-signature-routing/request-above-limit-signature`, `marketing-material-compliance-check/read-compliance-check-result`.

Decided events: `pt:event/marketing-fund-allocation/marketing-fund-committed` (consumed), `pt:event/customer-contract-register/promised-service-levels` (emitted), `mgmt:event/sanctions-and-export-screening/match-decision` (consumed), `bss:event/contract-drafting/contract-draft-for-deal` (consumed).

Two results differ from the findings file, both because of the one reading:

- `contract-signature-routing/request-above-limit-signature` moves from proposed to decided (A3; see part d).
- `mgmt:event/sanctions-and-export-screening/screening-result` moves from decided to proposed (A5 and A6: the contract row's *Proposed* part is where the result is held and for how long, which is retention). The emitting side marks it the same way (`marks/mgmt-risk-compliance-b.md`).

The re-read under A6 strict changed nothing else: the four operations the findings left decided cite only decided terms and rows, or rows whose only *Proposed* part is the personal-data cell (A5).

## (a) Changes other files need

1. `ontologies/product-team/knowledge-catalog/contracts/errors.md`, row `pt.undecided.product-marketing-disclosure-gate` (line 751), B21. The code is removed from `campaign-management/propose-campaign-plan` here; list b removes it from its four operations. Last cell: `draft` -> `retired`. The "used by" cell still names `pt:catalog/contract/product-positioning`, `pt:catalog/contract/marketing-materials-production` and `pt:catalog/contract/campaign-management`; the campaign-management contract no longer uses the code (its open question 6 is settled, Marketing & Analytics Enablement 9).
2. `ontologies/product-team/tools/operations/reliability-monitoring.yaml` (Product Development's file, not edited by me), consumes entry for `pt:event/customer-contract-register/promised-service-levels` (worklist row `pt-product-development-b:73`): `operation: "pt:operation/reliability-monitoring/record-reliability-review"` -> `operation: "pt:operation/reliability-monitoring/record-reliability-measurement"`. My emitting entry needs no change.
3. `ontologies/product-team/tools/permissions.yaml`, hand-written descriptions in Go-to-Market (B38; worklist rows `pt-go-to-market-b:100` to `103`; the files are list b's, repeated here because the worklist asks):
   - `pt:permission/product-launch-coordination/record-launch-decision`: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it."
   - `pt:permission/subscription-order-handling/record-subscription-order`: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term."
   - `pt:permission/opportunity-management/record-opportunity-outcome`: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result."
   - `pt:permission/subscription-order-handling/record-subscription-end`: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made."
   The three `member-selection-and-hiring` rows on the worklist are Management's (Product Team), not Go-to-Market's; I leave them to `pt-management-a`.
4. I found no wrong hand-written description for the 16 files of this list; I did not read the assembled files in this step.

## (b) Stale text in accepted contracts (later work; not changed)

- `ontologies/product-team/knowledge-catalog/contracts/contract-signature-routing.md`:
  - Outputs, row "The team's own approval, for the one check": "Carried by the draft cross-domain contract" (that contract is accepted).
  - Links: "(the team's approval, to Signature routing; draft, pt5-025)".
  - Error behaviour, opening paragraph: the two codes "are new with the fourth open register and proposed for `errors.md`" (both are accepted).
  - Guarantee 8: "(fourth open register P-41, option A, The Board, 11 December 2026; draft)".
  - Rules enforced: "The Board's answers C-01 and P-41 (fourth open register, draft) ... Not yet catalog rules."
  - Open question 4: "the names of the two new codes (for the steward)".
- `ontologies/product-team/knowledge-catalog/contracts/marketing-material-compliance-check.md`, Error behaviour: "New codes are listed as \"Code needed\" until they are in the team's `contracts/errors.md`" (the codes are in the vocabulary).
- `ontologies/management/knowledge-catalog/contracts/compliance-to-sales-customer-contracts-trade-screening.md`, Exposed, row "The decision on a match": the personal-data cell reads "as above". It is not plain whether it carries over the *Proposed* part of the row above (where the result is held and for how long). I kept `match-decision` decided, as the emitting side does; if the cell is read to carry the *Proposed* part, the event is proposed on both sides.
- The Management disclosure-gate policy still lists a Product Team's own messages as open (B21, second half): needs agreement from `mgmt-strategy-governance`; later work.

## (c) Rows not applied, and why

- `contract-signature-routing/record-signature-result`, input "The result of the signature", `from: "open"` (findings row, kind 3, "open"): the contract names two sources and the field takes one value. No text is given, so nothing changed.
- `commercial-results-reporting`: whether a consumes entry for `mgmt:event/billing-operations/billing-and-revenue-data-made-available` is added (findings row, "open"): not added. The three wording fixes of that row were applied.
- `pt-product-development-b:72` (the promised-service-levels event, proposed in part for the personal-data cell): no change. Under A5 the event is decided; the flag stays `false` as a proposal.
- `pt-product-development-b:73`: the fix is on Product Development's file (part a, item 2).
- `analytics-data-preparation/record-prepared-data`, input note "The personal_data flag stays true until bss-data-management-security reviews it": left. It is a note on an input, not an open question, and no row gives its text.
- `analytics-data-preparation.yaml`, header comment "what customer data may be prepared is open": left; no row gives a text. After Marketing & Analytics Enablement 11 only which states and provinces apply is open.
- A3 moves not made: on operations that stay proposed for another cause (a *Proposed* term or a draft code), I left `open: true` and the note as they are, since the move would change no outcome. This covers `analytics-data-preparation/request-data-quality-review`, `billing-service-configuration/approve-billing-setup` and `record-handover-acceptance`, `commercial-results-reporting/read-commercial-results-report`, `customer-analysis/read-customer-findings`, `customer-contract-register/read-register-entry`, `customer-dispute-referral/hand-over-referral` and `read-referral`, and `marketing-effectiveness-analysis/read-effectiveness-insights`. If the round wants the field moved there too, the point of each is already in the file's `open_questions` or the contract's.
- A9: no operation in the 16 files has `ai_agent: unattended` with `on_behalf_of: not_applicable`. Nothing to fix.
- B32, B31, B33, B13: none of the named operations is in these files.

B35 was applied in every file that carried the line. The plain line was replaced with the agreed sentence in `analytics-data-preparation`, `contract-signature-routing`, `customer-contract-register`, `customer-dispute-referral`, `customer-screening-referral`, `customer-terms-negotiation`, `lead-generation` and `marketing-material-compliance-check`. Where the line states an assumption about the flags, the question was kept and only the reason reworded ("No decision settles this flag; the round 7 review left it a proposal.") in `campaign-management`, `channel-performance-analysis`, `commercial-results-reporting`, `customer-analysis`, `market-and-competitor-analysis`, `marketing-effectiveness-analysis` and `marketing-goal-setting`. `billing-service-configuration` carried no such line.

## (d) `open: true` set to `false`

- `pt:operation/contract-signature-routing/request-above-limit-signature` (A3). The open point was that no contract between domains carries the request to Governance (contract open question 2). That is not the operation's own point, and the file's `open_questions` already holds it (first item), so nothing was added there. The sentence was removed from the `open_note`, which now keeps only the settled points: open register pt-021 and bss-017 (the row exists; no team consensus is needed to send the request as such) and C-01 (non-standard terms go to the Management Team whatever the value). Nothing else stands against the operation: its preconditions 1, 2 and 4 and guarantees 1, 3, 4 and 6 are decided, its codes are accepted, and the only *Proposed* part of its input and output rows is the personal-data cell (A5).

No `open: true` was set to `false` under A4.
