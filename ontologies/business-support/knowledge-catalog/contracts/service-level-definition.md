---
id: bss:catalog/contract/service-level-definition
status: accepted
steward: bss:role/service-catalog-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/service-level-definition
graph_nodes: [bss:capability/service-level-definition]
sources:
  - bss:catalog/capability/service-level-definition
  - bss:catalog/specification/service-level-definition
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-111; Q-051 (5))
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-020, bss3-046; R-09)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-06; mgmt4-039)
---

# Service level definition: capability contract

Promises every team one set of published service levels for the marketing and analytics methods and training offer, set by the Service catalog owner in step with the service agreement in force and published with the one service catalog; and promises that a service level never states a charge, never becomes a gate and is never set by AI analysis alone. Limited to the journey *Periodic review of the method library and training offer* (`bss:journey/method-library-review`, stage 4).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The reviewed offer | Which methods, templates, standards and training are kept, revised or retired, from a method library review the methods steward has approved (Marketing & Analytics Enablement 13) | Marketing methods & training and Business analytics methods & training (journey stage 2). The row carrying the review marks is listed for the context map in the Marketing & Analytics Enablement pass 1 notes (open question 4) | no | always, in this journey |
| Performance and demand evidence | How the services performed and where demand lies, for the review of service levels | Service usage & demand reporting (Service demand analyst, `bss:role/service-demand-analyst`; graph contribution) | no | always; Open: whether the capacity planned in stage 3 binds the level (open question 5) |
| The service agreement in force | What has been agreed for the service between the providing team (Business Support, or the Technical Team for its services) and the Management Team | Shared services management (Management Team), context-map row "Service catalog & service levels \| service agreements \| Two-way"; a first agreement coming into force arrives as `mgmt:event/service-agreement-management/service-agreement-made` (bss3-046, third open register) and a changed or withdrawn agreement as `mgmt:event/service-agreement-management/service-agreement-changed` (Q-051 (5)), both on `mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements` | no | when one is in force; without one, any service's level may be published provisional (Marketing & Analytics Enablement 14; Q-111) |
| A Technical Team service level draft | The service levels the Technical Team drafts for its own services, as a party to their service agreements (Shared Operations 10) | Technical Team; the subdomain is not recorded (open question 8) | no | for a Technical Team service |
| The Service catalog owner's judgement | That the Service catalog owner has set the service level | Service catalog owner (`bss:role/service-catalog-owner`) | no | before a level is published |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The service level proposal | A drafted service level for one service, *Proposed:* with the AI analysis behind it, awaiting the Service catalog owner's judgement | Service catalog owner | no |
| The published service levels | What a team can expect of each service of the offer, published with the service catalog | Purchasing & outside services in each Product Team (context-map row "service catalog, service levels"); Service level performance reporting, as its baseline (same domain, shared kernel). Open: the Management and Technical Teams (open question 6) | no |

## Preconditions

1. The service is a Business Support service listed, or being listed in the same stage, in the service catalog (domain map, Service catalog & service levels; journey stage 4 names Service catalog publication beside this capability).
2. The offer has been reviewed, the review has been approved, and capacity for the coming period planned (specification, first scenario; journey stages 2 and 3 before stage 4; Marketing & Analytics Enablement 13).
3. A service agreement is in force for the service, or the level is to be published marked provisional until one is; this holds for any Business Support service and for a level the Technical Team drafts for one of its own services (specification, first, second and provisional scenarios; graph description, "in step with the service agreements"; Marketing & Analytics Enablement 14; Q-111, second confirmation cycle, 10 December 2026).
4. A service level proposal exists before a level is set (specification, "A changed service agreement brings a provisional level into step with it").

## Guarantees

