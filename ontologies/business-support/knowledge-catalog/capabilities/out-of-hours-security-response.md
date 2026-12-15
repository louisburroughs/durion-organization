---
id: bss:catalog/capability/out-of-hours-security-response
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/out-of-hours-security-response]
sources:
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review, emergencies and break-glass access)
  - ontologies/business-support/domain-models/context-map.md (section 4, Product Teams "incident handling")
  - ontologies/business-support/domain-models/journey-map.md (Responding to a security incident, stage 1)
  - ontologies/product-team/domain-models/journey-map.md (Handling a security incident in the product, stage 1; On-call arrangement, stage 3)
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - bss:catalog/capability/security-incident-response
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - pt:catalog/capability/on-call-and-operating-procedures
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
---

# Out-of-hours security response

Keeps someone reachable outside working hours to receive a security alert or report and start the incident response (graph description, candidate).

This entry is written for one journey: *Responding to a security incident* (`bss:journey/security-incident-response`, stage 1, "Detection or report of a security event"). The other journeys that use it are listed under Used by.

## Where it sits

Security operations & incident response subdomain, Data Management & Security domain, Business Support Team. A subdomain says where the responsibility lives; it does not act.

The graph relates it to the Product Team's SRE, "point reached for incidents in its product" (context-map rows "incident handling", two-way, in both teams' maps), and to the Management Team's Workplace technology & support, "point reached for corporate accounts and break-glass access". No context-map row links Security operations & incident response with Workplace technology & support.

A Product Team's own on-call duty for its product is the team's (Product Team glossary, "On-call duty"); this capability is Business Support's security route that the team's on-call members connect to (`pt:journey/on-call-arrangement`, stage 3).

## Roles

- Accountable: Security incident responder (`bss:role/security-incident-responder`). **The Board, 10 December 2026 (R-08, bss3-076):** the out-of-hours on-call rotation is held by the Security incident responder role, in turn.
- Contributing: Access administrator (`bss:role/access-administrator`) (R-08).
- On the other side: the Product Team's Site reliability engineer (`pt:role/site-reliability-engineer`) and Incident coordinator (`pt:role/incident-coordinator`) (`pt:journey/security-incident-product-side`, stage 1; `pt:journey/on-call-arrangement`, stage 3); the Management Team's Workplace technology administrator (`mgmt:role/workplace-technology-administrator`) for corporate accounts (graph relation; no row).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted, with AI-autonomous as a secondary mode. Provider: in-house. Reason: "AI can receive and triage alerts out of hours, but a reachable person must be able to start the response."

## Starts when

Outside working hours, a security alert is raised (by Security monitoring) or a security incident is reported (by a person, a team, a customer or a vendor: journey trigger).

## Ends when

A reachable person has started the incident response, which then goes on in Security incident response (stage 2); for an incident in a product, the Product Team's SRE has been reached; for corporate accounts or break-glass access, Workplace technology & support is to be reached (no route recorded).

## Exceptions

Settled by a recorded source:

- **A person starts the response.** AI may receive and triage out of hours; a reachable person must be able to start the response (graph mode reason).
- **Product incidents bring in the team.** The Product Team's SRE is the point reached for incidents in its product, and handling is joint ([cross-domain contract](../contracts/security-operations-incident-response-to-sre-incident-handling.md)).
- **No break-glass access is held here.** Emergency (break-glass) access is held in the Management Team's Workplace technology & support ([Business Support policy](../policies/emergency-access-not-held-in-identity-access-management.md); [Management policy](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), point 5); this capability reaches it, and holds and uses none.
- **No emergency is declared here.** Out of hours as in hours, an incident that crosses teams or cannot wait for consensus is referred through Security incident escalation ([policy](../policies/security-incidents-coordinated-below-declared-emergency.md)).
- **An on-call rotation of roles answers** (decided 7 December 2026, Data Management & Security 5). **Which role holds it** (The Board, 10 December 2026, R-08): the Security incident responder, in turn; the Access administrator contributes.
- **When nobody answers**, the alert or report escalates to the Management Team's emergency route (Data Management & Security 5).
- **Customer reports out of hours come straight here**, not through the team's SRE; in working hours they come through the SRE (Data Management & Security 5).
- **What arrives starts triage**; incident response starts once triage confirms (Data Management & Security 5).

Not settled; each is an open question:

- What "working hours" are, how the role on call is reached, and how fast. (Which role holds the rotation is answered by R-08.)
- The route to Workplace technology & support.

## Rules it depends on

- [Security incidents are coordinated in Business Support below the level of a declared emergency](../policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft).
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).
- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management Team, draft), point 5.

## Used by

- `bss:journey/security-incident-response`, stage 1, beside Security monitoring, Reliability monitoring (Product Team) and Incident intake and reporting (Product Team).
- Also, per the graphs: `pt:journey/security-incident-product-side` (1), `pt:journey/on-call-arrangement` (3).

## Specification

[`../specifications/out-of-hours-security-response.feature`](../specifications/out-of-hours-security-response.feature)

## Contract

[`../contracts/out-of-hours-security-response.md`](../contracts/out-of-hours-security-response.md) (draft).

## Open questions

1. **Reachability.** Decided (Data Management & Security 5): an on-call rotation of roles answers. Which role holds the rotation is answered (The Board, 10 December 2026, R-08): the Security incident responder, in turn, with the Access administrator contributing. Still open: working hours, how the role on call is reached and how quickly they answer. Durion's people work remotely across the US (time zones not recorded). A member's out-of-hours duty in Business Support would be a Responsibilities & TMLUs matter of the team's own; not decided.
2. **When nobody answers.** Decided (Data Management & Security 5): the alert or report escalates to the Management Team's emergency route (the existing context-map row "Emergency referrals to the Management Team"). How long to wait before escalating is not recorded.
3. **Corporate accounts and break-glass access.** The graph relates this capability to Workplace technology & support; no context-map row carries the hand-over, nor how break-glass access is invoked during an incident (gap in `bss:journey/security-incident-response`, stage 3). Needs agreement from `mgmt-shared-operations`.
4. **What the Product Team's on-call members are given to reach it** (`pt:catalog/capability/on-call-and-operating-procedures`, open question 6). Needs agreement from `pt-product-development`.
5. **Customer reports out of hours.** Decided (Data Management & Security 5): out of hours a customer's report goes straight to this capability. Still open: which Product Team capability passes it on, and the context-map row that carries it (Product Team's Incident intake and reporting contract, open question 7; needs agreement from `pt-customer-experience` and `pt-product-development`).
6. **Technical Team.** No row links the Technical Team with Security operations & incident response.
7. **Legal points.** Whether working time, on-call pay or rest rules affect an out-of-hours duty depends on the US states where the people on duty work (not listed) and, in Canada, on the province; no source in the RAG. This is an employment matter for the Management Team, noted only.
