---
status: draft
owner: pt-management (round 1; positions are proposals, not decisions)
---

## Conflict 8

(a) Position: reconciliation (Proposal). Both decisions hold if they are read as two different acts. Team Management 1 (Management decisions, line 122) holds for recording a consensus outcome: that is one act, the outcome is the entry, with no second "recording" step after consensus. Management 7 (Product Team) holds for the store: `pt:capability/team-decision-record` stays, as the place that keeps every binding decision with a stable id, including received decisions that are no consensus act. So: the Product Team catalog and graph keep `team-decision-record` (no retirement). Its entry and contract say a consensus outcome enters it as part of `consensus-decision-making`, not as a separate act. The Management graph may fold `mgmt:capability/team-decision-recording` into `mgmt:capability/consensus-decision-making`, since the Management Team receives no such decisions; that is for `mgmt-team-management` and Governance.

(b) Reasons: no received decision is a consensus act, so folding would leave them with no home. Finance 4, GTM 10, 12, 20 and Technical decisions cite the Team decision record as a stable-id target.

(c) Sources: Management survey decisions, Team Management 1; Product Team decisions, Management 7, Go-to-Market 12, 20; Business Support decisions, Team Management 4 ("recording a consensus and its log entry are one act").

(d) Could live with: folding in the Product Team only if received decisions get another named home. Could not accept: losing the stable-id record of received binding decisions.

## Conflict 9

(a) Position: the member's agreement is the approval for a match or cover arrangement (Technical Team Management 4 stands), reconciled with Finance 7 (Proposal). Finance 7 covers plans that shape spending; matching a commitment is not spending. The match stands on the member's agreement (and the covering member's); a disagreement goes to the team. The Work coordinator's approval in guarantee 8 of `commitment-and-capacity-matching` becomes optional recording only. Finance 6, 7 stay: output goes to forecasting, never the budget.

(b) Reasons: a TMLU is the member's own agreement; an outside approval over it would cut across it. This is the same logic in Technical.

(c) Sources: Technical decisions, Team Management 4; Product Team decisions, Finance 7, Management 17; Product Team notes (pt-management, Pass 2, last row).

(d) Could live with: the accountable role approving only where a match changes spending, through Finance 7. Could not accept: a role approval that overrides a member's agreement. Which role records it is parked (open question 7).

## Conflict 16

(a) Position: I stand aside on which funding capability stage 4 uses; that is for `pt-finance` and `mgmt-finance-investor-relations`. For my side: `trade-off-reporting` already leaves the journey (Finance 9, applied), and the team's own work stays in budget revision by consensus.

(b) Reasons: Team Management 17 removes only Management-only capabilities (`team-spending-decisions`). Finance 9 decides where a funding request goes. A funding stage that only hands the request to Product portfolio management satisfies both.

(c) Sources: Management survey decisions, Team Management 17; Product Team decisions, Finance 9; `pt-finance.md` rows 67 and 117.

(d) Could live with: stage 4 uses `capital-allocation` or `investment-case-management` as a hand-off, or the stage moves to a separate funding journey. Could not accept: `trade-off-reporting` or Management-only budget capabilities returning to a Product Team stage.
