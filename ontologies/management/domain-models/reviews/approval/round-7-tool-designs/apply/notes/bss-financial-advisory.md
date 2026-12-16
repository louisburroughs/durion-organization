# Round 7 apply notes: bss-financial-advisory

Files changed: 9 of 10 (`funding-and-phasing-options.yaml` had no row). After the edits: 27 operations (26 proposed, 1 decided: `profit-participation-calculation/hand-over-rules-dispute`) and 20 event entries (10 proposed, 10 decided). One operation and one event were removed (B1); two `consumes` entries were added.

## Readings that changed from my findings

- **A6 strict, read again.** `profit-participation-calculation/issue-profit-participation` was decided in my findings. It is now proposed: the contract's Outputs row "The team's profit participation" is *Proposed* in part (the profit participation statement is not defined). `expense-advice/approve-expense-advice` (guarantee 9, the sentence on the mode) and `product-results-explanation/approve-results-explanation` (guarantee 6 in part) were already proposed; their marks now name the part.
- **A5 and A7, events.** My findings held all own events decided. Under A5 a *Proposed* part in the "When it is available" cell follows A6, so these are now proposed: `budget-advice`, `financial-effect-advice`, `expense-advice`, `alternatives-set-out` (service level open), `pricing-options-given` and `proposed-product-pricing-options-given` (approval first, guarantee 7), `profit-participation-issued` to the Product Team (statement not defined; when and how often open) and to Business Support (who sets the percentage is not recorded), and the consumed `proposed-product-pricing-advice-requested` (the Required row "The pricing question" is *Proposed* in part). If a service-level mark alone is not meant to count as "when available", the first four return to decided: this is the reading to check.
- **One id, four entries.** `bss:event/profit-participation-calculation/profit-participation-issued` has four `emits` entries with the same id and direction. Two are proposed (to `pt:subdomain/team-budget-pl`, to `bss:subdomain/team-budget-profit-share-allocation`) and two decided (to `tech:subdomain/team-budget-profit-share-allocation`, to `mgmt:subdomain/team-budget`). The marks table cannot tell them apart except in the Note column; a script keyed on file, id and direction would mark all four. The entries must be matched by `counterpart`.

## (a) Changes other files need

- `ontologies/business-support/tools/permissions.yaml` and `access-capabilities.yaml`: on reassembly `bss:permission/expense-advice/hand-over-team-budget` goes, with any access bundle entry that lists it. I did not read the assembled files, so I give no old text and no description fix (B38: I found no wrong description and did not read them in full).
- `ontologies/business-support/knowledge-catalog/contracts/errors.md`: `bss.undecided.expense-advice-found-wrong-at-review` is no longer cited by `expense-advice.yaml`. I did not check whether anything else cites it; whether it is retired is for the vocabulary's steward. No text given.
- Business Support domain map, open questions: park B14 (the personal-data flag on team books and actuals differs between the Management contract, "flagged yes until decided", and the Business Support capability contracts, "no" until decided). It changes no journey stage, owner or specification outcome.
- `ontologies/technical/tools/operations/profit-share-allocation.yaml` (home agent `tech-team-management`, my findings row on the consumed `profit-participation-issued`): "(for the Technical Team: its share of total company profits for the period, one per period)" -> "(for the Technical Team: its share of company-wide distributable profit for the financial year, once a year; P-12)". Not my file; not edited.
- Other side of the two new `consumes` entries: `ontologies/management/tools/operations/team-and-consolidated-bookkeeping.yaml` emits `team-books-and-actuals` with no `operation` field (open on that side); `profit-participation-rule-setting.yaml` emits `profit-participation-rules-in-force`. No change asked of either.

## (b) Stale text in accepted contracts (later work; not changed)

