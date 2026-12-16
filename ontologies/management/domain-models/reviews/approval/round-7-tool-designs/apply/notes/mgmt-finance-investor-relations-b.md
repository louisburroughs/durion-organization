# Round 7 apply notes: mgmt-finance-investor-relations-b

Files changed: 17 of 22 (no change in overdue-payment-follow-up, payment-run-planning, profit-participation-rule-setting, shareholder-vote-administration, tax-planning). Operations: 102, all proposed. Events: 11; 7 proposed, 4 decided. No operation or event was removed or added.

## Re-read under the one reading (A3, A5, A6, A7)

- **Operations.** All 102 stay proposed. The six the findings called "thin ground" were read again:
  - `profit-participation-rule-setting/check-rule-for-move`: the contract's input row "The kind of move" and output row "The rule that applies to a kind of move" are each *Proposed* in part (A6), and the reverse move and a rule decision per move are the operation's own open points. `open: true` kept.
  - `supplier-payment/record-payment-due`: the output row "The payment due" is *Proposed* in part (A6), and whether this capability supplies the payments due is its own point. `open: true` kept.
  - `tax-assessment-handling/hand-over-legal-hold-need`: what the need must state is its own point, and the contract's error row for an unapproved need is *Proposed* while the operation cites its accepted code `mgmt.not-ready.tax-facts-and-records-not-approved` (A2). `open: true` kept. The same A2 ground holds for `hand-over-facts-and-records`.
  - `team-and-consolidated-bookkeeping/record-agreed-budget` and `check-team-accounts`: the contract row "The team's accounts in the books" is *Proposed* in part (A6). For `record-agreed-budget` the missing context-map rows for the Business Support, Technical and Management Teams are not the operation's own point, but the missing code for a budget sent without a recorded consensus decision is, so `open: true` was kept and nothing was moved.
  - `team-purchase-payment/check-team-purchase-payment`: the output row "What became of the purchase" is *Proposed*. `open: true` kept.
- **A3 not applied further.** No other open point was moved to `open_questions`: every other `open: true` operation cites a draft code or a *Proposed* term, so moving a point would change no outcome. One candidate for later work: `offering-filings/hand-over-regulator-inquiry`, whose only open point is a missing context-map row.
- **Events (changed against the findings).** The findings counted 4 proposed events; under A5 and A6 it is 7. Three events the findings left decided are proposed, because the contract row's "when it is available" cell is *Proposed* in part:
  - `mgmt:event/team-and-consolidated-bookkeeping/team-books-and-actuals` (row "A team's actuals": whether actuals of a period that is not closed may be given);
  - `pt:event/operating-budget-planning/agreed-budget-handed-over` (row "The agreed budget": "and the record is approved as matching that agreement");
  - `mgmt:event/team-spend-reporting/spend-report` (row "The spend report": the schedule and the period).
  - Decided: `chargeback-handed-back`, `profit-participation-rules-in-force`, `facts-and-records-for-a-government-inquiry`, `signing-authority-changed` (consumed).

## (a) Changes other files need

