---
id: bss:catalog/capability/security-monitoring
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/security-monitoring]
sources:
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Security operations & incident response; Scope decisions, Data management & security)
  - ontologies/business-support/domain-models/context-map.md (section 1, "security policies"; section 3, Security vendors & incident responders; section 4, Product Teams "incident handling")
  - ontologies/business-support/domain-models/journey-map.md (Responding to a security incident, stage 1)
  - bss:catalog/capability/security-incident-response
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-052)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 20)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
---

# Security monitoring

Watches Durion's systems and accounts for security events and raises alerts that need action (graph description, candidate).

This entry is written for one journey: *Responding to a security incident* (`bss:journey/security-incident-response`, stage 1, "Detection or report of a security event"). The other journeys that use it are listed under Used by.

## Where it sits

Security operations & incident response subdomain, Data Management & Security domain, Business Support Team: "Monitoring products, corporate systems and AI agent activity, and handling security incidents" (Business Support domain map). The domain covers "company-wide data and security, for every team including the Technical Team". A subdomain says where the responsibility lives; it does not act.

The graph relates it to Security policy & risk, "source of the policies monitored against" (context-map row "security policies": "Operations enforce the policies"). An external-party row links Security vendors & incident responders to this subdomain for "monitoring, incident response" (two-way, through an anti-corruption layer); the graph's provider is in-house, and whether outside monitoring is used is not recorded.

## Roles

- Accountable: Security incident responder (`bss:role/security-incident-responder`), "Responsibility for security monitoring and for coordinating the handling of security incidents".
- No contributing role is recorded.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-autonomous, with deterministic as a secondary mode. Provider: in-house. Reason: "Detection rules and AI triage watch continuously and raise only alerts needing action; a role tunes limits and reviews outcomes."

## Starts when

It runs continuously ("watch continuously", mode reason). In this journey, a security event in Durion's systems or accounts starts the journey's first stage.

## Ends when

For one event: an alert that needs action is raised for the Security incident responder, who takes it into Security incident response for triage (stage 2), or, out of working hours, it is received through Out-of-hours security response (stage 1). An event that needs no action raises no alert and stays among the triage outcomes for review.

## Exceptions

Settled by a recorded source:

- **Only alerts that need action are raised** (mode reason).
- **A person tunes the limits and reviews the outcomes**: the Security incident responder, after the fact (mode reason; role description).
- **Monitoring enforces policies; it sets none.** Policies are set in Security policy & risk (graph relation; context-map row "security policies").
- **An alert is not yet an incident.** Whether an event is a security incident, and how severe, is decided in Security incident response; the criteria are not defined (gap in `bss:journey/security-incident-response`, stage 2).
- **No emergency is declared here** ([policy](../policies/security-incidents-coordinated-below-declared-emergency.md)).
- **What is watched, and how events arrive** (decided 7 December 2026, Data Management & Security 1): Security operations & incident response watches products, corporate systems and AI agent activity. Each holder sends agreed security events: the Technical Team's trail tooling records the trail, and the holder's own observability forwards security events. The holders keep running their own systems; only agreed messages cross. **Decided 9 December 2026 (open register tech-076):** the row from the Technical Team's Reliability & observability practices to Security operations & incident response carries the security-event format as a published constraint from Business Support (content owned by Security policy & risk and Security operations), and a practice naming where a security cause passes to Security operations; Technical tooling forwards no security events at run time, each holder's own observability forwards them, and the Technical Team never decides whether a cause is a security incident. The row is drawn in both teams' maps by the cartographer. **Also (tech-052):** a row from MCP tool generation (Technical) to Security operations & incident response carries "Referral of a mapping that grants more than permissions.yaml allows" (customer-supplier). The remaining holders' rows are still to be added. Agent activity reaches monitoring from a Product Team's SRE, or by export from the Technical Team's Agent action observability; Business Support decides which of it reaches monitoring, and only agreed events do (Product Development 5; Product Ontology 20; Delivery Practices & Tooling 7).
- **An alert starts triage, not incident response** (decided 7 December 2026, Data Management & Security 5): any alert starts triage in Security operations & incident response; incident response starts once triage confirms.

Not settled; each is an open question:

- Which security events each holder sends (the "agreed" list), and the rows that carry them.
- What "needs action" means while no classification or severity rating exists.

## Rules it depends on

- [Security incidents are coordinated in Business Support below the level of a declared emergency](../policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft).
- Security policies set in Security policy & risk ("Operations enforce the policies", context-map row) ([Security policies are published once, for every team](../policies/security-policies-published-once-for-every-team.md)).

## Used by

- `bss:journey/security-incident-response`, stage 1, beside Out-of-hours security response, Reliability monitoring (Product Team) and Incident intake and reporting (Product Team).
- Also, per the graphs: `bss:journey/security-policy-lifecycle` (6), `bss:journey/agent-and-service-identity-lifecycle` (5), `mgmt:journey/break-glass-access` (5), `pt:journey/security-incident-product-side` (1).

## Specification

[`../specifications/security-monitoring.feature`](../specifications/security-monitoring.feature)

## Contract

[`../contracts/security-monitoring.md`](../contracts/security-monitoring.md) (draft).

## Open questions

1. **Which events each holder sends.** Decided (Data Management & Security 1): products, corporate systems and AI agent activity are watched, and each holder sends agreed security events through its own observability, with the trail recorded by the Technical Team's trail tooling. Still open: which events are agreed with each holder (Product Teams, Workplace technology & support), and the context-map rows that carry them (needs agreement from `tech-delivery-practices-tooling` and `tech-ai-agent-engineering`).
2. **What "needs action" means.** The classification and severity rating of security events are not defined (journey stage 2 gap), so the limits AI triage applies cannot be stated.
3. **Outside monitoring.** Whether monitoring is bought from security vendors (external-party row) or kept in-house (graph provider) is not recorded; who buys it within which limit is not recorded either.
4. **Personal data in monitoring.** Watching accounts means watching activity tied to people. What is collected, who may see it, how long it is kept (Records management & retention) and what privacy requirements apply are not recorded; Privacy & data protection is not linked.
5. **Limits.** How limits are tuned, and whether a change of limits needs anything beyond the Security incident responder's decision, is not recorded. The AI-autonomous mode leaves no unattended operation for it in the tool design.
6. **Legal points.** Whether any law limits or requires monitoring of systems and accounts, including employees' use of work accounts, in the US (federal; the states where people work, which are not listed) or in Canada: no source in the RAG.
