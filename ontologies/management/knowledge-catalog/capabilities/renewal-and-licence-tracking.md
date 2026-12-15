---
id: mgmt:catalog/capability/renewal-and-licence-tracking
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/renewal-and-licence-tracking]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from review, who runs workplace technology and buys for the corporation)
  - ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support; Suppliers and Procurement)
  - ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 4; Renewing or ending a subscription or licence)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
---

# Renewal and licence tracking

Tracking the corporation's subscriptions, licences and vendor contract renewals so they are renewed, renegotiated or ended on time.

**Scope of this draft.** Written for the journey *Equipping a new joiner* (`mgmt:journey/workplace-joiner-equipping`, stage 4, "Set-up of company software and licences"). It covers the **licence side for a new employee**: telling whether a licence is available for company software, counting a licence taken into use, and showing a need for a licence the corporation does not hold. Notice of a coming renewal and the decision to renew, renegotiate or end belong to *Renewing or ending a subscription or licence* and are not described here; nor is the release of a leaver's licences.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) It tracks; it does not buy. Orders are placed in [Corporate purchasing](corporate-purchasing.md), in the same subdomain; the software is set up in [Company software administration](company-software-administration.md), in Workplace technology & support, in the same domain. It covers the corporation's own subscriptions and licences: what a Product Team buys for itself is not bought in Procurement ([Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md)).

Graph relation (candidate): Workplace technology & support, "use of the licences and reporting of the need".

## Roles

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`; licence use from the asset register).
- This journey's stage 4 names the Workplace technology administrator and the Corporate buyer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-led and human-approved secondary mode. Provider: in-house. Reason given in the graph: dates and reminders are tracked by rule; the decision to renew, renegotiate or end is prepared by AI and approved by a person. The decision named there is outside this draft.

## Starts when

In this journey: company software is being set up for a new employee and it has to be known whether a licence is available (stage 4). In general (Management journey map): a subscription, licence or vendor contract approaches its renewal point.

## Ends when

In this journey: the licence the new employee uses is counted as in use, or the need for a licence the corporation does not hold has been shown to Procurement for purchase. In general: the contract is renewed, renegotiated or ended before it renews by default (outcome of *Renewing or ending a subscription or licence*).

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- No licence is available by a new employee's first day: what happens then is not recorded.
- A use or a need is reported for software or a subscription the tracking does not hold.
- The use reported and the asset register disagree.

Settled by a recorded decision:

- No licence is available for software a new employee is to have. The need is shown for purchase, a corporate purchase is started and the set-up waits for it (decisions-steward-survey.md, Shared Operations 13).
- A leaver's licence is not released until the legal hold check clears (Shared Operations 14), and holds are checked again when the release takes effect (conflict 25).
- A licence the corporation does not hold is bought through Procurement and paid through Payables; the tracking itself places no order.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft), point 3: company software is bought through Procurement.

## Used by

- `mgmt:journey/workplace-joiner-equipping`, stage 4, "Set-up of company software and licences".
- Also, per the graphs, and not covered by this draft: `mgmt:journey/vendor-renewal` (stage 1), `mgmt:journey/corporate-purchase` (stage 5), `mgmt:journey/workplace-leaver-recovery` (stage 6), `mgmt:journey/internal-system-lifecycle` (stage 6), `mgmt:journey/benefits-programme-renewal` (stage 4) and `bss:journey/contract-renewal-renegotiation-termination` (stage 1).

## Specification

[`../specifications/renewal-and-licence-tracking.feature`](../specifications/renewal-and-licence-tracking.feature)

## Contract

[`../contracts/renewal-and-licence-tracking.md`](../contracts/renewal-and-licence-tracking.md) (draft)

## Open questions

1. **Where the use of a licence comes from, and in what order.** The graph gives the Workplace technology administrator's contribution as "licence use from the asset register", and the mode reason of the register says it is kept from purchasing and joiner-leaver records. In this journey the tracking is at stage 4 and the register at stage 5. Whether a use is reported to the tracking directly when software is set up, or read from the register afterwards, is not recorded.
2. **Where tracking ends and the asset register begins.** The register records company software, "what exists, who holds it and what state it is in"; the tracking holds subscriptions, licences and renewals. Whether the tracking names the person who uses a licence or only counts licences is not stated. This draft has it count.
3. **Whether set-up of company software waits for a licence**: decided, it waits (Shared Operations 13). Still open: what follows when none is available by the first day (also [Company software administration](company-software-administration.md), open question 4).
4. **How a licence need becomes an order.** The need is shown in Procurement; Corporate purchasing starts from "the need for a purchase" and a recorded capital decision is required before buying (Shared Operations 9). Who states the need to purchasing, the tracking or Workplace technology & support, is not recorded.
5. How far ahead of a renewal point notice is given, and to whom, is not recorded (outside this draft's scope).
6. Whether the tracking also covers contracts that are not software, as its use in `mgmt:journey/benefits-programme-renewal` and `bss:journey/contract-renewal-renegotiation-termination` suggests, and which facts about those contracts it then holds.