1. There is one set of published service levels for every team, published with the one service catalog; no team gets a level of its own ("The service levels of the reviewed offer are set and published with the service catalog"; context map, section 2).
2. No published service level is out of step with the service agreement in force; a proposal that does not match it is not published, and changing the agreement is left to Shared services management ("A service level out of step with the service agreement is not published"; `mgmt:journey/service-agreement-lifecycle`, outcome; Management domain map).
3. *Proposed.* No service level is published until the Service catalog owner has set it; AI analysis informs a level and never sets one ("AI analysis informs a service level and a person sets it"; graph, mode reason).
4. No service level states a charge to a team ("A published service level is neither a charge nor a gate"; domain map, Scope decisions, "Funding").
5. A published service level is never a condition a team must meet or an approval of what it does ("A published service level is neither a charge nor a gate"; context map, design principle 2).
6. A service level of the offer describes what Business Support supplies, never the team's own marketing or analysis ("A published service level is neither a charge nor a gate"; Marketing and analytics: methods and training only).
7. While the method library review is declined or still pending, the last published level of the method offer stays; no level is changed on an unapproved review ("A declined or pending method library review keeps the last published level"; Marketing & Analytics Enablement 13).
8. A level published before its service agreement is in force is marked provisional until the agreement is in force; this holds for the method offer, for any other Business Support service and for a level the Technical Team drafts for one of its own services ("A service level published before its service agreement is in force is marked provisional", "Any service's level may be published provisional before its service agreement is in force"; Marketing & Analytics Enablement 14; Q-111).
9. A Technical Team service's levels are drafted by the Technical Team, as a party to its service agreement, and published in the same catalog as Business Support's ("A Technical Team service's levels are drafted by the Technical Team"; Shared Operations 10).
10. When the service agreement for a service with a provisional level is in force or changes, a level is proposed against the agreement now in force and, once the Service catalog owner sets it, recorded without the provisional mark, through the existing proposal and recording; no new approval step is added. A first agreement reaches the proposal as `service-agreement-made`, a changed one as `service-agreement-changed`. The Service catalog owner is the role that marks the level agreed (R-09). From then on guarantee 2 applies ("A changed service agreement brings a provisional level into step with it"; Q-111; Q-051 (5); bss3-046 and R-09, third open register, 10 December 2026).
11. A provisional level describes the service offered and never makes a Technical Team method or tooling binding on a team ("A provisional service level makes nothing binding on a team"; Q-111, from Experimentation & Innovation 8 and Architecture & Standards 14).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A service level is asked for, or set, for a service the catalog does not list | `bss.not-found.service-not-listed` | No level is published for an unlisted service (precondition 1) | Have the service listed (Service catalog publication), or ask Business Support anyway (`bss:journey/unlisted-request-handling`) |
| *Proposed.* A service level is to be published and the Service catalog owner has not set it | `bss.not-ready.service-level-not-set` | Nothing is published; the levels teams read stay as last published (guarantee 3) | Take the service level proposal to the Service catalog owner |
| A service level proposal does not match the service agreement in force | `bss.declined.service-level-out-of-step-with-agreement` | The proposal is not published (guarantee 2) | Change the proposal to match the agreement, or raise a change of the agreement with Shared services management |
| A service level would state a charge to a team | `bss.declined.no-charge-for-services` | No level states a charge (guarantee 4) | Nothing; teams are not charged for Business Support's services |
| A service level would describe producing a team's own marketing or analysis | `bss.declined.marketing-and-analysis-stay-with-team` | The level covers only methods and training (guarantee 6) | Restate the level as what Business Support supplies |
| A level of the method offer is to be set and the method library review is declined or still pending | `bss.not-ready.method-library-review-not-approved` | The last published level stays (guarantee 7) | Wait for the review's approval in Marketing methods & training or Business analytics methods & training, then ask again |
| *Proposed.* What a service level promises, or its value, is to be stated | `bss.undecided.service-level-performance-measure` | No measure or value is assumed | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The approved review retired a method that stays readable, marked, for a notice period, and the offer's service level for that method during the notice period is to be stated | `bss.undecided.service-level-after-method-retirement` | The published level stays as it was | Stops and raises the open question (entry, open question 4; open question 10) |
| *Proposed.* Teams are to be told that a service level changed | `bss.undecided.catalog-change-announcement` | The level is published; nothing is promised about a notice | Stops and raises the open question (entry, open question 5) |

Settled and no longer raised: a level for a service with no service agreement in force is published marked provisional, for any service (guarantee 8; Q-111, second confirmation cycle, 10 December 2026), so `bss.undecided.service-level-without-service-agreement` is no longer raised by this contract; it is to be retired with no replacement (bss3-020, third open register, 10 December 2026). Once the agreement is in force, `bss.declined.service-level-out-of-step-with-agreement` applies.

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 4 and its decline.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 6 and its decline.
- One published catalog and set of service levels for every team (context map, section 2; no catalog entry yet): guarantee 1.
- Enable, don't gate (context map, design principle 2; no catalog entry yet): guarantee 5.

