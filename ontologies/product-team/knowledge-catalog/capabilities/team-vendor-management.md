---
id: pt:catalog/capability/team-vendor-management
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/team-vendor-management]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
---

# Team vendor management

Managing the team's own vendors and outside service providers, including their performance and renewals. In the journey "Contract from request to signature" it is where the signed contract with an outside service provider is filed, and from where the provider is a team vendor.

## Where it sits

Subdomain **Purchasing & outside services**, in the Product Team's **Finance** domain (`pt:subdomain/purchasing-outside-services`). The domain map: "Buying for the product and managing the team's own vendors within its limits, with Business Support's sourcing and vendor advice. The Management Team's Payables pays."

The graph relates the capability to two Business Support subdomains:

- **Vendor management** (Procurement & Vendors advice): vendor-management advice, over the context-map row "Purchasing & outside services | sourcing and vendor advice | Into the Product Team".
- **Records management & retention**: the retention and legal-hold rules the team's vendor and purchase records follow. No context-map row carries the rules to this subdomain; the reach is a recorded decision (domain map, Decisions from review, "How far do legal holds and the retention schedule reach?").

The vendors themselves are external parties ("Outside service providers | Purchasing & outside services | services within limits | Two-way"), met through an anti-corruption layer.

*Proposed:* this entry calls what the capability keeps the **team vendor record**: the team's own record of its vendors and of the signed contracts with them. The name is shape only; no source names the record.

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`).
- **Contributing:** none in the graph.
- **In "Contract from request to signature", stage 8:** Team purchasing coordinator, beside the Account executive (customer contracts) and the Corporate buyer (Management Team; shared vendors).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with AI-assisted as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can track performance and renewal dates and recommend action; renewals and vendor relationships need a person's decision."

## Starts when

- A contract with an outside service provider has been signed and is to be filed (`bss:journey/contract-request-to-signature`, stage 8; `pt:journey/outside-service-contracting`, stage 5).
- A vendor contract approaches renewal, or a periodic vendor review is due (Product Team journey map, "Reviewing and renewing a team vendor").
- A vendor does not deliver what was agreed (journey "Resolving a dispute with a team vendor"), or the team's vendor contracts are to be inventoried, retrieved or transferred (Business Support and Product Team journeys).

## Ends when

- For the filing: the signed contract is recorded in the team vendor record, on the Team purchasing coordinator's approval, and the provider is a team vendor (outcome of `pt:journey/outside-service-contracting`: "A signed contract with the provider is in place and recorded, and the provider is a team vendor").
- For a review or renewal: the renewal decision is recorded against the team vendor (`record-vendor-renewal-decision`): the Team purchasing coordinator renews on unchanged terms within budget and limit; a renegotiation or an exit is the team's by consensus (R-37, third open register, 10 December 2026).
- A vendor relationship ends when the vendor is exited; the records are then kept for as long as the retention schedule says.

## Exceptions

- **The contract is not signed.** Agreed terms and drafts bind nobody ([Business Support's signature policy](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md), point 1); an unsigned contract is not filed as a vendor contract, and a provider becomes a team vendor only once the contract is signed (steward survey, Finance 12). The signature result goes first to Outside service contracting.
- **The vendor is one every product depends on.** Procurement (Management Team) publishes which vendors are shared and holds their contracts and the relationship; it is not a team vendor, and a product's end leaves it untouched (Finance 13) ([`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md); context-map row "Contracts with vendors every product depends on"; `bss:catalog/contract/contract-drafting`, guarantee 5).
- **The team's own vendor's supplier risk.** Decided 9 December 2026 (open point 2): a team's own vendor, within the team's limits, needs no Procurement supplier risk result. On request, Procurement Advisory gives the team supplier-risk guidance and a checklist; the team makes and keeps its own result, and nobody outside the team approves it. The vendor's risk reaches Enterprise risk through the team's own risk report: the result is kept here, in Purchasing & outside services, as an input to the team's one risk report (`pt:capability/team-risk-reporting`, Project management; the financial part is read through `pt:capability/financial-risk-reporting`). It goes to Enterprise risk by no route of its own (L3).
- **Advice differs from the team's view.** Vendor advice is advice; the team decides ([`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md)).
- **A legal hold covers the records.** They are kept while it applies; the team carries the hold out ([`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **The drafted entry is not approved.** It does not stand (graph mode; candidate).

## Rules it depends on

- [Buying for the corporation sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (`mgmt`, policy), point 2: Product Teams manage their own vendors within their limits, with Business Support's advice.
- [Procurement advice is advisory: the team buys](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md) (`bss`, policy).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`, policy).
- [Contract signature by delegated authority or the Management Team](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (`bss`, policy): only a signed contract is filed.

Recorded statement with no Product Team rule entry: "Who places a team's orders and manages its vendors? The Product Team itself, within its limits, with Business Support's advice. The Management Team's Payables pays." (domain map, Decisions from review).

No legal point is stated: how long a contract must be kept (US federal, the states involved, or Canada) is for the retention schedule, and no period for vendor records is recorded.

## Used by

Product Team journeys (journey map):

| Journey | Stage |
| --- | --- |
| `pt:journey/outside-service-contracting`, Contracting an outside service provider | 5, Recording of the contract and the vendor |
| Reviewing and renewing a team vendor | 1, Assessment of vendor performance |
| Resolving a dispute with a team vendor | 1 and 4 |
| Transferring a product | 4, Transfer of contracts and vendors |

Other teams' journeys:

| Journey | Stage |
| --- | --- |
| `bss:journey/contract-request-to-signature`, Contract from request to signature | 8, Filing of the signed contract |
| Business Support journeys on contract questions, renewals, retirement inventories, vendor selection, performance review, renewal and exit advice, vendor security | the stage at which the team's vendor record is read or the team decides |
| Management journeys on supplier failure and on collecting team purchases | 1 |

## Specification

[`../specifications/team-vendor-management.feature`](../specifications/team-vendor-management.feature)

## Contract

[`../contracts/team-vendor-management.md`](../contracts/team-vendor-management.md) (draft)

## Open questions

1. **How the signed contract reaches Purchasing & outside services.** Settled in part (Finance 12): the signature result goes to Outside service contracting, in this subdomain. For an above-limit contract the signature result comes back from the Management Team on the row "Above-limit purchases for decision and signature" (pt3-031, conflict A11); no row yet carries it from Contract support. Needs agreement from `bss-legal` and `mgmt-strategy-governance`.
2. Settled (third open register, R-37 and pt3-030, The Board, 10 December 2026): the Team purchasing coordinator renews on unchanged terms within budget and limit; a renegotiation, an exit and the exit plan are the team's by consensus (stage 3 of "Reviewing and renewing a team vendor" uses Consensus decision-making). `pt.undecided.vendor-renewal-decision-route` is retired with no replacement.
3. **Where the signed copy is kept.** Stage 8 lists this capability beside Corporate records keeping (Management Team). Whether the team keeps the signed contract, a copy, or only a reference to it is not recorded. Needs agreement from `mgmt-strategy-governance`.
4. **What a performance review tests, and how often**, is not recorded; Business Support publishes review guidance, which is advice.
5. **The retention period for vendor and purchase records** is not recorded.
6. **Personal data.** A vendor's contact or signatory, or a vendor who is a person, makes the record personal data. Which facts are held is not recorded.
7. **Whether a renewal is a new contract** for the delegated limits (open in Business Support's signature policy, question 4).
