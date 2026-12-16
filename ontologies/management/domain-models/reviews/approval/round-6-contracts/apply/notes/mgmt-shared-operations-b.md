# Round 6 apply notes: mgmt-shared-operations-b

## Progress

done: mgmt:catalog/contract/shared-services-management-to-packaging-dissemination-service-agreements, 3 marked proposed, 4 changes
done: mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates, 3 marked proposed, 10 changes
done: mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements, 4 marked proposed, 9 changes
done: mgmt:catalog/contract/shared-vendor-contract-ownership, 14 marked proposed, 11 changes
done: mgmt:catalog/contract/sourcing-strategy-and-spend-overview, 20 marked proposed, 0 changes
done: mgmt:catalog/contract/standards-exception-and-non-conformance-handling, 9 marked proposed, 4 changes
done: mgmt:catalog/contract/standards-publication-and-versioning, 3 marked proposed, 2 changes
done: mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk, 2 marked proposed, 5 changes
done: mgmt:catalog/contract/standards-to-product-engineering-approved-standards, 1 marked proposed, 3 changes
done: mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions, 1 marked proposed, 6 changes
done: mgmt:catalog/contract/supplier-risk-and-exit-planning, 16 marked proposed, 10 changes
done: mgmt:catalog/contract/technical-standards-approval, 7 marked proposed, 6 changes
done: mgmt:catalog/contract/vendor-sourcing-and-selection, 15 marked proposed, 11 changes
done: mgmt:catalog/contract/workplace-asset-register, 8 marked proposed, 3 changes
done: mgmt:catalog/contract/workplace-service-management, 20 marked proposed, 2 changes
done: mgmt:catalog/contract/workplace-technology-planning, 18 marked proposed, 6 changes
done: mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned, 2 marked proposed, 8 changes
done: mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption, 1 marked proposed, 3 changes
done: mgmt:catalog/contract/workplace-user-support, 22 marked proposed, 2 changes

## Error codes

- `mgmt.undecided.service-withdrawal-moves-responsibility` (shared-services-management-to-service-catalog-service-levels-service-agreements, Error row 4): the behaviour is decided (it goes to the steward first; nothing is withdrawn before the steward decides; Service Management 6), but the code is in the `undecided` class. Whether to move it to another class is open. The row is marked proposed meanwhile. Source: mgmt-shared-operations-b:29.
- `bss.undecided.security-policy-handover-message` (technical-standards-approval, Error row): the row "Published security policies, for the check before a decision" (Management context map line 411) now exists, so the case may no longer arise. Whether to drop the row and retire the code from this contract is open (it is Business Support's code). The row is marked proposed meanwhile. Source: mgmt-shared-operations-b:108.
- In the same service-catalog contract's Error row 4, "What the other side does next" still says "Waits for the user's decision". It was not changed because no findings row covers it. Flag it for the steward: "the user" there may mean The Board.

## Graph edges

- `mgmt:journey/certification-and-external-audit` still uses `mgmt:capability/standards-exception-and-non-conformance-handling` at stage 6 (accepted in round 4b). The contract says the earlier edges with Certification and external audits and Control remediation follow-up are proposed for removal (Shared Operations 3: certification findings go to Compliance). Whether to drop the stage-6 use and those edges is open; it is a graph and journey change for the steward. The contract text was corrected from "stage 5" to "stage 6". Source: mgmt-shared-operations-b:70.
- technical-standards-approval, Related capabilities row 3 (Security policy and standards `precedes` Technical standards approval): its reason was "Not `requires`: no row carries the policy to Standards". That row now exists (Management context map line 411). Whether the edge should become `requires` is open. The edge was left as `precedes` and only the reason was reworded. Source: mgmt-shared-operations-b:103.

## Glossary

- "Corporate adoption" (workplace-technology-support-to-reusable-frameworks-components-corporate-adoption, Shared meaning): the Management glossary has no entry. Add it as a draft term: "An adoption by the corporation for its own workplace technology, not by a Product Team". Source: mgmt-shared-operations-b:163.
- "Leaver signal" (Management glossary line 137): its note "no context-map row carries it" is out of date. The row is Employment & separation to Workplace technology & support, "Leaver signal (device and account recovery)" (Management context map line 101; Human Resources 2). Source: mgmt-shared-operations-b:161.
- "Device not returned": still a proposed term with no glossary entry (its meaning is decided by P-45). Candidate for a Management draft term. Source: mgmt-shared-operations-b:160.

## Context-map rows

- workplace-asset-register, new Inputs row "That the legal hold check has cleared for the leaver": it rests on the Business Support row "Notice to suspend disposal and a hold check at disposal; the legal hold check cleared for a leaver" (Management context map line 399). Which Business Support subdomain sends it is open, and the row should name it. Source: mgmt-shared-operations-b:131.
- shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates: the Management row now reads "progress, with evidence of the change, back" (line 319). Check that the Product Team map's Project management row says the same: the contract still quotes it as "progress back". Source: mgmt-shared-operations-b:22 (knock-on).

## Unclear fixes (text left, term marked proposed)

- standards-exception-and-non-conformance-handling, Inputs row 3: only "advice on a shortfall" is proposed, so only that clause is marked.
- technical-standards-approval, guarantee 7: it already carries "*Proposed* shape". The decided part (recording with reasons) is left unmarked.
- standards-to-product-engineering-exception-requests-and-decisions, role sentence: mgmt-shared-operations-b:84 (settled, R-26) and pt-product-development-b:184 ("may stay parked") disagree. The settled text (R-26) was applied, with pt-product-development's consensus clause added (Product Development 16).
