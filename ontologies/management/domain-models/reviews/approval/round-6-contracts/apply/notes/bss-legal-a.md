# Round 6 apply notes: bss-legal-a

Changes this worklist needs in files the apply may not edit, and points left unclear. Progress lines follow, one per contract.

## Error codes

- Add a *not-found* code for `bss:capability/compliant-path-design`, "No compliant alternative is found" (replaces `bss.undecided.no-compliant-path-found` for this capability). The contract row stays marked *Proposed.* until the code is defined. Source: bss-legal-a:13.

- Add a *not-ready* code for `bss:capability/contract-drafting`, "The party's screening result is not on record" (behaviour decided: Risk & Compliance 12, scenario "Drafting waits for the party's screening result"). The row stays marked *Proposed.* until the code is defined. Source: bss-legal-a:20.

- Add a *declined* code for `bss:capability/dispute-case-support`, "Case analysis is asked of the Legal domain after Disputes & claims has instructed outside counsel" (behaviour decided: Risk & Compliance 15, guarantee 9; replaces `bss.undecided.case-analysis-service-or-dispute-counsel`). The row stays marked *Proposed.* until the code is defined. Source: bss-legal-a:122.
- Retire or reassign `mgmt.undecided.ip-record-holder` from `bss:capability/ip-assignment-preparation` (conflict 11 settled where the IP record is kept; the contract's error row was removed). The code is the Management Team's to retire. Source: bss-legal-a:135.

## Glossary

- No glossary change needed: "Prepared IP registration application" is already in the Business Support glossary (line 403); the IP-assignments contract now cites it. Source: bss-legal-a:144.

## Context-map rows

- `bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges`: the Product Team context map (line 339) words the row "Advice on what a contract obliges when a service credit or refund is considered, and on customer renewals"; the Business Support map (line 257) and this contract's `carries` lack "and on customer renewals". Open: whether the Business Support map and the contract take the renewal wording (Legal 8 supports advice on customer renewals) or the Product Team map drops it; for `bss-legal` and `context-map-cartographer`. The contract's "The two maps word it the same." and open question 2 were left as written. Source: pt-customer-experience-b:166.

## Unclear fixes (text left, term marked *Proposed.*)

- `bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits`, Summary and Exposed rows 1 and 2: the contract names only contracts "above the limit", while signature-routing guarantee 15 (K-17, C-01 A, C-02 A) sends non-standard terms and contracts with no purchase to the Management Team whatever the value, and bss-017 keeps a Product Team's above-limit customer contract on its own row. Which contracts cross on this row is open; both Exposed rows marked *Proposed.*, Summary left as written. Source: bss-legal-a:76.

- `bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors`, Permitted interactions, Procurement "May": "confirm the vendor checks before signature" added (mgmt-shared-operations-b:175, Shared Operations 6). Whether signing is also listed depends on `mgmt.undecided.purchase-contract-and-signature`: open, not added.
- Knock-on, not on this worklist: `bss:catalog/contract/contract-drafting` guarantee 9 still says "until Procurement publishes its rule for what counts as shared"; P-16 (bss4-070) has since decided the rule (mgmt-shared-operations-b:174). Left as written; for the steward of contract-drafting to align.

- Knock-on, not on this worklist: `bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit` keeps "within the limit" in its title, `carries`, Exposed row 2 ("signed within the limit") and Permitted interactions, though C-01 A says a customer contract is not measured against a value. Left as written (the context-map row uses the words); for `bss-legal` and `context-map-cartographer` to decide whether to reword.

- `bss:catalog/contract/dispute-case-support`, guarantee 10 ("The Legal domain's first reading ... runs beside Disputes & claims' intake"): a domain acts, but the wording is kept from the decided scenario "Legal's first reading runs beside intake". Open; left as written and not marked (the term is decided). Source: bss-legal-a:128.

## Progress

done: bss:catalog/contract/compliant-path-design, 7 marked proposed, 1 changes
done: bss:catalog/contract/contract-drafting, 6 marked proposed, 6 changes
done: bss:catalog/contract/contract-ending-and-transfer-support, 8 marked proposed, 7 changes
done: bss:catalog/contract/contract-negotiation-support, 5 marked proposed, 4 changes
done: bss:catalog/contract/contract-obligation-advice, 6 marked proposed, 3 changes
done: bss:catalog/contract/contract-support-to-automation-agent-tooling-customer-off-boarding-process, 3 marked proposed, 4 changes
done: bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges, 2 marked proposed, 2 changes
done: bss:catalog/contract/contract-support-to-customer-success-accounts-customer-off-boarding-process, 3 marked proposed, 2 changes (open question 2: pt-customer-experience-b:167's text used in place of bss-legal-a:71's removal)
done: bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits, 4 marked proposed, 6 changes
done: bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors, 2 marked proposed, 6 changes
done: bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals, 2 marked proposed, 4 changes (bss-legal-a:88 and pt-go-to-market-b:179 merged, the latter's wording; a:91 and b:182 merged into one closed open question 4; a:90 used for the Notes, empty)
done: bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit, 1 marked proposed, 6 changes (Required row: pt-go-to-market-b:183's wording; Summary: bss-legal-a:92's; error row on `bss.undecided.delegated-limit-values` removed)
done: bss:catalog/contract/contract-template-maintenance, 3 marked proposed, 4 changes
done: bss:catalog/contract/delegated-contract-signing, 3 marked proposed, 6 changes
done: bss:catalog/contract/dispute-case-support, 16 marked proposed, 7 changes
done: bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval, 5 marked proposed (one a clause, *Proposed:*), 3 changes
done: bss:catalog/contract/ip-assignment-preparation, 7 marked proposed, 4 changes
