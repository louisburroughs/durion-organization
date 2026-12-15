# pt-customer-experience: round 4b findings

Proposals only. Kind 3 rows rest on the `owned_by` edges in the four `graph.yaml` files: a stage that uses a capability should name the role accountable for it.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| pt:journey/customer-complaint-resolution | 2 | 3 | `pt:capability/customer-contract-register` owned_by `pt:role/account-executive` (product-team graph.yaml) | Add role `pt:role/account-executive`. |
| pt:journey/incident-customer-communication | 6 | 3 | `pt:capability/customer-contract-register` owned_by `pt:role/account-executive` | Add role `pt:role/account-executive`. |
| pt:journey/service-credit-or-refund | 2 | 3 | `pt:capability/customer-contract-register` owned_by `pt:role/account-executive` | Add role `pt:role/account-executive`. |
| pt:journey/service-credit-or-refund | 4 | 3 | `mgmt:capability/above-limit-price-decision` owned_by `mgmt:role/chief-executive-officer` (management graph.yaml); the stage's gap text already names the CEO for the branch (R-31, pt4-057) | On branch `above-limit-credit-or-refund` (the stage variant), add role `mgmt:role/chief-executive-officer`, unless the variant already names it. |
| pt:journey/stopped-service-enquiry | 1 | 3 | `pt:capability/payment-terms-and-service-suspension` owned_by `pt:role/pricing-steward` | Add role `pt:role/pricing-steward`. |
| pt:journey/stopped-service-enquiry | 3 | 6 | `ontologies/management/domain-models/decisions-steward-survey.md`, row "Finance & Investor Relations 6" (a subscription stopped past a set period ends and Customer success & accounts carries out off-boarding); `ontologies/product-team/domain-models/decisions-steward-survey.md`, rows pt5-063 and X14 (central billing ends it and sends "The end of a long-stopped subscription" to Customer success & accounts) | The second half of the gap is settled. Old: "Whether customer success acts on a stopped account, and how a long-stopped account ends (off-boarding or otherwise), is not decided." New: "Whether customer success acts on a stopped account before central billing ends it is not decided." |
| pt:journey/customer-renewal | 1 | 3 | `pt:capability/customer-contract-register` owned_by `pt:role/account-executive` | Add role `pt:role/account-executive`. |
| pt:journey/customer-off-boarding | 1 | 3 | `pt:capability/customer-contract-register` owned_by `pt:role/account-executive` | Add role `pt:role/account-executive`. |
| pt:journey/customer-off-boarding | 2 | 3 | `bss:capability/off-boarding-process-development` owned_by `bss:role/contract-counsel` (business-support graph.yaml) | Add role `bss:role/contract-counsel`. |
| pt:journey/help-content-update | 1 | 3 | `pt:capability/release-planning-and-rollback` owned_by `pt:role/delivery-engineer` | Add role `pt:role/delivery-engineer`. |
| pt:journey/help-content-update | 4 | 3 | `tech:capability/accessibility-practice-guidance` owned_by `tech:role/design-system-steward` (technical graph.yaml) | Add role `tech:role/design-system-steward`. |
| pt:journey/support-service-review | 3 | 3 | `pt:capability/on-call-and-operating-procedures` owned_by `pt:role/site-reliability-engineer` | Add role `pt:role/site-reliability-engineer`. |
| pt:journey/customer-experience-design | 1 | 3 | `pt:capability/support-performance-measurement` owned_by `pt:role/support-specialist` | Add role `pt:role/support-specialist`. |
| pt:journey/wrong-answer-correction | 5 | 3 | `pt:capability/incident-intake-and-reporting` owned_by `pt:role/support-specialist` | Add role `pt:role/support-specialist`. |

Notes for the team consent round (not flags):

- `pt:journey/customer-complaint-resolution` stage 3, `pt:journey/customer-discovery-research` stage 2, `pt:journey/customer-training-programme` stage 4 and `pt:journey/wrong-answer-correction` stage 2: I found no recorded decision that settles these gaps, so they stay open. pt5-058 gives discovery participants their own consent record (`customer-discovery-research/record-new-use-consent`), but it does not name a capability for privacy safeguards in customer research.
- `pt:journey/service-credit-or-refund` stage 4: the dollar cap of the team pricing limit is still open (P-03, K-18). The gap stays.

No other findings: I consent to the rest.
