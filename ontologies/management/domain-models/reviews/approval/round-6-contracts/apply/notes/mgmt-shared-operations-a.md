# Round 6 apply notes: mgmt-shared-operations-a

## Error vocabulary

- `mgmt.undecided.mandatory-change-method-and-tooling-route`: its row is deleted from `mandatory-cross-team-change-coordination` (mgmt-shared-operations-a:155; answered by tech4-073, mgmt5-026, tech4-060). If no other contract uses it, retire or keep it as draft in Management `contracts/errors.md`.
- `mgmt.undecided.receipt-confirmation-before-payment`: its "no longer raised here" row is deleted from `procurement-to-payables-purchases-for-payment` (mgmt-shared-operations-a:171; Shared Operations 9). Check whether any contract still uses it.
- `mgmt.undecided.retention-of-data-on-equipment` (`equipment-disposal`): the behaviour is decided (Data Management & Security 14), but the code is in the undecided class and marked "to be reworded". Replacement code: open (mgmt-shared-operations-a:119). Row kept and marked proposed.
- `mgmt.undecided.guideline-proposal-route` (`product-ontology-guideline-approval`): the route is decided (Architecture & Standards 4); the code is marked "to be reworded or retired". Replacement code: open (mgmt-shared-operations-a:187). Row kept and marked proposed.
- `mgmt.undecided.service-withdrawal-moves-responsibility` (`service-agreement-management`): the route is decided (Service Management 6); the code is marked "to be reworded". Replacement code: open (mgmt-shared-operations-a:211). Row kept and marked proposed.
- `mgmt.undecided.company-software-for-a-new-employee-not-defined`: its "When" now covers software outside the standard bundle only (P-25; mgmt-shared-operations-a:64). The meaning in `errors.md` may need the same narrowing.
- `mgmt.not-permitted.team-own-vendor-contract`: its "When" now covers a team's own vendor that is not listed as shared (mgmt-shared-operations-a:179). The meaning in `errors.md` may need the same narrowing.

## Graph

- `procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`: whether the role texts of the `relates_to` edges from `corporate-vendor-management` and `shared-vendor-contract-ownership` to `mgmt:subdomain/disputes-claims` are reworded to mgmt3-033's ("receives the contract facts for a vendor claim (C-19)") is a graph change for the steward (mgmt-shared-operations-a:165).
- No edge was added or removed. Every Related capabilities row added in this apply quotes an edge already in a graph.

## Context map

- `procurement-to-purchasing-outside-services-contracts-with-shared-vendors`: the front matter `carries` ("Contracts with vendors every product depends on") is shorter than both maps' rows, which now also carry the published list of shared vendors and the team's order (two-way). Whether `carries` follows the row text is left for the steward (pt-finance-b:114, "`carries` to follow"). Not changed here.

## Glossary

- None needed: "Purchase for payment", "Supplier" and "Shared vendor" are already in the Management glossary (draft); the contracts now point to it.

## Left open (fix not plain)

- `procurement-to-payables-purchases-for-payment`, Exposed: the vendor-check clearance now appears twice, in the purchase's "Kind of fact" (mgmt-shared-operations-a:169) and as its own row (mgmt-finance-investor-relations-c:225). Both rows were applied as written; the steward may merge them.
- `procurement-to-purchasing-outside-services-contracts-with-shared-vendors`, Required: what the team's order carries is not recorded (pt-finance-b:116, "row text is open"). The row names the order (pt-085) and marks its kind of fact proposed.
- `joiner-and-leaver-setup`, Inputs, "Access nobody else holds": applied as CHANGES.md R2-9 (Member departure handover, Responsibilities & TMLUs), which replaces mgmt-shared-operations-a:142.
- `service-agreement-management` guarantee 6 and `service-performance-review` guarantee 9: "Needs agreement from `tech-experimentation-innovation` and `bss-service-management`" deleted, because mgmt-076 and tech-081 were The Board's choice (open register FINAL-SET, "Board choice").
- `mandatory-cross-team-change-coordination` guarantee 7 and the `triggers` row: "needs agreement from `tech-experimentation-innovation`" deleted on the basis of the edge in both graphs and the two-way context-map row (mgmt-shared-operations-a:159). No separate record of that agent's agreement was found.
- `procurement-to-purchasing-outside-services-contracts-with-shared-vendors`, Required "Nothing is recorded": withdrawn row mgmt-shared-operations-a:175 not applied (CHANGES.md); pt-finance-b:114 to 116 applied instead.

## Progress

done: mgmt:catalog/contract/ai-agent-standards-approval, 5 marked proposed, 4 changes
done: mgmt:catalog/contract/backup-and-recovery-requirements-approval, 5 marked proposed, 5 changes
done: mgmt:catalog/contract/break-glass-access-custody, 11 marked proposed, 3 changes
done: mgmt:catalog/contract/certification-and-external-audits, 13 marked proposed, 4 changes
done: mgmt:catalog/contract/company-software-administration, 10 marked proposed, 6 changes
done: mgmt:catalog/contract/corporate-purchasing, 8 marked proposed, 7 changes
done: mgmt:catalog/contract/corporate-vendor-management, 14 marked proposed, 3 changes
done: mgmt:catalog/contract/device-provisioning-and-lifecycle, 8 marked proposed, 4 changes
done: mgmt:catalog/contract/equipment-disposal, 14 marked proposed, 2 changes
done: mgmt:catalog/contract/joiner-and-leaver-setup, 8 marked proposed, 8 changes
done: mgmt:catalog/contract/mandatory-cross-team-change-coordination, 9 marked proposed, 7 changes
done: mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim, 2 marked proposed, 3 changes
done: mgmt:catalog/contract/procurement-to-payables-purchases-for-payment, 3 marked proposed, 6 changes
done: mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors, 7 marked proposed, 6 changes
done: mgmt:catalog/contract/product-ontology-guideline-approval, 6 marked proposed, 2 changes
done: mgmt:catalog/contract/regulatory-requirements-translation, 10 marked proposed, 2 changes
done: mgmt:catalog/contract/renewal-and-licence-tracking, 7 marked proposed, 1 changes
done: mgmt:catalog/contract/service-agreement-management, 4 marked proposed, 5 changes
done: mgmt:catalog/contract/service-performance-review, 16 marked proposed, 3 changes
done: mgmt:catalog/contract/service-standards-alignment, 6 marked proposed, 4 changes
