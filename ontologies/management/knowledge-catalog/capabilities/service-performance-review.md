---
id: mgmt:catalog/capability/service-performance-review
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/service-performance-review]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Shared services management row)
  - ontologies/management/domain-models/context-map.md (section 2, Shared Operations to the Business Support and Technical Teams; Other Durion teams, Business Support Team and Technical Team rows with Shared services management)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Service catalog & service levels, "service agreements", Two-way)
  - ontologies/management/domain-models/journey-map.md (Reviewing shared-service performance; Agreeing and renewing a shared-service agreement)
  - ontologies/management/knowledge-graph/graph.yaml (capability, role, mode and journey stages)
  - mgmt:catalog/capability/service-agreement-management
  - mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements
  - bss:catalog/contract/service-level-performance-reporting
  - bss:catalog/contract/service-satisfaction-measurement
  - bss:catalog/contract/team-usage-reporting
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-075)
---

# Service performance review

Reviews how the agreed services perform against their agreements, using usage and demand reporting (graph description).

This entry is written for what `mgmt:journey/service-performance-review` uses of it: stage 3, "Review against the agreement with the Management Team", and stage 6, "Follow-up at the next review". Its use in `mgmt:journey/service-agreement-lifecycle` (stage 6) and `tech:journey/technical-service-offering-cycle` (stage 4) is not specified here.

## Where it sits

Shared services management subdomain, Shared Operations domain, Management Team (domain map: "The service agreements with the Business Support and Technical Teams for the services they provide"). A subdomain says where the responsibility lives; it does not act.

The graph relates it to Business Support's Service usage & demand reporting ("source of usage and demand reports"). No context-map row carries those reports to Shared services management: the rows between the teams and this subdomain carry the agreements and, outward, the review reports and proposed improvements; none carries reports in (open question 1). Shared Operations publishes to the Business Support and Technical Teams as an open host service, with an anti-corruption layer at each team boundary (Management context map, section 2).

Agreeing a changed agreement sits in Service agreement management (`mgmt:capability/service-agreement-management`), not here; measuring and reporting performance, usage and satisfaction sit in Business Support's Service Management domain, not here.

## Roles

- Accountable: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`).
- The graph names no contributing role. The journey names Business Support's Service catalog owner (`bss:role/service-catalog-owner`) beside the agreement owner at stage 3, and the agreement owner alone at stage 6. No Technical Team role is named at either stage.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved (secondary: deterministic). Provider: in-house. Reason given in the graph: measures come from reporting by rule and AI can write the review; a role holder judges each result and what follows.

So the comparison of reported measures with the agreement is done by rule, an AI agent may draft the review, and nothing counts as the review's result until the Shared services agreement owner has approved it.

## Starts when

A review period or review point under a service agreement ends, or there is a pattern of complaints from Product Teams (journey trigger), and the measures for the service have been reported (stages 1 and 2). Neither the review period nor what counts as a pattern of complaints is defined (open question 3).

At stage 6: the next review falls due after improvements were agreed at stage 4.

## Ends when

The Shared services agreement owner has approved a review result for the service: how it performed against its agreement and published service levels, and, at stage 6, whether the improvements agreed at the previous review were made. The result is to hand for agreeing improvements (stage 4) and, where the agreement no longer matches reality, for a change to it in Service agreement management (journey outcome; journey "Leads to" the lifecycle journey).

## Exceptions

Settled by the sources:

- No service agreement is recorded for the service: there is nothing to review against (`mgmt:catalog/contract/service-agreement-management`, error `mgmt.not-found.service-agreement-not-found`).
- No service level performance report has been issued for the service: nothing is reviewed on assumed measures (Business Support's report sets nothing and is not assumed: `bss:catalog/contract/service-level-performance-reporting`, guarantee 2).
- A drafted review the agreement owner has not approved is not the review's result (graph mode reason).
- The review changes no agreement and no service by itself: a change to an agreement needs both sides' agreement in Service agreement management (`mgmt:catalog/contract/service-agreement-management`, guarantee 4).

Settled by a recorded decision:

- A review proposes improvements: they are proposals the providing team adopts or declines by its own consensus; a decline is recorded for follow-up, lasting shortfalls feed an agreement change in Service agreement management, and reports cross on their own context-map row (decisions-steward-survey.md, Shared Operations 11).
- A Technical Team service is reviewed like a Business Support one, on simple measures (Shared Operations 10; needs agreement from `tech-experimentation-innovation` and `bss-service-management`).

Not settled; each is an open question:

- What makes a shortfall lasting.
- Which simple measures a Technical Team service is reviewed on, and who reports them (journey gap, stage 2: no capability measures them yet).
- Whether the result is published to Product Teams (journey gap, stage 5).
- A review with no satisfaction result for the service.

## Rules it depends on

- [`bss:catalog/policy/usage-is-not-a-basis-for-charging`](../../../business-support/knowledge-catalog/policies/usage-is-not-a-basis-for-charging.md): the usage behind a review is never a basis for charging a team.
- [`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md): no content of any coaching reaches the review.

