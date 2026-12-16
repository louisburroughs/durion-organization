# Round 6 apply notes: mgmt-human-resources-c

## Error codes

- `mgmt:catalog/contract/pre-employment-background-check`: whether to add `mgmt.not-ready.offer-not-accepted` for precondition 4 (row mgmt-human-resources-c:12) is open; not added. Left as open question 2.

- `mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires`: the code `mgmt.undecided.hire-outside-procedures-budget-or-rate` still names the budget after its row was reworded to "procedures or the published rate" (pt-management-b:162). Whether to rename it (for example to `mgmt.undecided.hire-outside-procedures-or-rate`) is open; errors.md not changed. Its other uses (tech and bss hire-outcome contracts, new-hire-intake) would follow.

- `mgmt:catalog/contract/well-being-programmes`, `mgmt.undecided.well-being-aggregation-level` (mgmt-human-resources-c:128): whether third open register P-15 (fewer than 5) also settles well-being take-up, so that the code is replaced by `mgmt.not-permitted.fact-identifies-a-person` as Q-044 did for retention: open. Row left and marked proposed.
- `mgmt:catalog/contract/workplace-health-and-safety`: same question for its small-group `undecided` code (mgmt-human-resources-c:152); see that contract.

## Graph edges

- `mgmt:catalog/contract/well-being-programmes`, Related capabilities, Well-being programmes `parallel_with` Outplacement support (mgmt-human-resources-c:129): the "Why" cell is out of date (support starts at the announcement, `mgmt:journey/collective-separation` stage 4; Human Resources 4). Whether the graph edge stays `parallel_with`: open, for the steward. Text left as written.

## Merged rows

- `talent-acquisition-to-membership-hiring-procedures-and-hires`, Error behaviour, `mgmt.declined.published-condition-not-met`: mgmt-human-resources-c:62 and pt-management-b:161 both rewrite the cell; merged as "The team decides in its own Membership & hiring what to do with its vacancy: the hiring returns to the team's selection among the remaining candidates, and to sourcing if none is left (Product Team steward survey, Management 2)".
- Same contract, open question 5: mgmt-human-resources-c:69 (Business Support row) and pt-management-b:164 (Product Team row) merged; both rows cited.
- Same contract, open question 4: c:68 and pt-management-b:164 applied together (the last sentence dropped).

- `talent-acquisition-to-onboarding-capability-assessment-placed-people`: mgmt-human-resources-c:72, :73, :74 and tech-talent-development:234, :233, :235 rewrite the same three cells (Required "When it is needed", Permitted interactions intro, Shared meaning note). The Technical rows (kind 2, the other side's own terms) were applied; they carry the same settlement as the Management rows.

- `talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks`, open question 3: bss-people-enablement:99 and mgmt-human-resources-c:93 merged (the Business Support wording, plus "no row carries anything about them").

## Unclear fixes (text left, term marked proposed)

- `mgmt:catalog/contract/role-competency-definition`, Outputs, "The same competencies, to read" (mgmt-human-resources-c:43): rows to Business Support and the Technical Team exist (Management context map lines 377, 478); whether they reach Onboarding & capability assessment and Advancement & transfer pathways specifically is open. "From" text left; row marked proposed.
- `mgmt:catalog/contract/role-competency-definition`, Open question 3 (was 2; mgmt-human-resources-c:52): restated with the row's own words; exact text was marked open in the finding, for review.

- `mgmt:catalog/contract/workplace-health-and-safety`, open question 6 (mgmt-human-resources-c:156): "Aggregate people-risk reporting has no contract yet; guarantee 5 is stated from this side only" is out of date (the contract exists), but the row's fix is "delete, or check guarantee 5 against that contract: open". Text left for the steward.
- Same contract, open question 5, last sentence ("not the size below which a group is too small"): the error row now cites P-15 (fewer than 5; mgmt-human-resources-c:152), so this sentence may be out of date; no row names it, so it was left.

## Context-map rows

- `mgmt:catalog/contract/role-competency-definition`: rows to Onboarding & capability assessment, Advancement & transfer pathways and Candidate screening support specifically (the competencies, to read) are missing (mgmt-human-resources-c:43, :52), for `context-map-cartographer`.

- `mgmt:catalog/contract/termination-execution`, output "Notice of the departure" (mgmt-human-resources-c:107, :110): no row found carrying the departure notice to the Business Support and Technical Teams' Membership & hiring; for `context-map-cartographer`.

## CHANGES.md (b), bonus pay

Not applied in this part: `mgmt:catalog/contract/bonus-payout` is on worklist mgmt-human-resources-a, which applies (b) with the bonus-payout specification and the bonus-structure-design entry and contract, so nothing is done twice.

## Progress

done: mgmt:catalog/contract/pre-employment-background-check, 4 marked proposed, 5 changes
done: mgmt:catalog/contract/retention-risk-review, 13 marked proposed, 3 changes
done: mgmt:catalog/contract/role-and-pay-frameworks, 2 marked proposed, 5 changes
done: mgmt:catalog/contract/role-competency-definition, 8 marked proposed, 7 changes
done: mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes, 0 marked proposed, 2 changes
done: mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires, 4 marked proposed, 10 changes
done: mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes, 1 marked proposed, 2 changes
done: mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people, 4 marked proposed, 7 changes
done: mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks, 2 marked proposed, 4 changes
done: mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes, 0 marked proposed, 4 changes
done: mgmt:catalog/contract/technical-team-placement, 8 marked proposed, 4 changes
done: mgmt:catalog/contract/termination-decision, 3 marked proposed, 3 changes
done: mgmt:catalog/contract/termination-execution, 6 marked proposed, 4 changes
done: mgmt:catalog/contract/time-recording, 7 marked proposed, 0 changes
done: mgmt:catalog/contract/well-being-programmes, 9 marked proposed, 7 changes
done: mgmt:catalog/contract/workforce-planning, 7 marked proposed, 5 changes
done: mgmt:catalog/contract/workplace-health-and-safety, 10 marked proposed, 3 changes
