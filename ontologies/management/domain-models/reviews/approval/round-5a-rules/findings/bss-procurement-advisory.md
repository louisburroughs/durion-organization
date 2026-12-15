# bss-procurement-advisory: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| bss:catalog/policy/procurement-advice-is-advisory | bss:role/sourcing-advisor |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| bss:catalog/policy/procurement-advice-is-advisory | 2 | The statement covers all of Procurement Advisory's advice: "places no order, pays nothing, chooses no vendor for the team and is never a routine approval of a purchase". The Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`) puts these advisory capabilities `part_of` `bss:subdomain/sourcing-purchasing` or `bss:subdomain/vendor-management`, but `graph_nodes` lists only `budget-and-limit-guidance`. | Proposal: add these to `graph_nodes`: `bss:capability/sourcing-options-advice`, `bss:capability/quote-comparison`, `bss:capability/purchase-requirements-definition`, `bss:capability/vendor-selection-guidance`, `bss:capability/vendor-performance-review-guidance`, `bss:capability/renewal-and-exit-advice`, `bss:capability/vendor-security-requirements-guidance`, `bss:capability/vendor-dependency-advice`. Keep `bss:domain/procurement-vendors` and `bss:capability/budget-and-limit-guidance`. Leave these out: capabilities that are only secondarily `part_of` these subdomains and belong to other domains (`expense-advice`, `contract-drafting`, `recruiting-partner-search`, `recruiting-partner-performance-review`, `training-provider-review`), and `bss:capability/vendor-security-requirements`, which states requirements a vendor must meet and is not advice. |
| bss:catalog/policy/procurement-advice-is-advisory | 5 | Management `decisions-steward-survey.md`, rows C-15 (add `mgmt:capability/above-limit-purchase-decision` in Governance), Q-024 (a purchase above the team's limit is paid only with the Management Team's recorded decision), D-06 and D-07 (the `above-limit-purchase` branch in `pt:journey/product-purchase-to-payment`). Business Support `decisions-steward-survey.md`, rows P-05 and bss5-049. | Proposal: remove open question 1. Old: "What follows when a team's planned purchase is above the outside-buying limit is not recorded. The domain map records it for contract signature only ("above the limits, Management Team signature")." New, under "What it does not change": "A purchase above the outside-buying limit takes the above-limit route: the Management Team decides it in Governance (`mgmt:capability/above-limit-purchase-decision`; Management decisions C-15, Q-024, D-06 and D-07), and the advice says that the purchase is above the limit." Which Governance role decides stays open (Management open question 13). |

No other findings: I consent to the rest.
