---
id: mgmt:catalog/contract/renewal-and-licence-tracking
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/renewal-and-licence-tracking
graph_nodes: [mgmt:capability/renewal-and-licence-tracking]
sources:
  - mgmt:catalog/capability/renewal-and-licence-tracking
  - mgmt:catalog/specification/renewal-and-licence-tracking
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/company-software-administration
  - mgmt:catalog/contract/corporate-purchasing
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
  - ontologies/management/domain-models/reviews/open-register-2/register-management.md (mgmt2-051)
---

# Renewal and licence tracking: capability contract

Promises whoever sets up company software for a new employee that the tracking tells whether a licence is available, counts a licence taken into use, and shows a need for a licence the corporation does not hold so that it is bought through Procurement. It tracks only: it places no order and decides no renewal. It covers the licence side for a new employee (`mgmt:journey/workplace-joiner-equipping`, stage 4); renewal notices and renewal decisions are not in this draft.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The licences the corporation holds | Which subscriptions and licences the corporation holds for its company software, and how many | Procurement (Corporate purchasing; same subdomain). *Proposed:* Open: how a purchase reaches the tracking (`mgmt:journey/corporate-purchase`, stage 5, not written here) | no | always |
| The question whether a licence is available | For which company software a licence is wanted | Workplace technology & support (Company software administration; Workplace technology administrator) | no | when software that needs a licence is set up |
| The use of a licence | That a licence has been taken into use. *Proposed:* Open: whether it names the person or only counts, and whether it is reported directly or read from the asset register (entry, open questions 1 and 2) | Workplace technology & support (graph: "use of the licences"; Workplace technology administrator, "licence use from the asset register") | *Proposed:* Open; the record of who holds company software stays in Workplace technology & support | when a licence is taken into use |
| The need for a licence | That company software a new employee is to have needs a licence the corporation does not hold | Workplace technology & support (graph: "reporting of the need") | no | when no licence is available |
| The release of a leaver's licence | That a licence a leaver used is to be released (guarantee 7) | Workplace technology & support (Joiner and leaver setup, leaver side) | *Proposed:* Open, as for the use of a licence | for a departure |
| That the legal hold check has cleared | That no legal hold stops the licence being released, checked again when the release takes effect (Shared Operations 14; conflict 25) | *Proposed:* Records management & retention (Business Support Team; `bss:capability/legal-hold-handling`). Open: no context-map row carries it (open question 4) | no | for a departure, before the release |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Whether a licence is available | That the corporation holds, or does not hold, a licence that is not in use | Workplace technology & support (Company software administration) | no |
| The tracking brought up to date | That a licence is shown as in use, or, for a leaver once the legal hold check has cleared, as released (guarantee 7) | Procurement; Workplace technology & support | no |
| The licence need shown for purchase | Which licence the corporation does not hold and needs | Corporate buyer (Procurement; Corporate purchasing). *Proposed:* Open: who states the need to purchasing (entry, open question 4) | no |

## Preconditions

1. The software or subscription asked about is one the tracking holds ("The tracking tells whether a licence is available for a new employee's company software"). Open: how what is bought reaches the tracking.
2. The use of a licence has been reported from Workplace technology & support ("A licence taken into use is counted as in use"). Needed for guarantee 2 only.
3. The need for a licence has been reported from Workplace technology & support ("A need for a licence the corporation does not hold is shown for purchase"). Needed for guarantee 3 only.

## Guarantees

