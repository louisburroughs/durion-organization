---
id: mgmt:catalog/capability/service-agreement-management
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/service-agreement-management]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Shared services management row)
  - ontologies/management/domain-models/context-map.md (section 2, Shared Operations; section 3, Business Support Team and Technical Team rows with Shared services management)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Service catalog & service levels, "service agreements", Two-way)
  - ontologies/business-support/domain-models/journey-map.md (Changing or retiring a Business Support service)
  - ontologies/management/domain-models/journey-map.md (Agreeing and renewing a shared-service agreement; Reviewing shared-service performance)
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and mode)
  - bss:catalog/capability/service-level-definition
  - bss:catalog/contract/service-level-definition
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-081)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-075)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-054)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-036, mgmt4-039; P-06, mgmt4-066)
---

# Service agreement management

Agrees, maintains and renews the service agreements with the Business Support and Technical Teams for the services they provide.

This entry is written for what `bss:journey/service-change-or-retirement` uses of it (stage 3, "Update of the service agreements"): changing or withdrawing the agreement for a Business Support service once Business Support has decided to change or end that service. A first agreement, a renewal on a fixed term and the realignment of an agreement when a service standard changes (`mgmt:journey/service-agreement-lifecycle`) were added to the specification, contract and tool design by the second confirmation cycle (Q-111; The Board, C-21 and C-22, 10 December 2026; open question 7).

## Where it sits

Shared services management subdomain, Shared Operations domain, Management Team (domain map: "The service agreements with the Business Support and Technical Teams for the services they provide"). A subdomain says where the responsibility lives; it does not act. Business Support's glossary says the same from its side: the service agreement "sits in the Management Team's Shared services management".

The graph relates it to Business Support's Service catalog & service levels ("the service catalog and service levels on offer"). The context maps carry the link both ways: Management, "Business Support Team | Shared services management | Service agreements | Two-way"; Business Support, "Service catalog & service levels | service agreements | Two-way". Shared Operations publishes services and standards to Business Support as an open host service, and each team translates at its boundary (Management context map, section 2).

Inside Shared Operations, Standards passes service standards to Shared services management ("Shared services are run to the standards"); checking an agreement against them sits in Service standards alignment (`mgmt:capability/service-standards-alignment`), not here.

## Roles

