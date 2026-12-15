---
id: mgmt:catalog/capability/payment-dispute-handling
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/payment-dispute-handling]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Risk & Compliance, Disputes & claims; Decisions from review, "Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers?", "When does a card chargeback become a legal claim?", "How is a capability's degree of automation recorded?"; open question 7)
  - ontologies/management/domain-models/context-map.md (section 1, Revenue collection & billing operations to Disputes & claims, "Chargebacks the billing provider hands back"; Revenue collection & billing operations to Accounting & financial reporting, "Revenue by team"; section 3, Billing service provider; Customers; Product Teams)
  - ontologies/management/domain-models/journey-map.md (Handling a card chargeback, stages 1 to 3; Handling a chargeback handed back as a legal claim, stages 1 and 2)
  - ontologies/product-team/domain-models/journey-map.md (Referring a customer contract dispute, stage 2)
  - ontologies/management/knowledge-catalog/glossary.md (Claim; Standard billing service; Revenue by team)
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - mgmt:catalog/capability/billing-provider-management
  - mgmt:catalog/capability/refund-and-credit-issuance
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - pt:catalog/capability/customer-dispute-referral
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "map"; roles and journeys)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-034)
---

# Payment dispute handling

Handles card chargebacks and other payment disputes raised through the billing provider as routine, gathering the evidence from the Product Team concerned and recording the outcome, and hands a chargeback to Disputes & claims when the billing provider hands it back to Durion as a legal claim.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map places routine chargebacks here: Revenue collection & billing operations "handles card chargebacks as routine and hands one to Disputes & claims only if it becomes a legal claim", which is when the third-party billing provider hands the issue back to Durion (Decisions from review; [policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 4). The graph links it (`relates_to`) to:

- the Product Team concerned: "source of the facts of the customer's account and service". The evidence is supplied by a new evidence-supply step in Sales & customer contracts, drawn from the contract register (Go-to-Market 16), on the existing two-way row "Requests for chargeback evidence; the evidence back" (second open register, pt2-034; Open questions 2).
- Accounting & financial reporting (same domain): "recording of reversed revenue and dispute costs".
- Disputes & claims (Risk & Compliance domain): "destination of a chargeback once the billing provider hands it back as a legal claim", carried by the context-map row "Chargebacks the billing provider hands back".

The billing provider is an external party reached through an anti-corruption layer (context map, section 3, "Invoicing, card payments, sales tax"); the day-to-day relationship with it is [Billing provider management](billing-provider-management.md), in the same subdomain.

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: Financial controller (`mgmt:role/financial-controller`; recording of reversed revenue and dispute costs).
- In the journeys: the Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`) receives a handed-back chargeback; the Product Team's Customer success partner (`pt:role/customer-success-partner`) is named at the evidence stage of `mgmt:journey/card-chargeback`. Chargeback evidence is supplied from Sales & customer contracts (Go-to-Market 16) by the team's Account executive (`pt:role/account-executive`; The Board, R-38, third open register item pt3-078, 10 December 2026).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason given in the graph: routine chargebacks are evidence-gathering within set limits; a role holder approves large ones and any hand-over as a legal claim. The limits are not set (Open questions 3), so what counts as routine or large is open.

## Starts when

- The billing provider reports a chargeback or payment dispute (`mgmt:journey/card-chargeback`, trigger and stage 1).
- In `pt:journey/customer-dispute-referral`, stage 2 ("Separation of card chargebacks"): a customer disagreement turns out to be a card chargeback, which is not referred by the Product Team but stays here.
- The billing provider hands a chargeback or payment dispute back to Durion (`mgmt:journey/escalated-chargeback`, trigger; stages 1 and 2).

## Ends when

- For a routine chargeback: the response has gone through the billing provider and the outcome (won or accepted) is recorded and passed to Accounting & financial reporting to be put in the books (`mgmt:journey/card-chargeback`, stages 3 and 5; outcome "The chargeback is won, accepted or handed over as a legal claim, and the result is in the books").
- For a chargeback the provider hands back: it has been handed, with its evidence, to Disputes & claims (`mgmt:journey/escalated-chargeback`, stage 2).

## Exceptions

Settled by a map, a decision or a catalog entry:

- A chargeback the billing provider has not handed back is not a legal claim; it stays here and is not handed to Disputes & claims (Decisions from review; policy, point 4; `mgmt.declined.chargeback-not-handed-back` on the intake side).
- A chargeback the billing provider has handed back is a legal claim and is handled in Disputes & claims, not here (same decisions).
- A Product Team does not refer a card chargeback to Disputes & claims itself (`pt:catalog/contract/customer-dispute-referral`, guarantee 3).
- A chargeback is not a service credit or refund decided by a team: nothing is issued through [Refund and credit issuance](refund-and-credit-issuance.md) for it (that entry, Exceptions).
- Nothing in the books is changed here: reversed revenue and dispute costs are recorded in Accounting & financial reporting ([Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md); graph).
- The billing service's configuration is not changed here (domain map, Revenue collection & billing operations; [Billing provider management](billing-provider-management.md), Exceptions).

Not settled; each is an open question:

- What the "set limits" are, and what makes a chargeback large enough for a role holder's approval.
- The Product Team does not supply evidence, or not in time.
- The billing provider does not answer, or a response is late against the provider's or card scheme's deadline (no source in the RAG).
- What is passed to the books for a reversed payment and its costs (lost card chargebacks and their fees count in the product's profit and loss: P-09).
- Whether a lost chargeback affects the customer's service (non-payment stops service, domain map), and what the customer is told.

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft), point 4.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft).
- [Billing and collection through the standard billing service](../policies/billing-and-collection-through-the-standard-billing-service.md) (Management Team, draft).
- Context-map design rule: Product Teams are customers; asking a team for evidence is a service request, never an approval gate on the team.
- Business Support's security and privacy policy for billing data (graph): what it requires of evidence that names a customer is not recorded.
- Card-scheme rules and payment law: none stated; no source in the RAG.

## Used by

- `pt:journey/customer-dispute-referral`, stage 2, "Separation of card chargebacks".
- `mgmt:journey/card-chargeback`, stages 1 ("Receipt of the chargeback from the billing provider"), 2 ("Gathering of evidence from the Product Team") and 3 ("Response through the billing provider").
- `mgmt:journey/escalated-chargeback`, stages 1 ("Routine handling of the chargeback") and 2 ("Hand-over with evidence to Disputes & claims").

## Specification

[`../specifications/payment-dispute-handling.feature`](../specifications/payment-dispute-handling.feature)

## Contract

[`../contracts/payment-dispute-handling.md`](../contracts/payment-dispute-handling.md) (draft). Cross-domain: [`../contracts/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back.md`](../contracts/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back.md) (draft), written here because Revenue collection & billing operations owns what the row exposes.

## Personal data

A chargeback concerns a customer's card payment; the customer's identity and payment records are personal data where the customer is an individual. They are held in Revenue collection & billing operations (in the standard billing service) and named here by kind only. Evidence from the Product Team may name the customer or a contact person. What may be shared with the billing provider is open (`mgmt.undecided.customer-data-shared-with-billing-provider`).

## Evidence

No outside evidence is in the RAG for this capability. Nothing here states a card-scheme rule, a response deadline, or what US federal law, the law of the states involved (not listed) or Canadian law say about card disputes. See the run notes, evidence needed.

## Open questions

1. *Settled* (Go-to-Market 17): [Lawsuit and claim intake](lawsuit-and-claim-intake.md) in Disputes & claims records a handed-back chargeback as a claim on the hand-back alone; the Disputes and claims coordinator may only send the file back for correction. The journeys still name Escalated chargeback takeover, which is Risk & Compliance's to align.
2. *Settled* (Go-to-Market 16; FINAL-SET pt-057; second open register, pt2-034): the evidence comes from Sales & customer contracts' evidence-supply step (`hand-over-chargeback-evidence` of `pt:capability/customer-contract-register`), drawn from the contract register, and the request and the evidence travel on the existing two-way row "Requests for chargeback evidence; the evidence back" (Management context map, Product Teams to Revenue collection & billing operations; Product Team context map, Sales & customer contracts). *Answered* (The Board, R-38, 10 December 2026): the Account executive supplies it.
3. The "set limits" within which routine chargebacks are handled without a person, and what makes one "large".
4. Whether the hand-over to Disputes & claims needs a role holder's approval (the graph's mode reason says so) when the decision makes the hand-back itself the test.
5. What is passed to the books for a won or accepted chargeback (reversed revenue, dispute costs); that a lost chargeback and its fees count in the product's profit and loss is settled (P-09).
6. Whether the Product Team concerned is told the outcome, and through which link.
7. What a lost chargeback means for the customer's service and what the customer is told.
8. Response deadlines and what follows a late or missing response from the provider or the Product Team; no source in the RAG.