- **`ontologies/business-support/tools/operations/profit-participation-calculation.yaml`** (for `bss-financial-advisory`; row `bss-financial-advisory:66`): the `consumes` entry for `mgmt:event/profit-participation-rule-setting/profit-participation-rules-in-force`. Nothing changes on the emitting side.
- **`ontologies/business-support/tools/operations/product-p-l-reporting.yaml`** (for `bss-financial-advisory`; row `bss-financial-advisory:50`): the `consumes` entry for `mgmt:event/team-and-consolidated-bookkeeping/team-books-and-actuals`. It is proposed on both sides (above). The emitting side keeps `personal_data: true` (B14 open).
- **`ontologies/product-team/tools/operations/` (the file that emits `pt:event/purchase-submission-for-payment/purchase-for-payment`)** (for `pt-finance`; B20): the same fact wording as now on the Management side: "that the team made a purchase within its limits and received it" -> "that the team made a purchase within its limits, or above them with the Management Team's recorded decision, and received it".
- **Management domain map, open questions** (not edited): the reach of Shared Operations 15 and conflict 15 to a recurring fee, a chargeback response and a refund by rule at a wind-down (B32).
- **Assembled files** (`permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`): no hand-written description in my domain was found wrong (they were read only where an operations file pointed at them; B38). After regeneration, `check-team-accounts` carries `on_behalf_of: required`. The five rows on the Management assembled files in my worklist (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`) are Team Management's, not this domain's.
- **Error vocabulary, glossary, graph, context map:** no change needed by these edits. The four codes added to `errors` lists are already `accepted` in `ontologies/management/knowledge-catalog/contracts/errors.md`.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/tax-assessment-handling.md`, Error behaviour, row for an unapproved supply or need: the code `mgmt.not-ready.tax-facts-and-records-not-approved` is still marked "(*new*)" and the row *Proposed*, though the code is cited by two operations and by the contract between domains.
- `ontologies/management/knowledge-catalog/contracts/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back.md`, Error behaviour: two codes still marked "(*new*)".
- `ontologies/management/knowledge-catalog/contracts/errors.md`: `mgmt.not-ready.payment-run-not-released` and `mgmt.not-ready.purchase-checks-not-cleared` list only the team purchase payment contract under "used by", and `mgmt.not-ready.receipt-not-confirmed` does not list supplier payment, though `supplier-payment.md` uses all three; `mgmt.not-ready.fraud-alerts-not-cleared` lists only financial fraud controls, though `period-close.md` uses it.
- `ontologies/management/knowledge-catalog/contracts/team-and-consolidated-bookkeeping.md` and the two Business Support contracts differ on the personal-data flag of team books and actuals (B14; open).

## (c) Rows not applied, and why

- `flags-mgmt-c:15` and `flags-mgmt-c:16` (unattended chargeback response; unattended credit or refund): "Open", no value changed (B32). Each `open_note` now names Shared Operations 15 and conflict 15 and says the reach is open; `ai_agent`, the approval block and `open: true` are unchanged.
- `mgmt-risk-compliance-a:98` (`need-for-a-legal-hold` marked `personal_data: true` here and `false` on the consuming input): "Open". The contract cell is *Proposed* ("Open: yes where the need names a person"), so nothing was changed (A8). For later work.
- `bss-financial-advisory:50`, `:66`, `:68`, `:69`: the edits are on Business Support's files; see (a). `personal_data` of team books and actuals: open (B14), not changed.
- `pt-finance:85`: a kind 1 row; the event is listed in the marks as proposed.
- Findings row on `mgmt:event/team-and-consolidated-bookkeeping/team-books-and-actuals` (it names no `operation`): "open", no text given; nothing added. The tool check may warn on it.
- **A8, noted and not changed (no reviewer row):** in `supplier-invoice-processing.yaml` the consumed event `mgmt:event/corporate-purchasing/purchase-passed-for-payment` has `personal_data: false`, while the input of the same name in `record-invoice-match` has `true`, and the contract cell is conditional ("no by kind; yes where the supplier is an individual"). Under A8 both readings give `true`. It was left because the emitting side (Shared Operations' corporate purchasing design) must change with it; for `mgmt-shared-operations` and Data Management & Security.
- **B15:** the four realization notes were reworded as the rows give; no value changed. No other realization note in these 22 files was touched. Several name a kind of technology in general words (for example "open-source accounting platform"); no agreed text exists, so they stay.
- **B35:** thirteen `open_questions` lines and one input note said Data Management & Security had not reviewed the flags. None was a line that "only says the flags are unreviewed", so each kept its first clause (why the flag is set) and only the last clause was replaced: with the agreed round 7 sentence where the flag rests on a stated reason (provision, refund, supplier invoice twice, supplier payment, tax assessment, team purchase, treasury), and with "No decision settles this flag; the round 7 review left it a proposal." where the line waits for an open fact (offering filings, periodic disclosure, statutory filing, tax return, team spend reporting twice). If the split is not wanted, the fix is one clause per line.

## (d) `open: true` set to `false`

- `mgmt:operation/payment-dispute-handling/request-chargeback-evidence`: the note names only settled points (Go-to-Market 16; second open register, pt2-034; The Board, R-38, third open register, 10 December 2026). The note now starts "Settled: ". The operation stays proposed (draft code `mgmt.not-found.payment-dispute-not-found`).
- `mgmt:operation/periodic-regulatory-disclosure/hand-over-regulator-inquiry`: settled by Finance & Investor Relations 14 (open register item mgmt-040). The note now reads "Settled (Finance & Investor Relations 14; open register item mgmt-040): the inquiry is passed to Compliance unanswered." The operation stays proposed (draft code `mgmt.not-found.periodic-disclosure-not-found`).

## Other edits made, for the record

- `period-close.yaml`: `mgmt.not-ready.fraud-alerts-not-cleared` added to `errors` of `propose-period-close` and `approve-period-close`; both open notes reworded as the rows give.
- `supplier-payment.yaml`: `mgmt.not-ready.payment-run-not-released`, `mgmt.not-ready.purchase-checks-not-cleared` and `mgmt.not-ready.receipt-not-confirmed` added to `errors` of `issue-supplier-payment`; the sentence saying they were still to be added was deleted.
- `team-and-consolidated-bookkeeping.yaml`: `check-team-accounts`, `on_behalf_of: not_applicable` -> `required` (A9). No other unattended operation in the 22 files has `not_applicable`.
- `team-purchase-payment.yaml`: the first input's note now names `mgmt:subdomain/team-budget`; the consumed event's fact carries the above-limit case (B20).
- `sales-tax-oversight.yaml`, `tax-return-preparation.yaml`, `team-spend-reporting.yaml`, `term-sheet-negotiation.yaml`, `treasury-controls-administration.yaml`: the kind 3 wording fixes, as the rows give.
