---
id: mgmt:catalog/contract/service-performance-review
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/service-performance-review
graph_nodes: [mgmt:capability/service-performance-review]
sources:
  - mgmt:catalog/capability/service-performance-review
  - mgmt:catalog/specification/service-performance-review
  - mgmt:catalog/contract/service-agreement-management
  - bss:catalog/contract/service-level-performance-reporting
  - bss:catalog/contract/service-satisfaction-measurement
  - bss:catalog/contract/team-usage-reporting
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-075)
---

# Service performance review: capability contract

Promises the Management Team and the team that provides a service that a service's performance is reviewed against the agreement in force and its published service levels, from reported measures only, and that only a review the Shared services agreement owner has approved counts as the result; and promises that a review changes no agreement and no service by itself. Limited to `mgmt:journey/service-performance-review`, stages 3 and 6, and to Business Support services. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The service agreement in force | The last agreement both sides agreed for the service | Shared services management (held here; `mgmt:catalog/contract/service-agreement-management`, guarantee 4) | no | always |
| The published service level | What a team can expect of the service | Service catalog & service levels (Business Support) | no | always. *Proposed:* Open: whether the agreement states the levels itself (entry, open question 7) |
| The service level performance report | How the service performed against its published service level in the period | *Proposed:* Service usage & demand reporting (Business Support). Open: no context-map row carries it here (entry, open question 1) | no | always |
| *Proposed.* The usage reports issued | What teams requested and used of the service in the period, never a charge | Service usage & demand reporting (Business Support). Open: no row (entry, open question 1) | no | always (graph description: "using usage and demand reporting") |
| *Proposed.* The satisfaction result | What the teams that used the service said, summarised | Service usage & demand reporting (Business Support). Open: no row | no, as Business Support writes it; open, pending Privacy & data protection's review (`bss:catalog/contract/service-satisfaction-measurement`) | Open (entry, open question 6) |
| The improvements agreed at the previous review | What was agreed at stage 4 of the previous review | Shared services management (Service agreement management) and *Proposed:* Business Support's Team Management. Open: no row for the Team Management side (entry, open question 5) | no | at stage 6 |
| The agreement owner's decision | That the Shared services agreement owner approves or declines the drafted review | Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`) | no | always |
| The providing team's answer to a proposed improvement | That the providing team adopted or declined the improvement by its own consensus (Shared Operations 11) | The providing team (Business Support or Technical Team), on the two-way "Service review reports and proposed improvements" row with that team (mgmt-075) | no | at stage 6 |

No fact about a person is an input or an output.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted service performance review | A review of the service against its agreement and published service levels, not yet approved | Shared services agreement owner | no |
| The service performance review result | The approved review: how the service performed against its agreement and published service levels, the improvements it proposes and, at a follow-up, whether the improvements adopted last time were made and which were declined | Shared services management (for Service agreement management); the providing team, over its own context-map row (Shared Operations 11; mgmt-075). *Proposed:* Open: Product Teams (entry, open question 5) | no |
| A lasting shortfall | That the service has fallen short of its agreement over more than one review | Service agreement management (`mgmt:capability/service-agreement-management`, same subdomain) (Shared Operations 11) | no |

## Preconditions

1. A service agreement is in force for the service (`mgmt:capability/service-agreement-management`; scenario "A service's performance is reviewed against its agreement", Given).
2. A service level performance report has been issued for the service for the period under review (`bss:capability/service-level-performance-reporting`; scenarios "A service's performance is reviewed against its agreement" and "Nothing is reviewed without reported performance").
3. *Proposed.* A review period or review point under the agreement has ended, or there is a pattern of complaints from Product Teams (journey trigger). Open: neither is defined (entry, open question 3).
4. For a follow-up: improvements were agreed after the previous review (journey stage 4; scenario "The next review follows up the improvements agreed at the last one").
5. For the result: the Shared services agreement owner has approved the drafted review (graph mode reason; scenario "A drafted review is not the review's result").

## Guarantees

