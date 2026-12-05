---
id: mgmt:catalog/capability/corporate-purchasing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/corporate-purchasing]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Payables; Governance; Decisions from review, who buys for the corporation)
  - ontologies/management/domain-models/context-map.md (Procurement to Payables; Procurement to Workplace technology & support; Suppliers and Procurement)
  - ontologies/management/domain-models/journey-map.md (Carrying out a collective separation; Buying for the corporation; Paying a supplier invoice)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
---

# Corporate purchasing

Places the corporation's own orders, for example workplace devices and company software, and passes them on for payment.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Payment for the purchases sits in Payables (Finance & Investor Relations); devices and software that are bought go to Workplace technology & support (graph edges of the capability).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Workplace technology planner (`mgmt:role/workplace-technology-planner`; input on what to buy).
- In the journey *Carrying out a collective separation*, stage 7, the Corporate buyer works beside the Employment and separation officer and the Well-being and safety coordinator (journey map).

## How it is done

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can prepare and place orders, but committing the corporation's money needs a role holder's approval until buying limits are defined.

## Starts when

A Management Team subdomain, or the workplace technology plan, needs something bought for the corporation (trigger of `mgmt:journey/corporate-purchase`). In `mgmt:journey/collective-separation`, stage 7: an outside outplacement provider is needed for the people affected. The graph relates Outplacement support (`mgmt:capability/outplacement-support`, Employment & separation) to Procurement as "contracting of any outside outplacement provider".

## Ends when

The order is placed with the supplier and the purchase has been passed to Payables for payment (graph description; context map, "Purchases for payment"). Receipt of what was ordered, its registration and the payment itself are other capabilities (`mgmt:journey/corporate-purchase`, stages 5 and 6).

## Exceptions

Settled by a recorded decision:

- The purchase is a Product Team's own. It is not placed here: Product Teams place their own orders within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2).

Following from the capability's candidate mode (not a decision):

- The Corporate buyer has not approved the order, or declines it: no order is placed and no money is committed.

Not settled; each is an open question:

- No supplier has been chosen, or the purchase needs a contract and a signature first.
- Nobody has confirmed the need and the budget.
- The supplier does not confirm the order or cannot deliver.
- The need is withdrawn after the order is placed.
- The purchase would exceed a limit for outside buying: the limits are not yet defined.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md), point 3 (Management Team, draft): devices and software are bought through Procurement.
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): where the money for a corporate purchase is planned and approved.
- "Personal data stays inside this domain" (Management context map, section 2, Human Resources). Recorded there, with no catalog entry: a need that comes from Human Resources reaches Procurement without facts about any person.
- The limits for outside buying and delegated contract signature (Governance; Management glossary, "Delegated limits"). Not yet defined, so no rule can be linked.

## Used by

- `mgmt:journey/collective-separation`, stage 7, "Outplacement and well-being support".
- `mgmt:journey/corporate-purchase`, stage 4, "Order placement".
- `mgmt:journey/supplier-invoice-to-payment`, stage 1, "Purchase within limits".
- Also, per the Management graph: `benefits-programme-renewal` (4), `well-being-programme-cycle` (3), `insurance-programme-renewal` (2), `lawsuit-defence` (5), `certification-and-external-audit` (2), `workplace-joiner-equipping` (2), `lost-or-stolen-device` (4), `outside-audit-cycle` (1), `mgmt-team-spending` (2), `mgmt-corporate-capital-spending` (5). Per the Business Support journey map: the purchase of a coaching service (stage 3; whether the buyer is the requesting team or the corporation is a recorded gap).

## Specification

[`../specifications/corporate-purchasing.feature`](../specifications/corporate-purchasing.feature)

## Contract

[`../contracts/corporate-purchasing.md`](../contracts/corporate-purchasing.md) (draft). Cross-domain: [`../contracts/procurement-to-payables-purchases-for-payment.md`](../contracts/procurement-to-payables-purchases-for-payment.md) (draft).

## Open questions

1. Who approves an order. The graph's candidate mode has a role holder approve each order "until buying limits are defined", and the candidate owner is the Corporate buyer. The journey *Buying for the corporation* puts the confirmation of need and budget with the Management Team budget steward, in Team budget & profit-share allocation, before the order. Whether these are one approval or two, and what changes once limits are defined, is not decided.
2. In the collective separation journey, stage 7 names only this capability from Procurement. Whether the outplacement provider is chosen, contracted and signed in that stage (the steps of *Buying for the corporation*, stages 1 to 3) or engaged beforehand is not recorded.
3. Outplacement support (`mgmt:capability/outplacement-support`) is a candidate third-party capability in which "a role holder approves the arrangement for each departure". How that approval and the approval of the order relate is not recorded: they sit in two domains and have two candidate owners.
4. No context-map row carries a need from Employment & separation (or any other Human Resources subdomain) to Procurement. Only two rows leave Procurement inside the team (to Payables, to Workplace technology & support) and none enters it from another Management domain.
5. Whether the limit for outside buying binds the corporation's own purchases, and what happens above it (policy, open questions).
6. Whether a supplier is screened under the trade-compliance programme before every order. *Buying for the corporation* places the screening at the choice of supplier; the collective separation journey does not name it. The law behind the screening is not in the RAG (US federal first, then Canada).
7. What follows when the supplier does not confirm or deliver, or when the need is withdrawn after the order is placed: no rule is recorded.
8. Who confirms that goods or services were received before payment is a recorded gap of *Paying a supplier invoice* (stage 3); it decides what "passed on for payment" must carry.
9. The maps use "supplier" (context map, Payables) and "vendor" (domain map, Procurement) for the same parties; neither is in a glossary.
10. The secondary mode (deterministic) is not described by any source: which orders, if any, could be placed by rule once limits are defined.
