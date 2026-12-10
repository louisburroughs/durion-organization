---
id: mgmt:review/open-register-3-choices
status: draft
owner: Management Team
---

# Third open register: choices for The Board (10 December 2026)

**147 questions:** 84 on figures, periods and rules (P), 55 on which role holds a responsibility (R), and 8 on what to do with the research evidence (E). Nothing here is answered or decided. Every option is a proposal written by a domain agent in round 1 of the third open register ([`ROUND-2.md`](ROUND-2.md), [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md), [`round-1/`](round-1/)); the knowledge steward added no content. The recommended option is first, marked with the agent that recommends it. Where an agent flagged "needs evidence", it is noted. A figure is quoted only where an agent's Proposal states it, and the agent is named. A role is a named set of responsibilities, not a person; "held by" means whoever holds the role.

**Format:** the same questions are in [`choices.json`](choices.json) for a form tool. Descriptions there are shortened to 200 characters; the full wording is here.

## How the 155 items (76 P, 56 R, 23 E) became 147 questions

- **Merged because they ask the same thing and one answer fits both**:
  - P-15: bss3-062 and mgmt3-084 (the smallest group a report may show).
  - P-44: mgmt3-085 with bss3-066, tech3-050 and pt3-071 (how long a marked TMLU copy is kept; the same row in four teams).
  - R-31: mgmt3-108 and mgmt3-109 (who decides above-limit purchases and prices).
  - E-01 to E-08: the 23 evidence items are gathered into eight questions (the list of states, the Positivity IP, two groups of websites for the research list, and four groups of research notes).
- **Split because one row holds several separate values:** bss3-054 (2 questions), mgmt3-077 (2), mgmt3-078 (4), pt3-063 (2), pt3-067 (2).
- **Not put as questions:**
  - bss3-054 value 3 (what counts as "used across teams"): no agent proposed anything; the agent says it belongs to `mgmt-shared-operations`.
  - mgmt3-063: now a Standards decision (Management Team consensus with the CTO's agreement, after Business Support's security check and Compliance's check), not a choice for The Board.
  - Round-2 points that were parked or are work items: for example whether a Technical Team member may move into the Management Team (A9), and the optional proposals bss3-047 and mgmt3-052. They are in section 4 of `ROUND-2-OUTCOME.md`.
- **Linked questions:** the delegated limits (P-31, mgmt3-075) are cited by many others; the access-approver role (R-16, mgmt3-093) and the two-person rule (R-32, mgmt3-110) are the two role points the outcome file sends to The Board (A3) and fit together.
- **Kind changes now confirmed as P:** pt3-044 with pt3-043.14 (P-67) and pt3-046 code 87 (P-68).


## P: figures, periods and rules

### P-01 Pre-profit
**Ids:** bss3-049
**Question:** This sets how much a team may spend before it earns, and how often that is checked. How should Durion fund a product that does not yet make a profit?
**Options:**
- A. Own funding envelope (Recommended by bss-financial-advisory): Each approved product gets its own amount and period, from its costed business model. The Management Team sets it at the investment decision; it is released in phases and reviewed at each one.
- B. One company-wide cap: One cap on the total for all such products, as a share of the capital available.
- C. Decide later: Wait until Durion has raised capital and has its first product proposals.
**Note:** No figure is proposed for any option: the amount depends on capital not yet raised and business models not yet costed.

### P-02 Retired
**Ids:** bss3-050
**Question:** Teams could still ask for it afterwards. How long should a retired method, template or training offer stay readable, marked retired, before it moves to the archive?
**Options:**
- A. 90 days (Recommended by bss-marketing-analytics-enablement): Stays readable and marked retired for 90 days after the retirement is approved, then goes to the archive.
- B. 30 days: A quicker clean-up of the library.
- C. Until next review: Removal always comes at the next scheduled review (see the review question).

### P-03 Review cycle
**Ids:** bss3-051
**Question:** This decides how quickly out-of-date material is found. How often should each method, template and training offer be reviewed?
**Options:**
- A. Yearly, early if unused (Recommended by bss-marketing-analytics-enablement): Review once a year from publication, and earlier if usage reports show no use for six months.
- B. Every six months: A review every six months, with no early trigger.
- C. Decide later: Wait for a year of usage evidence to show how fast methods go stale.

### P-04 Feedback
**Ids:** bss3-052
**Question:** Feedback may be about named people, so keeping it has a cost. How often should feedback on people-practice materials be reviewed, and how long is each piece kept?
**Options:**
- A. Quarterly, keep 2 years (Recommended by bss-people-enablement): Reviewed every quarter and at each scheduled review. Each piece is kept 2 years, then deleted. Grouped summaries are kept as long as the materials version they changed.
- B. Twice a year, 1 year: Reviewed twice a year; each piece kept 1 year; summaries as in the first option.
- C. Every 10 pieces, 3 years: Reviewed when 10 new pieces arrive, or at least yearly; each piece kept 3 years.

### P-05 Outside help
**Ids:** bss3-053
**Question:** This decides who must agree before money is spent. What limit applies when Business Support buys outside help or an outside training programme?
**Options:**
- A. No separate limit (Recommended by bss-people-enablement and bss-service-management): Use the Management Team's outside-buying limit for every team (see the delegated limits question); above it, the above-limit route applies.
- B. Own lower limit: US$10,000 for one programme and US$30,000 a year, without further agreement (bss-people-enablement; the agent says these figures are invented, not benchmarked).
- C. Own limit set by Board: A separate per-engagement limit for outside help bought to cover a shortfall, set by The Board with no figure proposed (bss-service-management).
- D. Decide later: Wait for the first budget and the delegated limits; until then every purchase goes the above-limit route.
**Note:** bss-service-management also recommends the first option.

### P-06 Renewal alert
**Ids:** bss3-054
**Question:** This protects teams from missing a notice date. How early should a team be warned that renewal advice for a supplier contract will not be ready before its notice date?
**Options:**
- A. 30 days, then 7 (Recommended by bss-procurement-advisory): Warn 30 days before the notice date the team stated, and again 7 days before if the advice is still not ready.
- B. One warning, 14 days: A single warning 14 days before the notice date.
- C. Team picks lead time: The team chooses when it states the notice date; 30 days applies if it chooses none.
**Note:** Part of bss3-054 (value 1 of 3).

### P-07 AI accounts
**Ids:** bss3-054
**Question:** This decides when a team may sign up alone. What limit applies when a Product Team buys its own AI model provider account?
**Options:**
- A. Outside-buying limit (Recommended by bss-procurement-advisory): No separate figure: the team's outside-buying limit applies, as for any outside service.
- B. Separate lower cap: A cap for model provider accounts below the outside-buying limit.
- C. Decide later: Wait until the outside-buying limit is set.
**Note:** Part of bss3-054 (value 2 of 3). Value 3, what counts as "used across teams" so that Procurement buys it, has no proposal; the agent says it belongs to mgmt-shared-operations. It is not put as a question.

### P-08 Quote items
**Ids:** bss3-055
**Question:** This keeps comparisons fair and shows gaps. Which short fixed set of items must every supplier quote be compared on?
**Options:**
- A. Eight elements (Recommended by bss-procurement-advisory): Total cost over term, pricing basis and currency, fit to each requirement, term and notice, start date, service level, payment terms, quote validity. A missing item is flagged as a gap, never assumed.
- B. Five elements: Total cost over the term, fit to requirements, term and notice, payment terms, quote validity.
- C. Board sets rule only: The Board approves only "requirements plus a short fixed set"; the Procurement guidance curator role lists the items in the template.

### P-09 Commitments
**Ids:** bss3-056
**Question:** Less recorded means less personal detail held. Which facts about a member's commitments may Business Support Team Management record beyond capacity and availability?
**Options:**
- A. Add names of duties (Recommended by bss-team-management): Capacity, availability and the names of team responsibilities the member holds or covers. Names only, never what was committed or how well.
- B. Capacity, availability only: Nothing more is added; the contract question closes with that.
- C. Add due dates: The first option plus the due date of each commitment, without its content.
**Needs evidence:** needs evidence (bss-team-management).

### P-10 Promptly
**Ids:** bss3-057
**Question:** This sets how long a departed person can still get in. What does "promptly" mean for ending a leaver's access?
**Options:**
- A. Depends on the case (Recommended by bss-data-management-security): No later than the moment a departure takes effect; within one working day on a role change; within one hour of the signal when a risk is found or the departure is involuntary.
- B. 24 hours always: A single limit of 24 hours from the signal in every case.
- C. Decide later: Wait until the access policy is written.
**Needs evidence:** needs evidence (bss-data-management-security).

### P-11 Vendor deal
**Ids:** bss3-058
**Question:** This decides how much a team must gather first. Which checks must be on record before a team signs its own vendor contract inside its limits?
**Options:**
- A. Four results (Recommended by bss-legal): Compliance screening always; vendor security check if the vendor gets personal or restricted data; privacy check if the contract involves personal data; any legal obligation the register lists. Trade advice only if raised.
- B. All five kinds: All five kinds Legal names are required on every vendor contract, whatever data is involved.
- C. Screening, security, privacy: Only those three are required; legal obligations and trade advice are advice the team may take.
**Needs evidence:** needs evidence (bss-legal).

### P-12 Research data
**Ids:** bss3-059
**Question:** Recordings and notes can identify people. How long should raw material from product research sessions be kept?
**Options:**
- A. 12 months (Recommended by bss-data-management-security): Raw material deleted 12 months after the study ends. Consent records kept as long as the material plus 12 months. De-identified findings kept while the product exists.
- B. 24 months: The same, with 24 months.
- C. Each study decides: Each study sets its own period, up to 24 months, and records it at consent.
**Needs evidence:** needs evidence (bss-data-management-security).
**Note:** Related: the research material question for the Product Team (pt3-057).

### P-13 Vendor check
**Ids:** bss3-060
**Question:** Does a vendor that receives no personal or restricted data need a security check, and does a renewal need a re-check?
**Options:**
- A. Light check, re-check on change (Recommended by bss-data-management-security): Self-declaration only, recorded with the purchase. Re-check at renewal only if what the vendor receives or reaches changed, 24 months passed, or an incident occurred.
- B. Scaled check always: Every vendor gets a check scaled to its risk, and every renewal a re-check.
- C. No check, no re-check: No check without personal or restricted data, and no re-check on renewal.

### P-14 Security fault
**Ids:** bss3-061
**Question:** This decides which faults are sent to security. When does a fault in a tool count as security-relevant?
**Options:**
- A. Defined tests (Recommended by bss-data-management-security): Yes if it exposes or could expose data or secrets, lets a person or agent act beyond permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE). When in doubt, send it.
- B. Any fault in sensitive tools: Any fault in a tool that handles credentials, permissions or personal data.
- C. Kept list: A list kept in the security policy and standards, updated as faults arise.

