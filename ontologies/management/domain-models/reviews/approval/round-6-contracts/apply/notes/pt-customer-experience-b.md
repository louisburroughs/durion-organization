# Round 6 apply notes: pt-customer-experience-b

done: pt:catalog/contract/feedback-collection-and-consolidation, 13 marked proposed, 1 changes
done: pt:catalog/contract/feedback-loop-closure, 9 marked proposed, 1 changes
done: pt:catalog/contract/help-content-currency, 19 marked proposed, 3 changes
done: pt:catalog/contract/incident-intake-and-reporting, 16 marked proposed, 4 changes
done: pt:catalog/contract/ontology-grounded-answering, 13 marked proposed, 2 changes
done: pt:catalog/contract/renewal-management, 24 marked proposed, 2 changes
done: pt:catalog/contract/service-credit-and-refund-decisions, 26 marked proposed, 2 changes
done: pt:catalog/contract/stopped-service-customer-handling, 17 marked proposed, 4 changes
done: pt:catalog/contract/support-demand-planning, 13 marked proposed, 0 changes
done: pt:catalog/contract/support-issue-pattern-capture, 10 marked proposed, 1 changes
done: pt:catalog/contract/support-launch-readiness-confirmation, 0 marked proposed, 1 changes
done: pt:catalog/contract/support-performance-measurement, 9 marked proposed, 0 changes
done: pt:catalog/contract/support-request-handling, 6 marked proposed, 3 changes
done: pt:catalog/contract/support-service-design, 9 marked proposed, 0 changes
done: pt:catalog/contract/user-guide-and-help-content-authoring, 16 marked proposed, 5 changes

## Graph changes (not made; for the steward and `context-map-cartographer`)

- `pt:catalog/contract/incident-intake-and-reporting`: whether to add an edge between `pt:capability/incident-intake-and-reporting` and `bss:capability/out-of-hours-security-response` now that Data Management & Security 5 sends out-of-hours customer security reports straight to Security operations & incident response. Open; no edge proposed. The Related capabilities "Not reported" note and the `precedes bss:capability/security-incident-response` row's "no context-map row links Customer support with Security operations" were left as written (source row: pt-customer-experience-b:60).
- `pt:catalog/contract/user-guide-and-help-content-authoring`: the graph edges `user-guide-and-help-content-authoring parallel_with release-planning-and-rollback` and `user-guide-and-help-content-authoring precedes campaign-management` (marked "To be removed with the direct use at stage 4") are still in the graph though the accepted journey `pt:journey/product-launch` no longer uses the capability at stage 4 (Customer Experience 10). Whether to remove them: open, for `context-map-cartographer` and the graph (source row: pt-customer-experience-b:165).

## Left open in the contract text (unclear fix; not changed)

- `pt:catalog/contract/help-content-currency`, Rules enforced bullet 4: the graph governs the capability by `mgmt:policy/disclosure-gate-for-what-leaves-the-company` (`governed_by`), while the contract says the gate "is not applied" (open question 6). Needs agreement from `mgmt-strategy-governance`; no text changed (source row: pt-customer-experience-b:42).
- `pt:catalog/contract/user-guide-and-help-content-authoring`, lead-in "Written for `pt:journey/product-launch`, stage 4": open, since the accepted journey no longer uses the capability there; `pt:journey/release-education-readiness`, stage 2, is a candidate. Not changed (source row: pt-customer-experience-b:165).
- `pt:catalog/contract/stopped-service-customer-handling`, open question 1: whether the now-linked Management contract `revenue-collection-billing-operations-to-customer-support-stopped-service-status` settles how the status is read stays open (source row: pt-customer-experience-b:117).

## Partial marks (where only part of a cell or clause is proposed)

- `support-demand-planning`, Error behaviour row 1: `*Proposed:*` is placed at the start of the When cell; only the forecast case is proposed, the comparison case is decided (source row: pt-customer-experience-b:124).
