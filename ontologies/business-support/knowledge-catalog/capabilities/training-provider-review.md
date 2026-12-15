---
id: bss:catalog/capability/training-provider-review
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/training-provider-review]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 8 and 9), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-032, bss-033)]
---

# Training provider review

Tracks how outside training providers perform against set measures, so that adoption, renewal and exit rest on results.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Vendor management advice (Procurement Advisory): "advice on request on provider performance and renewals". It mirrors [Recruiting partner performance review](recruiting-partner-performance-review.md), which sits in Recruiting partner sourcing (decided 7 December 2026, steward survey People Enablement 8).

## Roles

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: none recorded on the capability. `bss:role/vendor-relationship-advisor` helps on request through Vendor management advice.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

**AI-autonomous**, secondary **deterministic**, **in-house** (copied from Recruiting partner performance review and confirmed, open register bss-033, with `bss-procurement-advisory`). Results per provider are collected by rule and summarised by AI within set measures; the people-practice trainer reviews the summaries periodically, not each case. Neither the rule nor the measures is written anywhere (open question 1).

## Starts when

An outside programme has been adopted and engaged (stage 4 of `bss:journey/external-training-programme-adoption`) and adapted (stage 5), and the review of the provider's results falls due (stage 6); or the provider arrangement comes up for renewal or exit.

## Ends when

People-practice training & materials holds an up-to-date view of the provider's results, which informs adoption, renewal and exit. Advice on renewal or exit, on request, is Vendor management advice's (`bss:capability/vendor-performance-review-guidance`, `bss:capability/renewal-and-exit-advice`); the decision is the people-practice trainer's, who bought the programme from the Business Support Team's agreed budget (People Enablement 9).

## Exceptions

- **The trainer decides.** The review informs adoption, renewal and exit; it does not adopt, renew, end or choose a provider.
- **A wrong summary is corrected.** A summary the periodic review finds wrong is corrected, and recommendations made from it are revisited (People Enablement 8).
- **After the fact.** A summary is not held back for a person's approval; the trainer reviews summaries periodically.
- **No personal data here.** Results are per provider and name no participant.
- Training providers are an external party and connect through an anti-corruption layer (context map, section 3).
- Where no results are held for a provider, that is said and nothing is put in their place (*Proposed* handling; no source covers it).

## Rules it depends on

"A Product Team places its own orders and manages its own vendors, with Business Support's advice" does not apply here: Business Support buys from its own budget (People Enablement 9). No rule entry of People Enablement's own.

## Used by

- `bss:journey/external-training-programme-adoption`, stage 6

## Specification

[`../specifications/training-provider-review.feature`](../specifications/training-provider-review.feature)

## Contract

[`../contracts/training-provider-review.md`](../contracts/training-provider-review.md) (draft)

## Open questions

1. The measures and the collection rule are not defined in any source: what counts as a provider's result, over what period, and from which facts.
2. How often the trainer reviews the summaries is not decided.
3. The context-map row "advice on training provider performance, renewal and exit" runs from Vendor management advice into this subdomain; no cross-domain contract carries it.
4. Whether a provider sees what is recorded about its results is not stated (Contract support).
5. How long provider results are kept: the retention schedule sets no period.
6. The mode copied from the sibling is confirmed (open register bss-033, consent with `bss-procurement-advisory`).
