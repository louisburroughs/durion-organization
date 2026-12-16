---
id: pt:catalog/contract/support-launch-readiness-confirmation
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-51, pt3-046 code 71)
---

# Support launch readiness confirmation: capability contract

Promises Product launch coordination (Go-to-Market), through `pt:journey/release-education-readiness`, that support's readiness for a launch is confirmed explicitly or reported as not ready with the reason. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed support service design | Whether the team has agreed its support service design, and the AI answering limits it sets | Support service design (same subdomain; `pt:catalog/contract/support-service-design`) | no | always |
| The state of the help content for the release | Whether the help content asked for has been approved and published | User guide and help content authoring, Customer onboarding & education (guarantee 6 of its contract) | no | always |
| The request to prepare for the launch | That a launch or major release is to reach customers | Product launch coordination, Marketing, on the context-map row "Marketing → Customer support: Launch readiness request; the area's explicit confirmation back" (Go-to-Market 10), through `pt:journey/release-education-readiness` | no | always |
| The state of support's briefing, the known issues and the escalation route | Whether support has been briefed on the release, the known issues are listed and an escalation route is named | Customer support (same subdomain; Support specialist) | no | always (open register 3, P-51) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support readiness confirmed, or not ready with the reason | An explicit statement for the launch | Product launch coordination, Marketing, on the same context-map row back (Go-to-Market 10), as part of the result of `pt:journey/release-education-readiness` (stage 4). No cross-domain contract or event is written for the row yet (open question 2) | no |

## Preconditions

1. A launch or major release is to reach customers and the request has come through release education readiness ("Launch coordination reaches support readiness only through release education readiness").

## Guarantees

1. Support readiness is confirmed explicitly only when the support service design is agreed, the help content is published and the limits for AI answering are set ("Support is confirmed ready when the checks of the minimum list hold"), and, as the minimum list for support The Board set (open register 3, P-51, draft), support has been briefed, the known issues are listed and an escalation route is named ("Support is not confirmed until it is briefed, known issues are listed and an escalation route is named"). The team may add items.
2. While any of these does not hold, readiness is not confirmed and the reason is recorded (the "Support is not confirmed while ..." scenarios).
3. This capability does not decide whether the launch waits or goes without a readiness; that is the team's (Go-to-Market 10; "The team decides whether to wait or go without a readiness").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The support service design is not agreed | `pt.not-ready.support-service-design-not-agreed` | Readiness is not confirmed (guarantee 2) | The team agrees a design |
| The help content for the release is not published | `pt.not-ready.help-content-not-approved` | Readiness is not confirmed | Takes the draft to the accountable role's check |
| The limits for AI answering are not set | `pt.not-ready.support-limits-not-set` | Readiness is not confirmed | Sets the limits in the support service design |
| Support has not been briefed on the release | `pt.not-ready.support-not-briefed` (*new*, open register 3, P-51) | Readiness is not confirmed | Briefs support, then checks again |
| The known issues of the release are not listed | `pt.not-ready.known-issues-not-listed` (*new*, P-51) | Readiness is not confirmed | Lists the known issues, then checks again |
| No escalation route is named for the release | `pt.not-ready.escalation-route-not-named` (*new*, P-51) | Readiness is not confirmed | Names the route in the support service design, then checks again |

Retired from this contract (open register 3, pt3-046 code 71, 10 December 2026): `pt.undecided.launch-readiness-handover-not-agreed`, with no replacement: the context-map row "Marketing → Customer support" (Go-to-Market 10) carries the request and the confirmation back.

## Rules enforced

- Guarantees 1 to 3 rest on the open register decision pt-109, Go-to-Market 10 and Customer Experience 10; the support minimum list in guarantee 1 rests on The Board's answer P-51 (open register 3, draft policy content). No catalog rule states them.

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

1. Settled as a minimum (open register 3, P-51, draft): help content published, support briefed, known issues listed, escalation route named; teams may add items. What "briefed" and "known issues listed" require is not defined further.
2. Settled (open register 3, pt3-046 code 71): the result travels back to Product launch coordination on the row "Marketing → Customer support" (Go-to-Market 10). No cross-domain contract or event is written for that row.
