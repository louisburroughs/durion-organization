# pt-go-to-market: round 5a findings

## Stewards

| Rule id | Steward role |
| --- | --- |
| pt:catalog/policy/launch-ready-means-minimum-lists-met | pt:role/product-marketer (owns Product launch coordination, which tracks both lists) |
| pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit | pt:role/pricing-steward |
| pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment | pt:role/pricing-steward |
| pt:catalog/policy/team-keeps-its-customer-contract-register | pt:role/account-executive |

## Findings

| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit | 5 | `ontologies/product-team/domain-models/decisions-steward-survey.md`, open register 3 row P-31 (mgmt3-075): the pricing limit's form is "discount up to 20% off published price; credit or refund up to one month's fees", with an upper dollar cap set by The Board at the first operating budget. | Proposal. "What this entry does not say", first bullet. Old: "What the limit measures (a floor, a ceiling, a discount, a margin) or its value. Neither is defined (Product Team domain map, open question 1)." New: "The limit's dollar cap. The form is decided (P-31, mgmt3-075: a discount off the published price; a credit or refund measured in months of fees); the upper dollar cap waits for the first operating budget." |
| pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit | 5 | Same file, rows P-63 (pt3-067: "A discount counts as price against the pricing limit; a non-price term against the signature limit") and P-41 (pt4-083: contracts are routed by terms, not value). | Proposal. Remove the bullet "Whether a discount or non-standard term agreed with one customer counts against the limit." Add under Statement point 4. Old: "4. **One limit.** Service credits and refunds fall under the same team pricing limit; no separate limit exists for them." New: "4. **One limit.** Discounts agreed with a customer, service credits and refunds fall under the same team pricing limit; no separate limit exists for them (P-63). A non-price term is checked against the published standard terms, not against this limit (P-41)." |
| pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit | 2 | Statement point 4 governs credits and refunds; product-team domain map, Customer success & accounts ("deciding service credits and refunds within the team pricing limit"); survey row Q-089, Q-093. | Proposal. Add `pt:capability/service-credit-and-refund-decisions` to `graph_nodes`, and `pt:capability/customer-terms-negotiation` if the P-63 wording above is adopted. Needs agreement from `pt-customer-experience` (it owns the credit and refund capability). |

No other findings: I consent to the rest.
