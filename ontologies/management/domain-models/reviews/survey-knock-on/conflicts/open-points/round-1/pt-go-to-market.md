---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/round-1/pt-go-to-market
status: draft
owner: pt-go-to-market
---

# Round 1: pt-go-to-market

## P3 (conflict 15): is there a cap on an unattended first fee?

**Answer.** No separate cap. The approved offering already bounds the first fee: the offering's price and plan are set within the Management Team's team pricing limit (Governance sets it, Business Support publishes it in the service catalog), so a first fee the customer starts cannot exceed what the offering and that limit allow. A cap on amounts stays optional, and none is set now; if one is wanted later, it is the team pricing limit read as a ceiling on the offering, not a new rule.

**Basis.**
- Product Team domain map, `ontologies/product-team/domain-models/domain-map.md`: "Pricing & subscriptions" (prices and plans within the Management Team's pricing limits) and the decision that credits and refunds fall under the one team pricing limit, with no separate limit (line 125).
- Conflict 15 section of `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/round-1-collated.md` (agreed wording: cap optional, no figure) and my round 1 and round 2 positions (a cap or a person confirming exceptions is acceptable; a person confirming every first fee is not).
- What I applied: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/apply/pt-go-to-market.md` (exception stated in `billing-service-configuration` and `subscription-order-handling`, cap optional, open question 7 added).
- The limits for pricing are not yet defined (CLAUDE.md, Known gaps), so no figure exists to cite.

**Proposal.** Labelled invention, inside my domain only. (1) Treat the optional cap as a property of the approved offering: when the Product Team approves the offering (price, plan, self-service first fee) it states the largest first fee the offering can produce, which must be at or under the team pricing limit. (2) A start that would exceed it is not charged unattended and goes to a person to confirm. (3) The figure is policy content set by the owner of the team pricing limit (Governance, per the related-agents list), not by this agent or the billing notes. Adopting this needs a decision that the team pricing limit may be applied to a first fee, and needs agreement from `mgmt-strategy-governance` (sets the limit) and `bss-service-management` (publishes it).

**What I could not accept.** A person confirming every first fee, which would defeat the customer-started self-service flow. A figure invented in a catalog entry or a specification.

**Changes in my domain if adopted.** If no cap: none beyond open question 7 in `billing-service-configuration`, marked answered. If the proposal is adopted: one sentence in `billing-service-configuration` (offering states its largest first fee, within the team pricing limit), one scenario in its specification for a start above that limit going to a person, and a note in `subscription-order-handling`. No domain-map change.

**Cross-team conflicts.** None found against `mgmt-finance-investor-relations`, `mgmt-shared-operations` or `bss-financial-advisory` (all said no cap is needed; F&IR could accept one). Open: the team pricing limit is not yet defined by Governance, so the ceiling reading has nothing to point at yet. This would change a specification's outcome only if the proposal is adopted; otherwise park it in the Product Team domain map's open questions.
