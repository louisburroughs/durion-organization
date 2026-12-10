---
id: pt:catalog/contract/support-launch-readiness-confirmation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/support-launch-readiness-confirmation
graph_nodes: [pt:capability/support-launch-readiness-confirmation]
sources:
  - pt:catalog/capability/support-launch-readiness-confirmation
  - pt:catalog/specification/support-launch-readiness-confirmation
  - pt:catalog/contract/support-service-design
  - pt:catalog/contract/user-guide-and-help-content-authoring
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-002)
---

# Support launch readiness confirmation: capability contract

Promises Product launch coordination (Go-to-Market), through `pt:journey/release-education-readiness`, that support's readiness for a launch is confirmed explicitly or reported as not ready with the reason. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed support service design | Whether the team has agreed its support service design, and the AI answering limits it sets | Support service design (same subdomain; `pt:catalog/contract/support-service-design`) | no | always |
| The state of the help content for the release | Whether the help content asked for has been approved and published | User guide and help content authoring, Customer onboarding & education (guarantee 6 of its contract) | no | always |
| The request to prepare for the launch | That a launch or major release is to reach customers | Product launch coordination, through `pt:journey/release-education-readiness` | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support readiness confirmed, or not ready with the reason | An explicit statement for the launch | Product launch coordination, Marketing, as part of the result of `pt:journey/release-education-readiness` (stage 4). Open: no context-map row carries it (open question 2) | no |

## Preconditions

1. A launch or major release is to reach customers and the request has come through release education readiness ("Launch coordination reaches support readiness only through release education readiness").

## Guarantees

1. Support readiness is confirmed explicitly only when the support service design is agreed, the help content is published and the limits for AI answering are set ("Support is confirmed ready when the three checks hold").
2. While any of the three does not hold, readiness is not confirmed and the reason is recorded (the three "Support is not confirmed while ..." scenarios).
3. This capability does not decide whether the launch waits or goes without a readiness; that is the team's (Go-to-Market 10; "The team decides whether to wait or go without a readiness").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The support service design is not agreed | `pt.not-ready.support-service-design-not-agreed` | Readiness is not confirmed (guarantee 2) | The team agrees a design |
| The help content for the release is not published | `pt.not-ready.help-content-not-approved` | Readiness is not confirmed | Takes the draft to the accountable role's check |
| The limits for AI answering are not set | `pt.not-ready.support-limits-not-set` (*new*) | Readiness is not confirmed | Sets the limits in the support service design |
| Readiness is to be passed to Product launch coordination and no row carries it | `pt.undecided.launch-readiness-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (open question 2) |

## Rules enforced

- Guarantees 1 to 3 rest on the open register decision pt-109, Go-to-Market 10 and Customer Experience 10; no catalog rule states them.

## Related capabilities

Decided (open register 2, pt2-002).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Support service design (`pt:capability/support-service-design`) | precedes | Support launch readiness confirmation | The design is agreed before readiness is confirmed; stage 3 uses both. Mere order: an unagreed design gives not ready (`pt.not-ready.support-service-design-not-agreed`, guarantee 2), not a failed precondition, so `requires` is not used |

## Links

- Capability entry: [`../capabilities/support-launch-readiness-confirmation.md`](../capabilities/support-launch-readiness-confirmation.md)
- Specification: [`../specifications/support-launch-readiness-confirmation.feature`](../specifications/support-launch-readiness-confirmation.feature)
- Related contracts: [`support-service-design.md`](support-service-design.md), [`user-guide-and-help-content-authoring.md`](user-guide-and-help-content-authoring.md)

## Open questions

1. What "ready" means in full for support (policy content).
2. How the result reaches Product launch coordination; no context-map row (`pt.undecided.launch-readiness-handover-not-agreed`).
