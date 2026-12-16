---
id: mgmt:catalog/contract/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/revenue-collection-billing-operations
  to: mgmt:subdomain/disputes-claims
  carries: "Chargebacks the billing provider hands back"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/revenue-collection-billing-operations
  - mgmt:subdomain/disputes-claims
  - mgmt:capability/payment-dispute-handling
  - mgmt:capability/escalated-chargeback-takeover
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Revenue collection & billing operations to Disputes & claims)
  - ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations; Disputes & claims; Decisions from review, "Where do card chargebacks end and disputes begin ...?", "When does a card chargeback become a legal claim?")
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/capability/payment-dispute-handling
  - mgmt:catalog/contract/payment-dispute-handling
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/escalated-chargeback-takeover
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles, accepted in approval rounds 3 and 4a)
---

# Chargebacks the billing provider hands back: cross-domain contract

Revenue collection & billing operations passes to Disputes & claims a card chargeback or payment dispute that the third-party billing provider has handed back to Durion, with the evidence gathered for it, because from that moment it is a legal claim. It promises nothing about how Disputes & claims then handles the claim.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Revenue collection & billing operations | Disputes & claims | Chargebacks the billing provider hands back | A chargeback handed back becomes a legal claim |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. The two subdomains are in different domains (Finance & Investor Relations; Risk & Compliance), so only this agreed message crosses.

## Owner

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of the chargeback and its evidence as handled to the hand-back. Disputes & claims (Risk & Compliance domain) is its customer on this link and owns the claim from then on. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/payment-dispute-handling`. Receiving capability: `mgmt:capability/escalated-chargeback-takeover` (Disputes & claims; per `mgmt:journey/escalated-chargeback` and `mgmt:journey/card-chargeback`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The chargeback handed back | Which chargeback or payment dispute, on which payment and for which Product Team's product, and that the billing provider has handed it back to Durion | yes, where the customer is an individual; held in Revenue collection & billing operations | When the billing provider hands it back (payment dispute handling contract, precondition 3) |
| The evidence gathered for it | The facts of the customer's account and service supplied by the Product Team, and the response made through the provider | yes, may name the customer or a contact | With the chargeback, as far as gathered (guarantee 2 of the same contract) |

A chargeback the billing provider has not handed back is never exposed on this link (payment dispute handling contract, guarantee 1; policy, point 4).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing from Disputes & claims | The row runs one way | no | *Proposed:* Open: whether Disputes & claims acknowledges the hand-over, or tells Revenue collection & billing operations the outcome for the books, is not carried by any row (open question 2) |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Revenue collection & billing operations | Hand over a chargeback the billing provider has handed back, with its evidence | Hand over a chargeback the provider has not handed back (Decisions from review) |
| Revenue collection & billing operations | Keep handling a chargeback as routine until it is handed back | Go on handling it as routine once handed back; it is a legal claim (Decisions from review) |
| Disputes & claims | Take the claim and its evidence and handle it | Change the record of the chargeback as handled before the hand-back; its meaning is owned in Revenue collection & billing operations. *Proposed:* Open: how more evidence is asked for (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Claim | mgmt | "A card chargeback is a claim only once the third-party billing provider has handed it back to Durion" |
| Card chargeback | none | Proposed for the Management glossary in this run's notes |
| Hand-back (by the billing provider) | none | Proposed for the Management glossary in this run's notes |
| Standard billing service | mgmt | The service through which the chargeback was raised |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A chargeback is brought as a claim and the billing provider has not handed it back | `mgmt.declined.chargeback-not-handed-back` | Disputes & claims does not take it in; it stays in Revenue collection & billing operations |
| A handed-back chargeback arrives without the evidence gathered | `mgmt.not-ready.chargeback-handover-without-evidence` | Sends the evidence gathered |
| *Proposed.* A chargeback asked about on this link does not exist | `mgmt.not-found.payment-dispute-not-found` (*new*) | Disputes & claims checks what it was given |
| *Proposed.* It must be settled what customer data the hand-over may carry | `mgmt.undecided.customer-data-in-chargeback-handover` (*new*) | Stop and raise the open question (open question 4) |

## Links

- Capability contracts on each side: Revenue collection & billing operations: [`payment-dispute-handling`](payment-dispute-handling.md). Disputes & claims: `mgmt:catalog/contract/escalated-chargeback-takeover` (written by Risk & Compliance).
- Specifications: [`../specifications/payment-dispute-handling.feature`](../specifications/payment-dispute-handling.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 4.
- Decisions: Management domain map, Decisions from review, "Where do card chargebacks end and disputes begin ...?", "When does a card chargeback become a legal claim?"

## Open questions

1. Settled: Escalated chargeback takeover takes it in and records the claim through Lawsuit and claim intake (steward survey, Product Team, Go-to-Market 17).
2. Nothing carries anything back: an acknowledgement, a request for more evidence, or the claim's outcome for the books (`mgmt:journey/escalated-chargeback`, stage 5, records the outcome in the books through Team and consolidated bookkeeping).
3. How Disputes & claims asks for more evidence, and whether it may ask the Product Team directly.
4. What customer data the hand-over may carry, and which security, privacy and retention requirements bind it once it is in Disputes & claims; Business Support's policy for billing data does not record it.
5. Whether the hand-over needs a role holder's approval in Revenue collection & billing operations (graph mode reason), when the decision makes the provider's hand-back the test.
