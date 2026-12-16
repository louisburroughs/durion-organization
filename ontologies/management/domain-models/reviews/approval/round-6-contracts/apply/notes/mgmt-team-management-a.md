# Round 6 apply notes: mgmt-team-management-a

## Progress

done: mgmt:catalog/contract/budget-spend-tracking, 7 marked proposed, 4 changes
done: mgmt:catalog/contract/code-of-conduct-application, 4 marked proposed, 0 changes (row a:21 already marked *Proposed:* in the contract)
done: mgmt:catalog/contract/commitment-matching, 6 marked proposed, 2 changes (a:27 reworded per CHANGES R2-8: long absence from Payroll & benefits decided, other leave proposed; a:28 term already marked *Proposed* in the intro)
done: mgmt:catalog/contract/common-consensus-decision-making, 3 marked proposed, 4 changes
done: mgmt:catalog/contract/common-hiring-within-corporate-procedures, 8 marked proposed, 1 change
done: mgmt:catalog/contract/common-member-selection, 1 marked proposed, 5 changes
done: mgmt:catalog/contract/common-need-identification, 4 marked proposed, 2 changes
done: mgmt:catalog/contract/common-operating-budget-planning, 4 marked proposed, 4 changes
done: mgmt:catalog/contract/common-vacancy-definition, 12 marked proposed, 7 changes (a:73 hiring procedures input also marked in two cells)
done: mgmt:catalog/contract/corporate-capital-spending-planning, 6 marked proposed, 4 changes
done: mgmt:catalog/contract/cross-team-improvement-sharing, 8 marked proposed, 4 changes
done: mgmt:catalog/contract/decision-conflict-handling, 7 marked proposed (a:104 marked by adding a *Proposed:* clause naming the open case to guarantee 8 and the Outputs row, citing open question 4), 2 changes
done: mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report, 1 marked proposed (a:108 Proposals section already labelled), 1 change; mgmt-risk-compliance-b:224 needs no text change (steward per CHANGES B2: mgmt:role/enterprise-risk-officer, set by the script)
done: mgmt:catalog/contract/key-person-dependency-management, 12 marked proposed (a:109 and a:112 already marked in the contract), 0 changes
done: mgmt:catalog/contract/member-departure-handover, 8 marked proposed (a:122 term already marked), 3 changes
done: mgmt:catalog/contract/member-resignation-intake, 10 marked proposed, 0 changes

## Error codes

- `mgmt.undecided.personal-stake-in-decision`, member case. Source rows mgmt-team-management-a:35 (`common-consensus-decision-making`) and a:49 (`common-member-selection`): the member case is now decided (Team Management 10: declare and stand aside), so the rows carry a decided behaviour under an `undecided` code. A decided code for the member case is needed (for example a `declined` or `not-permitted` code for a member with a stake taking part); its name and wording are open, so no code is proposed here. The `undecided` code stays for the candidate-for-membership case (a:35) and the "what counts as a stake" case (`decision-conflict-handling`, a:105). Steward of errors.md to decide.
- `mgmt.undecided.persistent-deadlock-criteria`: already marked to be retired in `common-consensus-decision-making` open question 2 (mgmt3-012); no change made by this apply.

## Tool designs

- `mgmt:event/team-risk-reporting/team-risk-report-handed-over` (a:107, a:108): Team Management can live with the proposed event id; adopting it needs the `team-risk-reporting` tool design to name the event and `enterprise-risk-register.yaml` to add the `consumes` entry. Not edited here.

## Graph and context maps

- None needed from this worklist. The edges named in a:18 (budget-spend-tracking: Product Team journeys no longer use it, Team Management 17) should be checked against `ontologies/product-team/knowledge-graph/graph.yaml` journey `uses` edges by the graph steward if any remain; this apply only changed the contract text.
