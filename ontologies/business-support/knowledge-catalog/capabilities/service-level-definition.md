---
id: bss:catalog/capability/service-level-definition
status: accepted
steward: bss:role/service-catalog-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/service-level-definition]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-054)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-111; Q-051 (5))
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-020, bss3-046; R-09)
---

# Service level definition

Setting and publishing the service levels teams can expect for each Business Support service, and keeping them in step with the service agreements. This entry is limited to what the journey *Periodic review of the method library and training offer* uses of it: bringing the service levels of the reviewed marketing and analytics methods and training offer into step with that offer once the review and the capacity planning for the coming period are done.

## Where it sits

Subdomain **Service catalog & service levels**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".

The graph relates the capability to Shared services management in the Management Team ("agreement of the service agreements") and to Purchasing & outside services in the Product Team ("destination of the service levels"). The Management domain map places "The service agreements with the Business Support and Technical Teams for the services they provide" in Shared services management. Inside the Service Management domain the shared model is "Service, service level, request, usage" (context map, section 2).

## Roles

- **Accountable:** Service catalog owner (`bss:role/service-catalog-owner`).
- **Contributing:** Service demand analyst (`bss:role/service-demand-analyst`): "Service level performance and demand evidence for the review of service levels".
- **In this journey, stage 4:** the journey map names the Service catalog owner only.
- **Marking a provisional level agreed:** the Service catalog owner (R-09, bss3-077, The Board, 10 December 2026). This records that a level is in force under its agreement; it is not an approval (Q-111).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Service levels are commitments agreed with providing domains and teams; a person judges and negotiates them, with AI analysing past performance."

*Proposed (shape only):* a drafted service level for one service, prepared with AI analysis and awaiting the Service catalog owner's judgement, is a **service level proposal**; the level the Service catalog owner has set is the **set service level**; once published with the service catalog it is the **published service level**, the one baseline every team reads and Service level performance reporting measures against.

## Starts when

In `bss:journey/method-library-review`, stage 4, "Update of the offer in the service catalog": the methods, templates, standards and training have been reviewed (stage 2) and capacity for the coming period has been planned (stage 3), and the offer is to be reflected in the service catalog (journey outcome: "the offer reflected in the service catalog"). The journey's trigger is "The domain's scheduled review point is reached"; no review period is recorded. The journey map gives no separate trigger for this capability inside the stage.

The service level of the method offer requires an approved method library review (steward survey, Marketing & Analytics Enablement 13): a review that is declined or still pending does not start a change.

## Ends when

The service levels of the marketing and analytics methods and training services are set by the Service catalog owner, in step with the service agreement in force, and published with the one service catalog for every team. Where no service agreement for the method offer is in force yet, the level is published marked provisional until one is (Marketing & Analytics Enablement 14). Updating the catalog listing itself sits in Service catalog publication, in the same stage.

## Exceptions

Settled by a recorded source:

- **A level out of step with the service agreement.** It is not published: the capability keeps service levels "in step with the service agreements" (graph description; glossary, "Service level"), and the Management Team's journey ends with "A current agreement for the service is in force with matching published service levels" (`mgmt:journey/service-agreement-lifecycle`, outcome). Changing the agreement sits in Shared services management (Management domain map), not here.
- **AI does not set a level.** AI analyses past performance and demand; a person judges the level (graph, mode reason).
- **A charge.** No service level states a charge to a team: teams are **not charged** for services (domain map, Service Management; Scope decisions, "Funding").
- **A gate.** A published service level says what a team can expect; it is never a condition a team must meet to use a service or an approval of what the team does (context map, design principle 2 and section 4).
- **Doing the team's work.** A service level of the methods and training offer describes what Business Support supplies, never the team's own marketing or analysis ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)).
- **A method library review declined or still pending.** The last published level of the method offer stays (Marketing & Analytics Enablement 13).
- **No service agreement in force yet.** For the method offer, for any other Business Support service and for a level the Technical Team drafts for one of its own services, a level may be published, marked provisional until the agreement is in force (Marketing & Analytics Enablement 14; Q-111, second confirmation cycle, 10 December 2026). A provisional level describes the service offered and never makes a Technical Team method or tooling binding on a team.
- **The agreement comes into force or changes.** A first agreement reaches the capability as `mgmt:event/service-agreement-management/service-agreement-made` (bss3-046, third open register, 10 December 2026) and a changed one as `mgmt:event/service-agreement-management/service-agreement-changed` (Q-051 (5)); a level is proposed against the agreement now in force and recorded without the provisional mark, with no new operation and no new approval step (Q-111). From then on a level out of step with the agreement is declined (above).
- **A Technical Team service.** Its service levels are drafted by the Technical Team, which is a party to the service agreement, and are listed in the same catalog; simple measures are reviewed (management decisions-steward-survey.md, Shared Operations 10).

