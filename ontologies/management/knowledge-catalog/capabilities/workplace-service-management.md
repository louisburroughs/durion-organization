---
id: mgmt:catalog/capability/workplace-service-management
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/workplace-service-management]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Workplace technology & support; Decisions from review, who runs workplace technology and buys for the corporation; who plans the company's internal (non-product) systems and disposes of old equipment; where granting a new employee's access sits, 4 December 2026)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md (Planning workplace technology and internal systems, stage 2; Resolving a workplace support request, stages 1 and 5)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/capability/workplace-user-support
  - mgmt:catalog/contract/workplace-technology-planning
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
---

# Workplace service management

Defining how workplace technology support is offered, requested and resolved, and measuring its performance and cost.

**Scope of this draft.** Written for the journey *Planning workplace technology and internal systems* (`mgmt:journey/workplace-technology-planning-cycle`, stage 2, "Review of current systems and service performance"). It covers **measuring the performance and cost of workplace technology support against how support is offered, and giving that measure to the review**, together with the approval that makes "how support is offered" stand, because the measure has nothing to be taken against without it. The intake of a single support request and its closure and measurement (`mgmt:journey/workplace-support-request`, stages 1 and 5) are described only where the same sources settle them.

*Proposed (shape only):* two names no source gives.

- The **support offering**: how workplace technology support is offered, requested and resolved, as approved.
- The **support performance summary**: the performance and cost of workplace technology support over a period, taken against the support offering, with the recurring problems and needs that support requests show, by kind and never by person.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team: "devices, company software and services, and support for the people who use them, within Business Support's security and access policies" (Management domain map). A subdomain says where the responsibility lives; it does not act.

Graph relation (a candidate): Shared services management, "shared practice of reviewing services against what was agreed". Both subdomains are in Shared Operations.

What it does not hold:

- **Resolving a request.** That is [Workplace user support](workplace-user-support.md) (same subdomain).
- **The workplace technology plan.** The plan is made in [Workplace technology planning](workplace-technology-planning.md) and agreed by consensus at stage 5 of this journey. Service management gives the review a measure; it changes nothing in the plan.
- **Granting access.** Access is granted, reviewed and revoked in Business Support's Identity & access management (Decisions from review, 4 December 2026). The support offering grants none.
- **The security and access policies.** They sit in Business Support; the support offering works within them.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Workplace support agent (`mgmt:role/workplace-support-agent`).
- Contributing: Workplace technology planner (`mgmt:role/workplace-technology-planner`; fit of the support offering with the workplace technology plan).
- In this journey's stage, per the journey map: Workplace technology planner and Workplace technology administrator (`mgmt:role/workplace-technology-administrator`). The Workplace support agent is not listed in the stage; see Open questions.

## How it is done

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can design the support offer and performance and cost are measured by rule; a role holder approves how support is offered. In this draft the thing a role holder approves is the support offering; the measure is taken by rule and is approved by nobody.

## Starts when

In this journey: a planning point in the Management Team's own budget cycle, or a significant change in needs, brings the review of current systems and service performance (the journey's trigger and stage 2, candidates). Which planning points there are is not recorded.

## Ends when

The review has the performance and cost of support over the period and the recurring problems and needs, by kind. In the journey the outcome this feeds is "a review of the current systems against" the agreed plan.

## Exceptions

Settled by a recorded decision or a catalog rule:

- The support offering would have support grant, change or remove access: it does not stand on that point; access is granted in Identity & access management.
- The support offering must stay within Business Support's security and access policies ([policy](../policies/workplace-technology-within-security-and-access-policies.md)).

Not settled; each is an open question:

- No support offering has been approved, so there is nothing agreed to take the measure against.
- Which measures of performance are used, and over what period.
- Where the cost of support comes from.
- The measure shows the support offering does not fit the workplace technology plan: what follows, beyond a change to the offering being proposed.
- The period holds no support requests.
- Whether a measure may be taken by person (the person who asked, or the person who resolved).

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).
- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft).
- The capability's candidate mode ("a role holder approves how support is offered"). A candidate, not a rule.
- No rule states how support is offered, what is measured or what counts as good performance. None was written: no domain map, decision or operating-model passage states one.

## Used by

- `mgmt:journey/workplace-technology-planning-cycle`, stage 2, "Review of current systems and service performance".
- Also, per the graph, and not covered by this draft: `mgmt:journey/workplace-support-request`, stage 1 ("Intake of the request") and stage 5 ("Closure and measurement").

## Specification

[`../specifications/workplace-service-management.feature`](../specifications/workplace-service-management.feature)

## Contract

[`../contracts/workplace-service-management.md`](../contracts/workplace-service-management.md) (draft)

## Open questions

1. **What "how support is offered" contains.** No source states it. In particular, whether the limits within which AI resolves a support request on its own (glossary, "Limits set for AI (workplace support)"; [Workplace user support](workplace-user-support.md), open question 1) are part of the support offering, and so set here: Shared Operations 15 says AI acts "within the limits set in the capability's approved offering", read here as the support offering, with a person confirming each irreversible or outward effect. What else the offering contains is not recorded.
2. **Which measures of performance are used, over what period, and what they are compared with.** The graph says performance is "measured by rule"; no rule is recorded. No target, service level or time limit is in the repository, and none is stated here.
3. **Where the cost of support comes from.** The graph has the capability measure cost; no source says where the cost is held (the books, the Management Team's budget, vendor invoices in Payables) and no context-map row carries it to Workplace technology & support.
4. **Who approves the support offering.** This draft follows the graph: the accountable role, the Workplace support agent. Whether the role that gives support should also approve how it is offered, and whether the Workplace technology planner must accept its fit with the plan, are role questions and not decided.
5. **Who takes part in stage 2.** The journey map lists the Workplace technology planner and the Workplace technology administrator for the stage; the capability's accountable role, the Workplace support agent, is not listed.
6. **What "reviewing services against what was agreed" shares with Shared services management.** The graph relation is a candidate; whether the support offering is a service agreement of the kind Shared services management keeps with the Business Support and Technical Teams is not recorded.
7. **Whether a measure may be taken by person.** The planning contract takes recurring problems and needs "by kind and never by person"; this draft holds the whole summary to that. Whether performance may be measured for the person who resolved a request is not recorded, and what the law says about it is not in the RAG (see the notes' evidence needed).
8. **What follows when support performs badly or does not fit the plan.** This draft has a change to the support offering proposed; whether anything else follows (a vendor matter, a change to the plan) is not recorded.
9. **The capability's other uses** (how a request is made at intake; closure and measurement of one request) are not written. How a person makes a support request is left open by the tool design of Workplace user support, which points here.
