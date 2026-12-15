---
id: pt:catalog/capability/opportunity-management
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/opportunity-management]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-134, confirmed by The Board on 10 December 2026)
---

# Opportunity management

Qualifies leads and works each sales opportunity through to a won or lost outcome. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Leads come from Marketing, in the same domain, which shares one model with it ("Customer, lead, plan, price", context map, section 2).

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: none recorded in the graph. In the journey *Winning a customer*, stage 1, the Product marketer (`pt:role/product-marketer`) hands the leads over through Lead generation.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with AI-autonomous as a secondary mode. Provider: in-house. Reason given in the graph: negotiated sales rest on trust between people; AI qualifies leads and handles self-service opportunities within set rules. The "set rules" are not recorded anywhere (open question 2).

## Starts when

A lead is handed over from Marketing (context map, section 1: "Marketing | Sales & customer contracts | leads"; graph: Marketing is the "source of the leads").

## Ends when

The opportunity has a recorded outcome, won or lost (graph description). In `bss:journey/contract-request-to-signature` its part is stage 1: a customer opportunity reaches the contract stage and the team asks for a contract for the deal ("Comes from: Go-to-Market: a customer opportunity reaching the contract stage").

## Exceptions

Settled by a recorded rule:

- An opportunity agrees no terms and signs nothing. Terms are agreed in [Customer terms negotiation](customer-terms-negotiation.md); a contract is signed only under delegated authority within the limits or by the Management Team above them ([contract signature rule](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md), Business Support Team).
- The deal stays the team's: asking Business Support for a draft hands over the deal facts, not the decision ([cross-domain contract](../../../business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md), Permitted interactions).
- A prospect for whom Compliance returns a blocked trade-screening result: the result binds and the opportunity is closed. A pending match does not stop the opportunity moving to negotiation ([Customer screening referral](customer-screening-referral.md); steward survey, Go-to-Market 2).
- A customer whose subscription cannot be activated after signature is still won: the order stays taken and not active, and Customer success & accounts is told (steward survey, Go-to-Market 3).
- An expansion opportunity ends on signature and subscription change, or on failure; pursuing one that commits capacity needs the team's consensus (Go-to-Market 15).
- A new-customer opportunity is won at signature: when the customer contract is signed (within the delegated limit through Contract signature routing, or above it by the Management Team) and recorded in the [customer contract register](customer-contract-register.md). Until the register holds the signed contract it is not closed as won (`pt.not-found.customer-contract-not-in-register`). Second open register, Q-134, confirmed by The Board on 10 December 2026.

Not settled; each is an open question:

- What makes a lead qualified, and what an AI agent may decide alone for a self-service opportunity.
- A prospect who withdraws.

## Rules it depends on

- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft): an opportunity binds nobody.
- Context map, section 1: "Marketing | Sales & customer contracts | leads" and "Sales & customer contracts | Customer success & accounts | new accounts". Recorded links, not catalog rules.
- No rule on how a prospect's personal data is handled in sales is recorded (open question 4).

## Used by

- `bss:journey/contract-request-to-signature`, stage 1, "Intake of the contract request".
- `pt:journey` *Winning a customer*, stage 1, "Capture and qualification of the lead" (Product Team journey map).

## Specification

[`../specifications/opportunity-management.feature`](../specifications/opportunity-management.feature)

## Contract

[`../contracts/opportunity-management.md`](../contracts/opportunity-management.md) (draft)

## Open questions

1. Settled (second open register, Q-134): a new-customer opportunity is won when the customer contract is signed and recorded in the customer contract register, not when terms are agreed; an active subscription is not part of it (Go-to-Market 3).
2. The "set rules" within which AI qualifies leads and handles self-service opportunities are not recorded. Until they are, no scenario lets an AI agent qualify or close an opportunity alone.
3. Whether a lead can reach Sales & customer contracts other than from Marketing (the journey's trigger names a referral and self-service sign-up as well).
4. A lead names a prospect and often a contact person. No privacy requirement for sales is published to this subdomain: the only privacy row into the Product Team lands in Knowledge acquisition & practitioner research. What US federal and state law, and Canadian law, require for contacting prospects and keeping their details is not in the RAG (evidence needed; the states are not listed).
5. Whether every customer contract must be requested from Business Support. The domain map says "Business Support drafts contracts"; the drafting contract says nothing obliges a team to ask.
6. Settled (steward survey, Go-to-Market 2): trade screening need not be complete before an opportunity moves to negotiation; a clear result is a condition of signing and of activation, and a blocked result closes the opportunity. `bss:journey/contract-request-to-signature` still has no screening stage for the customer.
