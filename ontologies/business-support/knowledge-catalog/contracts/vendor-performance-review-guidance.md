---
id: bss:catalog/contract/vendor-performance-review-guidance
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/vendor-performance-review-guidance
graph_nodes: [bss:capability/vendor-performance-review-guidance]
sources:
  - bss:catalog/capability/vendor-performance-review-guidance
  - bss:catalog/specification/vendor-performance-review-guidance
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/contract-obligation-advice
  - pt:catalog/contract/team-vendor-management
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
---

# Vendor performance review guidance: capability contract

Promises a team that asks for it guidance on how to track and review a vendor's performance, tailored to its case and handed back as guidance. It never promises, and never returns, a review, a rating or judgement of a vendor, an action agreed with a vendor, a reading of the contract or an approval. Written for `bss:journey/external-training-programme-adoption`, stage 6; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for guidance | That a team asks for guidance on tracking and reviewing a vendor's performance (entry, "Starts when") | Purchasing & outside services (Product Team); the row "sourcing and vendor advice" is one-way, out to the team, and names Sourcing & purchasing advice; the subdomain's own row "Vendor management advice" carries supplier-risk guidance and the checklist only (Open question 3). In this journey: People-practice training & materials, the People-practice trainer, on request (People Enablement 8 and 9); no context-map row yet (Open question 4) | no | always |
| The vendor under review | Which vendor the team is reviewing (specification, Background) | The asking team | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 9) | always |
| *Proposed.* The standing review method and checklist | The method, checklist and vendor review template the guidance is tailored from (graph, mode reason; Procurement guidance curator's contribution; `bss:journey/vendor-performance-review`, stage 1) | Vendor management advice. None is in the repository (Open question 2) | no | always |
| What was agreed with the vendor | The measures or service levels the team agreed with the vendor, as the team states them | *Proposed:* Open: the team states them itself; no context-map row carries them, and this capability gives no reading of the contract (guarantee 5) | no (subject to Open question 9) | *Proposed:* Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Vendor performance review guidance | How to track and review the vendor's performance, tailored to the team's case; guidance the team applies or sets aside | Purchasing & outside services (Product Team). In this journey: the People-practice trainer, for Training provider review in People-practice training & materials (People Enablement 8); no context-map row yet (Open question 4) | no (subject to Open question 9) |
| *Proposed.* Record of the guidance | Open (entry, open question 9) | Open | Open |

## Preconditions

1. The team has asked for the guidance. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The team has stated which vendor it is reviewing (specification, Background; `bss:journey/vendor-performance-review`, trigger).
3. *Proposed.* A standing review method and checklist exist to tailor from (graph, mode reason). *Proposed shape:* no scenario covers their absence, and none is written yet (Open question 2).

## Guarantees

1. The team receives guidance on how to track and review the vendor's performance, tailored to its case. Scenario: "A team receives guidance on how to track and review its vendor's performance".
2. How the team tracks and reviews the vendor, and what it agrees with the vendor, stay with the team; no approval from Business Support is needed. Scenario: "The team reviews its vendor; the guidance reviews nothing and approves nothing".
3. It reviews, rates and judges no vendor, agrees no action with a vendor, and charges the team nothing for the guidance. Same scenario; domain map, scope decisions "Procurement" and "Funding".
4. Where the team reviews the vendor in a way of its own, the review stands as the team carried it out. Scenario: "The team sets the guidance aside and its own review stands".
5. It gives no reading of what the signed contract obliges; that is contract obligation advice, in Contract support. Scenario: "The guidance gives no reading of what the signed contract obliges".
6. For Business Support's own outside training providers, the review is People Enablement's Training provider review, held by the People-practice trainer; this capability gives guidance only when the trainer asks, and the review never waits on it. People Enablement 8 and 9. No scenario yet: the specification's Background is a Product Team's.

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. The `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not stated which vendor it is reviewing (precondition 2) | `bss.not-ready.vendor-under-review-not-stated` | Nothing is tailored; nothing is decided for the team | States the vendor, then asks again |
| The capability is asked to review, rate or judge the vendor, to agree actions with it, or to approve or refuse the team's review | `bss.declined.vendor-review-stays-with-team` | No vendor is reviewed, rated or judged, and nothing is approved or refused (guarantees 2 and 3) | The team reviews its own vendor, within its limits |
| The capability is asked to say what the signed contract obliges the vendor to do | `bss.declined.review-guidance-gives-no-contract-reading` | No reading of the contract is given here (guarantee 5) | Asks Contract support for contract obligation advice |
| *Proposed.* No standing review method, checklist or template is published to tailor from (precondition 3) | `bss.not-found.no-vendor-review-template-published` | No measure or cadence is presented as Durion's standing guidance | Raises the need with the Vendor relationship advisor (Open question 2) |
| *Proposed.* The request comes neither from a Product Team nor from the People-practice trainer for a training provider (People Enablement 8 and 9 settle this journey's case) | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 1 |
| *Proposed.* What was agreed with the vendor, or the result of the team's review, is to cross to or from a subdomain no context-map row links to Vendor management advice | `bss.undecided.vendor-performance-facts-handover` | Nothing is taken from or passed to another subdomain by an unrecorded rule | The team states the facts itself; the open question stays raised (Open questions 4, 5 and 7) |
| *Proposed.* The review afterwards finds guidance already handed over to be wrong | `bss.undecided.vendor-performance-review-guidance-found-wrong-at-review` | Open; the team's review stays its own | Open: Open question 6 |
| *Proposed.* Guidance is looked for and none has been given | `bss.not-found.no-vendor-performance-review-guidance-given` | Nothing is returned as guidance | Asks for the guidance |

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 2, 3 and 4, and the declined error on the review.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: guarantee 5 and its declined error.

## Related capabilities

Edges within `bss:journey/external-training-programme-adoption` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/vendor-performance-review-guidance` | Stage 5 ("Adaptation to Durion's practices and frameworks") before stage 6. Not `requires`: no output of it is a precondition here; the team states the vendor itself |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `bss:capability/vendor-performance-review-guidance` | Stage 5 before stage 6 |
| `bss:capability/vendor-performance-review-guidance` | precedes | `bss:capability/renewal-and-exit-advice` | Same stage 6, "Review of the provider's results and renewal or exit"; `bss:journey/vendor-renewal-or-exit-advice` puts the gathering of performance (stage 1) before the advice (stage 3). Not `requires`: the team states how the vendor has performed itself, with or without this guidance (Open question 7) |

## Links

- Capability entry: [`../capabilities/vendor-performance-review-guidance.md`](../capabilities/vendor-performance-review-guidance.md)
- Specification: [`../specifications/vendor-performance-review-guidance.feature`](../specifications/vendor-performance-review-guidance.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, scope decisions "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?" and "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (exists; its "Vendor advice" line is Open). No context-map row joins Vendor management advice and People-practice training & materials, so no cross-domain contract is written for the hand-over in this journey.

## Open questions

Question 5 is for the steward (the answer would change a stage or a specification outcome); question 1 was settled for this journey by the steward survey; the rest are parked.

1. Which teams may ask (entry, open question 1). Settled for this journey: the training provider is Business Support's own, bought by the People-practice trainer from the Business Support Team's agreed budget and reviewed in Training provider review, with this guidance on request (guarantee 6; People Enablement 8 and 9). Open for `bss:journey/external-programme-adoption` and `bss:journey/recruiting-partner-performance-cycle`.
2. The content of the standing guidance: no method, checklist, template, measure or cadence is written (entry, open question 2). Until they are, guarantee 1 has nothing agreed to tailor from.
3. No context-map row carries this guidance from Vendor management advice to a Product Team: the subdomain's one row to a Product Team, "Vendor management advice", carries supplier-risk guidance and the checklist only (open register bss-022; contract written, second open register bss2-051). The guidance travels on the row "sourcing and vendor advice", which names another subdomain, and the team's request travels against a one-way row (entry, open question 3).
4. No context-map row joins Vendor management advice and People-practice training & materials (entry, open question 4).
5. Whether tracking against agreed measures is done anywhere but in the team (entry, open question 5). Would add a capability or scenarios and operations here.
6. The review afterwards and what follows when it finds guidance wrong (entry, open question 6).
7. How the result of the team's review reaches Renewal and exit advice (entry, open question 7).
8. What "the provider's results" are at stage 6 and whether any are personal data (entry, open question 8).
9. Whether a vendor can be an individual; if so, inputs and outputs are personal data (entry, open question 10).
10. The record of the guidance, the service level and where the standing method is published (entry, open question 9).
