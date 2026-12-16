# Round 6 apply notes: mgmt-human-resources-a

## Progress

done: mgmt:catalog/contract/advancement-outcome-intake, 2 marked proposed, 3 changes
done: mgmt:catalog/contract/aggregate-people-risk-reporting, 12 marked proposed, 1 changes
done: mgmt:catalog/contract/benefits-administration, 6 marked proposed, 3 changes
done: mgmt:catalog/contract/benefits-programme-design, 15 marked proposed, 4 changes
done: mgmt:catalog/contract/bonus-payout, 3 marked proposed, 7 changes (incl. CHANGES (b) in guarantees 6, 7 and the "not a member" error row; (b) also applied to specifications/bonus-payout.feature, scenarios "Payroll checks the recorded decision, payroll status and total" and "Only a failing item is returned, with reasons")
done: mgmt:catalog/contract/collective-separation-measures, 7 marked proposed, 3 changes
done: mgmt:catalog/contract/complainant-protection-and-support, 11 marked proposed, 1 changes
done: mgmt:catalog/contract/complaint-intake, 6 marked proposed, 1 changes
done: mgmt:catalog/contract/complaint-investigation, 8 marked proposed, 4 changes
done: mgmt:catalog/contract/conditions-of-employment-publication, 5 marked proposed, 2 changes
done: mgmt:catalog/contract/corrective-outcome-decisions, 5 marked proposed, 3 changes
done: mgmt:catalog/contract/employee-hr-enquiries, 12 marked proposed, 2 changes
done: mgmt:catalog/contract/employee-record-keeping, 6 marked proposed, 2 changes
done: mgmt:catalog/contract/employment-agreements, 5 marked proposed, 2 changes
done: mgmt:catalog/contract/employment-eligibility-verification, 2 marked proposed, 4 changes
done: mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice, 1 marked proposed, 1 changes
done: mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice, 1 marked proposed, 1 changes

## Error codes

- `mgmt:catalog/contract/bonus-payout`, Error behaviour row "not a member of the team during the allocation period ... or over the bonus portion": the row still reads "Code to be added". A code is needed for a failing item (not a member during the allocation period, on the payroll record; total over the bonus portion). Which code is open: none is in the record (source row mgmt-human-resources-a:59; entry open question 1). No code invented.
- `mgmt.not-ready.termination-case-not-prepared`: its recorded meaning is a decision asked for with no case (termination-decision contract, Error row 2); the two case-start notice contracts (Business Support and Product Team copies) use it for "the notice is asked for before the case is prepared". The rows are marked proposed; whether the code's wording is widened or a new code is used is open (source rows mgmt-human-resources-a:149, :150).

## Left as written, marked or noted (fix unclear)

- `mgmt:catalog/contract/bonus-payout`, open question 3 ("the first input rests on the context-map row alone"): out of date (the Product Team contract exists, and Product Team Finance 4 names Profit participation allocation), but the reword is open in the row; text left (source row mgmt-human-resources-a:63).
- `mgmt:catalog/contract/benefits-programme-design`: which precondition or guarantee `benefit-plans-under-federal-law` supports (written plan and fiduciaries, precondition 3) is open; the policy was added to `sources` and Links only, not to Rules enforced (source row mgmt-human-resources-a:53).
- `mgmt:catalog/contract/complaint-investigation`: whether a context-map row exists for the outside employee relations investigator as an external party was not checked; open question 1 now says it has none, as the row gave (source row mgmt-human-resources-a:98).
- `mgmt:catalog/contract/employment-agreements`: open question 1 deleted as the row said; the remaining items keep their numbers 2 to 4 (not renumbered, to keep outside citations valid).

## CHANGES (b) outside this worklist

- Applied to `ontologies/management/knowledge-catalog/specifications/bonus-payout.feature` (scenarios "Payroll checks the recorded decision, payroll status and total" and "Only a failing item is returned, with reasons").
- Not applied: the bonus-structure-design entry, specification and contract are Product Team files (`ontologies/product-team/knowledge-catalog/{capabilities,specifications,contracts}/bonus-structure-design.*`), not Human Resources' own catalog and not on this worklist. For `pt-finance` to apply: Payroll's check reads "a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15)".
