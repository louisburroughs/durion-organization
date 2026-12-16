# Round 6 apply notes: bss-team-management-b

done: bss:catalog/contract/responsibility-allocation, 11 marked proposed, 1 changes
done: bss:catalog/contract/responsibility-cover-planning, 14 marked proposed, 3 changes
done: bss:catalog/contract/staffing-needs-identification, 2 marked proposed, 0 changes (code rename noted)
done: bss:catalog/contract/team-capacity-planning, 3 marked proposed, 1 changes (code rename noted)
done: bss:catalog/contract/team-decision-log, 5 marked proposed, 3 changes
done: bss:catalog/contract/team-process-improvement, 4 marked proposed, 1 changes (graph edge noted)
done: bss:catalog/contract/team-risk-reporting, 9 marked proposed, 0 changes (row 149: no change here, fix on Management side)
done: bss:catalog/contract/team-work-planning, 5 marked proposed, 1 changes (code rename noted)
done: bss:catalog/contract/tmlu-negotiation, 6 marked proposed, 7 changes
done: bss:catalog/contract/tmlu-record-keeping, 7 marked proposed, 2 changes
done: bss:catalog/contract/tmlu-review, 20 marked proposed, 4 changes
done: bss:catalog/contract/vacancy-definition, 8 marked proposed, 4 changes (code rename noted; Links "none exists" left as the row said "keep the rest", see Other notes)
done: bss:catalog/contract/work-to-commitment-matching, 3 marked proposed, 0 changes
done: mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report, 2 marked proposed, 5 changes
done: mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access, 7 marked proposed, 2 changes

## Error codes

Renames the findings call for; the fix is open (code ids are stable, so a rename means a new code and retiring the old one). The row text in each contract is right and was left as is.

- `bss.not-ready.staffing-need-not-approved` (staffing-needs-identification): the name calls the confirmation of wording an approval, which Team Management 15 rules out. Source: bss-team-management-b:38.
- `bss.not-ready.capacity-balance-not-approved` (team-capacity-planning): the balance is agreed by consensus, not approved (Team Management 4). Source: bss-team-management-b:42.
- `bss.not-ready.own-work-plan-not-approved` (team-work-planning): the plan is agreed by consensus, not approved (Team Management 4). Source: bss-team-management-b:69.
- `bss.not-ready.role-description-not-approved` (vacancy-definition): the role description is agreed by consensus, not approved (Team Management 4). Source: bss-team-management-b:119.
- `bss.undecided.tmlu-commitment-coaching-for-team-without-link` (tmlu-review): the context-map row "Responsibilities & TMLUs | Conflict coaching & advice" now exists (Team Management 16); whether the code is retired is open. Source: bss-team-management-b:106.

## Graph edges

- `bss:capability/team-process-improvement` requires `bss:capability/consensus-decision-making`: the contract's note states this edge, but the graph holds only a `relates_to` edge to the subdomain Consensus decisions & escalation. Whether to add the `requires` edge is open. Source: bss-team-management-b:55.

## Context-map rows

- Business Support context map, line 411 (the fact of a long absence, from Payroll & benefits): whether a cross-domain contract realizes the row is open (responsibility-cover-planning, Links). Source: bss-team-management-b:35.

## Other notes

- Stewards (B2): `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report` is stewarded by `mgmt:role/enterprise-risk-officer`, so mgmt-risk-compliance-b:223 is settled with no text change; its Owner section stands. bss-team-management-b:125 and :126 (Permitted interactions and Owner: the report is approved by the Business Support work coordinator) were applied; they need agreement from `mgmt-risk-compliance`, as the rows say. The emergency-access contract is stewarded by `mgmt:role/workplace-technology-administrator` (C-17).
- bss-team-management-b:149 (team-risk-reporting, open question 4): no change in that contract; the fix is on the Management side (rows 125 and 126, applied). Open question 4 stays open.
- These two Management contracts were edited because this worklist assigns them to this part. Check that `mgmt-risk-compliance` and `mgmt-shared-operations` did not apply the same rows to the same files, or the changes will be made twice.
- vacancy-definition, Links: the row added the screening contract and said "keep the rest". The sentence still starts "Cross-domain contracts it relies on: none exists.", which now contradicts the contract added after it. Fix it in a later pass: open.
- mgmt-shared-operations-b:176 removed the Exposed row "The record of the use" from the emergency-access contract. `bss:catalog/contract/responsibility-allocation`, Inputs row "The record of the use back", still says the access was "reset afterwards". No row on this worklist covers that, so it was left. Whether a reset is reported is open.
- tmlu-negotiation, guarantee 12: the Management Team row is quoted with "..." for the middle of the row, as finding :76 wrote it. The full row is Business Support context-map line 412.
