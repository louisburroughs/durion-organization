# Round 6 apply notes: mgmt-team-management-b

## Error codes (errors.md)

- `mgmt.undecided.no-consensus-after-direction` (own-deadlock-handling, Error behaviour row "A matter returned as direction ... still cannot reach consensus"; team-work-planning, Error behaviour "The team still cannot reach consensus after direction"): the handling is settled (D-02, C-02, C-32, E-1, mgmt5-021), but the code is in the `undecided` class. A decided code to replace it is open; no text given (mgmt-team-management-b:51, :155). Rows marked proposed meanwhile.
- `mgmt.undecided.executive-outcome-carrying-out` (team-process-improvement, row "The CEO's or the CTO's direction on a deadlocked process change"): the question is settled (mgmt-085), but the code is in the `undecided` class; a decided code is open (mgmt-team-management-b:133). Row marked proposed meanwhile.
- own-deadlock-handling, Error behaviour "Business Support cannot coach the team": no code is defined; open (mgmt-team-management-b:53).

## Graph (graph.yaml)

- Edge `mgmt:capability/profit-share-allocation` precedes `mgmt:capability/bonus-payout`: its `note` still says how the approved allocation reaches payroll is not modelled and the payout covers Product Team allocations only. Proposed new note, as the contract now reads: "Order only. Approved bonuses reach Bonus payout by the one route every team's allocation takes, on the context-map row Team budget & profit-share allocation -> Payroll & benefits (Human Resources 13); no cross-domain contract carries it yet." (mgmt-team-management-b:65)

## Glossary

- None needed: the resignation contract now cites the Management glossary rows "Resignation (of a team member)" and "Employment side", which exist (mgmt-team-management-b:30, :31).

## Other files out of date (for the steward; not edited here)

- `mgmt:catalog/capability/member-tmlu-agreement`, open question 4: still says Governance has not confirmed the version identifier; the event carries it (mgmt-team-management-b:13).
- own-deadlock-handling, guarantee 15 cites "open register mgmt-037", now a work item (register-management.md), not a decision (mgmt-team-management-b:55). Guarantee marked proposed.
- `mgmt:catalog/capability/profit-share-allocation`, open question 3 ("still from Product Teams only"): out of date, the row Team budget & profit-share allocation -> Payroll & benefits exists (mgmt-team-management-b:65).
- `mgmt:catalog/capability/responsibility-allocation`, Exceptions, "A deadlock goes the Management Team's own route": says "the CEO or the CTO decides"; should read "answers by the matter's subject (Own-deadlock handling)" (mgmt-team-management-b:81).
- `mgmt:catalog/capability/responsibility-allocation`, open question 6 ("No context-map row carries that notice yet"): out of date, Management context-map line 140 (mgmt-team-management-b:86).
- `mgmt:catalog/capability/responsibility-deputy-cover`, open question 1: out of date in the same way, the row Payroll & benefits -> Responsibilities & TMLUs exists (mgmt-team-management-b:105).
- `mgmt:catalog/capability/team-spending-decisions`, open question 5: out of date, the row Team budget & profit-share allocation -> Payables exists (mgmt-team-management-b:145).
- team-hiring-within-procedures, open question 3: the graph's mode reason for `mgmt:capability/team-hiring-within-procedures` still says a member carries the offer; a mode point for the tool designs (mgmt-team-management-b:126).

## Progress

done: mgmt:catalog/contract/member-tmlu-agreement, 6 marked proposed, 4 changes
done: mgmt:catalog/contract/member-tmlu-record-keeping, 4 marked proposed, 5 changes
done: mgmt:catalog/contract/membership-hiring-to-employment-separation-management-team-members-resignation, 4 marked proposed, 6 changes
done: mgmt:catalog/contract/new-member-onboarding, 5 marked proposed, 6 changes
done: mgmt:catalog/contract/own-deadlock-handling, 6 marked proposed, 6 changes
done: mgmt:catalog/contract/profit-share-allocation, 9 marked proposed, 2 changes
done: mgmt:catalog/contract/progress-tracking, 10 marked proposed, 0 changes
done: mgmt:catalog/contract/responsibility-allocation, 5 marked proposed, 5 changes
done: mgmt:catalog/contract/responsibility-coverage-review, 8 marked proposed, 1 change
done: mgmt:catalog/contract/responsibility-deputy-cover, 8 marked proposed, 2 changes
done: mgmt:catalog/contract/team-decision-recording, 10 marked proposed, 2 changes (5 Related capabilities rows added)
done: mgmt:catalog/contract/team-hiring-within-procedures, 5 marked proposed, 5 changes
done: mgmt:catalog/contract/team-process-improvement, 6 marked proposed, 5 changes
done: mgmt:catalog/contract/team-risk-reporting, 4 marked proposed, 4 changes
done: mgmt:catalog/contract/team-spending-decisions, 2 marked proposed, 6 changes
done: mgmt:catalog/contract/team-work-planning, 7 marked proposed, 5 changes
