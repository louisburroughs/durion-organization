---
id: mgmt:catalog/capability/service-performance-review
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/service-performance-review]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Shared services management row)
  - ontologies/management/domain-models/context-map.md (section 2, Shared Operations to the Business Support and Technical Teams; Other Durion teams, Business Support Team and Technical Team rows with Shared services management)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Service catalog & service levels, "service agreements", Two-way)
  - ontologies/management/domain-models/journey-map.md (Reviewing shared-service performance; Agreeing and renewing a shared-service agreement)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, role, mode and journey stages; none agreed)
  - mgmt:catalog/capability/service-agreement-management
  - mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements
  - bss:catalog/contract/service-level-performance-reporting
  - bss:catalog/contract/service-satisfaction-measurement
  - bss:catalog/contract/team-usage-reporting
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
---

# Service performance review

Reviews how the agreed services perform against their agreements, using usage and demand reporting (graph description).

This entry is written for what `mgmt:journey/service-performance-review` uses of it: stage 3, "Review against the agreement with the Management Team", and stage 6, "Follow-up at the next review". Its use in `mgmt:journey/service-agreement-lifecycle` (stage 6) and `tech:journey/technical-service-offering-cycle` (stage 4) is not specified here.

## Where it sits

Shared services management subdomain, Shared Operations domain, Management Team (domain map: "The service agreements with the Business Support and Technical Teams for the services they provide"). A subdomain says where the responsibility lives; it does not act.

The graph relates it to Business Support's Service usage & demand reporting ("source of usage and demand reports"). No context-map row carries those reports to Shared services management: the only rows between the two teams for this subdomain carry "Service agreements" (Business Support) and "Service agreements for research, tools and methods" (Technical Team) (open question 1). Shared Operations publishes to the Business Support and Technical Teams as an open host service, with an anti-corruption layer at each team boundary (Management context map, section 2).

Agreeing a changed agreement sits in Service agreement management (`mgmt:capability/service-agreement-management`), not here; measuring and reporting performance, usage and satisfaction sit in Business Support's Service Management domain, not here.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`).
- The graph names no contributing role. The journey names Business Support's Service catalog owner (`bss:role/service-catalog-owner`) beside the agreement owner at stage 3, and the agreement owner alone at stage 6. No Technical Team role is named at either stage.

## How it is done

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

Not settled; each is an open question:

- What follows a poor review (journey gap, stage 3: "Shared-services review enables rather than gates; what follows from a poor review is not decided").
- A Technical Team service: there is no measurement of its performance or satisfaction (journey gap, stage 2).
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

[`../contracts/service-performance-review.md`](../contracts/service-performance-review.md) (draft). No cross-domain contract: no context-map row carries the reports in or the review result out (open questions 1 and 5).

## Open questions

1. **Reports into Shared services management.** No context-map row carries service level performance reports, usage reports or satisfaction results from Business Support's Service Management domain to Shared services management; Business Support has the same question as `bss.undecided.service-level-performance-report-readers` and in `mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements`, open question 5.
2. **A poor review.** What follows a poor review: improvements only, a change to the agreement, or something else; the journey gap says the review enables rather than gates, and nothing more is recorded.
3. **When a review is due.** The review period or review point, and what counts as a pattern of complaints from Product Teams, are not defined; Business Support's report period is also open (`bss:catalog/contract/service-level-performance-reporting`, open question 2).
4. **Technical Team services.** No capability measures their performance or satisfaction (journey gap, stage 2); how such a service is reviewed is not recorded.
5. **Who hears the result.** Whether the result goes to Product Teams (journey gap, stage 5), and over which row it reaches Business Support's Service catalog & service levels or Team Management and the Technical Team's Team Management for improvement actions.
6. **Satisfaction.** Whether a review may be approved without a satisfaction result for the service.
7. **What a review compares.** What an agreement contains, and whether it states service levels or refers to the published ones, is open (`mgmt:catalog/capability/service-agreement-management`, open question 6); the review compares against both until that is settled.
8. **The Service catalog owner's part.** The journey names the Service catalog owner at stage 3; whether the providing side must agree the review result, or only takes part, is not recorded.
