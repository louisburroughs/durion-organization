# Round 6 apply notes: mgmt-finance-investor-relations-b

## Error codes (errors.md)

- `mgmt.not-ready.finance-system-change-not-tested` and `mgmt.not-permitted.configurer-posting-entries`: errors.md says "no contract or operation uses it"; both are now used in `mgmt:catalog/contract/finance-system-configuration`, Error behaviour. Update the note (mgmt-finance-investor-relations-b:19).

## Graph edges

- Add `mgmt:capability/payment-run-planning` `precedes` `mgmt:capability/treasury-controls-administration` (Management graph.yaml): the edge is missing; `payment-run-planning` contract, open question 7 (Finance & Investor Relations 4) names it (mgmt-finance-investor-relations-b:221). For the steward.

## Glossary terms

- Management glossary: add "Due diligence" (`new-investor-relations-to-strategy-due-diligence-findings-and-answers`, Shared meaning; the row is marked *Proposed.* until the term exists; mgmt-finance-investor-relations-b:152).

## Fixes left open (text kept, term marked *Proposed.*)

- `funding-envelope-accounting`, precondition 1 and guarantees 1 and 4 (mgmt-finance-investor-relations-b:99, :100, kind 2): they read "from the decided capital allocation", which contradicts C-08 and mgmt5-001 for a Product Team venture's envelope. No source gives the wording (the contract's open question, now 6), so the text is kept and the three terms are marked *Proposed.*

- `profit-participation-rule-setting`, Error behaviour rows "A rule turns on what profit is distributable ..." and "The Management Team's own share ..." (mgmt-finance-investor-relations-b:269, :270, kind 3, fix open): the cited "Product Team domain map, open question 4" may be out of date since C-04, and "Open; tabled" with "Management domain map, open question 5" may be out of date given P-03 and P-04 (when the percentage is set). No wording given; text kept, both rows marked *Proposed.*

## Cross-references left behind

- `funding-envelope-accounting` open question 6 was deleted (mgmt-finance-investor-relations-b:107) and old open question 7 is now 6. `finance-system-configuration`, open question 6, still says "The funding envelope accounting contract (open question 6) expects this contract to take over ... a product and team's accounts"; that point no longer stands in the funding envelope contract. No findings row covers it; for the steward.

- `payables-to-team-budget-pl-spend-against-budget`: after pt-finance-b:110 and :111, two sentences no row names still speak of the old wording: the opening line ("its expense and company-card spend set against its budget") and "The two ends are joined by the identical text and by the graph". Left as they are; for the steward to align.
- mgmt-finance-investor-relations-b:187 says the context-map rows still read "expense and company-card spend" and need widening by the cartographer. They do not: all five rows (Management lines 326, 388, 468; Product Team line 266; Technical line 305; Business Support line 372) already carry supplier spend. No context-map change is needed. Open question 2 was worded from pt-finance-b:111 ("both context-map rows"), not from :194.
- mgmt-finance-investor-relations-b:192 was "open, not checked": `mgmt.not-permitted.spend-report-to-other-than-the-team` is in errors.md, so "(draft name; ..." was dropped to "(replaces ...".

## Progress

done: mgmt:catalog/contract/finance-system-configuration, 6 marked proposed, 5 changes
done: mgmt:catalog/contract/financial-fraud-controls, 12 marked proposed, 4 changes
done: mgmt:catalog/contract/financial-fraud-investigation, 10 marked proposed, 4 changes
done: mgmt:catalog/contract/financial-statement-preparation, 9 marked proposed, 5 changes (open question 1 deleted; the rest renumbered 1 to 5)
done: mgmt:catalog/contract/financing-counsel-instruction, 11 marked proposed, 6 changes
done: mgmt:catalog/contract/fixed-asset-accounting, 15 marked proposed, 7 changes
done: mgmt:catalog/contract/funding-envelope-accounting, 9 marked proposed, 3 changes (open question 6 deleted; 7 renumbered 6)
done: mgmt:catalog/contract/investor-feedback-handling, 11 marked proposed, 2 changes
done: mgmt:catalog/contract/investor-pitching, 10 marked proposed (the investor record output was already marked), 1 change (row :133 was "open, not checked": all six *new* codes were found in errors.md, so the preamble now reads "All codes are in `errors.md`" and the marks are dropped)
done: mgmt:catalog/contract/investor-reporting, 11 marked proposed, 3 changes (source and Links name `governance-to-existing-investor-relations-disclosure-policy`, which exists; no "Portfolio progress" contract was found, so it stays for Strategy & Governance to write)
done: mgmt:catalog/contract/new-investor-relations-to-strategy-due-diligence-findings-and-answers, 5 marked proposed, 4 changes (including mgmt-strategy-governance-d:149: Owner, Links and open question 1 name the two receiving capabilities; graph_nodes not changed, no row asks it)
done: mgmt:catalog/contract/non-payment-service-stop, 7 marked proposed, 5 changes
done: mgmt:catalog/contract/offering-filings, 7 marked proposed, 4 changes
done: mgmt:catalog/contract/overdue-payment-follow-up, 10 marked proposed (the follow-up outcome output was already marked), 0 changes
done: mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget, 5 marked proposed, 7 changes (pt-finance-b:110 to :113 applied with the Payables rows)
done: mgmt:catalog/contract/payment-dispute-handling, 10 marked proposed, 3 changes (R-38 source: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, where R-38 is recorded)
done: mgmt:catalog/contract/payment-run-planning, 11 marked proposed, 2 changes
done: mgmt:catalog/contract/period-close, 13 marked proposed, 7 changes (row :238 was "open, not checked": all six *new* codes were found in errors.md, so the preamble reads "All codes are in `errors.md`" and the marks are dropped)
done: mgmt:catalog/contract/periodic-regulatory-disclosure, 19 marked proposed, 2 changes (row :259 was "open, not checked": all nine *new* codes were found in errors.md; preamble and marks updated)
done: mgmt:catalog/contract/profit-participation-rule-setting, 11 marked proposed, 1 change (sources)