Recorded in the maps, not yet as catalog entries: Shared Operations to the Business Support and Technical Teams is an open host service with an ACL at each team boundary (Management context map, section 2); Business Support enables rather than gates (`CLAUDE.md`), restated for this review in the journey gap at stage 3.

## Used by

- `mgmt:journey/service-performance-review`, stage 3, "Review against the agreement with the Management Team", and stage 6, "Follow-up at the next review".
- Also, per the graphs (not specified here): `mgmt:journey/service-agreement-lifecycle`, stage 6; `tech:journey/technical-service-offering-cycle`, stage 4.

## Specification

[`../specifications/service-performance-review.feature`](../specifications/service-performance-review.feature)

## Contract

[`../contracts/service-performance-review.md`](../contracts/service-performance-review.md) (draft). No cross-domain contract: no context-map row carries the reports in; the result goes out on the review-report rows, which have no cross-domain contract yet (open questions 1 and 5).

## Open questions

1. **Reports into Shared services management.** No context-map row carries service level performance reports, usage reports or satisfaction results from Business Support's Service Management domain to Shared services management; Business Support has the same question as `bss.undecided.service-level-performance-report-readers` and in `mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements`, open question 5.
2. **A poor review.** Decided (Shared Operations 11): improvements are proposals, declines are recorded for follow-up, and lasting shortfalls feed an agreement change. What makes a shortfall lasting is not recorded. Decided 9 December 2026 (mgmt-075): the improvements go from Shared services management to the providing team's side as proposals, to Business Support's `bss:subdomain/service-catalog-service-levels` and, for the Technical Team, to the subdomain that provides the reviewed service (for the services in the Technical service-agreements row, Packaging & dissemination is the single contact point and the agreement names the providing subdomain: mgmt-076); the providing team's adoption or decline comes back and is recorded for follow-up. This is the existing two-way "Service review reports and proposed improvements" rows with those subdomains named.
3. **When a review is due.** The review period or review point, and what counts as a pattern of complaints from Product Teams, are not defined; Business Support's report period is also open (`bss:catalog/contract/service-level-performance-reporting`, open question 2).
4. **Technical Team services.** Decided (Shared Operations 10) that they are reviewed on simple measures. No capability measures them yet (journey gap, stage 2), and which measures is not recorded.
5. **Who hears the result.** Whether the result goes to Product Teams (journey gap, stage 5).
6. **Satisfaction.** Whether a review may be approved without a satisfaction result for the service.
7. **What a review compares.** What an agreement contains, and whether it states service levels or refers to the published ones, is open (`mgmt:catalog/capability/service-agreement-management`, open question 6); the review compares against both until that is settled.
8. **The Service catalog owner's part.** The journey names the Service catalog owner at stage 3; whether the providing side must agree the review result, or only takes part, is not recorded.
