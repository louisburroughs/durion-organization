---
id: mgmt:domain-model/review/open-register-2/round-2/mgmt-strategy-governance
status: draft
owner: Management Team
---

# Round 2: mgmt-strategy-governance

Short names: `DSS` is `ontologies/management/domain-models/decisions-steward-survey.md`; `FINAL-SET` and `CONFIRMATIONS` are in `../../open-register/`; `S&G n` and `TM n` are rows "Strategy & Governance n" and "Team Management n" of DSS; `DM` is the Management domain map's Decisions from review.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt2-009 | Can live with | candidate, Option A, carrying `mgmt-risk-compliance`'s props text (`role: "gives the input the appetite is drafted from, and applies the approved appetite; does not originate it"`), basis FINAL-SET mgmt-066 and mgmt-071 | Its text carries the mgmt-071 condition (Board choice), which my note did not; I drop my note wording. |
| mgmt2-013 | Can live with | C, or B; with C the board clause reads "a C-level subject, or a mixed complaint, to the board" | C carries TM 9 (amended: a concern about the whole Management Team goes to Employment & separation), which my B left out; the added words carry S&G 14 (a mixed complaint goes wholly to the board). A as worded omits both recorded routes, so I do not take it. |
| mgmt2-031 | Can live with | A, with one wording change: "Governance is told through `mgmt:capability/board-reporting` that an investigation of the Financial controller is open and, when it closes, the result (the established loss and the control failures found) goes to the board through board reporting" | Withdrawing B: other readers are Compliance's to set (FIR 9 amended, mgmt-065). The change is needed because board reporting carries control findings (graph description of `board-reporting`) and the outside auditor reports to the board (S&G 8); a notice of open and closed alone would leave the board without the result of an investigation of a financial officer. |
| mgmt2-037 | Can live with | candidate, Option A, either wording; preferred merged: "the risk appetite Governance set and the board approved, and each revision, from `mgmt:capability/risk-appetite-setting`; Enterprise risk applies it and does not originate it" | Both wordings carry FINAL-SET mgmt-066 and the mgmt-071 condition; row 42 stays. |
| mgmt2-038 | Can live with | A, with one added clause: "a risk that cannot be brought within appetite reaches Governance on row 42 as Enterprise risk's report, and the revision is drafted at stage 2 of `delegated-limit-setting` or as a separate act of `risk-appetite-setting`, not inside stage 4" | Withdrawing C: `mgmt-risk-compliance` is right that using the setting inside Enterprise risk's assessment would blur the mgmt-071 condition. The clause keeps the revision trigger of FINAL-SET mgmt-066 visible; if it is already carried by row 42's wording, A as worded is enough. |
| mgmt2-042 | Can live with | A, provided the review's result reaches the board through `mgmt:capability/board-reporting` (as A's "to Governance over row 42 for the board" states) | Withdrawing B: the binding decisions are the CEO's or the CTO's (DM, emergencies that cannot wait), not Enterprise risk's, so Enterprise risk reviewing them is not reviewing its own decision. Who reviews stays a role question (parked). |
| mgmt2-060 | Can live with | candidate (Option B) | Matches my round-1 answer; DSS S&G 1, TM 12, FINAL-SET mgmt-085 and mgmt-088. |
| mgmt2-010 | Can live with | candidate (Option A) | Same as my round-1 answer and `pt-go-to-market`'s; FINAL-SET pt-022, S&G 5. |
| mgmt2-027 | Can live with | candidate (Option A) | Governance confirms the condition FINAL-SET bss-059 left open. |
| mgmt2-034 | Can live with | candidate, with `bss-data-management-security`'s Proposal | Governance's side: the corporate records Governance holds are covered by the holder list of mgmt2-027. Whether Accounting & financial reporting is a hold-notice holder (the conflict on FINAL-SET bss-059) is for `mgmt-finance-investor-relations`, not Governance. |
| mgmt2-056 | Can live with | candidate (already settled, Option A) | S&G 1 (DSS line 102) and FINAL-SET mgmt-088. |
| mgmt2-058 | Can live with | candidate (Option B) | Same as my round-1 answer; FINAL-SET pt-022. The reading of the count at stage 1 stays my **Proposal** until The Board confirms it. |
| mgmt2-059 | Not a team question (P) | A | Whether a member's own TMLU is a stake is rule text of Governance's conflict-of-interest rule; FINAL-SET pt-099, confirmed by The Board, kept part (c) a Proposal. I do not object to `pt-management`'s B going to The Board as the rule's wording. |
| mgmt2-065 | Can live with | B, with a new Management context-map row "Responsibilities & TMLUs -> Governance: the original Management TMLU record when a termination case opens (the team keeps a copy)", mirroring row 386 for the Technical Team | Withdrawing A: B follows Technical TM 10 and guarantee 6 of the `member-tmlu-record-keeping` contract. The row is needed because the two subdomains are in different domains (CLAUDE.md: between domains only agreed messages cross); the stale gap at stage 2 of `termination-tmlu-custody` goes with it. |
| bss2-026 | Can live with | candidate (A, with C on the merits; not B) | Same as my round-1 answer; S&G 5, FINAL-SET bss-013 and bss-017, conflict 10. |
| bss2-027 | Can live with | candidate (A) | Same as my round-1 answer; corporate records keeping holds the corporation's own records (FINAL-SET mgmt-083). |
| tech2-012 | Can live with | candidate | Same as my round-1 answer; TM 9 (amended), TM 10, FINAL-SET pt-099. |
| tech2-066 | Can live with | candidate (Option A) | Same as my round-1 answer and `tech-knowledge-engineering`'s. |
| pt2-025 | Can live with | A or B | `role-and-pay-frameworks` is Human Resources' capability, so whether stage 1 still reads it is for `mgmt-human-resources` and `pt-finance`; Governance's part, `corporate-bonus-rule-setting` at stage 1 (FINAL-SET pt-050), is in both options. |
| pt2-027 | Can live with | candidate, including the funding-request part | PT Finance 9 and Conflict 16: extra funding is a separate request to Product portfolio management, which decides with Capital planning; row exists (Management line 235, Product Team line 219). **Proposal:** the Management side of the contract is `mgmt:capability/investment-case-management`, and the decision back is given with Capital planning (`mgmt-finance-investor-relations`). |
| pt2-028 | Can live with | candidate (no new row) | Same as my round-1 answer; the register text is stale. |
| pt2-039 | Can live with | candidate (already settled, Option B) | S&G 6 and 7, FINAL-SET tech-066, Technical TM 3. |

## Cross-team conflicts

1. **mgmt2-065, custody for a member working in Governance** (raised by `mgmt-team-management`): under B, Governance would take custody of the original TMLU of one of its own people, while TM 8 and TM 9 (amended) send complaints about someone in Governance to Employment & separation. Not resolved here. What it changes: a specification's outcome (`tmlu-procedure-stewardship`, `member-tmlu-record-keeping`). Owners `mgmt-strategy-governance` and `mgmt-human-resources`; which role holds the record is a role question.
2. **pt2-039, carry-through gap** (as reported in round 1): the Product Team, Business Support and Technical escalation contracts still treat the outcome on other matters as undecided although S&G 6 settles it. Owners `pt-management`, `bss-team-management`, `tech-team-management`. What it changes: a specification's outcome.
3. **mgmt2-034, Accounting & financial reporting as a hold-notice holder** (raised by `bss-data-management-security`): FINAL-SET bss-059 does not name it. For `mgmt-finance-investor-relations` with `bss-data-management-security`; Governance takes no position. What it changes: a specification's outcome (`controller-fraud-outside-investigation`).
