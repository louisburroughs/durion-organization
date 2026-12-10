---
id: mgmt:domain-model/review/open-register-2/round-2/mgmt-finance-investor-relations
status: draft
owner: Management Team
---

# Round 2: mgmt-finance-investor-relations

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt2-031 | Can live with | A, with one wording change: "`mgmt:subdomain/accounting-financial-reporting` receives only the established loss amount and the control failures it must correct, for stage 6, never the findings in full". On the Governance part (told only, or the findings in full) I can live with A or B. | Stage 6 of `mgmt:journey/suspected-financial-fraud` is "Correction of controls and booking of the loss", so the books need the control failures as well as the amount. Without them Accounting & financial reporting cannot correct the controls. What Governance receives is outside my domain, and either way Existing investor relations gets only what Governance releases under the disclosure policy. |
| mgmt2-032 | Can live with | A (the route covers anyone in Accounting & financial reporting) | I withdraw my round-1 answer. Finance & Investor Relations 9, as amended in review (`decisions-steward-survey.md`, line 30), already sends every finding that implicates someone in Accounting & financial reporting to Compliance and an outside investigator. Knock-on for the apply: FINAL-SET mgmt-065 names only the Financial controller in the capability label and the `controller-implicated` branch condition, so both need widening to match. |
| mgmt2-097 | Can live with | candidate (including removing the stage 5 gap) | Same as my round-1 answer. On that branch, Accounting & financial reporting's own investigation capability stays out of the route (FINAL-SET mgmt-065). |
| mgmt2-002 | Can live with | candidate | My own answer. `bss-financial-advisory` agrees (FINAL-SET mgmt-077, bss-027). |
| mgmt2-003 | Can live with | B. I can also live with a merged wording: B's text followed by "; the confirming role is a candidate". | B names the confirmation capability that FINAL-SET mgmt-077 and bss-027 settled. Adding the candidate-role clause is harmless, because every role is still a candidate (CONFIRMATIONS point 3). |
| mgmt2-004 | Can live with | B. I can live with A only if its second test reads "the sum of the calculated shares equals the participation total the rules give on the closed consolidated results". | Before issue, the shares are not yet in the consolidated books, so the sum can only be tested against the total the rules give on those books. The rules-version test (B's third) rests on Finance & Investor Relations 10, under which an entry rests on a policy in force. I would drop it if `bss-financial-advisory` shows that it duplicates its own review. |
| mgmt2-005 | Can live with | candidate | Both answers chose the same option. The detail I added (which test failed and the difference found, with no personal data) is in the candidate. |
| mgmt2-006 | Can live with | candidate | My own answer, which `bss-financial-advisory` agrees with. The row wording goes to `context-map-cartographer`. |
| mgmt2-034 | Can live with | candidate, with one wording change in the Proposal: "the implicated person" instead of "the implicated Financial controller" | This follows mgmt2-032 (Finance & Investor Relations 9 covers anyone in Accounting & financial reporting). Accounting & financial reporting owns the finance system's configuration, so for the hold's duration it withdraws the implicated person's ability to change or dispose of records, through Identity & access management. |
| bss2-018 | Can live with | A or B | Both put the use at stage 4 and draw `bss:capability/profit-participation-calculation` `requires` `mgmt:capability/calculated-allocation-confirmation`. Keeping the reverse `relates_to` creates no `requires` cycle, and keeping it or removing it changes nothing on my side. |
| bss2-020 | Can live with | candidate | My own answer. It matches the Management tool design `calculated-allocation-confirmation.yaml`. |
| bss2-021 | Stand aside | | This is the interface between `bss-financial-advisory` and `pt-finance`. Accounting & financial reporting books the liability from the confirmed shares, not from the issued statement. |
| pt2-027 | Can live with | candidate | The agreed-budget part is my own answer (conflict 6; the books are the one register of the budget). I stand aside on the funding-request part, which is for `mgmt-strategy-governance` (Product portfolio management). |
| pt2-030 | Can live with | candidate | Part (1) suits Revenue collection & billing operations: the acceptance states only that billing is configured (or returns it with reasons) and does not re-check the price, so it is a service and not a gate. Knock-on: on the apply, Management context map line 272 must be widened to two-way too, naming the Revenue collection & billing operations capability that sends the acceptance. Part (2) is parked policy (pt2-021), and part (3) is the Product Team's own Proposal. |
| pt2-034 | Can live with | candidate (I read my "Already settled" and the candidate as the same answer) | Go-to-Market 16 and FINAL-SET pt-057 settle it. On the apply, the Management row (line 273) should name Sales & customer contracts. The stale open question and the stale code `mgmt.undecided.chargeback-evidence-route` in `tools/operations/payment-dispute-handling.yaml` should then be updated to cite the rows. |

## Cross-team conflicts

None new. The two I raised in round 1 (the stale stage 4 gap of `bss:journey/profit-participation-calculation`, and the Business Support tool design treating `calculated-allocation-confirmed` as carrying both outcomes) are resolved by the candidates for bss2-018, mgmt2-006 and bss2-020 if they are taken.
