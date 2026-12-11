---
id: mgmt:review/open-register-4-round-2/bss-financial-advisory
status: draft
owner: Business Support Team
---

# Round 2: bss-financial-advisory

Items answered: the T rows in `ROUND-2.md` that name `bss-financial-advisory` (bss4-044 to bss4-048, bss4-065, pt4-050, pt4-051, pt4-052, pt4-055, pt4-072) and the conflicts that name it (C5, C6, C28, C30, C31, C32). The P and R rows that also name this agent (bss4-071, bss4-078, mgmt4-072, pt4-077, pt4-078) are not part of this round.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss4-044 | Can live with | A, as worded | It is my round-1 answer. One fact is issued once per team per period, and `validate_tools.py` checks each `events` entry on its own, so no format change is needed. The Technical agent for the template still has to say it has no objection. |
| bss4-045 | Can live with | As worded (the team states the 12-month history) | It is my round-1 answer. Only the team knows which past credits were discretionary and which a signed contract promised (P-64). The advice only advises, so it can rest on the team's own figure. |
| bss4-046 | Can live with | As worded (applies against the funding envelope) | It is my round-1 answer. Before the first operating budget, the funding envelope is the limit a plan is set against (P-01). The advice never changes the envelope, and extra funding is named only as the team's own request (bss2-023). |
| bss4-047 | Can live with | As worded (calculated in Profit participation calculation) | It is my round-1 answer. It follows the domain map ("each team's profit participation under the Management Team's rules") and stage 1 of `mgmt:journey/profit-share-bonus-payout`. I would change my mind only if The Board read R-23 as moving the calculation itself to Accounting & financial reporting (see C5). |
| bss4-048 | Can live with | B, retire with no replacement | It is my own code, and my round-1 answer. The row is now drawn in both maps (bss3-032), so the case can no longer arise. |
| bss4-065 | Can live with | A, rename stage 3 | It is my round-1 answer. K-23 books a credit or refund as a cost, so "effect on revenue" is wrong. The effect on profit is the same, so no specification's outcome changes. |
| pt4-050 | Can live with | (b), the effect travels with the advice request event | It matches pt3-027 condition 2: the effect goes only to the advice request. On my side, `pricing-advice.yaml` only names the request event once it exists. |
| pt4-051 | Can live with | (a), as worded | It is my round-1 answer, and the Product Team names its own ids (bss3-032). A request the team chooses to send is not a gate (`financial-advisory-is-advisory`). I add the two `consumes` entries on `propose-pricing-options` and replace the first open question in `pricing-advice.yaml`. |
| pt4-052 | Can live with | (a), as worded | The team shares a budget line and amount only if it chooses (bss3-034), and the request is never a precondition of `check-purchase-fit`. Financial Advisory's own route (Expense advice's `hand-over-team-budget`) does not change. The receiving side is `bss-procurement-advisory`'s. |
| pt4-055 | Can live with | Already settled | `pt.undecided.p-l-reading-handover-not-agreed` is retired. One small correction: the sentence "to be retired" is in the Product Team's `product-p-l-review.md` (line 84), so `pt-finance` edits it, not this agent. My own work under R-10 is C31. |
| pt4-072 | Can live with | (b), no new Product Team row | It is my round-1 answer. Product Teams already ask on the explained-P&L row (Business Support context map line 233) and the dispute row (line 268). The K-29 query row is for teams without a product (bss3-035). |
| C5 | Can live with | Calculated in Profit participation calculation; R-23's "supply the figures" means the Financial controller's inputs and confirmation, not the arithmetic | `mgmt-finance-investor-relations` lists `bss-financial-advisory` as the calculating side in its mgmt4-072 Proposal, so I see no disagreement in the files. If that agent confirms in this round, this need not go to the steward. If it reads R-23 as "calculates the share", it goes to the steward now, because it changes a capability's owner. |
| C6 | Can live with | bss4-071 and pt4-074 go to The Board as one question | Not a team question (P): what "one month's fees" means is policy content. Both agents already agree it needs one answer for monthly and yearly plans, so the limit is measured only one way. |
| C28 | Can live with | Same as C6 | It is the same conflict reported from the Product Team side. |
| C30 | Can live with | Park in the Management domain map's open questions | It changes only the error vocabulary. **Proposal** (Financial Advisory only): `bss.undecided.credit-or-refund-outside-pricing-limit` retires on the same trigger as the Product Team code (the dollar cap is set, K-18, P-31), with no replacement. That way the three teams' codes do not disagree. Needs agreement from `pt-customer-experience`, `pt-finance` and `mgmt-finance-investor-relations`. |
| C31 | Can live with | Apply R-10 as work; no steward question | R-10 already decides this. Business Support's contract and tool design use `bss.not-permitted.p-l-view-reader-not-named`, but `errors.md` (line 209) still lists `bss.undecided.p-l-view-readers` as draft. I mark it retired, with that code as its replacement. `pt-finance` then changes its input from "Open" to "always, for the owning team" and updates the `precedes` note. |
| C32 | Stand aside | Not a team question (P) | The definition of profit and the base of the reserve are policy content under P-49 and go to The Board. I agree with `pt-finance` that the two definitions go to The Board as one question. Profit participation calculation will apply whichever definition The Board sets. |

## Cross-team conflicts

None new. C5 stays open until `mgmt-finance-investor-relations` confirms its reading of R-23. If it reads R-23 as "calculates the share", the conflict changes a capability's owner and goes to the steward now.
