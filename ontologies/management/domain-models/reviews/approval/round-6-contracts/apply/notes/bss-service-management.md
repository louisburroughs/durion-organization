# Round 6 apply notes: bss-service-management

## Error codes

- Retire `bss.undecided.service-level-without-service-agreement` in `ontologies/business-support/knowledge-catalog/contracts/errors.md`, with no replacement (bss3-020, open-register-3 FINAL-SET.md). No approved term uses it; it stays draft until retired. Source row: bss-service-management:54 (`bss:catalog/contract/service-level-definition`, note below Error behaviour).

## Graph edges

- `bss:capability/service-catalog-publication` governed_by `bss:policy/people-practice-materials-follow-management-frameworks` (source row bss-service-management:38): open. Either add the policy to the contract's `sources` and Rules enforced (guarantee 4), or remove the edge from the Business Support graph. Needs `bss-people-enablement`. Contract text left as written.

- `bss:capability/service-request-intake` governed_by `bss:policy/screening-is-advisory` (source row bss-service-management:80): open. The contract no longer enforces the screening policy (guarantee 8; People Enablement 1: a screening request does not pass through intake). Proposed change: remove the edge from the Business Support graph. Needs `bss-people-enablement`.

## Context-map rows

None.

## Glossary terms

None.

## Unclear fixes left as written

- `bss:catalog/contract/delegated-limits-publication`: CHANGES.md (d) names this contract, but its text nowhere says The Board sets the upper dollar cap (open question 5 already says the Management Team sets it, K-18, and reviews it with each yearly budget). No change made.

- `bss:catalog/contract/service-request-intake`, Related capabilities (source row bss-service-management:79): left as written. The sentence that the `precedes` edge to Screening criteria definition "is to be removed" is out of date (the edge is gone), and eleven typed edges in the graph are not reported (`service-usage-recording` requires intake; intake precedes `product-p-l-reporting`, `pt:capability/revenue-and-cost-forecasting`, `vendor-security-requirements`, `contract-template-maintenance`, `sourcing-options-advice`, `cost-driver-analysis`, `security-incident-response`, `marketing-training-delivery`, `analytics-training-delivery`, `marketing-template-provision`). Open: list them, or limit the section to the Coaching & Advice use and say the others are reported by their own contracts. Steward's choice.
- `bss:catalog/contract/service-request-intake`, guarantee 4 last clause (row :70): already marked `*Proposed:*` in the text; no change.

- `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports`, open question 1 (row pt-finance-b:107): left as written. The accepted policy `usage-is-not-a-basis-for-charging` settles that Business Support usage is not charged to a team's budget; whether P-29's "charged for by usage" (fifth open register) reaches any Business Support service is not recorded. No text proposed; needs `pt-finance`.

## Progress

done: bss:catalog/contract/delegated-limits-publication, 7 marked proposed, 3 changes
done: bss:catalog/contract/demand-and-capacity-planning, 11 marked proposed, 1 change
done: bss:catalog/contract/service-catalog-publication, 6 marked proposed, 1 change (Related capabilities table copied from the graph's five typed edges, notes and bases verbatim)
done: bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog, 3 marked proposed, 7 changes (Links bullet 1 takes pt-finance-b:105's wording, with row 45's two capability contracts added)
done: bss:catalog/contract/service-level-definition, 6 marked proposed (one as a clause, Outputs row 1), 2 changes
done: bss:catalog/contract/service-level-performance-reporting, 12 marked proposed (guarantee 1 as a clause), 5 changes
done: bss:catalog/contract/service-request-intake, 8 marked proposed, 1 change
done: bss:catalog/contract/service-satisfaction-measurement, 5 marked proposed, 1 change (three Related capabilities rows from the graph's edge notes, verbatim)
done: bss:catalog/contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports, 0 marked proposed, 1 change
done: bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports, 0 marked proposed, 4 changes (Links takes pt-finance-b:106's wording)
done: bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports, 0 marked proposed, 2 changes
done: bss:catalog/contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports, 0 marked proposed, 0 changes (no rows)
done: bss:catalog/contract/service-usage-recording, 9 marked proposed, 3 changes
done: bss:catalog/contract/team-usage-reporting, 3 marked proposed, 1 change