## Related capabilities

Edges inside `bss:journey/method-library-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Demand and capacity planning (`bss:capability/demand-and-capacity-planning`) | precedes | Service level definition | Stage 3 comes before stage 4; the graph names demand evidence as a contribution to the review of service levels. Not `requires`: no source makes the capacity plan a condition of a level (open question 5) |
| Service level definition | parallel_with | Service catalog publication (`bss:capability/service-catalog-publication`) | Both are named in stage 4; service levels are "published with the service catalog" (glossary, "Service level"). No source orders them within the stage |
| Service level definition | requires | Marketing method library (`bss:capability/marketing-method-library`) and Analytics method library (`bss:capability/analytics-method-library`) | Precondition 2: the level rests on an approved method library review (Marketing & Analytics Enablement 13). Now in the graph; listed in the Marketing & Analytics Enablement pass 1 notes, agreed by `bss-service-management` |

## Links

- Capability entry: [`../capabilities/service-level-definition.md`](../capabilities/service-level-definition.md)
- Specification: [`../specifications/service-level-definition.feature`](../specifications/service-level-definition.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md), [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Funding"; Management domain map, Shared services management.
- Cross-domain contracts it relies on: [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft; its service-level part is still open). For the Management row "service agreements": [`mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements`](../../../management/knowledge-catalog/contracts/shared-services-management-to-service-catalog-service-levels-service-agreements.md) (Management side; its event `service-agreement-changed` is consumed by `propose-service-level`, Q-051 (5)).

## Open questions

1. What a service level promises and its values (entry, open question 1).
2. *(Closed, Q-111, second confirmation cycle, 10 December 2026.)* Any service's level may be published provisional before its service agreement is in force (guarantee 8); the notice is `service-agreement-made` for a first agreement or `service-agreement-changed` for a changed one, both received by `propose-service-level`, and `record-service-level` records the level without the mark (guarantee 10). *(Closed, third open register, 10 December 2026.)* The Service catalog owner marks a level agreed (R-09, bss3-077); a first agreement arrives as the existing `service-agreement-made` (bss3-046).
3. Whether a change made in this journey must first go through the Management Team's service agreement lifecycle (entry, open question 3). The Board decided on 10 December 2026 that a service agreement between teams renews on a fixed term (C-21; term length is policy content) and that an existing agreement changes at once when a service standard changes, on `tech-experimentation-innovation`'s condition (C-22). Which event carries a renewal or a realignment to this capability depends on the operations Shared services management writes for them; today only `service-agreement-changed` reaches `propose-service-level` (guarantee 10). Fourth open register (11 December 2026): an agreement whose yearly review has not been held carries on unchanged for up to 3 months, the review must be held in that time, and it then renews for 12 months from the end of the original term (P-06, mgmt4-066; a Management rule, held in Shared services management); a carried-on agreement leaves the service level as it is. A realigned agreement is announced by `mgmt:event/service-agreement-management/agreement-realigned` (mgmt4-039, Proposed id); this capability does not consume it now.
4. *(Closed.)* The reviewed offer reaches Service catalog & service levels from Marketing & Analytics Enablement on the context-map rows "Marketing methods & training | Service catalog & service levels | review marks (keep, revise, retire)" and the same from Business analytics methods & training (Marketing & Analytics Enablement 4).
5. Whether the capacity planned in stage 3 binds the service level or only informs it (entry, open question 7).
6. The Management row carries "service agreements" and the Technical row "service catalog"; neither names service levels. Whether those teams read the published levels through those rows is not recorded.
7. How teams are told of a change (entry, open question 5); no operation announces one.
8. Which Technical Team subdomain drafts its service levels, and whether the Service catalog owner sets them as for Business Support's (entry, open question 11; Shared Operations 10). `tech-experimentation-innovation` agreed in round 2 that a level the Technical Team drafts may be published provisional (Q-111).
9. *(Closed.)* The code for a method library review not approved (guarantee 7) is `bss.not-ready.method-library-review-not-approved`, in `errors.md`.
10. What the service level of a retired method is during the notice period in which the retired method stays readable, marked (Marketing & Analytics Enablement 4), is not stated; `bss.undecided.service-level-after-method-retirement` stays open for it. A level changed on an approved review that revises or retires a method follows Marketing & Analytics Enablement 13 like any other change.
