---
id: bss:catalog/capability/demand-and-capacity-planning
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/demand-and-capacity-planning]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
---

# Demand and capacity planning

Turning usage into a view of demand so Business Support can plan where its capacity is needed. This entry is limited to what the journey *Hiring a Business Support Team member* uses of it: the view of demand from which the team recognises that it lacks capacity.

## Where it sits

Subdomain **Service usage & demand reporting**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "What each team uses, reported transparently, to plan Business Support's capacity (not to charge teams)".

The graph relates the capability to Service catalog & service levels ("destination of demand for capacity planning") and to Project management in Team Management ("planning of the team's work against the demand").

## Roles

- **Accountable:** Service demand analyst (`bss:role/service-demand-analyst`).
- **Contributing:** Service catalog owner (`bss:role/service-catalog-owner`): "Catalog changes arising from the demand view".
- **In the hiring journey, stage 1:** the Business Support work coordinator and the Business Support membership coordinator use the view of demand in Team capacity planning and Staffing needs identification, which sit in Team Management.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI forecasts demand from usage, but deciding where capacity goes is a judgement a role holder must approve and answer for."

*Proposed (shape only):* the result is called the **demand view**; it is proposed from recorded usage and relied on once the Service demand analyst has approved it. What the approval covers is open question 1.

## Starts when

In `bss:journey/member-hiring`, stage 1, "Identification of the staffing need": the team looks at whether it has the skills or capacity to deliver its services (journey trigger: "The team identifies skills or capacity it lacks to deliver its services"). The journey map gives no separate trigger for this capability inside the stage. In `bss:journey/demand-and-capacity-planning` the trigger is "A planning period begins, or the demand view shifts"; no planning period is defined.

## Ends when

An approved demand view is available to the team's own capacity planning and staffing needs identification (stage 1). Whether a vacancy is opened is then the team's decision by consensus (stage 2), not an outcome of this capability.

## Exceptions

Settled by a recorded source:

- **The demand view is asked for as a basis for charging a team.** It is never used for that ([usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md)).
- **Coaching content.** Coaching content stays behind a confidentiality wall; only anonymised patterns, agreed outcomes and, on escalation, the list of steps already taken cross it (context map, design principle 3). The demand view carries none of it.

Not settled; each is an open question:

- No usage has been recorded for a service (for example a new service).
- Unmet or unlisted requests: whether they count as usage or are kept separately is not decided (gap in `bss:journey/unlisted-request-handling`).
- Demand that does not show in usage (new ventures, retiring products, new obligations) has no defined route into the view (gap in `bss:journey/demand-and-capacity-planning`).
- The demand view is not approved: what happens next is not recorded.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft; written with this entry from the domain map).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), for the decision that follows in stage 2. That entry is worded for a Product Team; for the Business Support Team the same rule rests on the domain map ("Making the team's own collective decisions by consensus").
- The confidentiality wall around coaching (context map, design principle 3; domain map, Decisions from review, "What is shared on escalation?"). Recorded, but no catalog entry exists; it belongs to Coaching & Advice.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 1, Identification of the staffing need.
- Also, per the journey map (not taken through phase 5): `bss:journey/capacity-and-staffing-review` stage 1; `bss:journey/capacity-shortfall-response` stage 1; `bss:journey/demand-and-capacity-planning`; `bss:journey/new-service-introduction` stage 1; `bss:journey/service-change-or-retirement` stage 1; `bss:journey/unlisted-request-handling` stage 4; `bss:journey/method-library-review` stage 3; `bss:journey/external-training-programme-adoption` stage 1. Their uses (forecasting by planning period, catalog changes, shortfall detection) are outside this entry.

## Specification

[`../specifications/demand-and-capacity-planning.feature`](../specifications/demand-and-capacity-planning.feature)

## Contract

[`../contracts/demand-and-capacity-planning.md`](../contracts/demand-and-capacity-planning.md) (draft)

## Personal data

The sources describe usage by team ("What each team uses"), not by person. Whether a usage record names the person who made a request is not defined; the demand view is written here as holding no personal data. Nothing about a person is stored in this repository.

## Open questions

1. **What the Service demand analyst approves.** The graph's reason for the mode says "deciding where capacity goes is a judgement a role holder must approve". Team capacity planning (Team Management) has the team approve the balance of capacity and demand, and the journey has the team decide on a vacancy by consensus. This entry and its specification take the narrower reading: the analyst approves the demand view, and where capacity goes stays with the team. Not decided.
2. **No context-map row carries the demand view to Team Management.** The only row is inside Service Management (Service usage & demand reporting to Service catalog & service levels, "demand for capacity planning"), and "Four of the five Team Management subdomains have no recorded links yet (all but Consensus decisions & escalation)"; Project management is one of the four. The graph relates the capability to Project management. So no agreed message and no cross-domain contract exists for the hand-over this journey relies on.
3. **Why the context-map row ends in Service catalog & service levels** when the capacity itself is planned in Team Management is not explained in the sources.
4. **Overlap with Team capacity planning** (`bss:capability/team-capacity-planning`, "Balancing the team's available capacity against expected demand"): where this capability ends and that one starts rests on the two graph descriptions only.
5. **Unmet and unlisted requests**, and demand from outside usage: see Exceptions.
6. **Planning period** and how often the demand view is renewed: not defined.
7. **Confidential services.** What a usage record may hold about a coaching request is not decided (gap in the service request journey), so how coaching demand appears in the view is open beyond "no content".
8. **How capacity needs feed into Business Support's funding** (an agreed percentage of total company profits) is not decided.
9. **Role question, parked:** who holds the Service demand analyst role is a role question for the Management domain map's open questions.