1. An approved review result shows how the service performed against its agreement and its published service levels, and is to hand for agreeing improvements ("A service's performance is reviewed against its agreement").
2. A review rests on reported measures only; with no service level performance report, no review is drafted and no measure is assumed ("Nothing is reviewed without reported performance").
3. *Proposed.* A drafted review, or one the agreement owner declined, is never the review's result ("A drafted review is not the review's result"; graph mode reason).
4. A review changes no service agreement and no service by itself; a change is agreed by both sides in Service agreement management ("A review changes no agreement by itself"; `mgmt:catalog/contract/service-agreement-management`, guarantee 4).
5. At a follow-up, the result shows whether each improvement agreed at the previous review was made ("The next review follows up the improvements agreed at the last one").
6. A review never uses usage as a basis for charging a team, and carries no content of any coaching (`bss:catalog/policy/usage-is-not-a-basis-for-charging`; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). No scenario.
7. An improvement from a review is a proposal: the providing team adopts or declines it by its own consensus, and a decline is recorded for follow-up at the next review (Shared Operations 11; "An improvement is a proposal the providing team adopts or declines").
8. A lasting shortfall is passed to Service agreement management, where it feeds a change to the agreement (Shared Operations 11; "A lasting shortfall feeds a change to the agreement").
9. A Technical Team service is reviewed in the same way, on simple measures (Shared Operations 10; mgmt-076 and tech-081, The Board's choice).

## Error behaviour

`mgmt.not-found.service-agreement-not-found` and `bss.undecided.service-level-performance-report-readers` exist; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review is asked for a service with no agreement recorded | `mgmt.not-found.service-agreement-not-found` | Nothing is reviewed | Check which service is meant; a new service gets a first agreement in Service agreement management |
| A review is asked for and no service level performance report has been issued for the service and period | `mgmt.not-ready.service-performance-report-missing` | No review is drafted; no measure is assumed (guarantee 2) | Ask again once Business Support has issued the report |
| *Proposed.* The reports are to be read in Shared services management, and no context-map row carries them | `bss.undecided.service-level-performance-report-readers` | Nothing is read on an assumed route | Stop and raise the open question (entry, open question 1) |
| A drafted review is to pass on, or be read as the result, before the agreement owner has approved it | `mgmt.not-ready.service-performance-review-not-approved` | Nothing passes on (guarantee 3) | Put the draft to the Shared services agreement owner |
| *Proposed.* The agreement owner declines the drafted review | `mgmt.declined.service-performance-review-declined` | No result is recorded for that draft (guarantee 3) | Redraft from the reports, or raise what is missing |
| *Proposed.* A review result is asked for and none has been approved for the service and period | `mgmt.not-found.service-performance-review-not-found` | Nothing is returned in its place | Ask again once a result is approved |
| *Proposed.* A review is to be started and no review period, review point or measure of a pattern of complaints is defined | `mgmt.undecided.service-review-timing` | Open | Stop and raise the open question (entry, open question 3) |
| An improvement from a review is treated as binding on the providing team | `mgmt.not-permitted.review-improvement-binds-providing-team` | The improvement stays a proposal until the providing team adopts it by consensus (guarantee 7) | Put the proposal to the providing team |
| *Proposed.* The service under review is a Technical Team service and its simple measures are not yet named | `mgmt.undecided.technical-service-performance-measure` | Nothing is reviewed on assumed measures | Stop and raise the open question: which simple measures (entry, open question 4) |
| *Proposed.* The result is to be published to Product Teams | `mgmt.undecided.service-review-publication-to-product-teams` | The result is not published beyond Shared services management | Stop and raise the open question (entry, open question 5) |
| *Proposed.* A review is to be approved with no satisfaction result for the service | `mgmt.undecided.service-review-without-satisfaction-result` | Open | Stop and raise the open question (entry, open question 6) |

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 6.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- No catalog rule says what follows a poor review; the journey gap at stage 3 ("enables rather than gates") is shown only as guarantee 4 and the undecided code.

## Related capabilities

Only capabilities of `mgmt:journey/service-performance-review`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service performance review | requires | Service level performance reporting (`bss:capability/service-level-performance-reporting`) | Precondition 2 holds only because that capability issued the report |
| Service performance review | requires | Service agreement management (`mgmt:capability/service-agreement-management`) | Precondition 1 (an agreement in force) holds only because that capability produced it; also stage 3 comes before stage 4 |
| Service performance review | triggers | Service agreement management (`mgmt:capability/service-agreement-management`) | Shared Operations 11: a lasting shortfall feeds an agreement change (Management `decisions-steward-survey.md`; graph edge) |
| Team usage reporting (`bss:capability/team-usage-reporting`) | precedes | Service performance review | Stage 1 then stage 3; the usage reports are an input, and whether they reach here over a row is open |
| Service satisfaction measurement (`bss:capability/service-satisfaction-measurement`) | precedes | Service performance review | Stage 2 then stage 3; whether the review needs a satisfaction result is open (entry, open question 6) |
| Service performance review | precedes | Team work planning (`bss:capability/team-work-planning`) | Stage 3 then stage 4 (journey order only) |
| Service performance review | precedes | Demand and capacity planning (`bss:capability/demand-and-capacity-planning`) | Stage 3 then stage 4 (journey order only) |
| Service performance review | precedes | Team process improvement, Business Support (`bss:capability/team-process-improvement`) | Stage 3 then stage 4 (journey order only) |
| Service performance review | precedes | Team process improvement, Technical Team (`tech:capability/team-process-improvement`) | Stage 3 then stage 4 (journey order only) |

## Links

- Capability entry: [`../capabilities/service-performance-review.md`](../capabilities/service-performance-review.md)
- Specification: [`../specifications/service-performance-review.feature`](../specifications/service-performance-review.feature)
- Rules: `bss:catalog/policy/usage-is-not-a-basis-for-charging`, `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`.
- Decisions: none specific to this capability.
- Cross-domain contracts it relies on: none. The Service agreements contract (`mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements`) does not carry reports or review results (its open question 5).

## Open questions

1. No context-map row carries Business Support's reports in (entry, open questions 1 and 5). For the steward: it decides whether stage 3 can be reached at all from Business Support's reports.
2. Decided (Shared Operations 11): improvements are proposals the providing team adopts or declines by its own consensus, a decline is recorded for follow-up, lasting shortfalls feed an agreement change, and reports cross on their own context-map row. Still open: what makes a shortfall "lasting". The row is decided (mgmt-075, 9 December 2026): the existing two-way "Service review reports and proposed improvements" rows run from Shared services management to Business Support's Service catalog & service levels and to the Technical subdomain that provides the reviewed service, improvements out as proposals, adoption or decline back and recorded for follow-up.
3. Decided (Shared Operations 10): Technical Team services are reviewed on simple measures. Which measures, and who reports them, is not recorded.
4. When a review falls due (open question 3), publication to Product Teams (open question 5), a review with no satisfaction result (open question 6), what the review compares (open question 7) and the Service catalog owner's part (open question 8).
