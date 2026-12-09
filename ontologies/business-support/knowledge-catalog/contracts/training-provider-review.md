---
id: bss:catalog/contract/training-provider-review
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/training-provider-review
graph_nodes: [bss:capability/training-provider-review]
sources: [bss:catalog/capability/training-provider-review, bss:catalog/specification/training-provider-review, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 8 and 9), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-032, bss-033)]
---

# Training provider review: capability contract

Promises that People-practice training & materials holds an up-to-date view of how each outside training provider performed, so that adoption, renewal and exit rest on results. It decides nothing about a provider: the people-practice trainer does.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Provider engagement | That a programme has been adopted and bought from the provider, and a review falls due | `bss:journey/external-training-programme-adoption`, stage 6 | no | always |
| Provider's results | What the programme produced for the teams that used it; what counts as a result is Open | Open: no source defines it | no | always |
| Measures and collection rule | The measures a summary is made within and the rule results are collected by | Open: no source defines them | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Provider results | The results collected for a training provider | People-practice training & materials (kept there) | no |
| Provider performance summary | A summary of the provider's results within the set measures, per provider and naming no participant | `bss:role/people-practice-trainer`; Vendor management advice, on request | no |
| Notice that no provider results are held | That nothing has been collected for the provider | Whoever asked | no |

## Preconditions

1. A programme from the provider has been adopted and bought (scenario "The results of an engaged training provider are collected and summarised").
2. The review of the provider's results has fallen due, or the arrangement is up for renewal or exit (same scenario; `bss:journey/external-training-programme-adoption`, stage 6).
3. Provider results have been collected for the provider (for a summary to be made or read).

## Guarantees

1. The provider's results are collected and People-practice training & materials holds an up-to-date provider performance summary (scenario "The results of an engaged training provider are collected and summarised").
2. A summary is available without waiting for a person's review; the people-practice trainer reviews the summaries periodically, not each case (scenario "Summaries are reviewed periodically, not case by case").
3. The review adopts, renews, ends and chooses nothing; the people-practice trainer decides (scenario "The review informs renewal or exit and the trainer decides").
4. A summary the periodic review finds wrong is corrected, and recommendations made from it are revisited (scenario "A summary found wrong at review is corrected and its recommendations revisited"; People Enablement 8).
5. Where no provider results are held, that is said and nothing is put in their place (scenario "No results are held for a provider").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Results are offered for a provider whose programme has not been adopted and bought | Needs a code: proposed `bss.not-ready.training-provider-not-engaged` | Nothing is collected or summarised | Offers results once the programme is bought |
| A summary is asked for and none is held for the provider | Needs a code: proposed `bss.not-found.no-provider-results-held` | The caller is told none are held | Decides without results, and says so |
| The review is asked to adopt, renew or end an arrangement, or to choose a provider | Needs a code: proposed `bss.declined.provider-review-does-not-decide` | Nothing changes for the provider; the summary stays available | The people-practice trainer decides |
| Results are to be collected or summarised and no measure or collection rule is defined | Needs a code: proposed `bss.undecided.provider-performance-measures` | Nothing is summarised by an assumed measure | Stops and raises the open question |

The four codes are listed for the error vocabulary in the notes file for this run; until they are defined the tool design refers to them by these names.

## Rules enforced

No rule entry. Guarantee 3 follows People Enablement 9 (the people-practice trainer decides and buys).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/training-provider-review` | The programme is found and engaged before its provider is reviewed (exists in the graph) |
| `bss:capability/training-provider-review` | relates_to | `bss:subdomain/vendor-management` | Advice on request on provider performance and renewals (exists in the graph) |

## Links

- Capability entry: [`../capabilities/training-provider-review.md`](../capabilities/training-provider-review.md)
- Specification: [`../specifications/training-provider-review.feature`](../specifications/training-provider-review.feature)
- Sibling: [`recruiting-partner-performance-review.md`](recruiting-partner-performance-review.md)
- Decisions: steward survey People Enablement 8 and 9; open register bss-032, bss-033.
- Cross-domain contracts it relies on: none written; see open question 2.

## Open questions

1. The measures and the collection rule are not defined.
2. No cross-domain contract carries the row "advice on training provider performance, renewal and exit" (Vendor management advice into this subdomain).
3. How often summaries are reviewed, and how long results are kept.
4. Whether a provider may see what is recorded about its results.
