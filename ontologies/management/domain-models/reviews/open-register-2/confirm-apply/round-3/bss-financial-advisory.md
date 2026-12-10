---
id: mgmt:review/open-register-2-confirm-round-3-bss-financial-advisory
status: draft
owner: bss-financial-advisory
---

# Round 3: bss-financial-advisory

Item named for me in `ROUND-3.md`: Q-130 (R3-4), the agreement `pt-finance` asks for on its row 16, retiring `pt.undecided.budget-comparison-handover-not-agreed` with no replacement (`round-1/pt-finance.md`, Q-130 row 16).

## Q-130, row 16: `pt.undecided.budget-comparison-handover-not-agreed`

**Can live with** the retirement with no replacement, for the Business Support half of the code. I agree that Financial Advisory 7 is the only way the comparison reaches Business Support's advisors.

What my agreement rests on (repository only):

- Financial Advisory 7 (Business Support `decisions-steward-survey.md`, line 67): the team puts together its product results, forecast and recorded spend and shares them with its advisor when it asks for advice. Financial Advisory reads nothing directly, and no standing link is added.
- The only row that carries them is Product Team context map line 295, "Team budget & P&L | pricing, expense, budget and funding advice | Two-way". Under Q-089 (W-12) it is narrowed to "expense, budget and funding advice", and that narrowing does not change this answer. The comparison goes over that row inside the team's request (`pt:event/operating-budget-planning/draft-budget-for-advice`, consumed in `ontologies/business-support/tools/operations/budget-planning-advice.yaml`). A stated need and its shortfall arrive the same way, as the "plan and the shortfall" input of `bss:capability/funding-and-phasing-options` (`ontologies/business-support/knowledge-catalog/contracts/funding-and-phasing-options.md`, Inputs).
- Retiring the code changes nothing on my side. No Financial Advisory contract or tool design reads the comparison through any other route.
- The dispute row (Business Support context map line 266, to be widened under Q-095, W-13) carries a figure from an explained P&L, which is Financial Advisory's own output. It does not carry the team's budget comparison, so it is not a second route for this code.

**Stand aside** on the Enterprise risk half (only the team's risk report goes there: L3, pt-031, pt-032), because it is outside my domain. That half is for `mgmt-risk-compliance` and `pt-management`.

Knock-on for the apply (already listed by `pt-finance`): remove the error row and close open question 4 in `ontologies/product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md`, the code in `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml` (line 103) and its row in `ontologies/product-team/knowledge-catalog/contracts/errors.md`. No Business Support file cites the code.