1. The tracking tells whether the corporation holds a licence that is not in use for the company software asked about ("The tracking tells whether a licence is available for a new employee's company software").
2. A licence whose use is reported is shown as in use ("A licence taken into use is counted as in use").
3. A reported need for a licence the corporation does not hold is shown to the Corporate buyer, so that the licence is bought through Procurement ("A need for a licence the corporation does not hold is shown for purchase").
4. The tracking places no order ("The tracking places no order and decides no renewal").
5. The tracking renews, renegotiates and ends nothing: the decision is made elsewhere (same scenario; *Renewing or ending a subscription or licence*, stage 3).
6. A missing licence starts a corporate purchase, and the joiner's set-up waits for it (Shared Operations 13; "A missing licence holds the set-up until it is bought").
7. A leaver's licence is not shown as released until the legal hold check has cleared (Shared Operations 14; "A leaver's licence is not released before the legal hold check clears"), and holds are checked again when the release takes effect; a hold found then stops it (conflict 25; "A licence release checks holds again when it takes effect").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A licence is asked about, or a use or a need is reported, for software or a subscription the tracking does not hold | `mgmt.not-found.licence-not-tracked` | Nothing is changed | Checks what was asked; if the software is new to the corporation, states the need for a purchase in Procurement |
| No licence that is not in use is held for the software | `mgmt.not-ready.no-licence-available` | No licence is shown as in use; once the need is reported it is shown for purchase (guarantee 3) | Reports the need; a corporate purchase is started and the set-up waits for it (guarantee 6) |
| A use of a licence is to be shown and no use has been reported | `mgmt.not-ready.licence-use-not-reported` | The licence stays shown as not in use | Has the use reported from Workplace technology & support |
| *Proposed.* The use reported and the asset register disagree, or it is needed whether the use is reported directly or read from the register, and no rule states it | `mgmt.undecided.licence-use-source-not-defined` | Open | Stops and raises the open question (entry, open question 1) |
| A leaver's licence is to be shown as released and the legal hold check has not cleared | `mgmt.not-ready.legal-hold-check-not-cleared` | The licence stays shown as in use (guarantee 7) | Waits for the legal hold check |
| The tracking is asked to place an order or to renew, renegotiate or end a subscription, licence or contract | `mgmt.not-permitted.tracking-places-no-order` | Nothing is ordered, renewed or ended (guarantees 4 and 5) | Takes the need to Corporate purchasing, or the renewal to the decision where it sits |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantees 3 and 4 (what is bought for the corporation is bought in Procurement, by Corporate purchasing, and paid through Payables).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Company software administration (`mgmt:capability/company-software-administration`) | parallel_with | Renewal and licence tracking (`mgmt:capability/renewal-and-licence-tracking`) | Same stage, "Set-up of company software and licences"; the graph relates the tracking to Workplace technology & support for "use of the licences and reporting of the need". Reported from the software contract too; one edge |
| Renewal and licence tracking | precedes | Workplace asset register (`mgmt:capability/workplace-asset-register`) | Order of the journey only (stage 4, then stage 5). The graph has the Corporate buyer contribute to the register the "record of what was bought, with licences and renewals", and the Workplace technology administrator contribute to the tracking "licence use from the asset register": which feeds which is open (entry, open question 1), so no `requires` is reported |
| Renewal and licence tracking | precedes | Renewal and exit advice (`bss:capability/renewal-and-exit-advice`) | Stage 1 before stage 2 (graph basis: Business Support journey map); whether a vendor the Management Team holds is advised on there is open |
| Renewal and licence tracking | precedes | Supplier invoice processing (`mgmt:capability/supplier-invoice-processing`) | Order only: stage 5 before stage 6 of *Buying for the corporation* (graph basis: Management journey map) |
| Records disposal (`bss:capability/records-disposal`) | parallel_with | Renewal and licence tracking | Both at stage 6; no source orders them (Business Support graph; basis: Management journey map) |

Corporate purchasing (`mgmt:capability/corporate-purchasing`) is at stage 2 of this journey for the device; no source in this journey has the tracking start a software order, so no edge is reported (entry, open question 4).

## Links

- Capability entry: [`../capabilities/renewal-and-licence-tracking.md`](../capabilities/renewal-and-licence-tracking.md)
- Specification: [`../specifications/renewal-and-licence-tracking.feature`](../specifications/renewal-and-licence-tracking.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?".
- Cross-domain contracts it relies on: none. Everything in this draft passes between Procurement and Workplace technology & support, inside Shared Operations, where subdomains may share a model (context-map row "Devices and software"). Suppliers connect to Procurement for "quotes, orders, renewals" as an external party; no contract for that link exists and this draft does not use it.

## Open questions

1. Whether a use of a licence is reported directly or read from the asset register, and whether the tracking names the person or only counts (entry, open questions 1 and 2).
2. Decided (Shared Operations 13): the set-up waits for a missing licence, and a corporate purchase is started.
3. Who states the licence need to Corporate purchasing: Shared Operations 13 has joiner and leaver setup start the purchase; whether the tracking or the setup sends it is not recorded (entry, open question 4).
4. Renewal notices, the renewal decision and contracts that are not software are not in this draft (entry, open questions 5 and 6). The release of a leaver's licences waits for the legal hold check (Shared Operations 14); how the clearance reaches the tracking is not recorded.
