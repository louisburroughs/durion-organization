---
id: pt:catalog/capability/customer-contract-register
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-contract-register]
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Decisions from review)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/contract/above-limit-contract-signature
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-057)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-023)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-034)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
---

# Customer contract register

Keeps the register of the team's signed customer contracts, what each one obliges the team to do and the service levels promised to each customer. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team, by decision: the record of promised service levels is kept there "as part of the contract register", and SRE and Pricing & subscriptions read from it ([policy](../policies/team-keeps-its-customer-contract-register.md)). (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: Customer success partner (`pt:role/customer-success-partner`): "Renewal and expansion entries in the register". Retirement coordinator (`pt:role/retirement-coordinator`): "Ending of signed contracts on product retirement".
- Readers named by the graph's edges to subdomains: SRE (to track reliability against the promised service levels), Pricing & subscriptions (when designing plans), Customer success & accounts (renewals and account reviews). By decision, Customer support also reads the promised service levels, to design its support service against them (steward survey, Customer Experience 6). Contract support (Business Support Team) drafts the contracts and advises on their obligations; Records management & retention (Business Support Team) sets the retention and legal-hold rules the team carries out on its contract records.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI extracts obligations and service levels from signed contracts; a role confirms each entry because the team is held to it.

## Starts when

A customer contract has been signed, under the delegated authority or by the Management Team. In `bss:journey/contract-request-to-signature` it is stage 8, "Filing of the signed contract". It also starts when a signed amendment or renewal changes the terms, and when a contract ends (journey map).

## Ends when

The signed contract is in the register with what it obliges the team to do and the service levels promised to the customer, in an entry the Account executive has confirmed; those who read the register can rely on it. The journey's outcome: "the signed copy is in the register that holds it".

## Exceptions

Settled by a recorded rule or decision:

- **Chargeback evidence.** At stage 2 of `mgmt:journey/card-chargeback`, evidence is supplied by an evidence-supply step in Sales & customer contracts, drawn from this register; Customer dispute referral still never refers a chargeback (steward survey, Go-to-Market 16). It stays the operation `hand-over-chargeback-evidence` of this capability, with no new capability, and stage 2 of `mgmt:journey/card-chargeback` keeps its use of this capability; stage 2 still names the hand-over to Revenue collection & billing operations (open register pt-057, Board choice B). The Account executive (`pt:role/account-executive`) supplies the evidence (third open register R-38, pt3-078, The Board, 10 December 2026; earlier parked as pt-058). The request and the evidence travel on the existing two-way row Sales & customer contracts to the Management Team, "Requests for chargeback evidence; the evidence back"; no new row is drawn (open register 2 pt2-034).

- **Notice contact for a breach notice.** An approved breach notice is delivered in writing to each affected customer's notice contact as recorded in this register, which Customer success & accounts reads (open register 2 pt2-019; `pt:capability/customer-breach-notice-delivery`). What an entry holds otherwise stays open (open question 1).

- **Signature record of a within-limit signing.** The register keeps the signed contract and the fact that it was signed and under which authority; the signature record itself (who signed, when, under which entry of the signing authority register and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing` (open register 2 bss2-027).

- **Customer non-renewal.** A customer non-renewal is recorded here and goes to off-boarding (Customer success & accounts). The team's own choice not to renew needs its consensus; a renewal not agreed or not signed comes back from Renewal management as a non-renewal; an automatic renewal passes without a decision. A written notice is drafted and signed only where the contract requires one (steward survey, Legal 9 and 10).

- A contract that is not signed is not entered: a draft, agreed terms and a contract returned with reasons bind nobody ([contract signature rule](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md); [Above-limit contract signature contract](../../../management/knowledge-catalog/contracts/above-limit-contract-signature.md), guarantee 4).
- An extracted entry that the Account executive has not confirmed is not the register's entry (graph mode reason; candidate).
- Disposal of a contract record under a legal hold is suspended; the team, as holder, carries the hold out ([retention and legal-hold rule](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).
- The signature moves no ownership: what Durion owes the customer stays with the Product Team whoever signed ([Management policy](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md), point 5).

Not settled; each is an open question:

- A self-service customer who accepted standard terms with no signed document.
- A signed partner contract: no register is named for it.
- How long a contract record is kept after the contract ends.

## Rules it depends on

- [The team keeps its own customer contract register, with the service levels promised to each customer](../policies/team-keeps-its-customer-contract-register.md) (Product Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Contracts above a delegated signature limit are signed in Governance](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft), point 5.
- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).

## Used by

- `bss:journey/contract-request-to-signature`, stage 8, "Filing of the signed contract".
- `mgmt:journey/card-chargeback`, stage 2, "Gathering of evidence from the Product Team" (Go-to-Market 16; not yet in the graph).
- Product Team journey map, among others: *Winning a customer* (stage 6); *Self-service sign-up to an active subscription* (stage 4); *Amending a customer contract for renewal or expansion* (stage 4); *Getting an above-limit contract signed* (stage 4); reading of the promised service levels by SRE and by plan design; checks against the contract for service credits, disputes, support cases, account reviews, off-boarding, product transfer and product retirement.

## Specification

[`../specifications/customer-contract-register.feature`](../specifications/customer-contract-register.feature)

## Contract

[`../contracts/customer-contract-register.md`](../contracts/customer-contract-register.md) (draft)

## Open questions

1. What a register entry holds and what a "promised service level" consists of. Neither is defined; no state model for a contract (signed, amended, ended) was written.
2. How the signed contract reaches the register: from the delegated signatory, from Governance or from Contract support. (Settled in part, open register 2 bss2-027: the signature record of a within-limit signing stays with Contract support; the register keeps the contract and the fact and authority of signing.) The Management contract leaves "where a signed contract is registered" open, and Corporate records keeping (Management Team) shares the journey's stage 8; whether a signed customer contract is also kept in the corporation's records is not stated.
3. A self-service customer: *Self-service sign-up*, stage 4, records "the customer and accepted terms" here, with a gap on how acceptance of standard terms is captured.
4. Signed partner contracts have no register (journey gap, stage 8). Whether this register holds them is not decided.
5. No retention period is written for contract records, and no context-map row carries the retention schedule or a legal-hold notice to Sales & customer contracts.
6. The register names customers, and a signed contract shows who signed. No privacy requirement for it is published to this subdomain. What US federal and state law, and Canadian law, require for keeping contract records is not in the RAG (the states are not listed).
7. Readers outside Go-to-Market with no context-map row: Customer success & accounts for renewals and account reviews (it has a row only for customers' notice contacts, open register 2 pt2-019), Product succession & continuity, and Business Support's Contract support when it advises on obligations. The rows to SRE, to Pricing & subscriptions and to Customer support exist; the row to Customer support, for the promised service levels (Customer Experience 6), is agreed by Go-to-Market (open register 2 pt2-023).
8. Whether confirming an entry is ever the team's consensus (for example where the entry records an obligation the whole team must meet).