- `contracts/expense-advice.md`, guarantee 10 and Outputs row 4: still describe a budget line passed to Sourcing & purchasing advice, against round 6 B4. The tool design cited guarantee 10 only from the removed operation.
- `contracts/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md`, Exposed row "The budget line and amount the team shared" and Required row 1: still describe the hand-over, while Permitted interactions row 1 says nothing passes on this link (round 6 B4).
- `contracts/profit-participation-calculation.md`, Inputs row "Decline of the calculated allocation, with its reason" and Error behaviour row 10: "which team's figure or which total does not agree with the books" leaves out the third test (the rules version); the Management contract's Exposed row has "which of the three tests failed and the difference found".
- `contracts/expense-advice.md`, open question 2 and Error behaviour row 5, against `expense-advice/list-expense-advice`: the review comes before issue (Financial Advisory 4), yet the tool design keeps a list operation "for the review afterwards". See (c).

## (c) Rows not applied, or applied differently, and why

- `expense-advice/list-expense-advice`, `when_to_use` and `open_note` (my findings): open, no text given. Only the retired use of `bss.undecided.expense-advice-found-wrong-at-review` was removed from `errors`. Whether the operation stays, and what it is for, is open.
- `profit-participation-calculation`, `open_questions` item on a held profit share ("is for The Board to set", P-28 A): open, no text given; unchanged.
- `product-p-l-reporting`, new `consumes` entry for `team-books-and-actuals`, `personal_data`: my row said "open". An entry needs a value, so it is `true`: the cited Management contract cell reads "flagged yes until decided" and the emitting entry is `true` (Data Management & Security, consent B14: each mark follows its own contract cell, as a proposal). The input "Team books and actuals" of `record-product-p-l-view` stays `false`, following the Business Support capability contract (B14: change nothing). The same fact is therefore marked two ways in this file until B14 is decided; I did not apply A8's "align to true" to the input, because B14 says to change nothing. The entry is proposed for its "when" cell, not for the personal-data cell (my consent file, change to this row).
- `product-results-explanation/approve-results-explanation`, `open_note` (my findings, stale text in three places): the other two places carry the given text. Here A3 was applied instead: the point is a missing contract row between domains, already in `open_questions`, so `open` is `false` and the note keeps only what is settled. In `propose-results-explanation` the given text was fitted to the sentence and "(open register bss-069)" is not repeated, because the same bracket already cites it.
- `pt-finance:49` (`draft-budget-for-advice`): no change to my file. The point is the emitting side's (no operation emits it there). My `consumes` entry names its own operation and the Required rows are decided (the only *Proposed* part is a personal-data cell), so under A7 it is decided on this side while the emitting side holds it proposed.
- `pt-go-to-market-b:47`, `pt-product-evolution:68`: no file change; both events are marked proposed.
- `mgmt-team-management-b:39`: no change; the entry to `mgmt:subdomain/team-budget` is decided.
- B15: no row gives text for my realization notes, and none names a vendor, product or specific technology; unchanged.
- Left as they are, no row: the fact of my own `emits` entry to the Technical Team ("one per team per period; Q-054", while the contract row says once a year, P-12); the input fact of `propose-profit-participation` on a decline (it keeps "which team's figure or which total", with "which test failed and the difference found" in brackets). The record gives no exact text for either.

## (d) `open: true` set to `false`

None under A4 (no note named only settled points). Under A3, the open point was not the operation's own and moved to the file's `open_questions`:

- `cost-allocation/read-cost-allocation`: who may read allocated costs outside Financial Advisory (contract open question 5). Still proposed (draft codes).
- `product-results-explanation/approve-results-explanation`: where the explanation lands in the other three teams (a missing contract row between domains; already an open question of the file). Still proposed (guarantee 6 in part).
- `profit-participation-calculation/issue-profit-participation`: whether the issued fact can name a member (contract open question 6; a personal-data cell, A5). Still proposed (A6, above). What stays in the note is settled by bss-081, bss4-044, bss4-047, bss2-020, bss2-021 and R-01.
- `profit-participation-calculation/hand-over-rules-dispute`: where a dispute is recorded is not stated; no contract row carries a record. Decided: guarantee 7 and its input and output rows are decided (Financial Advisory 9; Q-095; open register bss-088), and it cites no code.

A9: every unattended operation in my files already has `on_behalf_of: required`; nothing to fix.
