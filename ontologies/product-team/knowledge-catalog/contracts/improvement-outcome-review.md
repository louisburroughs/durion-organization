---
id: pt:catalog/contract/improvement-outcome-review
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/improvement-outcome-review
graph_nodes: [pt:capability/improvement-outcome-review]
sources:
  - pt:catalog/capability/improvement-outcome-review
  - pt:catalog/specification/improvement-outcome-review
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/business-analytics-to-product-roadmap-improvement-usage-insights
  - pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18)
---

# Improvement outcome review: capability contract

Promises a Product Team that what its earlier improvements achieved reaches the roadmap only as a conclusion the Roadmap steward has accepted, and that such a judgement informs the roadmap without changing it: the roadmap changes only by the team's consensus. Written for `pt:journey/roadmap-cycle`, stage 4 ("Review of earlier improvement outcomes"). It sits in **Product roadmap & improvement** (Product Team, Product Evolution). All roles are candidates; the names "drafted outcome conclusion" and "outcome judgement", and the grouping of inputs and outputs, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The released improvement | Which roadmap improvement has reached customers, and when | DevOps (graph: "notice of when the release was deployed"). *Proposed:* Open: no context-map row carries it (open question 3) | no | always |
| The intended result | The measurable result the roadmap item stated when it was handed on: one named measure and its source, its baseline at hand-off, the target, and when it is checked; no personal data (Product Evolution 18; third open register P-55, pt3-060) | Product roadmap & improvement (Roadmap item handoff, which states it for every item) | no | always |
| Usage insights after release | Analysis of how the product is used and of its results since the release | Business analytics; Business analyst (row "usage insights"; [cross-domain contract](business-analytics-to-product-roadmap-improvement-usage-insights.md)) | *Proposed:* Open (that contract, open question 3) | *Proposed:* Open (open question 2) |
| Customer feedback on the change | What customers said about the released change, only as stated needs; the body of feedback is not read here and no person is named (open register 2, Q-140; third open register pt3-024: the Business analyst no longer reads `list-feedback`) | Customer feedback & discovery; Customer insight steward (row "feedback & needs"; open question 4) | no | *Proposed:* Open (open question 2) |
| Feedback evidence on a delivered improvement | What the body of feedback holds about the improvement under review, aggregated and anonymised; the Q-140 fallback (third open register pt3-024; fourth open register pt4-024) | Customer feedback & discovery; event `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` on `pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`, consumed by `propose-outcome-conclusion` (id accepted, fifth open register pt5-054) | no: it names no person unless `bss:capability/data-protection-impact-checks` has been done for that use | when the Customer insight steward issues it for the improvement under review |
| The acceptance or the decline | That the Roadmap steward accepts the drafted conclusion, *Proposed:* or declines it | Roadmap steward | no | always, before a conclusion takes effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted outcome conclusion | A comparison of what the improvement achieved with what was intended, not yet accepted | Roadmap steward, to accept or decline | no (*Proposed*: stated across customers) |
| The outcome judgement | The accepted conclusion on the improvement's effect | Product roadmap & improvement, where Roadmap prioritization reads it (same subdomain; no domain boundary is crossed) | no (*Proposed*, as above) |

## Preconditions

1. The improvement has been released to customers (scenario "An improvement not yet released is not reviewed"; trigger of `pt:journey/improvement-outcome-review`). How the release is known here is Open (open question 3).
2. The measurable intended result the roadmap item stated when it was handed on is available (scenario "An accepted conclusion is recorded and fed back into the roadmap", second Given; Product Evolution 18), in the five parts of P-55 (third open register, pt3-060).
3. *Proposed.* To accept or decline: a drafted outcome conclusion exists (scenarios "A drafted conclusion is not the judgement until it is accepted" and "A declined conclusion does not stand").
4. The review is of a product improvement; a kaizen walk is not reviewed here (scenario "A kaizen walk is not reviewed here"; Product Evolution 18).

Which evidence must be present before a conclusion is drafted is Open (open question 2).

## Guarantees