### P-15 Small groups
**Ids:** bss3-062, mgmt3-084
**Question:** This asks the same size question in a usage report and in people-risk reporting. Below what group size should counts or figures be hidden so no one person can be picked out?
**Options:**
- A. Fewer than 5 (Recommended by mgmt-human-resources and bss-data-management-security): No group under 5 is reported. A smaller group is merged or withheld, with the reason sent to Enterprise risk. Confidential-service use for teams under 5 goes into one Business Support-wide total.
- B. 10 for people risk: A threshold of 10 people for people-risk groups (mgmt-human-resources). For usage reports, any per-team count under 3 shows as "fewer than 3" (bss-data-management-security).
- C. Decide later: Wait until headcount, team sizes and the data classification are known.
**Note:** Merged because bss-service-management asks that the usage-report figure match the people-risk one. bss-service-management itself proposes no figure.

### P-16 Pattern check
**Ids:** bss3-063
**Question:** Patterns are meant to identify nobody. Is a privacy check needed before a coaching pattern is shared inside Business Support?
**Options:**
- A. No separate check (Recommended by bss-coaching-advice): Coach judges it identifies nobody and follows the rule on what a pattern may hold. The check stays where already decided, before it reaches Organizational well-being (bss-coaching-advice).
- B. Short checklist: De-identified pattern plus a short checklist recorded by the sharer; a full impact check only if personal data stays in (bss-data-management-security).
- C. Check if in doubt: Privacy check only when the coach is in doubt or the pattern comes from very few engagements.
- D. Check every pattern: Privacy officer checks every pattern before it is shared.
**Needs evidence:** needs evidence (bss-coaching-advice).
**Note:** bss-data-management-security recommends its own option (the second).

### P-17 Deadlock
**Ids:** bss3-064
**Question:** Should there be a test for when a team is stuck before it may escalate from consensus facilitation to Governance?
**Options:**
- A. No test (Recommended by bss-coaching-advice): Any member may escalate once facilitation was tried and brought no consensus, on the team's own statement. Business Support checks only that facilitation took place.
- B. One session: Escalation may follow one facilitated session where the team says it still cannot agree; Business Support records it.
- C. Time or rounds later: A number of sessions or weeks, decided once Durion has seen how long facilitation takes.

### P-18 Applicants
**Ids:** bss3-065
**Question:** Needed so a team can answer a complaint, but the records hold personal details. How long should records of candidates not hired be kept, and from when?
**Options:**
- A. 2 years (Recommended by bss-people-enablement): Keep 2 years from the start (when the hiring ended, never before the decision not to hire), then dispose, unless a legal hold applies (bss-people-enablement).
- B. 1 year, law may add: Keep 1 year (the US federal minimum), or longer where the law of the applicant's state requires, and until a hold or filed charge ends (bss-data-management-security).
- C. Decide later: Wait until the states and provinces are known; meanwhile use the 2-year rule.
**Needs evidence:** needs evidence (bss-people-enablement, bss-data-management-security).
**Note:** bss-data-management-security prefers the second option, and alternatively 2 years in every case. The related evidence item is bss3-089.

### P-19 Budget rules
**Ids:** bss3-067
**Question:** This decides what a team must check before it opens a vacancy. What should the corporate personnel and budget procedures say?
**Options:**
- A. Only what is decided (Recommended by bss-financial-advisory): A team checks a hire against its own agreed operating budget, counting full cost (published base pay, employer taxes and benefits) for the rest of the budget period. No corporate approval; if it does not fit, the vacancy is not opened.
- B. Add headcount ceiling: The same, plus a yearly headcount ceiling per team set by the Management Team.
- C. Decide later: Decide with the hiring and transfer procedures; the code stays until then.

### P-20 Refunds
**Ids:** bss3-068
**Question:** This decides whose pay moves when a customer is refunded. How should a service credit or refund count in a team's profit participation?
**Options:**
- A. Through the P&L (Recommended by bss-financial-advisory): It lowers revenue in the period the books record it, so it lowers that period's profit and participation. A closed period is never reopened.
- B. Charge to original period: Charged to the period it relates to; if closed, participation is recalculated and the difference is set against the next issue.
- C. Corporation bears big ones: Like the first, except a credit or refund Governance decided above the team pricing limit is borne by the corporation.

