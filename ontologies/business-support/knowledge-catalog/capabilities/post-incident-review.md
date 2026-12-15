---
id: bss:catalog/capability/post-incident-review
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/post-incident-review]
sources:
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review, "Does Business Support lead emergencies that cross teams?")
  - ontologies/business-support/domain-models/context-map.md (section 1, "security policies"; section 4, Product Teams "incident handling"; Management Team rows)
  - ontologies/management/domain-models/journey-map.md (Declaring and coordinating an emergency, stages 6 and 7)
  - ontologies/business-support/domain-models/journey-map.md (Responding to a security incident, stage 7)
  - ontologies/product-team/domain-models/journey-map.md (Handling a security incident in the product, stage 7)
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/capability/security-incident-response
  - bss:catalog/capability/security-policy-and-standards
  - bss:catalog/capability/security-risk-assessment
---

# Post-incident review

Reviews each security incident afterwards and feeds lessons back into policy, risk assessment and team practice (graph description, candidate).

This entry is written for one journey: *Declaring and coordinating an emergency* (`mgmt:journey/cross-team-emergency`, stage 7, "Review and feedback into the continuity plan and risk register"). The other journeys that use it are listed under Used by.

## Where it sits

Security operations & incident response subdomain, Data Management & Security domain, Business Support Team. A subdomain says where the responsibility lives; it does not act.

The graph relates it to Security policy & risk, "destination of lessons for policy and risk", a subdomain of the same domain (shared kernel, Business Support context map, section 2). Policies are set there (domain map: "Security policies, standards and security risk assessment"), not here.

## Roles

- Accountable: Security incident responder (`bss:role/security-incident-responder`).
- Contributing: Security risk architect (`bss:role/security-risk-architect`), "Feeding of lessons into policy and risk assessment".
- For a product incident, the Product Team's Incident coordinator (`pt:role/incident-coordinator`) in a joint review (`pt:journey/security-incident-product-side`, stage 7, "Joint post-incident review").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-led and human-approved. Provider: in-house. Reason: "AI can build the timeline and draft lessons; a role approves findings with the affected team before they change policy."

## Starts when

- In general: a security incident has been contained and recovered ("afterwards"; `bss:journey/security-incident-response`, stage 7 follows containment and recovery).
- In this journey: the emergency has been closed and returned to the teams (stage 6). Enterprise risk closes the emergency (Management domain map, Decisions from review, steward survey Risk & Compliance 1; open register mgmt-099).

## Ends when

The findings are approved and the lessons have been handed on: for policy and risk assessment, to Security policy & risk; for team practice, to the affected team. In this journey the outcome also asks that lessons reach the continuity plan and the risk register; no context-map row carries lessons from Security operations & incident response to Enterprise risk (open question 2).

## Exceptions

Settled by a recorded source:

- **Findings are approved by a person with the affected team before they are relied on** (graph mode reason, candidate).
- **The review changes no policy.** Lessons go to Security policy & risk, where policies are set (graph relation; domain map). Operations enforce the policies (context-map row "security policies").
- **Lessons for a team's practice are advice.** Business Support advises and enables rather than gates (domain map, team description; `CLAUDE.md`, context-map design rules: interfaces to Product Teams are services, never routine approval gates). The team decides its own practice.
- **A product incident is reviewed jointly with the Product Team** (`pt:journey/security-incident-product-side`, stage 7). The product side of the review sits in the Product Team's own Post-incident review (`pt:capability/post-incident-review`).
- **It reviews the security incident, not the Management Team's coordination.** The post-incident reviews belong to the teams, and no capability names a corporate review of a declared emergency (gap in `mgmt:journey/cross-team-emergency`, stage 7). Whether such a review exists is open.

## Rules it depends on

- [Security incidents are coordinated in Business Support below the level of a declared emergency](../policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft).
- Security policies set in Security policy & risk ("Operations enforce the policies", context-map row; [Security policies are published once, for every team](../policies/security-policies-published-once-for-every-team.md)).
- No rule on what a review must cover, how soon it must be held, or how long its record is kept is recorded.

## Used by

- `mgmt:journey/cross-team-emergency`, stage 7, beside Continuity plan exercising and Enterprise risk register (Management Team) and Post-incident review (Product Team).
- Also, per the graphs: `bss:journey/security-incident-response` (7), `bss:journey/security-policy-lifecycle` (1), `bss:journey/security-risk-assessment-cycle` (2), `pt:journey/security-incident-product-side` (7).

## Specification

[`../specifications/post-incident-review.feature`](../specifications/post-incident-review.feature)

## Contract

[`../contracts/post-incident-review.md`](../contracts/post-incident-review.md) (draft).

## Open questions

1. **A corporate review of a declared emergency.** No capability names one (stage 7 gap). Should this review cover the coordination of a declared emergency, should the Management Team hold its own, or neither? Needs agreement from `mgmt-risk-compliance`.
2. **Lessons to the continuity plan and the risk register.** The journey outcome asks for it; no context-map row carries lessons from Security operations & incident response to Enterprise risk. The existing row "Security policy & risk | security risk | Out to the team" leaves from Security policy & risk, which suggests lessons reach the risk register through a security risk assessment, but no source says so.
3. **What "with the affected team" means**: whether the team agrees the findings, is consulted, or approves the parts about its own product.
4. **What the review record holds about people** (for example accounts compromised or who did what), who may read it and how long it is kept; Records management & retention is not linked.
5. **Lessons to a team's practice** reach a Product Team through the row "incident handling"; the cross-domain contract for that row ([`security-operations-incident-response-to-sre-incident-handling`](../contracts/security-operations-incident-response-to-sre-incident-handling.md)) does not list lessons among what it exposes. The Technical Team and the Management Team's corporate systems have no row with Security operations & incident response.
6. **Legal duties.** Whether any law requires a review of a security incident or a record of it, or sets how long such a record is kept, in the US (federal; the states involved, which are not listed) or in Canada: no source in the RAG.