1. Once the Roadmap steward accepts a conclusion, the outcome judgement is recorded in Product roadmap & improvement and is available to Roadmap prioritization ("An accepted conclusion is recorded and fed back into the roadmap").
2. *Proposed.* A drafted conclusion that has not been accepted is never given as an outcome judgement, and nothing from it is fed back into the roadmap ("A drafted conclusion is not the judgement until it is accepted"; graph mode reason).
3. *Proposed.* A declined conclusion does not stand ("A declined conclusion does not stand").
4. An outcome judgement changes no agreed roadmap by itself; the roadmap changes only when the team reaches consensus on a new order through Roadmap prioritization ("An outcome judgement does not change the roadmap by itself"; `pt:catalog/invariant/consensus-not-voting`; `pt:catalog/contract/roadmap-prioritization`, guarantees 1 to 3).
5. No conclusion is drafted for an improvement that has not been released to customers ("An improvement not yet released is not reviewed").
6. Every conclusion compares what the improvement achieved with the measurable intended result stated for its roadmap item, and the review covers product improvements only; a kaizen walk's review sits in Business Support's Team & individual coaching ("A kaizen walk is not reviewed here"; Product Evolution 18). The comparison reads the named measure from its stated source against the baseline and the target, at the time the item said it would be checked ("The conclusion reads the named measure against its baseline and target"; P-55, pt3-060; draft).

It promises nothing about which evidence beyond the named measure it rests on, or whether the team agrees the judgement by consensus (open questions 2 and 6).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new and proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An outcome review is asked for and the improvement has not been released to customers (precondition 1) | `pt.not-ready.improvement-not-released` | No conclusion is drafted (guarantee 5) | Wait for the release |
| No intended result has been stated for the improvement, or it lacks any of P-55's five parts (precondition 2) | `pt.not-ready.intended-result-not-stated` (meaning to widen, P-55) | No conclusion is drafted | Have the intended result stated in Product roadmap & improvement |
| A review of a kaizen walk is asked for (precondition 4) | `pt.not-permitted.kaizen-walk-not-reviewed-here` (Product Evolution 18) | Nothing is reviewed here (guarantee 6) | Take it to Team & individual coaching (Business Support Team) |
| *Proposed.* It must be said which evidence must be present, or how long after release, before a conclusion is drafted | `pt.undecided.outcome-evidence-required-not-defined` | Open; no evidence is treated as required or as enough on an assumption | Stop and raise the open question (open question 2) |
| *Proposed.* Usage insights are looked for and none are recorded | `pt.not-found.usage-insights-not-found` (exists) | Nothing is concluded from absent insights | Ask the Business analyst, or raise open question 2 |
| *Proposed.* The usage data has not been prepared | `pt.not-ready.analytics-data-not-prepared` (exists) | No insights are used | Wait for the data to be prepared |
| *Proposed.* The release is to reach the review from DevOps | `pt.undecided.release-notice-handover-not-agreed` | Open; nothing passes on an unrecorded link | Stop and raise the open question (open question 3) |
| *Proposed.* A conclusion is to be accepted or declined and no draft exists (precondition 3) | `pt.not-found.outcome-conclusion-draft-not-found` | Nothing is accepted or declined | Have a conclusion drafted |
| *Proposed.* A drafted conclusion is to be used as a judgement before it is accepted | `pt.not-ready.outcome-conclusion-not-accepted` | It is not used; nothing is fed back (guarantee 2) | Put the draft to the Roadmap steward |
| *Proposed.* The Roadmap steward declined the drafted conclusion | `pt.declined.outcome-conclusion-not-accepted` | The draft does not stand (guarantee 3) | Change the draft and propose it again |
| An outcome judgement is used to reorder or change the agreed roadmap | `pt.not-permitted.outcome-judgement-is-not-a-roadmap-decision` | The agreed roadmap is unchanged (guarantee 4) | Take the judgement to Roadmap prioritization and the team's consensus decision |
| *Proposed.* An outcome judgement is looked for and none is recorded | `pt.not-found.outcome-judgement-not-found` | Nothing is returned as a judgement | Have the review made, or carry on without it (whether it is a condition of prioritization is open in that contract) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 4 and the `not-permitted` row.
- Guarantees 2 and 3 rest on the graph's candidate mode and mode reason, not on a catalog rule. Precondition 1 and guarantee 5 rest on the journey's trigger.

