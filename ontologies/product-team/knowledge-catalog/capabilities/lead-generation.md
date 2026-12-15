---
id: pt:catalog/capability/lead-generation
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/lead-generation]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/opportunity-management
---

# Lead generation

Turns prospect interest into leads and hands them to sales. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Marketing subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The leads go to Sales & customer contracts, in the same domain, which shares one model with it ("Customer, lead, plan, price", context map, section 2).

## Roles

- Accountable: Product marketer (`pt:role/product-marketer`).
- Contributing: Account executive (`pt:role/account-executive`): "Intake of the leads into sales".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: capturing, scoring and handing over leads is high-volume and low-risk per case; a role reviews lead quality afterwards. The scoring the reason names is not described anywhere (open question 1).

## Starts when

A prospect shows interest through marketing (context map, section 3: "Prospects | Marketing | interest, leads | Two-way"). In *Winning a customer* the trigger also names a referral and a self-service sign-up; whether those arrive here is open (open question 3).

## Ends when

The lead is handed to Sales & customer contracts (context map, section 1: "Marketing | Sales & customer contracts | leads | Marketing creates demand for sales"), where [Opportunity management](opportunity-management.md) qualifies it.

## Exceptions

Settled by a recorded entry:

- A lead is not a qualified sales opportunity. Qualifying sits in [Opportunity management](opportunity-management.md) and is the Account executive's; lead generation qualifies nothing, agrees no terms and binds nobody.

Not settled; each is an open question:

- What makes captured interest a lead, and how a lead is scored.
- What may be kept about a prospect or its contact person, and how a prospect may be contacted.
- A prospect who asks not to be contacted, or withdraws interest.

## Rules it depends on

- Context map, sections 1 and 3: the rows "leads" and "interest, leads". Recorded links, not catalog rules.
- [Privacy requirements are published once for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft). No privacy requirement for marketing is recorded as published to this subdomain (open question 2).
- No law on contacting prospects is stated here: none is in the RAG (open question 2).

## Used by

- `pt:journey/lead-to-signed-contract` (*Winning a customer*), stage 1, "Capture and qualification of the lead".
- Product Team journey map: the marketing campaign journey (stage 5, "Campaign delivery and capture of leads") and the launch journey (stage 5, "Market launch").

## Specification

[`../specifications/lead-generation.feature`](../specifications/lead-generation.feature)

## Contract

[`../contracts/lead-generation.md`](../contracts/lead-generation.md) (draft)

## Open questions

1. What makes captured interest a lead, and the rules by which an AI agent scores one, are not recorded. Until they are, the contract promises capture and hand-over only, not a score.
2. A lead names a prospect and often a contact person. What may be kept and how a prospect may be contacted (US federal law and the states involved, which are not listed; then Canada) is not in the RAG, and no privacy requirement for marketing is published to this subdomain. Evidence needed; no rule is stated.
3. Whether a referral or a self-service sign-up becomes a lead here or reaches Sales & customer contracts directly (the same question as Opportunity management's open question 3).
4. What the Product marketer's review of lead quality afterwards tests, and what follows when it finds a fault.
5. Whether every lead is handed over, or only leads above a score.
