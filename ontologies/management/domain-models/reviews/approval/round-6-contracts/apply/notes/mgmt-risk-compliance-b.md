# Round 6 apply notes: mgmt-risk-compliance-b

## Progress

done: mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination, 3 marked proposed, 5 changes
done: mgmt:catalog/contract/escalated-chargeback-takeover, 7 marked proposed, 2 changes (role relabel to "Disputes and claims lead", Links)
done: mgmt:catalog/contract/fraud-prevention-strategy, 6 marked proposed, 0 changes
done: mgmt:catalog/contract/government-inquiry-response, 12 marked proposed, 5 changes (input row added from Capital planning, its Personal data cell marked proposed; two tax contracts added to sources and Links)
done: mgmt:catalog/contract/health-and-safety-obligation-tracking, 5 marked proposed, 2 changes
done: mgmt:catalog/contract/insurance-programme-management, 12 marked proposed, 4 changes
done: mgmt:catalog/contract/lawsuit-and-claim-intake, 7 marked proposed, 7 changes (input row added for a financing dispute, its Personal data cell marked proposed; three contracts added to sources and Links)
done: mgmt:catalog/contract/obligations-register-publication, 6 marked proposed, 4 changes (OQ2 settled, OQ8 and guarantee 11 "draft" dropped, open questions renumbered 1 to 8)
done: mgmt:catalog/contract/outbound-disclosure-compliance-check, 8 marked proposed, 2 changes
done: mgmt:catalog/contract/outside-counsel-instruction, 9 marked proposed, 5 changes (relabel, Outputs/OQ1/Links on the Procurement row, Rules enforced, OQ renumbered)
done: mgmt:catalog/contract/regulator-relationship-management, 9 marked proposed, 3 changes (Rules enforced/G3/OQ6, two declined rows merged)
done: mgmt:catalog/contract/regulatory-filings-and-inspections, 11 marked proposed, 4 changes (disclosure-gate input reworded, its Needed? cell marked proposed for the open gate scope; Rules enforced/G2; OQ renumbered and G1's reference updated to OQ4)
done: mgmt:catalog/contract/revenue-concentration-monitoring, 10 marked proposed, 0 changes
done: mgmt:catalog/contract/risk-appetite-reporting, 8 marked proposed, 1 change (P-15 small-group rule added to guarantee 4; whether this capability or the senders apply it stays open)
done: mgmt:catalog/contract/risk-assessment-and-treatment, 11 marked proposed, 2 changes (Related capabilities Why cites Risk & Compliance 6; OQ5 reworded)
done: mgmt:catalog/contract/risk-insight-sharing, 7 marked proposed, 3 changes (Outputs and OQ1 per mgmt3-051; Rules enforced)
done: mgmt:catalog/contract/sanctions-and-export-screening, 11 marked proposed, 4 changes (result row on the Legal row, OQ5; guarantee 10 added and P-11 added to guarantee 7, source added; Rules enforced)
done: mgmt:catalog/contract/supplier-claim-pursuit, 7 marked proposed, 4 changes (decision-to-pursue From cell per P-01/P-24/R-18; output on the Governance row; Rules enforced/G1; Links and sources to two contracts)
done: mgmt:catalog/contract/trade-compliance-programme, 15 marked proposed, 1 change (Links: retired screening contract replaced by compliance-to-sales-customer-contracts-trade-screening)

## Error codes (errors.md; not edited here)

- `mgmt.undecided.purchase-need-handover-not-agreed`: the row Disputes & claims to Procurement ("Engagement of outside counsel as a corporate purchase", Risk & Compliance 14) now carries the engagement, so whether the code retires in `mgmt:catalog/contract/outside-counsel-instruction` is open. The error row is left in place and marked *Proposed.* Source: mgmt-risk-compliance-b:105 and :110.

## Graph, context maps, glossaries

- None needed by these rows. The role relabel ("Disputes and claims coordinator" -> "Disputes and claims lead", id `mgmt:role/disputes-and-claims-coordinator` unchanged) is already the graph label (R-18); only contract text was changed (rows :21, :67, :81, :112).

## Judgement calls (for review)

- Added input rows (government-inquiry-response, Capital planning, row :43; lawsuit-and-claim-intake, a financing dispute, row :78): their Personal data cell "Open" is marked *Proposed:*, as for every other open personal-data cell.
- regulatory-filings-and-inspections, disclosure-gate input (row :126): the "how the halves combine" clause was replaced by the settled text (Strategy & Governance 10); because the row is kind 1 for the open gate scope, its Needed? cell is marked *Proposed:* with a pointer to open question 6.
- escalated-chargeback-takeover and lawsuit-and-claim-intake: besides the full role name, "the coordinator" was changed to "the lead" (guarantee 2, an error row, open question 2), and guarantee 2's scenario quote now matches the specification ("The lead may only send the file back for correction").
- enterprise-risk-to-tech-...-emergency-declaration-and-coordination: rows :12 and :16 were merged into one open question 1 (CHANGES.md: tech-team-management-b:152 stands with :12).
- Not changed, because no row asked: outside-counsel-instruction guarantee 2 still cites "graph mode reason, candidate"; obligations-register-publication precondition 2, guarantee 4 and the counsel input still cite "graph mode (reason), candidate", although its open question 3 now records them as settled. A later pass may align the citations.
