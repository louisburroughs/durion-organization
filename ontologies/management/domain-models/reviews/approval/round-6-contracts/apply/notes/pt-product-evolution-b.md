# Round 6 apply notes: pt-product-evolution-b

## Progress

done: pt:catalog/contract/product-handover, 9 marked proposed, 9 changes
done: pt:catalog/contract/product-health-assessment, 19 marked proposed, 4 changes
done: pt:catalog/contract/product-results-reporting, 11 marked proposed, 6 changes
done: pt:catalog/contract/product-retirement-execution, 13 marked proposed, 6 changes
done: pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes, 4 marked proposed, 3 changes
done: pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results, 13 marked proposed, 4 changes (mgmt-strategy-governance-d:156 and :157 agreed by this domain and applied)
done: pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items, 5 marked proposed, 3 changes
done: pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion, 3 marked proposed, 4 changes (pt-product-evolution-b:141 not marked: mgmt-strategy-governance-d:160, the owning side, records the event id as confirmed under pt5-028, so the reason for the mark is gone; applied :160)
done: pt:catalog/contract/proposed-ontology-drafting, 6 marked proposed, 4 changes
done: pt:catalog/contract/roadmap-item-handoff, 11 marked proposed, 4 changes
done: pt:catalog/contract/roadmap-prioritization, 8 marked proposed, 4 changes
done: pt:catalog/contract/scope-change-initiation, 7 marked proposed, 4 changes
done: pt:catalog/contract/succession-case-preparation, 20 marked proposed, 4 changes

Totals: 13 contracts, 129 terms marked proposed, 59 changes.

## Graph edges (not edited here)

- Remove `pt:capability/strategic-domain-modeling` parallel_with `pt:capability/proposed-ontology-drafting`; the `requires` edge from Proposed ontology drafting to Strategic domain modeling stays (R2-11; pt-product-evolution-b:156; Product Evolution 2). The contract no longer lists the `parallel_with` row and says the edge is to be removed.
- Duplicate `parallel_with` edges in both directions: `pt:capability/roadmap-prioritization` with `pt:capability/revenue-expectation-forecasting`, and with `pt:capability/capacity-and-cost-planning` (pt-product-evolution-b:168). Open which direction stays; one of each pair should go. Left as an open line in the roadmap prioritization contract.
- `pt:capability/outside-service-contracting` precedes `pt:capability/purchase-requirements-definition` (B3) is not on this worklist; nothing done.

## Applied as given, with a judgement

- product-handover, Inputs row 11 and Links: the link to `product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms` points to a Management file; its existence was taken from row :206, not checked.
- product-handover, sources: "ontologies/management/domain-models/reviews/open-register-2/ (Q-052)" added as a folder; the exact file is open (row :26).
- retirement-completion contract, sources: "open-register-5/ (pt5-028)" added as a folder; the exact file was not named in row :146.
- product-results report contract (other side, mgmt-strategy-governance-d:156, :157): agreed by this domain (the row asked for agreement from `pt-product-evolution`) and applied; Management decisions-steward-survey (Strategy & Governance 11; Finance & Investor Relations 1) added to its sources.
- proposed-ontology-drafting, Outputs row 3: kind 2 fix to the "To" cell applied, and the row also marked *Proposed.* (row :151), since no scenario returns the outline "with what is to change".