### P-21 Investigator
**Ids:** mgmt3-065
**Question:** This protects the investigation from conflicts. What makes an outside investigator acceptable for a suspected fraud in the books?
**Options:**
- A. Three tests (Recommended by mgmt-risk-compliance): Independent (no work on Durion's accounting, books or audit in the last three years, no tie to Accounting staff); competent (lead holds a forensic accounting or fraud examination credential); bound (signs confidentiality and conflicts declaration, reports only to Compliance).
- B. Through outside counsel: Outside counsel engages the forensic investigator so the work may be under legal privilege; same independence test.
- C. Decide later: Wait until the outside auditor and outside counsel are appointed.
**Needs evidence:** needs evidence (mgmt-risk-compliance).

### P-22 Risk appetite
**Ids:** mgmt3-066
**Question:** This is what risk reports are measured against. In what form should Durion state its risk appetite?
**Options:**
- A. Per category (Recommended by mgmt-risk-compliance): For each of six categories: one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances.
- B. One overall statement: A single qualitative statement for the corporation, no tolerances.
- C. Numeric table only: A table of numeric tolerances with no wording.

### P-23 Emergency
**Ids:** mgmt3-067
**Question:** What may a binding emergency decision cover after the emergency closes?
**Options:**
- A. Two things outlast (Recommended by mgmt-risk-compliance): Lapses at closure. Only (1) irreversible outside commitments (contract signed, payment made, notice sent) and (2) the emergency records outlast it. Other measures are adopted afterwards by the normal route.
- B. Short hand-back period: As the first, but a measure may run for a fixed hand-back period (the agent gives "up to 30 days" as an example) after closure, then lapses unless adopted.
- C. Nothing outlasts: Not even outside commitments (the agent calls this impractical: a signed contract cannot lapse by Durion's rule).

### P-24 Claims limits
**Ids:** mgmt3-068
**Question:** How should limits for settling claims and penalties, and the line for a "material" matter, be set?
**Options:**
- A. Structure now, figures later (Recommended by mgmt-risk-compliance): Disputes and claims role decides inside a delegated limit; a matter goes to the board if above the board's material figure, admits wrongdoing publicly, is a criminal or regulator action, restricts a product or involves a founder or board member. The CEO decides in between.
- B. All settlements to CEO: Every settlement goes to the CEO until Durion has a claims history.
- C. Decide all later: Wait for revenue, cash and insurance retention to be known.

### P-25 Software set
**Ids:** mgmt3-069
**Question:** What does the standard software bundle for every new device contain?
**Options:**
- A. Kinds of software (Recommended by mgmt-shared-operations): A short list by kind with no product names: operating system with updates and disk encryption, endpoint protection agent, password manager with second factor, email, calendar and documents, chat and video, browser, self-service HR/payroll and expense tools.
- B. Add developer tools: The first option plus a common developer toolset for every member.
- C. Decide later: Wait until the first hires' roles are known.

### P-26 Bonus review
**Ids:** mgmt3-070
**Question:** How often should the corporate bonus rules be reviewed?
**Options:**
- A. Yearly (Recommended by mgmt-strategy-governance): Once a year with the operating budget and pay-rate adjustment, and in between if the business model or profit definitions change.
- B. Every two years: And in between only if the profit definitions change.
- C. At funding rounds: At each funding round.

### P-27 Own TMLU
**Ids:** mgmt3-071
**Question:** This sets who may take part in that decision. Is a member's own agreement with the team (TMLU) a personal stake when the team decides on it?
**Options:**
- A. Yes, a stake (Recommended by mgmt-strategy-governance): Member declares it, may give facts and views, does not count when the team consents on its side, but still agrees or declines as a party.
- B. No, not a stake: A TMLU is a mutual agreement the member must accept anyway; only outside interests count.
- C. Only in a termination review: A stake only in a review that could lead to a termination case.
**Needs evidence:** needs evidence (mgmt-strategy-governance).

### P-28 Deadlock test
**Ids:** mgmt3-072
**Question:** Which Management Team matters are weighty enough to refer onward when coaching has not resolved them?
**Options:**
- A. All of them (Recommended by mgmt-team-management): No weight test: every matter coaching did not resolve may be referred. Weight only decides who answers; a reserved matter needs both the CEO and CTO.
- B. Defined weighty matters: Only matters committing money above the routine-spending threshold, changing a member's duties or TMLU, or binding Durion to an outside party; others go back to the team.
- C. Decide later: Wait for the team's own record of deadlocks.

### P-29 TMLU record
**Ids:** mgmt3-073
**Question:** How long should a Management TMLU record be kept after it closes or is replaced?
**Options:**
- A. 3 years (Recommended by mgmt-team-management): Kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with a person's approval, unless a legal hold applies.
- B. 1 year: The federal minimum for personnel records, if a TMLU counts as one.
- C. Decide later: Wait for the records schedule and the states where members work.
**Needs evidence:** needs evidence (mgmt-team-management).

### P-30 First fee cap
**Ids:** mgmt3-074
**Question:** Should there be a dollar cap on a first fee that is charged without a person checking it?
**Options:**
- A. Cap at approved price (Recommended by mgmt-shared-operations): No fixed dollar figure: the cap is the highest first-period price in the approved offering; above that a person decides.
- B. Board sets a figure: A fixed amount in US dollars (and Canadian dollars if Durion sells there), set by The Board. The agent proposes no figure: Durion has no prices yet.
- C. No cap: The rule that a start outside the approved offering goes to a person already covers it.

### P-31 Limits
**Ids:** mgmt3-075
**Question:** These decide what a team may do without Governance. What values should the delegated limits have (team pricing, outside buying, delegated signature)?
**Options:**
- A. Relative to budget (Recommended by mgmt-strategy-governance): Outside buying: one purchase up to 10% of the team's approved yearly budget. Signature: within that limit, 12 months or less, on standard terms. Pricing: discount up to 20% off published price; credit or refund up to one month's fees. The Board sets an upper dollar cap at the first operating budget.
- B. Fixed dollar figures: Same figures for every team, set now and reviewed yearly. The agent proposes no amounts.
- C. Decide later: Wait for the first budget and capital raise; until then everything outside a team's budget goes to Governance.
**Note:** The percentages are mgmt-strategy-governance's proposal; the agent states no source for them. Several other questions wait on this one.

### P-32 Risk report
**Ids:** mgmt3-076
**Question:** How often should each team send a risk report, what must it hold, and what happens if one does not come?
**Options:**
- A. Quarterly (Recommended by mgmt-risk-compliance): Within 15 working days of quarter end: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes, treatments. A reminder on the due date; after 10 more working days the register marks "not reported". Never a gate on work.
- B. Monthly and half-yearly: A short monthly update and the full report every half year.
- C. Half-yearly only: One report every six months.

### P-33 Not resumed
**Ids:** mgmt3-077
**Question:** How long after a customer has paid but a stopped service has not resumed should it count as an incident?
**Options:**
- A. 4 hours (Recommended by mgmt-finance-investor-relations): 4 hours after the payment is confirmed.
- B. 1 business day: One business day.
- C. 4 hours, product may shorten: A default of 4 hours that each product may shorten in its billing configuration.
**Needs evidence:** needs evidence (mgmt-finance-investor-relations).
**Note:** Part 1 of mgmt3-077.

### P-34 Stopped plan
**Ids:** mgmt3-077
**Question:** How long may a subscription stay stopped before it ends?
**Options:**
- A. 90 days (Recommended by mgmt-finance-investor-relations): Ends 90 days after the stop, with in-app and email reminders at 30 and 60 days; then Customer success off-boards the customer.
- B. 60 days: 60 days with one reminder at 30 days.
- C. Decide per product: Decide later, per product, when the first customers and terms are known.
**Needs evidence:** needs evidence (mgmt-finance-investor-relations).
**Note:** Part 2 of mgmt3-077.

### P-35 Wind-down 1
**Ids:** mgmt3-078
**Question:** How much notice should customers get before billing ends when a product is wound down?
**Options:**
- A. 60 days (Recommended by mgmt-finance-investor-relations): Notice 60 days before the end date.
- B. 30 days: Notice 30 days before the end date.
**Needs evidence:** needs evidence (mgmt-finance-investor-relations).
**Note:** Part 1 of mgmt3-078.

### P-36 Wind-down 2
**Ids:** mgmt3-078
**Question:** When should unused prepayments be refunded at a product's wind-down?
**Options:**
- A. Pro rata, 30 days (Recommended by mgmt-finance-investor-relations): Pro rata with no minimum amount, to the original payment method within 30 days after the end date.
- B. Pro rata, 14 days: The same, within 14 days.
**Needs evidence:** needs evidence (mgmt-finance-investor-relations).
**Note:** Part 2 of mgmt3-078.

### P-37 Wind-down 3
**Ids:** mgmt3-078
**Question:** How long after a product ends should late supplier invoices or receipts still be booked to it?
**Options:**
- A. 90 days (Recommended by mgmt-finance-investor-relations): Items received within 90 days go to the closing accounts; the team's participation is finalised after that window.
- B. 60 days: A 60-day window.
**Needs evidence:** needs evidence (mgmt-finance-investor-relations).
**Note:** Part 3 of mgmt3-078.

### P-38 Wind-down 4
**Ids:** mgmt3-078
**Question:** How long should unmatched money wait in the suspense account at a wind-down?
**Options:**
- A. 12 months (Recommended by mgmt-finance-investor-relations): Waits 12 months; then returned to the payer if known, otherwise handled as unclaimed-property law requires.
- B. 6 months: Waits 6 months.
- C. Decide later: Wait until the unclaimed-property law is checked.
**Needs evidence:** needs evidence (mgmt-finance-investor-relations).
**Note:** Part 4 of mgmt3-078.

### P-39 Board line
**Ids:** mgmt3-079
**Question:** Where is the line between routine spending and spending that needs the board?
**Options:**
- A. Budget, then 5% (Recommended by mgmt-shared-operations): Items in the board-approved annual budget are routine. To the board: anything outside it, any single commitment above 5% of the annual operating budget (mgmt-shared-operations' proposal), and any commitment longer than 12 months.
- B. Fixed dollar figure: A fixed dollar figure per item.
- C. Decide later: Wait for the first budget; until then every item outside the startup expense estimate goes to the board.

### P-40 Standing aside
**Ids:** mgmt3-080
**Question:** What does a member do when standing aside from a decision they have a stake in?
**Options:**
- A. Give facts, then leave (Recommended by mgmt-team-management): May give facts when asked, then leaves the discussion and takes no part in consensus. The record notes, in one line, that and why they stood aside.
- B. Leave entirely: Leaves discussion and consensus; facts only in writing beforehand.
- C. Stay in discussion: Stays in the discussion and leaves only the consensus.
**Note:** Input to Governance's conflict-of-interest rule.

### P-41 Pay bands
**Ids:** mgmt3-081
**Question:** The published rate is now one rate per role, benchmarked to South Carolina. Should pay vary by high-wage area in the US?
**Options:**
- A. Decide later (Recommended by mgmt-human-resources): Wait until Durion has products and knows its people's states; meanwhile one rate applies everywhere in the US.
- B. Never: No location bands: one published rate per role across the US.
- C. A few bands: A small number of published bands (for example "standard" and "high-cost") added to each role's rate.
**Needs evidence:** needs evidence (mgmt-human-resources).

### P-42 Mgmt profit
**Ids:** mgmt3-082
**Question:** How should the Management Team's share of corporate profits be set?
**Options:**
- A. Percentage, board sets (Recommended by mgmt-strategy-governance): A percentage of distributable profit; the Management Team proposes yearly, the board sets it. No percentage is proposed until profit definitions are agreed.
- B. Follow Product Teams: Follows the Product Teams' average profit-share rate, applied to the Management Team's size.
- C. Keep tabled: Until Durion has distributable profit.

### P-43 Check records
**Ids:** mgmt3-083
**Question:** How long should hiring check and work-eligibility records be kept, and who may read them?
**Options:**
- A. US federal periods (Recommended by mgmt-human-resources): Each record for the longest US federal period for it: Form I-9 until three years after hire or one year after employment ends, whichever is later; background-check and other hiring records one year from the record or action. Holds suspend disposal. Only Employment & separation reads the restricted store.
- B. One uniform period: The I-9 rule for hires and one year after the decision for people not hired.
- C. Decide later: Wait until the states and provinces where people work are known.
**Needs evidence:** needs evidence (mgmt-human-resources); research notes are US federal only.

### P-44 TMLU copy
**Ids:** mgmt3-085, bss3-066, tech3-050, pt3-071
**Question:** The same question was asked in all four teams. How long should a team keep its marked copy of a TMLU original?
**Options:**
- A. Same as the record (Recommended by mgmt-team-management): Kept exactly as long as the team's TMLU record it belongs to, under the same schedule and hold check; disposed of together.
- B. Until case closed: Disposed of once Governance confirms the termination case is closed and holds the original, unless a hold applies.
- C. Decide later: Decide with the TMLU record period.
**Note:** Merged: duplicate rows in the four teams.

### P-45 Device back
**Ids:** mgmt3-086
**Question:** When does a device count as "not returned" after someone leaves?
**Options:**
- A. 10 business days (Recommended by mgmt-shared-operations): After 10 business days from the last working day, if a prepaid return kit was sent and at least two reminders went unanswered. The device is locked remotely at once.
- B. 30 calendar days: 30 days after the last working day.
- C. 5 business days: 5 business days after the last working day.
**Needs evidence:** needs evidence (mgmt-shared-operations).

### P-46 Agreement term
**Ids:** mgmt3-087
**Question:** How long should a service agreement's fixed term be?
**Options:**
- A. 12 months (Recommended by mgmt-shared-operations): Renews for another 12 months after the service performance review, in step with the annual budget.
- B. 6 then 12 months: 6 months for a new service's first agreement, then 12.
- C. 24 months: A fixed term of 24 months.

### P-47 Paid bonus
**Ids:** mgmt3-088
**Question:** May a bonus already paid be recovered from a person?
**Options:**
- A. Decide later (Recommended by mgmt-human-resources): Wait until state wage-deduction law (and Canadian provincial rules) is known. Until then a paid bonus is never recovered; a difference is only recorded.
- B. With written consent: Only with the employee's written agreement, where state law allows, and never so that pay falls below what the law requires. Not checked.
- C. Never from the person: An overpayment is set against the team's next allocation pool, not anyone's pay.
**Needs evidence:** needs evidence (mgmt-human-resources); see evidence item mgmt3-118.

### P-48 Hiring steps
**Ids:** pt3-053
**Question:** What should the Product Team's hiring and transfer procedure be, including selecting a member from the Technical Team?
**Options:**
- A. Short procedure + annex (Recommended by pt-management): One short procedure following the decided hiring stages, with a transfer annex. A Technical Team member is selected by consensus on the same job-related criteria as an outside hire; the Technical Team's hand-over and readiness finding come first.
- B. Lighter transfer path: Same stages, but no interview for a transfer: the readiness finding stands in for it (pt-management).
- C. Internal candidate pool: Ready Technical Team members are considered at selection beside outside applicants (tech-talent-development).
- D. Decide later: Wait for the corporate personnel and budget procedures; until then only the decided stages apply.
**Needs evidence:** needs evidence (pt-management): US state and Canadian provincial law on selection criteria is not checked.
**Note:** tech-talent-development's own first choice is a six-step chain with no vacancy or approval from the Technical Team (readiness finding, profile confirmed, selected by receiving team, member consents, hand-over, membership change); full text in round-1/tech-talent-development.md.

### P-49 Profit rules
**Ids:** pt3-054
**Question:** How should "distributable profit" be defined for profit participation?
**Options:**
- A. Net of costs and losses (Recommended by pt-finance): Net subscription revenue (after credits, refunds and sales taxes) minus direct costs, a share of shared costs, losses carried forward and a reserve set by The Board (pt-finance). bss-financial-advisory proposes the product P&L operating profit less a reserve share with losses carried forward.
- B. Each year alone: The same without losses carried forward.
- C. Decide later: Wait until the first product has a full year of revenue.
**Note:** pt-finance also proposes: shared costs spread by one yearly published key, losses covered before any share is paid, and funding for pre-profit products repaid from later profit (see bss3-049). No reserve percentage is proposed.

### P-50 Constitution
**Ids:** pt3-055
**Question:** How should the team constitution (the document setting each team's authority) be made?
**Options:**
- A. One generic + annexes (Recommended by pt-management): One constitution kept by Governance with a short annex per team type. It holds only what is already decided, by reference; limit values stay in the service catalog.
- B. One per team: Each team writes and agrees its own within a common frame set by Governance.
- C. Decide later: Until the limits, profit definitions and persistent-deadlock rule are set; the domain map tables stand in.

### P-51 Launch ready
**Ids:** pt3-056
**Question:** What does "ready" mean for a product launch?
**Options:**
- A. Minimum lists (Recommended by pt-go-to-market): Sales: billing hand-over accepted, standard terms available, sales roles briefed, trade-screening route in place for new markets abroad. Support: help content published, support briefed, known issues listed, escalation route named. Teams may add items.
- B. Only billing and material: Fix only the billing hand-over and approved material; each area sets its own list.
- C. Decide later: After the first product launch.

### P-52 Session data
**Ids:** pt3-057
**Question:** How long should usability and research session material be kept, and what counts as "masked"?
**Options:**
- A. Recordings 90 days (Recommended by pt-customer-experience): Recordings deleted 90 days after findings are written; masked notes and transcripts kept 2 years; consent records as long as the material. Masked means names, contacts, ids, faces and voices removed or pseudonymised (pt-customer-experience).
- B. Same as research repository: Retention as the research repository question (bss3-059); masking also removes indirect details that point to a person (bss-data-management-security).
- C. Delete early: Recordings deleted as soon as findings are written; masked notes kept 1 year.
- D. Decide later: Wait for the records schedule.
**Needs evidence:** needs evidence (pt-customer-experience).

### P-53 Disposal
**Ids:** pt3-058
**Question:** How should product records be disposed of, and how is that proved?
**Options:**
- A. Method and evidence record (Recommended by pt-product-evolution): Deletion from production with backups expiring normally (key destruction where allowed); vendors delete and confirm in writing; a content-free disposal record (class, store, date, method, hold check, role). Periods follow the schedule.
- B. Plus default after retirement: The same plus a default period after a retirement, figure decided later (pt-product-evolution).
- C. 30 days, log 7 yrs: Dispose within 30 days after retention ends once holds clear; disposal log kept 7 years (bss-data-management-security).
- D. 30 days, log 3 yrs: The same with the log kept 3 years.
**Needs evidence:** needs evidence (pt-product-evolution, bss-data-management-security).

### P-54 Hand-over
**Ids:** pt3-059
**Question:** When does the on-call and access overlap end after a product hand-over?
**Options:**
- A. One rotation, max 30 days (Recommended by pt-product-development): Ends when the receiving team has carried one full on-call rotation alone without calling the handing-over team, and at the latest 30 days after hand-over is confirmed; then access is removed.
- B. Fixed 14 days: 14 days after confirmation; the two teams may extend once by agreement.
- C. Plan decides, max 60 days: Each transfer plan sets it, capped at 60 days.

### P-55 Intended result
**Ids:** pt3-060
**Question:** What form must a roadmap item's "intended result" take?
**Options:**
- A. Five parts (Recommended by pt-product-evolution): One named measure and its source, baseline at hand-off, target, when it is checked, and no personal data (aggregates only).
- B. Short statement: What should change, with at least one measure and a review date; baseline and target optional.
- C. Each team chooses: Each team sets its form in its constitution.

### P-56 Incubation
**Ids:** pt3-061
**Question:** What are the incubation and failure criteria for a new product?
**Options:**
- A. Time box and milestones (Recommended by pt-product-evolution and pt-finance): Product portfolio management sets an envelope, time box and milestones. A review (never automatic) follows missed milestones, losses beyond the envelope over a set number of periods, or a team that cannot keep the product supported. Figures decided later (pt-product-evolution).
- B. Add a financial trigger: Incubation ends when revenue has covered direct costs for a set number of months; failure review when funding is spent unmet or losses continue for a set number of quarters. The Board sets the numbers (pt-finance).
- C. Milestones only: No financial trigger; Finance only reports figures.
- D. Decide later: Wait for the first venture.
**Note:** Both agents recommend their own first option; neither proposes a figure. Related: the pre-profit funding question (bss3-049).

### P-57 Discovery
**Ids:** pt3-062
**Question:** What safeguards apply to customer discovery research?
**Options:**
- A. Practitioner safeguards + 5 (Recommended by pt-customer-experience): Follow the practitioner research safeguards, plus: taking part is voluntary and never affects service; used for discovery only; purpose, recording, viewers and retention explained first; non-customers approached only where agreed; findings name needs, never a person.
- B. Practitioner safeguards only: Adopt them unchanged.
- C. Decide later: After the participant-protection evidence (pt3-087) is gathered.
**Needs evidence:** needs evidence (pt-customer-experience).

### P-58 Bonus rules
**Ids:** pt3-063
**Question:** What should the corporate bonus rules say?
**Options:**
- A. Seven rules (Recommended by pt-finance): Paid only from the team's allocated bonus share; structure and per-member split by consensus; current members and leavers pro rata; paid through Payroll with withholding; structure published before the period; no recovery except as decided; nothing promised for a future period.
- B. Three rules only: Only the first, second and fourth; the rest left to teams.
- C. Decide later: Wait until the first product has profit.
**Needs evidence:** needs evidence (pt-finance).
**Note:** A bonus announced in advance counts as nondiscretionary for overtime (US federal; see RAG research note on bonus pay). The next question is Human Resources' part.

### P-59 Bonus pay law
**Ids:** pt3-063
**Question:** Should payroll treat the corporate bonus as pay that counts toward overtime, or should the plan be built to stay outside it?
**Options:**
- A. Count it in overtime (Recommended by mgmt-human-resources): Payroll treats every corporate bonus as nondiscretionary and includes it in overtime rates for hourly staff, unless the plan is later shown to be a bona fide profit-sharing plan.
- B. Design to stay outside: Design the plan from the start to meet the profit-sharing exclusion. The regulation has not been read yet.
- C. Decide later: Decide together with pt-finance's content.
**Needs evidence:** needs evidence for the second option (mgmt-human-resources).
**Note:** Human Resources' part of pt3-063. Canada: provincial overtime law was not researched.

### P-60 Consent form
**Ids:** pt3-065
**Question:** What form should practitioner consent take for research sessions, and may incentives be given?
**Options:**
- A. Written, with separate yes (Recommended by pt-product-ontology): Written or electronic consent before any session, saying purpose, what is recorded, who sees it, how long kept, and that it can be withdrawn. Recording and an AI agent taking part each need a separate yes. Incentive: none by default; where offered, a small fixed thank-you, the same for all.
- B. Spoken consent: Spoken consent at the start, recorded in the session record, same content; incentives as above.
- C. Decide later: Wait until the law is established (evidence item pt3-092).
**Needs evidence:** needs evidence (pt-product-ontology).

### P-61 Rule review
**Ids:** pt3-066
**Question:** How are rules chosen for review?
**Options:**
- A. Signals, risk or age (Recommended by pt-product-ontology): A rule is reviewed when a signal points at it, when it carries high risk (money, legal duties, personal data, customer outcome), or when it is 12 months old. The 12 months is not based on any law or source.
- B. Signals only: Only when a signal points at it.
- C. Decide later: When the Technical Team writes the method's criteria.

### P-62 Contract size
**Ids:** pt3-067
**Question:** How is a customer contract measured against the delegated signature limit?
**Options:**
- A. Total value, odd terms up (Recommended by pt-go-to-market): Total value over the committed term after discounts; any contract with terms outside the published standard terms (liability, indemnity, extra credits, termination rights) goes higher whatever its value.
- B. Yearly value only: Measure the annual contract value only.
- C. Decide later: Together with the limit values.
**Note:** Part 1 of pt3-067.

### P-63 Negotiation
**Ids:** pt3-067
**Question:** How is a negotiated discount or term measured against the limits, and what may the Account executive agree alone?
**Options:**
- A. Discount is price (Recommended by pt-go-to-market): A discount counts as price against the pricing limit; a non-price term against the signature limit. The Account executive may agree alone only terms within agreed plans and a discount range the team set by consensus.
- B. Team agrees every discount: Every discount, of any size, needs the team's consensus.
- C. Decide later: Together with the limit values.
**Note:** Part 2 of pt3-067.

### P-64 Refund size
**Ids:** pt3-068
**Question:** How is a credit or refund measured against the team pricing limit?
**Options:**
- A. 12-month total (Recommended by pt-customer-experience): The amount plus every other discretionary credit or refund to the same customer in the last 12 months; credits promised in the signed contract do not count.
- B. One decision: The amount of one decision alone, in dollars.
- C. Share of yearly value: The amount as a share of the customer's yearly contract value.
- D. Decide later: Wait for the limit's value.

### P-65 IP first?
**Ids:** pt3-069
**Question:** Must a new idea be recorded as Durion IP before it is shared inside Durion?
**Options:**
- A. Before outside sharing only (Recommended by pt-product-evolution): Not inside Durion: recording runs alongside sharing, but must come before any outside disclosure (open source, partner, customer, publication).
- B. Always first: Recording comes before any sharing, inside Durion too.
- C. Decide later: With Legal, once the evidence is in.
**Needs evidence:** needs evidence (pt-product-evolution).

### P-66 Small trial
**Ids:** pt3-070
**Question:** What bounds a "small scale" local innovation trial?
**Options:**
- A. Five conditions (Recommended by pt-product-evolution): Sandbox, or production behind a switch for consenting customers; only data the sandbox policy allows; paid from money already committed; changes no contract, price, data rule or standard; can be switched off at once and ends by a set date.
- B. Add figures: The same plus a cost cap and customer share, decided later.
- C. Each team decides: Each team sets its bound in its constitution.

### P-67 Rule evidence
**Ids:** pt3-044, pt3-043.14
**Question:** This is Business Support privacy policy text. What privacy rule applies to personal data in evidence used to review a rule?
**Options:**
- A. De-identify first (Recommended by bss-data-management-security): Remove names, contacts and account ids before review; where that is impossible, a privacy impact check and restricted access for the review only (bss-data-management-security).
- B. Full check always: A full impact check for every review that uses evidence from real cases.
- C. Park it: Keep the "undecided" code until the policy is set.
**Note:** pt-product-ontology adds that Product Ontology 4 already asks for pseudonymous practitioner evidence. Kind change to P confirmed in round 2.

### P-68 Support measures
**Ids:** pt3-046
**Question:** No source states it. What should support measure, and how?
**Options:**
- A. Park it (Recommended by pt-customer-experience): Keep the code open (pt-customer-experience); no proposal exists.
- B. I will state it: The Board names what support measures.
**Note:** Code 87 of pt3-046, a kind change to P confirmed in round 2. Only one agent asked; no proposal.

### P-69 Draft data
**Ids:** tech3-052
**Question:** How is personal data kept out of ontology drafts made from product artifacts?
**Options:**
- A. Clean first, no values (Recommended by tech-knowledge-engineering): Tooling reads only inside the Product Team's environment; drafts hold structure and wording, never values. Suspected personal data is listed as "found, not copied".
- B. De-identify before hand-over: The Product Team removes or masks personal data using Data Management & Security's rules before handing over; where impossible, a privacy impact check first.
- C. Structure only: Drafts are made only from schemas and rule texts, never data content.
**Needs evidence:** needs evidence (tech-knowledge-engineering).
**Note:** bss-data-management-security prefers the second option.

### P-70 Validation
**Ids:** tech3-053
**Question:** What counts as validating an innovation "beyond its origin"?
**Options:**
- A. Two products (Recommended by tech-experimentation-innovation): Products other than the origin team's, with their own ontology; at least two, one of them a real Product Team's product.
- B. One is enough: One context beyond the origin, possibly a Technical Team sandbox.
- C. Decide later: Meanwhile the Innovation generalizer sets and records the contexts per item.

### P-71 Sandbox store
**Ids:** tech3-054
**Question:** How are retired sandbox records protected and how long are they kept?
**Options:**
- A. Read-only, write-ups kept (Recommended by tech-experimentation-innovation): Read-only, readable only by the Sandbox steward and the role that made the record, every read logged. Write-ups kept while their item is in the register plus 1 year; agent logs 90 days; a legal hold overrides.
- B. General schedule: No sandbox periods of their own; follow the general records schedule.
- C. Run records 3 years: Run records 3 years after retirement, logs 1 year, personal data deleted at retirement (bss-data-management-security).
- D. All 1 year: Everything kept 1 year after retirement.
**Needs evidence:** needs evidence (tech-experimentation-innovation, bss-data-management-security).

### P-72 Member feedback
**Ids:** tech3-055
**Question:** Who may read member feedback on talent practices, and for how long is it kept?
**Options:**
- A. Two roles, 12 months (Recommended by tech-talent-development and bss-people-enablement): Read only by the Talent pathway steward and Capability assessor roles, kept apart from progress records; unnamed summaries after the review; raw feedback deleted within 12 months (tech-talent-development).
- B. Same, kept 1 year: As above, kept 1 year; only a name-free summary kept longer (bss-people-enablement).
- C. Collected unnamed: No named copy is ever held; summaries kept as long as the practices are in use.
- D. Decide later: Wait for the retention schedule.
**Needs evidence:** needs evidence (tech-talent-development).

### P-73 Asking again
**Ids:** tech3-056
**Question:** Should there be a waiting period before asking again to place a person the Technical Team declined?
**Options:**
- A. No wait (Recommended by tech-talent-development and tech-team-management): Only the settled rule applies: a further ask must state what changed. A new readiness finding or assessment counts as a change.
- B. 6 or 90 days: Wait 6 months (tech-talent-development) or 90 days (tech-team-management) from the decline, unless a new finding or assessment comes first.
- C. Decide later: After seeing how often asks are repeated.

### P-74 Decline record
**Ids:** tech3-057
**Question:** How long should a record of a declined placement be kept?
**Options:**
- A. 2 years (Recommended by tech-talent-development): 2 years from the decline, or until 1 year after employment ends if later (tech-talent-development; bss-data-management-security also says 2 years).
- B. 1 year: 1 year from the decline or the latest further ask; longer while a charge, claim or hold is open (tech-team-management).
- C. Decide later: Once the states where people work are known.
**Needs evidence:** needs evidence (tech-talent-development, tech-team-management, bss-data-management-security).

### P-75 Reserved share
**Ids:** tech3-058
**Question:** What share of research capacity should be reserved for scouted work?
**Options:**
- A. 20% (Recommended by tech-experimentation-innovation): The research agenda reserves 20% for work the Technology researcher picks alone; reviewed each cycle.
- B. 10%: 10%, reviewed the same way.
- C. Decide later: At the first research agenda.

### P-76 Sandbox care
**Ids:** tech3-059
**Question:** What may AI do on its own to maintain a sandbox?
**Options:**
- A. Patches, rebuilds, idle retirement (Recommended by tech-experimentation-innovation): Without a person: apply security patches and minor updates, rebuild from the recorded definition, retire a sandbox idle 30 days with nothing linked. All within a monthly spending cap; a person reviews afterwards.
- B. Patches and rebuilds only: Every retirement needs the Sandbox steward.
- C. Decide later: After the first sandboxes have run one cycle.

### P-77 Enough use
**Ids:** tech3-060
**Question:** How many Product Teams must have used a tool before it counts as used beyond its origin?
**Options:**
- A. One (Recommended by tech-ai-agent-engineering): At least one Product Team other than the origin team.
- B. Two: At least two Product Teams other than the origin team (the wording before an amendment).
- C. Decide later: When Durion has at least three running Product Teams.

### P-78 Sandbox data
**Ids:** tech3-061
**Question:** What data may go into a tools-development sandbox?
**Options:**
- A. Synthetic only (Recommended by tech-ai-agent-engineering): Synthetic or made-up data and the Technical Team's own test accounts; no customer or personal data (tech-ai-agent-engineering; tech-experimentation-innovation also allows public data and Durion's own non-personal artifacts).
- B. Plus de-identified data: Also de-identified customer data where Privacy & data protection approved the method (tech-ai-agent-engineering; bss-data-management-security proposes a similar rule).
- C. Decide later: Wait for Business Support's data classification; until then no customer or personal data.
**Needs evidence:** needs evidence (tech-experimentation-innovation).

### P-79 Tool mapping
**Ids:** tech3-062
**Question:** Standards approves it; this is the content proposed. What rules should the permission-mapping standard for generated tools contain?
**Options:**
- A. Six rules (Recommended by tech-ai-agent-engineering): A tool exists only for an operation with a permission entry; carries exactly that permission; approval stays; no agent-callable tool if "no agent"; personal-data flag carried; any widening is a failed test (tech-ai-agent-engineering). tech-architecture-standards proposes four similar rules.
- B. Add least-privilege test: The six rules plus a test calling each tool as a role without the permission.
- C. Decide later: After the first generator release.
**Needs evidence:** needs evidence (tech-ai-agent-engineering).

### P-80 Finding lapse
**Ids:** tech3-063
**Question:** After how long does a readiness finding lapse?
**Options:**
- A. 12 months (Recommended by tech-talent-development): Lapses after 12 months; the same period makes a listed ready member "unselected for long".
- B. 6 months: 6 months for both.
- C. 12 and 6: 12 months for the lapse and 6 months for "unselected for long".

### P-81 Mentors
**Ids:** tech3-064
**Question:** What counts as "enough mentors", and when has a shortfall persisted?
**Options:**
- A. 4 weeks, 3 each (Recommended by tech-talent-development): Every developing member has a mentor within 4 weeks; no mentor guides more than 3; persists if missed at two quarterly checks in a row.
- B. Stricter: At most 2 each; persists after one missed check.
- C. Team sets it: The team sets the measure itself; The Board records only that it has.

### P-82 Training limit
**Ids:** tech3-065
**Question:** What limit applies to paid training in the Technical Team?
**Options:**
- A. No separate limit (Recommended by tech-talent-development): Limited by the team's agreed training budget line; above it the team decides by consensus.
- B. Plus per-member cap: The same plus a yearly cap per member that the team sets.
- C. Decide later: Once the first budget is known.

### P-83 Transfer check
**Ids:** tech3-066
**Question:** What must a technology transfer preserve, and how is it checked?
**Options:**
- A. Nothing lost (Recommended by tech-knowledge-engineering): Coverage shows nothing covered before is uncovered after, no new inconsistency, every passing scenario still passes. Losses are listed as gaps; the check blocks nothing.
- B. Team names the list: The Product Team names what must be preserved before the transfer; the check reports against that list.
- C. Decide later: After the first real transfer.

### P-84 Ambiguity test
**Ids:** tech3-067
**Question:** What counts as an ambiguity a domain agent must flag, and how is the missed-ambiguity test run?
**Options:**
- A. Six kinds, 80% (Recommended by tech-ai-agent-engineering): Six kinds (two-meaning term, undefined term, rule without actor/condition/limit, contradiction, "where" written as "who", unnamed jurisdiction). Seeded passages: pass if every seeded case of three kinds and at least 80% of the rest are found.
- B. No fixed rate: Same criteria; the methodologist judges each miss and records why.
- C. Rate after trial: Same criteria; the pass rate is set after a first trial gives a baseline.


## R: which role holds it

### R-01 Profit issue
**Ids:** bss3-069
**Question:** The approver must be a different holder from the one who calculated it. Which role approves issuing a team's profit participation?
**Options:**
- A. Profit calculator role (Recommended by bss-financial-advisory): bss:role/profit-participation-calculator, held by a different person from the one who ran the calculation for that team and period.
- B. Economics analyst role: bss:role/product-economics-analyst, a second role in the domain.
- C. New reviewer role: A new candidate role, "Profit participation reviewer", held by someone who did not calculate it.

### R-02 Signer, counsel
**Ids:** bss3-070
**Question:** Which Business Support role signs contracts within the delegated limit, and which role buys outside counsel?
**Options:**
- A. Signatory; Regulatory advisor (Recommended by bss-legal): Signer: bss:role/delegated-contract-signatory. Buyer of outside counsel: bss:role/regulatory-advisor decides the need and places the purchase; the budget steward confirms the cost fits.
- B. Signatory; budget steward: Same signer, but bss:role/bss-budget-steward is accountable for the purchase and the Regulatory advisor supplies the need and brief.
- C. Contract counsel signs: bss:role/contract-counsel is put on Governance's list as signer (with either buyer choice).

### R-03 Financing docs
**Ids:** bss3-071
**Question:** No Business Support role fits; Legal does not draft or sign them. Which role signs financing documents?
**Options:**
- A. CEO signs (Recommended by bss-legal): mgmt:role/chief-executive-officer, as the board authorises and the signing-authority register records.
- B. Treasurer signs: mgmt:role/treasurer signs on the same board authority.
**Needs evidence:** needs evidence (bss-legal).
**Note:** In both, bss:role/regulatory-advisor only explains the legal limits on request.

### R-04 Retire mark
**Ids:** bss3-072
**Question:** Which role marks a method, template or training offer to be retired?
**Options:**
- A. Two steward roles (Recommended by bss-marketing-analytics-enablement): Marketing methods steward for marketing items; Analytics methods steward for analytics items. Each proposes and approves the mark; the trainer supplies delivery evidence for training offers.
- B. Trainer marks, steward approves: The trainer marks training offers and the methods steward approves; stewards keep methods and templates.

### R-05 Shortfall step
**Ids:** bss3-073
**Question:** Which role is accountable at stage 4 of the capacity-shortfall journey (reallocation or outside help)?
**Options:**
- A. Work coordinator (Recommended by bss-service-management): bss:role/bss-work-coordinator carries the chosen remedy to the engagement owner and does not choose provider or terms. The Self-management coach and Regulatory advisor contribute.
- B. Engagement owners only: Name only the Self-management coach and Regulatory advisor; drop the work coordinator.
- C. Coordinator with call rights: Work coordinator alone, with call rights on the two hand-over operations.

### R-06 Service report
**Ids:** bss3-074
**Question:** Which role is accountable for service level performance reporting?
**Options:**
- A. Demand analyst (Recommended by bss-service-management): bss:role/service-demand-analyst (the graph already shows it); Service catalog owner and Service request coordinator contribute.
- B. Catalog owner: bss:role/service-catalog-owner, because it owns the levels.

### R-07 Lawsuit stage
**Ids:** bss3-075
**Question:** Which Legal role is named at stage 6 of the lawsuit-defence journey (direction of the defence)?
**Options:**
- A. Regulatory advisor (Recommended by bss-legal): bss:role/regulatory-advisor, which owns Dispute case support; Contract counsel added as contributor only if the claim concerns a contract.
- B. Contract counsel alone: As the graph has it now.
- C. Both equally: Name both roles as equals.

### R-08 On-call
**Ids:** bss3-076
**Question:** Which roles hold the out-of-hours security on-call rotation?
**Options:**
- A. Incident responder (Recommended by bss-data-management-security): bss:role/security-incident-responder is accountable and holds it in turn; Access administrator, Privacy officer and the Product Team's Site reliability engineer contribute.
- B. New on-call role: A new candidate role "Security on-call responder", held in turn by any Data Management & Security member.

### R-09 Service levels
**Ids:** bss3-077
**Question:** Which role marks a provisional service level agreed, and which roles read each team's usage report?
**Options:**
- A. Catalog owner; budget stewards (Recommended by bss-service-management): Service catalog owner marks and removes the mark. Each team's budget steward role reads its own team's report.
- B. Providing domain; every member: A role of the providing domain marks it, and every member of the receiving team may read its own team's report.

### R-10 P&L readers
**Ids:** bss3-078
**Question:** Who may read a product's P&L view outside Financial Advisory?
**Options:**
- A. Owner, controller, portfolio (Recommended by bss-financial-advisory): The owning Product Team; the Financial controller (for confirmation); the Portfolio steward, only for a portfolio decision on that product. No other team.
- B. Owner and controller only: The owning team and the Financial controller.
- C. Open book: Every team may read every product's P&L view.

### R-11 Vendor sign-off
**Ids:** bss3-079
**Question:** Which role signs off a vendor security check?
**Options:**
- A. Security risk architect (Recommended by bss-data-management-security and bss-procurement-advisory): bss:role/security-risk-architect signs; Privacy officer contributes where personal data is involved; Vendor security liaison helps gather evidence and never signs.
- B. Split by data: Privacy officer signs for vendors that receive personal data; Security risk architect for all others.
- C. New approver role: A new candidate role "Vendor assessment approver" in Security policy & risk.

### R-12 TMLU keepers
**Ids:** bss3-080
**Question:** How are the Business Support TMLU record keeper and consensus steward roles held?
**Options:**
- A. Chosen, rotating (Recommended by bss-team-management): Each held by a member the team chooses by consensus, rotating at the quarterly TMLU review. The keeper never keeps their own record alone; the steward never mediates the same matter.
- B. One member holds both: As the first, but one member holds both roles at a time.
- C. Per decision / yearly: Steward rotates per decision; keeper held for a fixed year.

### R-13 Payment release
**Ids:** mgmt3-090
**Question:** Which role releases an approved payment run?
**Options:**
- A. New release role (Recommended by mgmt-finance-investor-relations): New candidate role "Payment release approver": releases under the bank mandate, no scheduling, matching or paying duty, a mandate signatory; not the same holder as Treasurer or Payables specialist for the run.
- B. Financial controller: mgmt:role/financial-controller releases, if it holds no payables or scheduling duty.
- C. Second signatory: A second signatory from Governance's list (for example the CEO) releases every run.

### R-14 Counsel instructs
**Ids:** mgmt3-091
**Question:** Which role instructs financing counsel?
**Options:**
- A. By kind of financing (Recommended by mgmt-finance-investor-relations): Investor relations officer for a raise from new investors or matters with shareholders; Treasurer for a credit facility or other planned capital. Treasurer stays accountable that each engagement names one.
- B. Investor relations always: The Investor relations officer instructs every financing engagement.
- C. Treasurer always: The Treasurer instructs every financing engagement.
**Note:** Also open question 7, open question 11 L5 and mgmt-111; Governance never instructs.

### R-15 Emergency role
**Ids:** mgmt3-092
**Question:** Which role in Enterprise risk declares and closes an emergency?
**Options:**
- A. Continuity coordinator (Recommended by mgmt-risk-compliance): mgmt:role/continuity-and-emergency-coordinator; the Enterprise risk officer contributes. Binding decisions stay with the CEO and CTO by domain.
- B. Risk officer: mgmt:role/enterprise-risk-officer declares and closes; the continuity role is folded into it.

### R-16 Access approver
**Ids:** mgmt3-093
**Question:** This is the point the outcome file sends to The Board (A3). Which role approves changes to payroll, finance or billing access?
**Options:**
- A. Access administrator (Recommended by mgmt-shared-operations): bss:role/access-administrator approves; the owning function's role contributes as the one who knows the data; the Workplace technology administrator carries it out and never approves.
- B. Owning function approves: The owning function's role approves and the Access administrator checks against policy.
**Note:** Fits with the two-person rule question (mgmt3-110). Tool design `company-software-administration.yaml` currently names the Workplace technology administrator as approver; mgmt-081 puts approval in Identity & access management.

### R-17 TMLU readers
**Ids:** mgmt3-094
**Question:** Who may read the content of a Management TMLU record?
**Options:**
- A. Member and steward (Recommended by mgmt-team-management): The member concerned and the Management responsibilities steward who keeps it; the team reads it when agreeing or reviewing. Facts (existence, dates, holds) also by the Work coordinator. No AI agent reads the content.
- B. Every member: Every Management Team member may read every member's TMLU content.

### R-18 Claims lead
**Ids:** mgmt3-095
**Question:** How should the disputes and claims deciding role be named?
**Options:**
- A. Relabel existing role (Recommended by mgmt-risk-compliance): Relabel the Disputes and claims coordinator as "Disputes and claims lead" (id kept) and add deciding within delegated limits.
- B. Add a second role: Keep the coordinator and add a new "Disputes and claims lead" role that decides; the coordinator runs the case.

### R-19 Counsel role
**Ids:** mgmt3-096
**Question:** What role id should outside financing counsel have?
**Options:**
- A. New financing counsel role (Recommended by mgmt-finance-investor-relations): New candidate role "Outside financing counsel", held by an outside law firm engaged through Corporate purchasing, like the outside auditor.
- B. One shared outside counsel: A single "Outside counsel" role for both Finance & Investor Relations and Risk & Compliance.
- C. No role: Treat counsel only as an external party behind the anti-corruption layer.

### R-20 Deadlock owner
**Ids:** mgmt3-097
**Question:** Who is accountable for the escalated deadlock resolution process?
**Options:**
- A. CEO (Recommended by mgmt-strategy-governance): The CEO answers for the process being run; the outcome stays the Management Team's. CTO, Corporate secretary and Governance rules steward contribute.
- B. Rules steward: The Governance rules steward is accountable; the CEO contributes.

### R-21 Corrective call
**Ids:** mgmt3-098
**Question:** Which role decides corrective outcomes short of termination?
**Options:**
- A. Employment officer (Recommended by mgmt-human-resources): The Employment and separation officer, never on a case they investigated or where they are named. For Management Team members the CEO and CTO or the board decide.
- B. New decider role: New candidate role "Corrective outcome decider", never on a case they investigated.
- C. Team consensus: Management Team consensus case by case.

### R-22 Standards record
**Ids:** mgmt3-099
**Question:** Which role records a Standards consensus decision?
**Options:**
- A. Standards steward (Recommended by mgmt-shared-operations): Records it with the CTO's agreement in the standards record; the consensus facilitator contributes the team record.
- B. Consensus facilitator: The facilitator records it and the Standards steward publishes.

### R-23 Mgmt profit role
**Ids:** mgmt3-100
**Question:** Who agrees the Management Team's share of corporate profits?
**Options:**
- A. Board (Recommended by mgmt-strategy-governance): mgmt:role/board-member, acting as the board; budget steward prepares and Financial controller supplies figures.
- B. Team consensus: The Management Team's consensus through its facilitator, under board oversight.

### R-24 Resignation
**Ids:** mgmt3-101
**Question:** Who in a team takes a member's resignation?
**Options:**
- A. Membership role (Recommended by mgmt-human-resources): Each team's membership role (already owns the resignation capability); on the employment side the Employment and separation officer receives it.
- B. Any member: Any member may receive it and must pass it to that role at once.

### R-25 Complaint intake
**Ids:** mgmt3-102
**Question:** Which role takes a complaint from intake to investigation?
**Options:**
- A. Investigator role (Recommended by mgmt-human-resources): The Employee relations investigator is accountable for intake and assigning the investigation (never someone named in the complaint); Well-being coordinator starts protection. Complaints about C-level executives go to the board.
- B. New intake role: New candidate role "Complaint intake officer" receives and routes complaints and is never the investigator on the same case.

### R-26 Team contact
**Ids:** mgmt3-103
**Question:** Which Product Team role asks Standards for an exception, reports AI-agent risk and takes model-provider notices?
**Options:**
- A. Split by task (Recommended by mgmt-shared-operations): Governance liaison sends exception requests (Product engineer prepares); Work coordinator sends the team risk report (Site reliability engineer contributes); Product engineer takes model-provider notices.
- B. Governance liaison for all: The Team governance liaison handles all three as single point of contact.
**Note:** For Business Support and Technical Teams their own agents name the matching roles.

### R-27 Legal hold
**Ids:** mgmt3-104
**Question:** Who carries out a legal hold on records, and who approves a record-preservation instruction in the finance system?
**Options:**
- A. Records manager places (Recommended by mgmt-shared-operations and mgmt-finance-investor-relations): Records manager places a hold; in a Product Team the Governance liaison confirms; Workplace technology administrator carries it out in corporate platforms. Compliance officer approves a preservation instruction.
- B. Financial controller: The Financial controller approves and carries it out, unless Accounting may be implicated, then the first option applies.
- C. Records manager carries out: Records manager carries out and Compliance officer approves (mgmt-finance-investor-relations' alternative).

### R-28 Adoption log
**Ids:** mgmt3-105
**Question:** Who records an adoption in the Technical Team's register?
**Options:**
- A. Adopting team (Recommended by mgmt-shared-operations): The adopting team: Product engineer in a Product Team; Workplace technology administrator for corporate adoptions.
- B. Component maintainer: The Technical Team's component maintainer records each adoption when a team reports it.

### R-29 Leaver checks
**Ids:** mgmt3-106
**Question:** (The Technical certification stage is not Human Resources' and has no proposal.) Which roles hold the legal-hold check in the leaver recovery journey?
**Options:**
- A. Records manager, Admin (Recommended by mgmt-human-resources): Records manager (owns legal hold handling) and Workplace technology administrator (waits on the result before any wipe).
- B. Add Employment officer: As the first, plus the Employment and separation officer to confirm departure facts.

### R-30 Risk report owner
**Ids:** mgmt3-107
**Question:** Which role owns the Management Team's team risk reporting?
**Options:**
- A. Work coordinator (Recommended by mgmt-team-management): mgmt:role/management-work-coordinator accountable; Responsibilities steward and Consensus facilitator contribute.
- B. Responsibilities steward: The Responsibilities steward accountable; work coordinator contributes.

### R-31 Above limit
**Ids:** mgmt3-108, mgmt3-109
**Question:** Asked as who owns the purchase decision and who is named at stage 4 of the purchase and price journeys. Which role decides a purchase or price above a team's limit?
**Options:**
- A. CEO (Recommended by mgmt-strategy-governance, pt-finance and pt-go-to-market): The CEO is accountable for both, with the Corporate secretary contributing by recording the exception and returning it to the team.
- B. Rules steward: The Governance rules steward is accountable and the CEO contributes.
- C. Secretary below threshold: Corporate secretary decides purchases below a further threshold set by The Board; the CEO decides above it and all prices.
- D. Secretary decides purchases: The CEO decides prices; the Corporate secretary decides purchases.
**Note:** Merged: both ask who decides above-limit items. A third alternative for the owner only: the Corporate secretary owns the purchase decision.

### R-32 Two-person rule
**Ids:** mgmt3-110
**Question:** This is the second point for The Board (A3). Which roles request, authorise and carry out a use of the two-person rule for access?
**Options:**
- A. By case (Recommended by mgmt-shared-operations): Requester: the team's responsibilities role or the owning function. Authoriser: the team's consensus recorded by its facilitator, or the Access administrator for corporate systems. Carried out by the Workplace technology administrator, who never authorises.
- B. Access administrator always: The Access administrator authorises every use, for team accounts and corporate systems alike.

### R-33 CEO pay
**Ids:** mgmt3-111
**Question:** Who sets the base pay of a successor CEO or CTO?
**Options:**
- A. Board (Recommended by mgmt-human-resources): mgmt:role/board-member sets it at appointment on a proposal benchmarked to the South Carolina market; the Corporate secretary records it.
- B. Framework steward + board approves: The People and pay framework steward sets it by Management Team consensus like every role, and the board approves.
- C. Board alone: The board sets it with no Human Resources proposal.

### R-34 Team roles
**Ids:** pt3-074
**Question:** Which Product Team roles record consensus, send the risk report, hold approval of a need, and stand for "a team member as such"?
**Options:**
- A. Four roles incl. new (Recommended by pt-management): Consensus facilitator records; Work coordinator sends the risk report; Membership coordinator holds approval of the need; new candidate role "Team member" for what every member holds.
- B. No new role: The same, but "any member" is written in the operations' notes and callers stay the existing roles.
- C. Liaison records: The Team governance liaison records consensus instead of the facilitator.

### R-35 Go-live
**Ids:** pt3-075
**Question:** Who approves a go-live, and who besides the Site reliability engineer agrees an agent's return to full service after a halt?
**Options:**
- A. Delivery; Product engineer (Recommended by pt-product-development): Delivery engineer approves go-live (not the role that ran the check); Product engineer agrees the agent's return.
- B. SRE approves go-live: Site reliability engineer approves go-live with the Delivery engineer contributing.
- C. Return: incident role: Return agreed by the Incident coordinator where the halt arose in an incident, otherwise the Product engineer.
- D. Return: no second role: No second role; the precondition (rule corrected and tools released) is enough.

### R-36 Hand-over ready
**Ids:** pt3-076
**Question:** Which role confirms the receivers are ready in a product hand-over?
**Options:**
- A. Continuity steward (Recommended by pt-product-evolution): The handing-over team's Continuity steward confirms on the receivers' written acknowledgement (they acknowledge, not consent). The Portfolio steward only records completion.
- B. Portfolio steward: The Portfolio steward confirms readiness.
- C. No acknowledgement: The Continuity steward confirms with no acknowledgement from receivers.

### R-37 Renewals
**Ids:** pt3-077
**Question:** Who decides vendor renewals and exits in the Product Team, and who approves the vendor exit plan?
**Options:**
- A. Coordinator renews; team exits (Recommended by pt-finance): Team purchasing coordinator renews on unchanged terms within budget and limit; renegotiation, exit and the exit plan by team consensus.
- B. Team decides all: Every renewal, renegotiation, exit and plan by team consensus; the coordinator only prepares.

### R-38 Chargeback
**Ids:** pt3-078
**Question:** Which role supplies contract evidence for a chargeback?
**Options:**
- A. Account executive (Recommended by pt-go-to-market): Already the caller in the register operation.
- B. New register keeper: New candidate role "Contract register keeper", for a team that wants the register apart from selling.

### R-39 Approver record
**Ids:** pt3-079
**Question:** What does the catalog version history record as approver?
**Options:**
- A. Team or role id (Recommended by pt-product-ontology): For items needing consensus, "the team" with the decision record id; for ordinary entries, the role id. Never a person's name. Catalog steward records it.
- B. Always "the team": The team with the decision record id, even for ordinary entries.
- C. Role id, person restricted: Record the role id and keep who held it in a restricted record.

### R-40 Board referral
**Ids:** pt3-080
**Question:** Which Product Team role sends an unresolved matter to the board and which records the board's answer?
**Options:**
- A. Liaison sends; facilitator records (Recommended by pt-management): Team governance liaison sends (after seeking consensus again); Consensus facilitator records the answer as the board's, not the team's decision.
- B. Facilitator does both: The Consensus facilitator sends and records.
- C. Any member sends: Any member sends; the facilitator records.
**Note:** The Technical Team asks the same (tech3-078).

### R-41 Cover role
**Ids:** pt3-081
**Question:** Who covers the governance role keeping TMLU originals when its holder is the member concerned?
**Options:**
- A. Corporate secretary (Recommended by mgmt-strategy-governance and pt-management): The Corporate secretary collects and stores the original; if one person holds both roles, the team names another member by consensus. Product Teams hand originals only to the covering role Governance names.
- B. Named each time: No standing cover; the Management Team names another member each time. Product Teams hand the original to Employment & separation until a cover is named.

### R-42 Callers
**Ids:** pt3-082
**Question:** Which Product Team roles call the new hiring and escalation operations?
**Options:**
- A. Liaison; Membership coordinator (Recommended by pt-management): Governance liaison calls hand-over to the board; Membership coordinator calls screening, training, hire outcome and hiring-ended requests (the last only after the team's consensus is recorded).
- B. Member requests training: The same, but a Team member role requests training.

### R-43 Retirement done
**Ids:** pt3-083
**Question:** Which role confirms a product retirement is complete?
**Options:**
- A. Portfolio steward (Recommended by pt-product-evolution): On the Retirement coordinator's report.
- B. CEO: The CEO confirms.

### R-44 Meaning approver
**Ids:** pt3-084
**Question:** Which role brings a rule's meaning to approval?
**Options:**
- A. Catalog steward (Recommended by pt-product-ontology): pt:role/catalog-steward brings it and records it; the approval is the team's by consensus or its set decision rights. Domain modeler and Practitioner researcher contribute.
- B. New approver role: New candidate role "Meaning approver", used only if a team chooses to delegate.

### R-45 Tool warning
**Ids:** tech3-068
**Question:** Who warns adopters when a delivery tool is faulty (stage 3 of the fault response journey)?
**Options:**
- A. Supplying engineer (Recommended by tech-delivery-practices-tooling): Remove the Innovation disseminator; whichever of the pipeline, observability or API contract tooling roles supplied the faulty tool warns its adopters.
- B. Observability only: Replace the Innovation disseminator with the Observability tooling engineer; the pipeline engineer keeps contract tooling.
- C. Keep disseminator helping: Keep the Innovation disseminator as contributor beside the three engineering roles.

### R-46 Stage roles
**Ids:** tech3-069
**Question:** Which roles hold the stages inserted without roles (off-boarding automation release, the certification journey, architecture decision recording)?
**Options:**
- A. Capability owner at each stage (Recommended by tech-ai-agent-engineering): The role owning each stage's capability is accountable; the Off-boarding automation engineer contributes (tech-ai-agent-engineering). tech-architecture-standards names the same pattern for its stages.
- B. Without engineer at 6, 8: As the first, without the Off-boarding automation engineer at stages 6 and 8.
**Note:** Full stage-by-stage list in round-1/tech-ai-agent-engineering.md and tech-architecture-standards.md.

### R-47 Researcher stage
**Ids:** tech3-070
**Question:** Is the Technology researcher named at stage 5 of the innovation validation journey, and who approves a withdrawal of a packaged innovation?
**Options:**
- A. Not named; second check (Recommended by tech-experimentation-innovation): Do not name the researcher at stage 5. Disseminator proposes a withdrawal and Generalizer approves it.
- B. Name as contributor: Add the researcher as contributing; same withdrawal rule.
- C. Disseminator alone: The Disseminator withdraws alone.
- D. Team consensus: The Technical Team agrees each withdrawal by consensus.

### R-48 Feedback role
**Ids:** tech3-071
**Question:** Is a role needed for a Technical Team member giving feedback, and who holds stage 2 of the talent-practice review?
**Options:**
- A. No role; steward accountable (Recommended by tech-talent-development): Talent pathway steward accountable; Capability assessor contributes; remove the Business Support trainer.
- B. Assessor accountable: As the first, but the Capability assessor is accountable.
- C. New feedback role: New candidate role "Feedback contributor" (not recommended by the proposer).

### R-49 No-decision note
**Ids:** tech3-072
**Question:** Who writes the "no business decision" reason in architecture decision recording?
**Options:**
- A. Recording role (Recommended by tech-architecture-standards): Product engineer for a Product Team decision; Reference architect for a Technical Team decision; Reference architect stays accountable for passing it on, marked "unlinked".
- B. Reference architect: The Reference architect writes it from what the team tells it.

### R-50 Pattern fate
**Ids:** tech3-073
**Question:** Who decides between revising and withdrawing a reference pattern?
**Options:**
- A. Reference architect (Recommended by tech-architecture-standards): Decides when its reference architecture is retired; Observability tooling engineer and Component maintainer contribute. Where a standard names the pattern, the change goes to Standards.
- B. Team consensus: The Technical Team decides by consensus on the Reference architect's proposal.

### R-51 Demo check
**Ids:** tech3-074
**Question:** Which role confirms a demonstration honestly shows the value?
**Options:**
- A. Generalizer (Recommended by tech-experimentation-innovation): Innovation generalizer confirms against the validation evidence; the Disseminator who gives it contributes.
- B. Disseminator: The Disseminator confirms its own demonstrations.
- C. New reviewer role: New candidate role "Demonstration reviewer", held by someone who did not build it.

### R-52 Licence check
**Ids:** tech3-075
**Question:** Who judges that a software licence allows evaluation use?
**Options:**
- A. Sourcing analyst (Recommended by tech-ai-agent-engineering): Accountable; the trial's role contributes; unclear terms go to Contract counsel and the trial waits.
- B. Trial owner: Agent tooling engineer for agent frameworks, the trial owner elsewhere; same referral to Legal.
- C. Contract counsel: Contract counsel accountable for every trial.

### R-53 Team recording
**Ids:** tech3-076
**Question:** Which roles record in the Technical Team's management tool designs, and who records a match?
**Options:**
- A. Recording roles by capability (Recommended by tech-team-management): Approval stays with the member, those affected or the team. Recording roles are the accountable ones in the role map; the Work coordinator records a match with the member's agreement.
- B. Add Team member role: As the first plus a new "Team member" role replacing "the member concerned".

### R-54 Available view
**Ids:** tech3-077
**Question:** Which Product portfolio management role asks for and reads the view of members available for selection?
**Options:**
- A. Portfolio steward (Recommended by tech-talent-development and mgmt-strategy-governance): Accountable; the CTO contributes for first members' technical skills.
- B. CTO: The CTO accountable with the Portfolio steward contributing.

### R-55 Board record
**Ids:** tech3-078
**Question:** Which Technical Team role records the board referral and the board's answer?
**Options:**
- A. Consensus facilitator (Recommended by tech-team-management): Records both.
- B. Facilitator; Work coordinator: Facilitator records the referral; Work coordinator records the answer because it carries it out.
**Note:** The Product Team asks the same (pt3-080).


## E: what to do with the research evidence

### E-01 States list
**Ids:** bss3-085, mgmt3-116, bss3-087, bss3-084, mgmt3-112
**Question:** The research could not check any state or province law without this list, so every state-level answer is waiting on it. Which US states and Canadian provinces are Durion's people and customers in?
**Options:**
- A. I will list them (Recommended by research-librarian): The Board states the states and provinces. Research can then be done for each. The research librarian says this is a fact for the Management steward to record, not something to research.
- B. Park it: Keep federal-only answers and say plainly that state and provincial law is not checked.
**Note:** No evidence was found for bss3-087 (training records) and nothing for a named state in any item. bss3-084 and mgmt3-116 also depend on the list.

### E-02 Positivity IP
**Ids:** mgmt3-117
**Question:** The research found nothing; the answer depends on decisions outside Durion. Who owns the Positivity IP: Durion outright, under a licence, or through a consortium?
**Options:**
- A. Park it (Recommended by research-librarian): Keep it as an open question (Management domain map open question 10). No evidence exists to add.
- B. I will state it: The Board records the current position, with its source.
**Note:** No agent is named for this item (Management steward).

### E-03 Law sites 1
**Ids:** mgmt3-115, pt3-086, mgmt3-113, mgmt3-114, pt3-092
**Question:** Today agents may not read them, so questions on Delaware company law, Canadian statutes and research ethics stay unanswered. Should these law websites be added to the research list?
**Options:** (choose any)
- delcode.delaware.gov: Delaware company law text (votes on reserved matters, conflicts of interest).
- laws-lois.justice.gc.ca: Canadian federal statutes (Criminal Code, Special Economic Measures Act, Copyright and Patent Acts, Canada Business Corporations Act).
- ethics.gc.ca: Canadian research-ethics policy (TCPS2) for research with practitioners.
**Note:** Candidates named by the research librarian; none has been fetched. Select none to park.

### E-04 Law sites 2
**Ids:** mgmt3-112, bss3-088
**Question:** They would let agents check an employment-eligibility rule and anti-spam consent rules in Canada. Should these further websites be added to the research list?
**Options:** (choose any)
- www.e-verify.gov: The rule against acting on a pending E-Verify mismatch (offer already accepted).
- fightspam.gc.ca and crtc.gc.ca: Canada's anti-spam law (CASL) rules on consent, sender identity and unsubscribing.
- www.ecfr.gov: Listed by the research librarian as a candidate; no item names what it would be used for.
**Note:** Candidates named by the research librarian; none has been fetched. Select none to park. State labour, tax, civil-rights and attorney-general sites are not named until the states are known.

### E-05 RAG pay, HR
**Ids:** mgmt3-118, pt3-091, pt3-088, tech3-080, tech3-082, mgmt3-112, bss3-081, bss3-089
**Question:** They support the bonus recovery, disposal, graduate-information and hiring-record questions. Should these research notes on pay, records and employee information be added to the evidence library?
**Options:**
- A. Add after licence check (Recommended by research-librarian): Add each note once the licence of its sources is known.
- B. Add US federal only: Add only notes resting on US federal government works; hold the rest.
- C. Park them: Add none for now.
**Note:** Proposed notes: "Recovering wages and bonuses already paid (US federal, Canada federal)"; "Retention and disposal of business and customer records"; "Sharing employee and graduate information (California, Canada federal)". Additions to existing notes: M-274 section 4.0 (employment eligibility); the USCIS retention page; CCPA 1798.100 (selection and applicant records). Licence: US federal statutes, regulations and agency pages are US government works; California statute PDFs, canada.ca and priv.gc.ca pages and opensource.org texts have reuse terms not checked, and Cornell LII's presentation terms are unknown. None has been added; the add-rag-source skill adds them when The Board asks.

### E-06 RAG privacy
**Ids:** bss3-082, bss3-084, pt3-090, bss3-086, pt3-085, bss3-088, pt3-089
**Question:** They support the privacy and analytics questions. Should these research notes on customer data, de-identification and marketing consent be added to the evidence library?
**Options:**
- A. Add after licence check (Recommended by research-librarian): Add each note once the licence of its sources is known.
- B. Add US federal only: Add only notes resting on US federal government works; hold the rest.
- C. Park them: Add none for now.
**Note:** Proposed notes: "De-identification standards (US federal and California, Canada federal)"; "Using customer data in analysis (California, Canada federal)"; "Who notifies individuals: controller and processor (California, Canada federal)"; "Marketing and consent (US federal, Canada federal)". EU rules (GDPR) were not researched. Licence: US federal statutes, regulations and agency pages are US government works; California statute PDFs, canada.ca and priv.gc.ca pages and opensource.org texts have reuse terms not checked, and Cornell LII's presentation terms are unknown. None has been added; the add-rag-source skill adds them when The Board asks.

### E-07 RAG law
**Ids:** mgmt3-113, mgmt3-114, mgmt3-115, bss3-083
**Question:** They support the investigation, blocked-party, IP and fundraising questions. Should these research notes on reporting duties, sanctions, IP transfers and securities be added to the evidence library?
**Options:**
- A. Add after licence check (Recommended by research-librarian): Add each note once the licence of its sources is known.
- B. Add US federal only: Add only notes resting on US federal government works; hold the rest.
- C. Park them: Add none for now.
**Note:** Proposed notes: "Duties to report to authorities (US federal, sanctions and export controls)"; "Dealing and communicating with sanctioned parties"; "Valid IP assignments (US federal)"; "Securities offerings and state notice filings". The Delaware votes need the Delaware website on the research list first. EU and UK sanctions were not researched. Licence: US federal statutes, regulations and agency pages are US government works; California statute PDFs, canada.ca and priv.gc.ca pages and opensource.org texts have reuse terms not checked, and Cornell LII's presentation terms are unknown. None has been added; the add-rag-source skill adds them when The Board asks.

### E-08 RAG product
**Ids:** tech3-081, pt3-087, pt3-092
**Question:** They support the licence, accessibility and research-consent questions. Should these research notes on licences, accessibility and research participants be added to the evidence library?
**Options:**
- A. Add after licence check (Recommended by research-librarian): Add each note once the licence of its sources is known.
- B. Add US federal only: Add only notes resting on US federal government works; hold the rest.
- C. Park them: Add none for now.
**Note:** Proposed notes: "Accepting a licence without a signature"; "Digital accessibility and research participants (US federal, Canada federal)"; "Research participants: consent and payments". Licence: US federal statutes, regulations and agency pages are US government works; California statute PDFs, canada.ca and priv.gc.ca pages and opensource.org texts have reuse terms not checked, and Cornell LII's presentation terms are unknown. None has been added; the add-rag-source skill adds them when The Board asks.