Not settled; each is an open question:

- What a service level promises (a time to respond, a time to finish, something else) and its values: "No service level has a value yet" (glossary, "Service level").
- A method or training retired or revised in stage 2: what happens to the service level of the offer.
- How teams are told that a service level changed.
- How Product Teams, as customers, are heard on service levels beyond satisfaction feedback (gap in `mgmt:journey/service-agreement-lifecycle`, stage 4).

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft): teams are not charged for Business Support's services; no service level states a charge.
- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft): the offer whose service levels are set in this journey.
- "One published catalog and set of service levels for every team. Each team uses it in its own terms." (context map, section 2, Service Management → Product Teams, open host service). Recorded, but no catalog entry exists.
- "Enable, don't gate" (context map, design principle 2). Recorded, but no catalog entry exists.
- No rule in any catalog says what a service level is, how it is measured, or how it is agreed with Shared services management.

## Used by

- `bss:journey/method-library-review`, "Periodic review of the method library and training offer", stage 4, Update of the offer in the service catalog.
- Also, per the graphs (not taken through phase 5): `bss:journey/service-request-fulfilment` stage 1; `bss:journey/new-service-introduction` stage 4; `bss:journey/service-change-or-retirement` stage 5; `bss:journey/key-person-cover-planning` stage 1; `mgmt:journey/service-agreement-lifecycle` stages 2 and 5; `tech:journey/technical-service-offering-cycle` stage 3. Their uses are outside this entry.

## Specification

[`../specifications/service-level-definition.feature`](../specifications/service-level-definition.feature)

## Contract

[`../contracts/service-level-definition.md`](../contracts/service-level-definition.md) (draft). The context-map row that carries service levels to Product Teams is realized, for the catalog only so far, in [`../contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](../contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft), which leaves its service-level part open.

## Personal data

A service level describes what a service promises, not a person. No source has it hold anything about a person, and this entry is written with none. Nothing about a person is stored in this repository.

## Open questions

1. **What a service level promises, and its values.** No source says what a service level measures or holds, and none has a value. No scenario states a value or a measure; the same gap stands in Service level performance reporting (`bss.undecided.service-level-performance-measure`).
2. *(Closed, Marketing & Analytics Enablement 14 and Q-111, 10 December 2026.)* **A service with no service agreement in force.** Any service's level is published marked provisional until the agreement is in force; the notice is `service-agreement-made` (first agreement) or `service-agreement-changed` from Shared services management, after which the level is proposed and recorded without the mark. *(Closed, third open register, 10 December 2026.)* The Service catalog owner marks a level agreed (R-09); a first agreement arrives as `service-agreement-made` (bss3-046).
3. **How the level and the agreement are kept in step.** The Management Team's journey has a service level *proposed* in stage 2 and *agreed* in stage 4, in Service agreement management, then published in stage 5. Whether a change in this journey must go through that lifecycle first is not recorded. The Board decided on 10 December 2026 that a service agreement between teams renews on a fixed term (C-21) and changes at once when a service standard changes (C-22). Which event carries a renewal or a realignment to this capability depends on the operations Shared services management writes for them; today only `service-agreement-changed` reaches it.
4. **What a retired or revised method does to the offer's service level** (stage 2 marks methods "keep, revise or retire"). Not recorded.
5. **Telling teams of a change.** "No capability covers announcing catalog changes to teams; publication is assumed to include it" (gap in `bss:journey/new-service-introduction`, stage 8; the journey's stages are unchanged, bss2-054).
6. **How Product Teams are heard** on service levels beyond satisfaction feedback (gap in `mgmt:journey/service-agreement-lifecycle`, stage 4).
7. **Whether the capacity planned in stage 3 binds the service level** set in stage 4, or only informs it. The graph names "demand evidence for the review of service levels" as a contribution; no source says it is a condition.
8. *(Closed.)* The Management row "Service catalog & service levels | service agreements | Two-way" is realized by `mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements` on the Management side (Q-051 (5)).
9. **Role question, parked:** who holds the Service catalog owner role is a role question for the Management domain map's open questions.
10. *(Closed, Marketing & Analytics Enablement 13.)* The level of the method offer requires an approved method library review; a declined or pending review keeps the last published level. The graph edges `requires` to the two method libraries are listed in the Marketing & Analytics Enablement pass 1 notes. No error code exists yet for a review not approved.
11. **Technical Team service levels.** Shared Operations 10 has the Technical Team draft them; whether the Service catalog owner then sets and publishes them as for Business Support's services, and which Technical Team subdomain drafts them, is not recorded.
