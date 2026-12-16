# Round 6 apply notes: bss-data-management-security-b

## Context-map rows (for context-map-cartographer)

- `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding`: open (pt-customer-experience-b:171). The Product Team context map row (line 335) adds "and the privacy policy that governs it"; the Business Support map carries the privacy policy on its own row (lines 253, 265). Whether the Product Team row is split to match is open; the contract's sentence "The two maps word it the same." was left as written.

- `security-policy-risk-to-enterprise-risk-security-risk`: open (mgmt-risk-compliance-b:220). The Management context map draws the row "Business Support Team / Enterprise risk / Security risk; risk insight back / Two-way", while the contract says the row runs one way, matching mgmt3-051 and mgmt4-041 (insight goes back on the team-report row only). Either the Management map row drops "risk insight back" (context-map-cartographer) or this contract adds it; no text until decided. Contract left as written.

## Other teams' contracts

- `tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship` (tech-knowledge-engineering-b:127): the Exposed row "The governing team's notice" was removed here. The row asks that it be listed in the "shared model registry" contract instead; that contract is not on this worklist and was not edited. For `tech-knowledge-engineering`.
- Same contract, Owner (tech-knowledge-engineering-b:126): settled by CHANGES.md B2, steward `tech:role/semantic-registry-curator`. The Owner sentence "written and kept by the Technical Team (tech-056)" was left as written; the steward field is the script's.

## Glossary

- `tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship`, "Data asset retired": in no glossary (bss-data-management-security-b:256; tech-knowledge-engineering-b:129). Marked proposed; a Technical glossary row is needed if it is to be decided.
- `security-operations-incident-response-to-sre-incident-handling`, "Incident": in no glossary (bss-data-management-security-b:139). Marked proposed.

- `security-policy-risk-to-enterprise-risk-security-risk`, Shared meaning "Security risk": no Business Support glossary row defines "Security risk" (only "Security risk assessment", line 214, uses it). The term is marked proposed; a glossary row is needed if the term is to be decided (bss-data-management-security-b:154, :155).

## Judgement calls

- `security-policy-risk-to-enterprise-risk-security-risk`, open question 2: mgmt-risk-compliance consents to the use of `mgmt.undecided.risk-appetite-not-set` (mgmt-risk-compliance-b:218). The row gives no new text, so open question 2's "Needs agreement from `mgmt-risk-compliance`" sentence was left as written; the steward may close it.

- `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding`, Shared meaning "Customer off-boarding": bss-data-management-security-b:13 (kind 1) and pt-customer-experience-b:172 (kind 3, the Product Team glossary defines it) disagree. Applied :172 and left the term unmarked, following R2-6 in CHANGES.md (same term, kind 3, not proposed). The note on "Data rules (for customer off-boarding)" follows :172 ("Data rules (for off-boarding)"), which corrects :14.
- `security-policy-and-standards`, precondition 3 and guarantee 6 (bss-data-management-security-b:145, kind 2): the row gives no text ("Open: how a team's acceptance within appetite and Security policy & risk's decision fit together"). Text left as written and both terms marked `*Proposed.*`. Open for the steward: how the owning team's acceptance within appetite (Data Management & Security 11) and Security policy & risk's decision on every exception (`bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`, point 1; domain map decision of 15 December 2026) fit together.
- `security-policy-risk-to-purchasing-outside-services-vendor-check`, Required "The request for a vendor check": bss-data-management-security-b:183 (kind 1, event id open) and pt-finance-b:102 (kind 3, settled by bss4-029) meet. Applied :102's text; the event name is a draft name in a tool design, so only that clause is marked `*Proposed:*`, the request itself stays decided.
- `security-policy-risk-to-product-engineering-security-policies`, Permitted interactions: bss-data-management-security-b:176 and pt-product-development-b:181 merged into one "May" clause (exception asked of Security policy & risk where the policy allows, on the row "Requests for an exception to a security policy; the decision back"); the "Open" sentence removed from "May not".
- `security-policy-risk-to-technical-standards-security-policies` (tech-architecture-standards-b:224, table left open for this agent): the request for a standard, a revision or a retirement is sent by Security policy & risk, so it was added as an Exposed row (into the one intake, `tech:operation/standards-proposal-drafting/record-standard-request`; tech3-032). Required stays empty. The Business Support context-map quote was also brought up to date (line 307, already widened), beside the Technical quote :223 asked for.
- `vendor-security-requirements`, guarantee 2 (bss-data-management-security-b:195, only part proposed): the two clauses were split so the partial mark can sit before the proposed part. The decided clause ("no assessment result is passed on until approved", scenario "An assessment result reaches the team only once it is approved") now comes first; the rest follows `*Proposed:*`. Wording otherwise unchanged.
- `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding`, Exposed: only the clause "Once the Records manager has approved them" is marked `*Proposed:*` (bss-data-management-security-b:10).

## Progress

done: bss:catalog/contract/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding, 8 marked proposed, 3 changes
done: bss:catalog/contract/records-production, 14 marked proposed, 2 changes
done: bss:catalog/contract/restricted-repository-management, 13 marked proposed, 3 changes
done: bss:catalog/contract/retention-schedule-management, 15 marked proposed, 1 change
done: bss:catalog/contract/security-awareness-guidance, 14 marked proposed, 4 changes
done: bss:catalog/contract/security-incident-escalation, 8 marked proposed, 1 change
done: bss:catalog/contract/security-incident-response, 6 marked proposed, 4 changes
done: bss:catalog/contract/security-monitoring, 8 marked proposed, 2 changes
done: bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling, 3 marked proposed, 7 changes
done: bss:catalog/contract/security-policy-and-standards, 10 marked proposed, 4 changes
done: bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk, 6 marked proposed, 4 changes
done: bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies, 2 marked proposed, 4 changes
done: bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check, 5 marked proposed, 5 changes
done: bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies, 1 marked proposed, 7 changes
done: bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements, 7 marked proposed, 6 changes
done: bss:catalog/contract/security-risk-assessment, 12 marked proposed, 1 change
done: bss:catalog/contract/security-testing, 21 marked proposed, 3 changes
done: bss:catalog/contract/subscription-end-data-handling, 21 marked proposed, 1 change
done: bss:catalog/contract/vendor-security-requirements, 12 marked proposed, 5 changes
done: bss:catalog/contract/vulnerability-tracking, 10 marked proposed, 4 changes
done: tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship, 1 marked proposed, 6 changes
