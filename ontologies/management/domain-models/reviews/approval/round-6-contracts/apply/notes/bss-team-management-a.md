# Round 6 apply notes: bss-team-management-a

## Unclear or left as text (marked or noted, not changed)

- `bss:catalog/contract/budget-to-actuals-tracking`, guarantee 8: its closing parenthesis "only the expense and card spend have a route today, open question 3" is stale after bss-team-management-a:16 (the books row exists). No row gives the fix; left as written for the steward.
- `bss:catalog/contract/consensus-decision-making`, Error behaviour row `bss.undecided.own-personal-stake-in-decision`: CHANGES.md makes it kind 2 (decided, policy points 4 and 5), while the apply rule says an `undecided` row is always marked. Applied CHANGES.md (it wins): the guaranteed-afterwards cell carries the decided text; only the next-step cell (a candidate for membership) is marked `*Proposed:*`. The code itself stays `undecided`; whether it is renamed or reclassed is for errors.md (see below).
- `bss:catalog/contract/consensus-decision-making`: Inputs row "The code of conduct and the conflict-of-interest rule", Kind of fact "content not in a catalog", Rules enforced, and open question 3 ("Governance's conflict-of-interest rule itself is still not in a catalog") are stale: `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance` exists. No row gives the text; left for the steward. Added that policy to the front matter `sources`.
- `bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral`, Context-map link realized and open question 1 (mgmt-risk-compliance-b:219, kind 3, "open"): left as written, no text given. See Context-map rows.
- `bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated`, Shared meaning "Direction (outcome of an escalation)" (bss-team-management-a:33, kind 2, "open"): contradicts K-03 (on a hiring decision the outcome is input). No text given; left as written and marked `*Proposed.*`.
- `bss:catalog/contract/escalation-to-management-team`, Inputs row "That the matter has stalled": its From cell still names `send-stall-notice`; mgmt-strategy-governance-d:150 and :151 correct the same id to `mgmt:operation/escalated-deadlock-resolution/issue-stall-notice` in the two cross-domain contracts, but no row names this contract. Left as written for the steward.
- `bss:catalog/contract/member-departure-handover`, Related capabilities rows 1 and 2 (`parallel_with` Identity lifecycle management and Privileged access register; bss-team-management-a:60): their basis ("both used at stage 6") is gone. No text given; the Why cells now read "Open: ...", on the pattern of CHANGES.md B3. Not marked in the first cell, so the contract-table check can still read the rows.
- `bss:catalog/contract/member-departure-handover`, open question 1: its first sentence ("No context-map row carries anything between Responsibilities & TMLUs and Employment & separation") reads against bss-team-management-a:52 and :61 (the termination-case notice row exists). No row gives the fix; left as written.
- `bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation`, Permitted interactions, Employment & separation "May not" (bss-team-management-a:67, mgmt-human-resources-c:160): used Human Resources' wording from the Product Team copy, which rests on `mgmt:catalog/contract/offboarding` guarantee 5, and kept it marked `*Proposed:*` because no consent round settled it. bss-team-management can live with the wording.
- `bss:catalog/contract/profit-share-allocation`, Error behaviour row `bss.undecided.own-personal-stake-in-decision` and open question 5: marked proposed as bss-team-management-a:90 says, but `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance` point 5 now says a shared stake such as a bonus allocation does not stop the decision. "Open: no source says how this changes the decision" may be stale; no row gives the fix. Left for the steward. Added the bss5-052 cross-domain contract to the front matter `sources` (the Links now cite it).
- `bss:catalog/contract/resignation-receipt`, Error behaviour row `bss.undecided.departure-route-not-defined` ("a retirement") and open question 5: marked proposed as bss-team-management-a:73 says, but mgmt-human-resources-c:162 (on the resignation cross-domain contract) records that a retirement follows the resignation route (Management offboarding entry, Exceptions; Human Resources 2, as amended). The row may now be settled for a retirement; no row on this contract gives the fix. Left for the steward.

## Graph edges

- `bss:capability/member-departure-handover` `parallel_with` `bss:capability/identity-lifecycle-management` and `parallel_with` `bss:capability/privileged-access-register` (Business Support graph.yaml): their basis (same stage) no longer holds; member-departure-handover is used at stage 5 of `bss:journey/person-access-lifecycle`, the other two at stage 6 (bss-team-management-a:60). Whether the edges stay is open, for the steward.

## Glossary terms

- Management glossary, "Direction (outcome of an escalation)": superseded on a hiring decision by K-03 ("input"); the Management glossary has no "input" term. Rewording is the Management steward's (bss-team-management-a:33). Needs agreement from `mgmt-strategy-governance`.

## Context-map rows

- From mgmt-risk-compliance-b:219: the Management context map's row cited by `bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral` ("Consensus decisions & escalation | Enterprise risk | Referral of a possible emergency", section 1, line 121) is the Management Team's own internal row. On the Management map, Business Support's emergency referrals cross on the Business Support Team table row "Business Support Team / Enterprise risk / Emergency referrals in (an unanswered security alert escalated among them); emergency declaration and coordination out / Two-way". Open: whether this contract realizes that two-way row (with the declaration back; would settle the contract's open question 1) or the Management map needs a row of its own for Business Support's Consensus decisions & escalation. Needs agreement from bss-team-management, mgmt-risk-compliance and context-map-cartographer.

## Error codes

- `bss.undecided.own-personal-stake-in-decision` (Business Support errors.md): its handling in Consensus decision-making is now decided for team members (CHANGES.md, "Other consent changes", bss-team-management-a:20; policy points 4 and 5). Whether the code keeps its `undecided` class (it still covers a candidate for membership, and is parked with `mgmt.undecided.personal-stake-in-decision`, C-03 A) is for the errors.md steward. No change made.

## Progress

done: bss:catalog/contract/budget-to-actuals-tracking, 9 marked proposed, 8 changes
done: bss:catalog/contract/consensus-decision-making, 3 marked proposed, 9 changes
done: bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral, 3 marked proposed, 1 change
done: bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters, 4 marked proposed, 1 change
done: bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated, 6 marked proposed, 1 change
done: bss:catalog/contract/cross-team-improvement-sharing, 5 marked proposed, 1 change
done: bss:catalog/contract/escalation-to-management-team, 7 marked proposed, 3 changes
done: bss:catalog/contract/hiring-under-corporate-procedures, 6 marked proposed, 0 changes
done: bss:catalog/contract/member-departure-handover, 9 marked proposed, 6 changes
done: bss:catalog/contract/member-selection, 3 marked proposed, 0 changes
done: bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation, 7 marked proposed, 3 changes
done: bss:catalog/contract/new-member-onboarding, 6 marked proposed, 6 changes
done: bss:catalog/contract/operating-budget-management, 2 marked proposed, 3 changes
done: bss:catalog/contract/profit-share-allocation, 8 marked proposed, 5 changes
done: bss:catalog/contract/progress-tracking, 19 marked proposed, 0 changes
done: bss:catalog/contract/resignation-receipt, 7 marked proposed, 0 changes
