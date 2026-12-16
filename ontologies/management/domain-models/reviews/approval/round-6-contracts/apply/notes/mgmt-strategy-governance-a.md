# Round 6 apply notes: mgmt-strategy-governance-a

done: mgmt:catalog/contract/above-limit-contract-signature, 9 marked proposed, 6 changes
done: mgmt:catalog/contract/above-limit-price-decision, 2 marked proposed, 3 changes
done: mgmt:catalog/contract/above-limit-purchase-decision, 2 marked proposed, 3 changes
done: mgmt:catalog/contract/board-membership-changes, 13 marked proposed, 3 changes
done: mgmt:catalog/contract/board-reporting, 14 marked proposed, 6 changes
done: mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages, 2 marked proposed, 4 changes
done: mgmt:catalog/contract/brand-usage-rules, 12 marked proposed, 7 changes (guarantee 4: "graph mode reason, candidate" dropped with the ordinal fix, per row a:82)
done: mgmt:catalog/contract/business-model-development, 6 marked proposed, 6 changes
done: mgmt:catalog/contract/code-of-conduct-stewardship, 4 marked proposed, 4 changes
done: mgmt:catalog/contract/company-benchmarking, 10 marked proposed, 9 changes
done: mgmt:catalog/contract/conflict-of-interest-rule-setting, 3 marked proposed, 5 changes
done: mgmt:catalog/contract/corporate-bonus-rule-setting, 1 marked proposed, 4 changes
done: mgmt:catalog/contract/corporate-brand-stewardship, 11 marked proposed, 7 changes
done: mgmt:catalog/contract/corporate-communications, 10 marked proposed, 6 changes
done: mgmt:catalog/contract/corporate-performance-measurement, 12 marked proposed, 8 changes (row a:166 left open, see Journey changes)
done: mgmt:catalog/contract/corporate-records-keeping, 17 marked proposed, 6 changes
done: mgmt:catalog/contract/corporate-restructuring-and-transactions, 12 marked proposed, 3 changes
done: mgmt:catalog/contract/delegated-limit-setting, 5 marked proposed, 4 changes

## Journey changes (not made here)

- `mgmt:journey/corporate-strategy-cycle` (source row mgmt-strategy-governance-a:166, contract `corporate-performance-measurement`, Related capabilities note): the accepted journey puts the submission to the board at stage 6 and the corporate measures at stage 7. That contradicts Strategy & Governance 2 ("measures precede board submission") and the decided scenario "Measures are decided before board submission". Open: the fix is a journey change for The Board (swap or reorder stages 6 and 7), not contract text. The contract's note was left as written.

## Choices made while applying (for checking)

- `above-limit-purchase-decision` sources (row a:29): The Board's D-06 is cited as `ontologies/product-team/domain-models/decisions-steward-survey.md (D-06, second open register, points to confirm)`, because the row calls it "Product Team D-06". If D-06 is recorded in the Management file instead, correct the path.
- `board-membership-changes` guarantee 3 (row a:37): only the word "approved" is marked (`A decided and *Proposed:* approved change ...`), since the guarantee has no separate clause naming the prepared papers.
- `delegated-limit-setting` Inputs "Evidence on the current limits" (row a:203): the decided evidence (recorded price and purchase exceptions; Above-limit price and purchase decision) was added as a separate sentence and source, ahead of the `*Proposed:*` part, so the marker does not cover the decided part.
- `brand-corporate-communications-to-customer-support-emergency-messages` sources (row a:66): `mgmt:catalog/specification/corporate-communications` removed; `mgmt:catalog/capability/corporate-communications` and `mgmt:catalog/contract/corporate-communications` kept (the row did not name them; the Links section still names the corporate-communications contract as the earlier one).
