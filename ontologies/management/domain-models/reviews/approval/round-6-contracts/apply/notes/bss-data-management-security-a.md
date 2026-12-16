# Round 6 apply notes: bss-data-management-security-a

Changes to files outside the contracts (errors.md, graph.yaml, context maps, glossaries) that the rows need. Progress lines at the end.

## Error codes

- `bss.undecided.classification-scheme-not-defined` (Business Support errors.md): reword its meaning to cover only the criteria, the four classes being set (`bss:catalog/policy/data-classified-in-four-classes`): "no classification scheme is recorded" -> "no criteria for the classes are recorded". Source row: bss-data-management-security-a:84.

- `bss.undecided.privacy-requirement-exception`: in `bss:catalog/contract/policy-non-conformance-handling` (Error row "A team asks for an interim exception to a privacy requirement"), the row contradicts `bss:catalog/policy/one-exception-route-for-security-and-privacy-policies` (The Board, 15 December 2026): an interim exception to a privacy requirement now has a route, in Security policy & risk, like the security exception of guarantee 8. Which code replaces the undecided one is for the steward (open); the row is left as written and marked proposed. Source row: bss-data-management-security-a:174.
- An exception request to a privacy requirement, taken in Security policy & risk using one exception record: a code is needed (open, none invented) in `bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements` and `bss:catalog/contract/privacy-requirements-publication`, where the `bss.undecided.privacy-requirement-exception` row is split; the undecided code stays for a team's disagreement only, so its meaning in errors.md narrows to "what happens when a team disagrees with a privacy requirement". Source rows: bss-data-management-security-a:193, :211.
- `bss.not-ready.privacy-legal-requirements-not-received` (Business Support errors.md): its meaning now reads "the obligation is not in Compliance's obligations register" (Legal 14), not "no legal requirements have been handed over"; the code name still says "legal requirements not received". Reword the meaning; whether to rename the code is for the steward. Source row: bss-data-management-security-a:204.

## Graph edges

- `bss:capability/access-revocation` parallel_with `bss:capability/access-provisioning`: open whether it becomes `access-provisioning` precedes `access-revocation` (on a transfer, provisioning first, revocation when the overlap ends; Product Evolution 15). Steward to decide. Source row: bss-data-management-security-a:39.

## Context-map rows

- Breach notification, summary of the notification decision to Vendor management advice (Procurement Advisory): open whether a context-map row exists (the row to the team's Purchasing & outside services was drawn by pt-082). Cartographer to check. Source row: bss-data-management-security-a:45.

## Other notes

- `bss:catalog/contract/data-loss-recovery-support`, Related capabilities and Links: out of date (the contract still describes only `bss:journey/vendor-dependency-preparation`, which it left; edges for `bss:journey/non-breach-customer-data-loss` stages 2, 3 and 7 are not listed, including `parallel_with` Business data ownership assignment; Links says "this journey does not use" the row "Help when customer data is lost or corrupted without a security breach", which the capability's journey now uses). Fix open: which edges, and whether a cross-domain contract for that row is written, is for the steward. Text left as it is. Source row: bss-data-management-security-a:95.

## Progress

done: bss:catalog/contract/access-provisioning, 7 marked proposed, 5 changes
done: bss:catalog/contract/access-review, 13 marked proposed, 0 changes
done: bss:catalog/contract/access-revocation, 6 marked proposed, 2 changes
done: bss:catalog/contract/breach-notification, 14 marked proposed, 3 changes
done: bss:catalog/contract/business-data-ownership-assignment, 7 marked proposed, 2 changes
done: bss:catalog/contract/data-catalog-maintenance, 11 marked proposed, 1 change
done: bss:catalog/contract/data-classification, 10 marked proposed, 6 changes
done: bss:catalog/contract/data-loss-recovery-support, 7 marked proposed, 2 changes (1 noted open)
done: bss:catalog/contract/data-protection-impact-checks, 14 marked proposed, 5 changes
done: bss:catalog/contract/data-quality-management, 12 marked proposed, 2 changes
done: bss:catalog/contract/identity-lifecycle-management, 6 marked proposed, 2 changes
done: bss:catalog/contract/legal-hold-handling, 10 marked proposed, 2 changes
done: bss:catalog/contract/out-of-hours-security-response, 8 marked proposed, 1 change
done: bss:catalog/contract/personal-data-inventory, 11 marked proposed, 0 changes
done: bss:catalog/contract/policy-non-conformance-handling, 15 marked proposed, 3 changes (row :174 fix open, noted)
done: bss:catalog/contract/post-incident-review, 13 marked proposed, 0 changes
done: bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements, 6 marked proposed, 6 changes
done: bss:catalog/contract/privacy-request-handling, 12 marked proposed, 2 changes
done: bss:catalog/contract/privacy-requirements-publication, 14 marked proposed, 5 changes
done: bss:catalog/contract/privileged-access-register, 7 marked proposed, 2 changes
done: bss:catalog/contract/records-disposal, 9 marked proposed, 5 changes
