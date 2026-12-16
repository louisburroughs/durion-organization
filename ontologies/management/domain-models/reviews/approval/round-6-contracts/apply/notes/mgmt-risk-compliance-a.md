# Round 6 apply notes: mgmt-risk-compliance-a

## Progress

done: mgmt:catalog/contract/compliance-to-accounting-financial-reporting-fraud-prevention-strategy, 5 marked proposed, 4 changes
done: mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations, 3 marked proposed, 2 changes
done: mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-classification, 3 marked proposed, 5 changes
done: mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve, 0 marked proposed, 5 changes
done: mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations, 7 marked proposed, 4 changes
done: mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening, 4 marked proposed, 5 changes
done: mgmt:catalog/contract/continuity-plan-exercising, 12 marked proposed, 6 changes
done: mgmt:catalog/contract/control-remediation-follow-up, 9 marked proposed, 3 changes
done: mgmt:catalog/contract/control-testing, 11 marked proposed, 1 change
done: mgmt:catalog/contract/controller-fraud-outside-investigation, 7 marked proposed, 3 changes
done: mgmt:catalog/contract/corporate-continuity-planning, 13 marked proposed, 3 changes
done: mgmt:catalog/contract/defence-direction, 11 marked proposed, 1 change
done: mgmt:catalog/contract/dispute-settlement-and-resolution, 11 marked proposed, 7 changes
done: mgmt:catalog/contract/emergency-declaration-and-coordination, 10 marked proposed, 2 changes
done: mgmt:catalog/contract/enterprise-risk-register, 11 marked proposed, 6 changes
done: mgmt:catalog/contract/enterprise-risk-to-brand-corporate-communications-declared-emergencies, 5 marked proposed, 1 change
done: mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting, 5 marked proposed, 5 changes
done: mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination, 5 marked proposed, 5 changes
done: mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination, 4 marked proposed, 5 changes
done: mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required, 3 marked proposed, 4 changes

Totals: 21 contracts; 150 terms marked proposed; 79 changes.

## Error codes

- Retire, or stop citing on `continuity-plan-exercising`: `mgmt.undecided.corporate-emergency-review-not-assigned` is no longer raised there (row removed; mgmt-risk-compliance-a:63, mgmt2-042). Check whether any other contract still raises it before retiring it in `errors.md`.
- `mgmt.undecided.risk-taxonomy-not-defined`: narrow its meaning in `errors.md` to "something the taxonomy holds beyond its six categories (P-02) is needed and not defined" (mgmt-risk-compliance-a:163).
- `mgmt.undecided.continuity-input-link-not-agreed`: the three rows are drawn, so the code can be retired once no contract cites it (mgmt-risk-compliance-a:112; mgmt3-046 a).

## Glossary

- Management glossary, draft row "Product's trade classification" (glossary.md, about line 545): the Product Team glossary holds it as "Product trade classification" (product-team glossary.md, line 443). `mgmt-risk-compliance` agrees the Product Team glossary holds it (pt-product-development-b:56); the Management draft row can be removed or pointed to the Product Team's term. For the glossary steward.

## Graph

- None changed. The three `precedes` edges into `mgmt:capability/control-remediation-follow-up` (from government-inquiry-response, certification-and-external-audits, outside-auditor-arrangement) were already in graph.yaml; only the contract's Related capabilities table was brought into line (mgmt-risk-compliance-a:75).
- `enterprise-risk-to-talent-acquisition-conditions-required`: `graph_nodes` now names `mgmt:capability/insurance-programme-management` and `mgmt:capability/risk-assessment-and-treatment`; their graph edges to Talent acquisition are still for the steward (contract open question 1).

## Context map

- None needed: every row the worklist quoted already exists in the maps; the contracts now quote the current labels.
- `enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination`: the front matter `context_map_link.carries` still reads "Emergency referrals in; emergency declaration and coordination out"; the Management map row now adds "(an unanswered security alert escalated among them)". Not changed (the worklist did not ask); for the script or the steward.
- Same for `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination` (`carries` lacks "the notice that the emergency is closed").

## Left open or unclear

- `compliance-to-product-engineering-trade-compliance-programme-and-classification`, header `sources`: the retired `mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening` is kept (mgmt-risk-compliance-a:28 says "Open"); it is kept as history because the summary cites it.
- `controller-fraud-outside-investigation`, open question 6: the sentence "how `bss:capability/legal-hold-handling` keeps the notice with Compliance and tells Accounting & financial reporting only what to preserve" is now out of date after mgmt5-012; not changed because no row asked. For the next review.
- `compliance-to-accounting-financial-reporting-fraud-prevention-strategy`, open question 2: two rows (mgmt-finance-investor-relations-c:220 and mgmt-risk-compliance-a:11) gave overlapping texts; merged into one that keeps both points.
- `enterprise-risk-to-governance-risk-appetite-reporting`, open question 4: mgmt-risk-compliance-a:180 and mgmt-strategy-governance-d:146 merged; `mgmt-risk-compliance` agrees to the Governance text.
- `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`, open question 1: mgmt-risk-compliance-a:189 and pt-management-b:156 merged (Risk & Compliance 2 and pt3-047). pt-management-b:156 asked for agreement from `pt-product-development`; not obtained in this apply.
- `enterprise-risk-to-brand-corporate-communications-declared-emergencies`, Permitted interactions (Brand & corporate communications "May not" cell marked proposed): needs agreement from `mgmt-strategy-governance` (its side).
- Partial marks: where a row said only part of a term is proposed, `*Proposed:*` was put before the clause. In `compliance-to-regulatory-compliance-advisory-legal-obligations` Exposed row 1, the cell was split into "When a version is published (...). *Proposed:* only once it is approved"; in `enterprise-risk-to-governance-risk-appetite-reporting` Exposed, the "When" cell now says approval is decided for a position above appetite and proposed for the periodic report.
