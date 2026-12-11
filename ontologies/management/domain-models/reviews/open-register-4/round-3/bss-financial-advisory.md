---
id: mgmt:review/open-register-4-round-3/bss-financial-advisory
status: draft
owner: Business Support Team
---

# Round 3: bss-financial-advisory

One item names this agent: bss4-064, for Financial Advisory's two new contract nodes (`open-register-3/apply-3/steward-bss.md` section 3, "two pricing advice contracts"). Every term below is an **existing** entry in the Business Support glossary (`ontologies/business-support/knowledge-catalog/glossary.md`) with a `Concept` node already in `ontologies/business-support/knowledge-graph/graph.yaml`. Nothing is guessed and nothing is invented; there is no Proposal in this file. No personal data.

| Id | Response | Wording | Reason |
| --- | --- | --- | --- |
| bss4-064 | Can live with the closing wording (each sending domain picks from existing glossary entries only). Terms named for Financial Advisory's two contracts. | **`bss:contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`**: `relates_to` (`role: "shared-meaning"`) `bss:term/team-pricing-limit`, `bss:term/advice-as-opposed-to-approval`, `bss:term/pricing-option`, `bss:term/pricing-question`. **`bss:contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice`**: the same four terms. **"Effect of a pricing option"**: no glossary entry fits, so no edge (left as the contracts' open question 3 and the pricing-advice capability entry's open question 9). | Each term crosses the link in the contract itself: *Team pricing limit* and *Advice (as opposed to approval)* are already in both contracts' Shared meaning tables; *Pricing question* is the Required input of both contracts and its glossary entry names `pt:capability/product-business-model-outline`, the receiver of the second; *Pricing option* is what both expose. The edge form follows the existing Financial Advisory contract to Customer success & accounts (graph lines 25650 to 25664: `relates_to`, `role: "shared-meaning"`). Two wording lags for the steward's apply, not new decisions: (1) both contracts' Shared meaning tables say *Pricing option* is "in no glossary", but `bss:term/pricing-option` exists (glossary line 191), so the Glossary cell should read "Business Support"; (2) the *Team pricing limit* entry (glossary line 192) still says "whether it applies to a proposed product is not recorded", while Financial Advisory 10 (`ontologies/business-support/domain-models/decisions-steward-survey.md`) records that it is applied as it would apply; the glossary wording is the knowledge steward's to bring into line. |

## Cross-team conflicts

None. The receiving side's own term edges (`documented_by` from `pt:subdomain/pricing-subscriptions` and `pt:subdomain/new-product-ontology-proposals`, and any Product Team terms) belong in the Product Team graph and are `pt-go-to-market`'s and `pt-product-evolution`'s to name; this answer changes no journey stage, capability owner or specification outcome.