## Related capabilities

Edges within `pt:journey/roadmap-cycle`, and the `requires` edge of `pt:journey/improvement-outcome-review`. All are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/usage-analysis` | precedes | `pt:capability/improvement-outcome-review` | Stage 3 before stage 4. Mere order: usage insights are an input, but whether they are required is open (open question 2) |
| `pt:capability/customer-analysis` | precedes | `pt:capability/improvement-outcome-review` | Stage 3 before stage 4. Mere order |
| `pt:capability/commercial-results-reporting` | precedes | `pt:capability/improvement-outcome-review` | Stage 3 before stage 4. Mere order |
| `pt:capability/improvement-outcome-review` | precedes | `pt:capability/commitment-and-capacity-matching` | Stage 4 before stage 5. Mere order |
| `pt:capability/improvement-outcome-review` | precedes | `pt:capability/operating-budget-planning` | Stage 4 before stage 5. Mere order |
| `pt:capability/improvement-outcome-review` | precedes | `pt:capability/r-d-fund-allocation` | Stage 4 before stage 5. Mere order |
| `pt:capability/improvement-outcome-review` | requires | `pt:capability/roadmap-item-handoff` | Precondition 2: the measurable intended result is stated in every item handed on (Product Evolution 18); stage 1 of `pt:journey/improvement-outcome-review`. Now in the graph |

Not reported: `requires` from Roadmap prioritization (no source makes a judgement a condition of an order; that contract, open question 4).

## Links

- Capability entry: [`../capabilities/improvement-outcome-review.md`](../capabilities/improvement-outcome-review.md)
- Specification: [`../specifications/improvement-outcome-review.feature`](../specifications/improvement-outcome-review.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team decisions from the steward survey, Product Evolution 18; third open register P-55 (pt3-060); open register 2, Q-140; fifth open register pt5-054.
- Capability contracts it meets: [`roadmap-prioritization.md`](roadmap-prioritization.md).
- Cross-domain contracts it relies on: [`business-analytics-to-product-roadmap-improvement-usage-insights.md`](business-analytics-to-product-roadmap-improvement-usage-insights.md) (Business analytics owns it) and [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md`](customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md) for the feedback evidence (Customer feedback & discovery owns it). The row "feedback & needs" is owned by Customer feedback & discovery. None is written here: the judgement stays in Product roadmap & improvement and crosses no domain boundary.

## Open questions

For the steward:

1. **How a measurable intended result is expressed.** *Settled (Product Evolution 18; third open register P-55, pt3-060, 10 December 2026):* every roadmap item states, when handed on, one named measure and its source, the baseline at hand-off, the target, when it is checked, and no personal data. `pt.undecided.intended-result-form-not-defined` retires.

Parked:

2. Which evidence beyond the named measure must be present before a conclusion is drafted. (How long after release is now stated by each item, P-55.)
3. No context-map row from DevOps to Product roadmap & improvement carries the release.
4. Whether the row "feedback & needs" carries feedback on a released change. Needs agreement from `pt-customer-experience`. Settled in part (open register 2, Q-140; third open register pt3-024): feedback reaches the review only as stated needs, with no person named. *Optional addition accepted in the consent, not yet designed:* a fallback event from Customer feedback & discovery carrying feedback evidence on the improvement, aggregated and anonymised, naming no person unless `bss:capability/data-protection-impact-checks` has been done; it is consumed by this capability, never by Roadmap prioritization. *Settled (fifth open register pt5-054, 11 December 2026):* the event id `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` is accepted, and this capability takes it as a conditional input.
5. Whether a judgement informs product health (row "product health").
6. Whether the team agrees a judgement by consensus, or only the roadmap change it leads to.
7. Whether usage insights or feedback on a change can identify a customer or a person; if so, the personal-data columns change.
