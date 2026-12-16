# Round 6 apply notes: mgmt-strategy-governance-c

done: mgmt:catalog/contract/internal-capability-assessment, 9 marked proposed, 7 changes
done: mgmt:catalog/contract/internal-corporate-announcements, 10 marked proposed, 2 changes
done: mgmt:catalog/contract/investment-case-management, 7 marked proposed, 1 changes
done: mgmt:catalog/contract/investor-feedback-intake, 6 marked proposed, 2 changes
done: mgmt:catalog/contract/ip-ownership-and-assignment-approval, 9 marked proposed, 1 changes
done: mgmt:catalog/contract/management-member-complaint-intake, 6 marked proposed, 3 changes
done: mgmt:catalog/contract/market-intelligence-gathering, 8 marked proposed, 3 changes
done: mgmt:catalog/contract/media-relations, 8 marked proposed, 2 changes
done: mgmt:catalog/contract/new-venture-authorization, 9 marked proposed, 7 changes
done: mgmt:catalog/contract/operating-procedure-documentation, 11 marked proposed, 3 changes
done: mgmt:catalog/contract/organization-ontology-stewardship, 2 marked proposed, 6 changes
done: mgmt:catalog/contract/outside-auditor-arrangement, 6 marked proposed, 3 changes
done: mgmt:catalog/contract/product-cover-arrangement, 17 marked proposed, 2 changes
done: mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope, 1 marked proposed, 3 changes
done: mgmt:catalog/contract/product-portfolio-management-to-capital-planning-investment-cases, 1 marked proposed, 5 changes
done: mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk, 3 marked proposed, 5 changes
done: mgmt:catalog/contract/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions, 2 marked proposed, 5 changes
done: mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it, 7 marked proposed, 6 changes

## Graph edges

- `mgmt:capability/new-venture-authorization` and `mgmt:capability/investment-case-management`: replace the edge "investment-case-management precedes new-venture-authorization" with "new-venture-authorization requires investment-case-management" (Strategy & Governance 12). Source: mgmt-strategy-governance-c:104. The contract's Related capabilities row is already changed; the graph is not.

## Error codes

- `mgmt.undecided.responsibility-move-between-teams` (organization-ontology-stewardship): the behaviour is decided by the scenario "A change that would move a responsibility between teams waits for a decision", so a code outside the undecided class would fit. Which code is open; the row stays marked *Proposed.* Source: mgmt-strategy-governance-c:125.

## Open: fixes not plain from the record

- `product-cover-arrangement`, Related capabilities, "Team failure determination precedes Product cover arrangement": its reason cites the Team failure determination contract's guarantee 6 ("chooses no response"), which Strategy & Governance 11 appears to contradict. Text left as it was and the row marked *Proposed.*; the Team failure determination contract needs checking in its own review. Source: mgmt-strategy-governance-c:155.

## Rows from two sides that disagreed

- `product-portfolio-management-to-enterprise-risk-product-and-delivery-risk`, Required: mgmt-risk-compliance-b:231 kept "nothing on this row" and called the risk insight back open (mgmt3-051). mgmt-strategy-governance-c:167 replaced it with "Risk insight back", citing Management context-map line 63 ("Product portfolio management | Enterprise risk (both ways) | Product and delivery risk; risk insight back", decided 7 December 2026). Applied :167, because the context-map row is a recorded decision, and changed the header `carries` to match. Open question 2 merges both rows' wording. `mgmt-risk-compliance` should confirm.
- The same contract's "Context-map link realized" table still reads "Product and delivery risk" only, with no "(both ways)". No row asked for a change, so it was left; it is now out of step with the header `carries`.
- mgmt-risk-compliance-b:233 (Permitted interactions, Enterprise risk "May"): the row confirms the cell as correct. Nothing was marked; the form of the risk stays open (open question 3), and the undecided code row is marked.

## Other

- `outside-auditor-arrangement`: `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance` was added to the front matter `sources` and the Links "Rules" line along with the new Rules-enforced bullet (mgmt-strategy-governance-c:138).
- The cover cross-domain contract: added `open-register-2/ (Q-052)` to `sources` (pt-product-evolution-b:202).
- Open questions removed as out of date were renumbered in internal-capability-assessment, internal-corporate-announcements, management-member-complaint-intake, operating-procedure-documentation, product-cover-arrangement, and the venture-envelope, venture-decisions and cover cross-domain contracts. No reference inside any of these contracts used the old numbers. Other files that cite these contracts' open questions by number were not checked.
