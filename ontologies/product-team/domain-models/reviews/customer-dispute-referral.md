---
id: pt:domain-model/review/customer-dispute-referral
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Referring a customer contract dispute

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/customer-dispute-referral` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Which Disputes & claims capability receives a chargeback the billing provider hands back: Escalated chargeback takeover (journeys) or Lawsuit and claim intake (its contract lists the hand-back among its inputs)? | a capability's owner of the receiving end, and the stages of mgmt:journey/escalated-chargeback and pt:journey/customer-dispute-referral stage 2 |
| `mgmt-finance-investor-relations-1` | Does a hand-over to Disputes & claims need a role holder's approval before effect (graph mode reason: 'a role holder approves ... any hand-over as a legal claim'), when the recorded decision makes the provider's hand-back itself the test? | the outcome of the specification scenario 'A chargeback handed back by the billing provider goes to Disputes & claims as a legal claim' and the capability's mode for that step |
| `mgmt-risk-compliance-1` | Is a chargeback taken over in Disputes & claims recorded as a claim through Lawsuit and claim intake (which already lists a handed-back chargeback among its inputs and is required by Dispute settlement and resolution), or does Escalated chargeback takeover make the claim record itself? | The outcome of the scenario 'A chargeback the billing provider hands back is taken over as a legal claim', and whether lawsuit-and-claim-intake belongs in stage 2 of pt:journey/customer-dispute-referral and of mgmt:journey/escalated-chargeback |
| `mgmt-risk-compliance-1` | What does it mean when the Disputes and claims coordinator does not accept a takeover, given the decision that a chargeback handed back by the billing provider is a legal claim: only a claim file sent back for correction, or a refusal that returns it to Revenue collection & billing operations? | The outcome of a declined takeover (a specification scenario not written for this reason) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:team | A request for the facts of the customer's account and service for a chargeback, and the evidence back; neither the Management nor the Product Team context map has a row. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:team | The outcome of a chargeback on the team's customer (whether the team is told). |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/revenue-collection-billing-operations | Acknowledgement of a handed-back chargeback, a request for more evidence, or the claim's outcome; the row runs one way. |
| `mgmt-risk-compliance-1` | pt:subdomain/customer-success-accounts | mgmt:subdomain/disputes-claims | The history of the customer's account for a taken-over chargeback (graph relates_to) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | pt:subdomain/customer-success-accounts | The taken-over claim, for the continuation or ending of the customer relationship (graph relates_to; mgmt:journey/escalated-chargeback outcome) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/accounting-financial-reporting | The reversed revenue and the costs of the claim (graph relates_to) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Card-network chargeback rules: reason codes, response deadlines, evidence and representment, as they bind a merchant using a billing provider. | Card-scheme rules (contractual, not a jurisdiction); applied in the US and Canada | PCI Security Standards Council does not cover this; the card networks' published rules (not on the allow-list; candidate) or the billing provider's documentation (docs.stripe.com is on the list, but no vendor may be named in the files) |
| `mgmt-finance-investor-relations-1` | Consumer rights to dispute a card charge and the merchant's obligations when a cardholder disputes (for example billing-error rules for credit cards). | US federal (and states involved, not listed); then Canada | Federal regulator or statute (Consumer Financial Protection Bureau, Regulation Z; not on the allow-list; candidate); Government of Canada (www.canada.ca) |
| `mgmt-risk-compliance-1` | Whether consumer credit law or regulation bears on a card chargeback once the billing provider hands it back as a claim (for example on the cardholder's dispute rights and timing) | US federal; the US states involved (not listed) | Statute and regulation (US Code, CFR) and regulator guidance |
| `mgmt-risk-compliance-1` | Whether card network rules bind Durion's handling of a handed-back chargeback | Contractual, through the billing provider; applies in the US and Canada | The billing provider's agreement and the card network rules it passes on |
| `mgmt-risk-compliance-1` | Whether provincial consumer protection law gives cardholders chargeback rights that bear on a handed-back chargeback | Canada (provinces, not listed) | Provincial consumer protection statutes |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:catalog/contract/lawsuit-and-claim-intake lists 'a chargeback the billing provider has handed back' among its inputs from Revenue collection & billing operations, while mgmt:journey/escalated-chargeback and mgmt:journey/card-chargeback route it to mgmt:capability/escalated-chargeback-takeover (both Management, Disputes & claims; within one team, put to the steward above). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | The set limits for routine chargebacks and what makes one large. | ontologies/management/domain-models/domain-map.md (Finance & Investor Relations open questions) |
| `mgmt-finance-investor-relations-1` | Who in a Product Team supplies chargeback evidence (role question). | ontologies/management/domain-models/domain-map.md (open question 7) |
| `mgmt-finance-investor-relations-1` | What is passed to the books for a won or accepted chargeback, and whether it reduces the team's revenue. | ontologies/management/domain-models/domain-map.md (Finance & Investor Relations open questions) |
| `mgmt-finance-investor-relations-1` | What a lost chargeback means for the customer's service and what the customer is told. | ontologies/management/domain-models/domain-map.md (Finance & Investor Relations open questions) |
| `mgmt-finance-investor-relations-1` | How a secondary mode (AI-led and human-approved) is written in a tool design for an AI-autonomous capability. | ontologies/technical/domain-models/domain-map.md (open questions; Technical Team's tool-design method) |
| `mgmt-risk-compliance-1` | What the hand-over from Revenue collection & billing operations must hold (evidence and history), and who in a Product Team supplies chargeback evidence (existing role question) | ontologies/management/domain-models/domain-map.md (open question 7, roles; Risk & Compliance open questions) |
| `mgmt-risk-compliance-1` | When Disputes & claims requests a legal hold for a taken-over chargeback; stage 4 of the PT journey covers holds on the team's records for referred disputes | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |
| `mgmt-risk-compliance-1` | The graph edge to Regulatory & compliance advisory says 'advice on whether and how the payment dispute stands as a legal claim'; by decision, a handed-back chargeback is a legal claim, so 'whether' may read as reopening that decision. Wording only. | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |
| `mgmt-risk-compliance-1` | No governed_by edge from mgmt:capability/escalated-chargeback-takeover to mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims (already reported in the lawsuit-defence review notes) | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |
| `mgmt-risk-compliance-1` | Whether the claim may identify the cardholder or the customer's people, and what may be kept; needs a requirement from bss-data-management-security | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