- Accountable: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`).
- The graph names no contributing role. The journey names Business Support's Service catalog owner (`bss:role/service-catalog-owner`) beside the agreement owner at this stage: the other side of the agreement.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted (secondary: AI-led and human-approved). Provider: in-house. Reason given in the graph: agreeing services between teams rests on trust and negotiation between people; AI can draft the agreements and prepare renewals.

So AI may draft the changed or withdrawn agreement; the agreement itself is reached by people on both sides, and no AI agent records it alone.

## Starts when

Business Support has decided, by its own consensus, to change a service's scope, request route or service level, or to end the service, and has recorded that decision (`bss:journey/service-change-or-retirement`, stage 2, Consensus decision-making and Team decision log).

## Ends when

The service agreement for the service is changed to match the decided change, or is withdrawn, by agreement of both sides; the agreement in force is available to Business Support's Service catalog & service levels, so the catalog and the service levels can be brought into step (journey stage 5; journey outcome "The catalog and service agreements show the changed service, or the service is withdrawn").

## Exceptions

Settled by the sources:

- No agreement for the service is recorded: there is nothing to change or withdraw here. (No service agreement is recorded for any service yet; `bss:catalog/capability/service-level-definition`, open question 2.)
- A change is put forward that Business Support has not decided: the agreement is not changed on it (journey order, stage 2 before stage 3).
- Only one side has agreed: the agreement in force stays as it was (graph description, "Agreeing"; mode reason; the context-map link is two-way).

Settled by a recorded decision:

- The service is the Technical Team's. It is under a service agreement in the same way as Business Support's: the Technical Team drafts the service levels and is a party, the service catalog lists its services, and simple measures are reviewed (decisions-steward-survey.md, Shared Operations 10; needs agreement from `tech-experimentation-innovation` and `bss-service-management`).
- The agreement is withdrawn: the offering is withdrawn with it (Shared Operations 10).
- A service performance review finds a lasting shortfall: it feeds a change to the agreement, which still needs the providing team's decision and both sides' agreement (Shared Operations 11).
- A new Business Support service: its check against the service standards (Service standards alignment) is finished before its service agreement is made (Business Support decisions, Service Management 5).
- The Shared services agreement owner does not accept a change or withdrawal Business Support has decided: the current agreement stays in force. E-2 does not apply, because the Management Team is itself a party. A Coaching & Advice member with no part in the service helps the two sides agree (K-01); if they still disagree, the Management Team's own route applies (E-1): the CEO or the CTO (direction), then the board of directors (fourth open register, mgmt4-036, option A, draft; replaces Service Management 6's "escalation (Governance), which returns the matter").
- The service performance review has not been held when the term ends: the agreement carries on unchanged for up to 3 months, the review is held in that time, and the agreement then renews for 12 months from the end of the original term; the missed review is recorded on the agreement (The Board, P-06, mgmt4-066, fourth open register, draft).
- The withdrawal or change would move a responsibility a decision from review assigned: it goes to the steward first, and nothing is withdrawn before the steward decides (Service Management 6).

Not settled; each is an open question:

- Open requests for a service that changes or ends (journey gap, stage 4: no capability covers them).
- Whether a changed (not new) agreement must first be checked against the service standards.

## Rules it depends on

No catalog rule yet. Recorded in the maps, not yet as catalog entries:

- Shared Operations to the Business Support and Technical Teams is an open host service, with an anti-corruption layer at each team boundary (Management context map, section 2).
- Shared services are run to the standards (Management context map, Standards to Shared services management, "Service standards").
- A change that shifts responsibility between teams needs the user's decision, recorded in a "Decisions from review" table (`CLAUDE.md`, Working agreements; journey gap, stage 2).

## Used by

- `bss:journey/service-change-or-retirement`, stage 3, "Update of the service agreements".
- Also, per the journey maps and the graph: `mgmt:journey/service-agreement-lifecycle`, stages 4 and 6; `mgmt:journey/service-performance-review`, stage 4; `bss:journey/new-service-introduction`, stage 6; `bss:journey/technical-offering-listing`, stage 3; `tech:journey/technical-service-offering-cycle`, stage 4.

## Specification

[`../specifications/service-agreement-management.feature`](../specifications/service-agreement-management.feature)

## Contract

[`../contracts/service-agreement-management.md`](../contracts/service-agreement-management.md) (draft). Cross-domain: [`../contracts/shared-services-management-to-service-catalog-service-levels-service-agreements.md`](../contracts/shared-services-management-to-service-catalog-service-levels-service-agreements.md) (draft).

## Open questions

1. **A withdrawal that moves a responsibility.** Decided (Service Management 6): it goes to the steward first, and nothing is withdrawn before the steward decides.
2. **Disagreement.** Decided (Service Management 6, reworded by the fourth open register, mgmt4-036 option A): the current agreement stays in force; a Coaching & Advice member with no part in the service helps; then the Management Team's own route (the CEO or the CTO, then the board of directors). Which roles act is a role question and stays open.
3. **Service standards.** Decided for a new service (Service Management 5): the check against the service standards precedes the agreement, as in the lifecycle journey. When a service standard itself changes, an existing agreement changes at once, not at renewal, and never makes an unapproved Technical Team method or tooling binding (The Board, C-22, 10 December 2026). Whether a change the providing team proposes is checked again is not recorded.
4. **Open requests.** Whether the withdrawn agreement says what happens to open requests, or that sits only in Business Support (journey gap, stage 4).
5. **Product Teams' voice.** How Product Teams, as customers, are heard on the terms and service levels (gap in `mgmt:journey/service-agreement-lifecycle`, stage 4).
6. **What an agreement contains** and whether it states service levels itself or refers to the published ones. Business Support keeps service levels "in step with the service agreements"; the lifecycle journey "agrees" service levels at stage 4. Not settled.
7. **First agreements and renewals.** Decided (10 December 2026): a first agreement is in force once both parties agree it, the providing team by its own consensus, and the providing team is told (Q-111); an agreement renews on a fixed term (The Board, C-21). The term is 12 months, renewing for another 12 months after the service performance review, in step with the annual budget (The Board, P-46, mgmt3-087, third open register, 10 December 2026); the Service catalog owner marks a provisional service level agreed (The Board, R-09). What follows if the service performance review is not made by the end of the term is decided (The Board, P-06, fourth open register: a short extension of up to 3 months). No service agreement is yet recorded for any service.
8. **The Technical Team.** Decided that its services are under agreements as Business Support's are (Shared Operations 10). Closed on 9 December 2026 (mgmt-076 with tech-081, Board choice): the Technical party to the row "Service agreements for research, tools and methods" is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering`, as a single contact point; the agreement names the subdomain that provides each service; Business Support's side stays `bss:subdomain/service-catalog-service-levels`. One cross-domain contract names that capability as the Technical side: [`shared-services-management-to-packaging-dissemination-service-agreements`](../contracts/shared-services-management-to-packaging-dissemination-service-agreements.md). The `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing` is pt-016, not decided here.
