# Round 6 apply notes: mgmt-finance-investor-relations-c

## Error codes

- Retire `mgmt.undecided.tax-registration-capability-missing` from `mgmt:catalog/contract/tax-planning` (Error behaviour, "A new obligation requires registration with a tax authority"): registration sits in Statutory financial filing (Finance & Investor Relations 12; statutory-financial-filing.feature, "Tax registration is a statutory filing made here"). In errors.md, mark it retired if no other contract uses it. The row's replacement code (a `not-permitted` code sending the caller to Statutory financial filing) is open; the cell now reads "*Proposed:* Open: no code". Source row: mgmt-finance-investor-relations-c:132.

## Graph

## Context map

## Glossary

## Unclear rows (left as text, marked proposed)

- `revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back`: c:34 (receiving capability proposed) gives way to mgmt-risk-compliance-b:234 (settled by Product Team Go-to-Market 17); the Owner's receiving capability is not marked. b:235 added the `mgmt.not-ready.chargeback-handover-without-evidence` row; the "May not" clause on asking for more evidence stays marked *Proposed:* (whether Disputes & claims may ask the Product Team directly is open); open question 3 text unchanged. Added `mgmt:catalog/contract/escalated-chargeback-takeover` to `sources` (the new row rests on it).
- `statutory-financial-filing` (c:86): no text change. The name "outside filing service" stays *Proposed* (already so in Purpose) until it is settled whether the one outside tax firm (Finance & Investor Relations 11) also prepares statutory filings.
- `tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry`: open question 5 merges c:162 and mgmt-risk-compliance-b:237 (both settle it from Risk & Compliance 10); b:238 needs no change.
- `treasury-controls-administration` (c:214): the `mgmt.undecided.capital-receipt-not-matched` row is marked *Proposed.* as a whole (undecided class), though its shortfall half rests on Finance & Investor Relations 15. Sources R-02 (open-register-5 BOARD-ANSWERS) and R-13, K-10 (cited by the row as open-register-3 FINAL-SET; K-10 is in CONFIRMATIONS-3.md) added as the row gives them.

## Progress

done: mgmt:catalog/contract/provision-and-liability-accounting, 12 marked proposed, 3 changes
done: mgmt:catalog/contract/refund-and-credit-issuance, 6 marked proposed, 4 changes
done: mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data, 3 marked proposed, 1 change
done: mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status, 2 marked proposed, 5 changes
done: mgmt:catalog/contract/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back, 4 marked proposed, 5 changes
done: mgmt:catalog/contract/sales-tax-oversight, 13 marked proposed, 5 changes
done: mgmt:catalog/contract/shareholder-vote-administration, 18 marked proposed, 1 change
done: mgmt:catalog/contract/statutory-financial-filing, 23 marked proposed, 2 changes
done: mgmt:catalog/contract/supplier-invoice-processing, 13 marked proposed, 0 changes
done: mgmt:catalog/contract/supplier-payment, 8 marked proposed, 5 changes
done: mgmt:catalog/contract/tax-assessment-handling, 18 marked proposed, 2 changes
done: mgmt:catalog/contract/tax-planning, 22 marked proposed, 5 changes
done: mgmt:catalog/contract/tax-return-preparation, 28 marked proposed, 4 changes
done: mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry, 10 marked proposed, 2 changes
done: mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold, 6 marked proposed, 2 changes
done: mgmt:catalog/contract/team-and-consolidated-bookkeeping, 17 marked proposed, 3 changes
done: mgmt:catalog/contract/team-purchase-payment, 11 marked proposed, 7 changes
done: mgmt:catalog/contract/team-spend-reporting, 9 marked proposed, 4 changes
done: mgmt:catalog/contract/term-sheet-negotiation, 9 marked proposed, 4 changes
done: mgmt:catalog/contract/treasury-controls-administration, 16 marked proposed, 6 changes
