# Round 6 apply notes: pt-customer-experience-a

done: pt:catalog/contract/account-expansion, 14 marked proposed, 0 changes
done: pt:catalog/contract/account-health-monitoring, 14 marked proposed, 1 changes
done: pt:catalog/contract/customer-account-reviews, 20 marked proposed, 1 changes
done: pt:catalog/contract/customer-breach-notice-delivery, 1 marked proposed, 1 changes
done: pt:catalog/contract/customer-discovery-research, 10 marked proposed, 2 changes
done: pt:catalog/contract/customer-experience-design, 4 marked proposed, 2 changes
done: pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs, 2 marked proposed, 7 changes
done: pt:catalog/contract/customer-need-synthesis, 14 marked proposed, 0 changes
done: pt:catalog/contract/customer-off-boarding, 15 marked proposed, 7 changes (precondition 4 marked whole: a:84 says it is decided for a retirement, which precondition 6 already states)
done: pt:catalog/contract/customer-onboarding, 15 marked proposed, 4 changes (not changed, no row: Outputs row 8 still cites `pt:journey/account-expansion`, stage 5, for training, which is now stage 6 by pt-079)
done: pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment, 7 marked proposed, 5 changes (Owner text from a:99, open question 1 text from pt-product-development-b:187; P-53 is in open register 4 BOARD-ANSWERS)
done: pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work, 4 marked proposed, 6 changes (Shared meaning row "Integration request" marked *Proposed.*: a:124 says the name stays proposed)
done: pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund, 6 marked proposed, 4 changes (a:126 narrowed by mgmt-strategy-governance-d:153: what the request carries is agreed; only the operation id and the personal-data cell are marked)
done: pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided, 4 marked proposed, 4 changes (Finance & Investor Relations 7 added to sources with the settled open question 4, mgmt-finance-investor-relations-c:233)
done: pt:catalog/contract/customer-support-to-sre-reported-incidents, 8 marked proposed, 2 changes
done: pt:catalog/contract/customer-training-delivery, 14 marked proposed, 9 changes

## Error codes

- Retire `pt.undecided.training-route-to-customers` from the Product Team `contracts/errors.md` if no other contract uses it: its row was removed from `customer-training-delivery` because the row "Customers ⇄ Customer onboarding & education: training arranged with and delivered to customers" is drawn (open register 3, pt3-046 code 90; source row pt-customer-experience-a:166). The tool design `ontologies/product-team/tools/operations/customer-training-delivery.yaml` still names the code; `validate_tools.py` may then fail until it is removed there too.

## Other teams' or other agents' files

- `pt:catalog/contract/customer-environment-and-data-migration` (pt-product-development's): its open question 6 should drop its ownership half, since the providing side stewards `customer-onboarding-education-to-devops-data-migration-and-environment` (The Board, round 6; source row pt-product-development-b:187).

## Not changed, no row

- `customer-onboarding`, Outputs row "The training need", still cites `pt:journey/account-expansion`, stage 5; training is stage 6 since pt-079. No findings row covers it; for the steward.
- `customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`, open question 1: accurate, no change (pt-product-evolution-b:213); the contract for the row "The roadmap outcome" is `pt-product-evolution`'s to write.

## Glossary

- `customer-success-accounts-to-governance-above-limit-credit-or-refund`, Shared meaning "Recorded exception": in no glossary; the contract proposes it for the Management glossary (pt-customer-experience-a:129). Marked *Proposed.* in the contract; no glossary change made.
