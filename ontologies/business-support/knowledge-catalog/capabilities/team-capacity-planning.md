---
id: bss:catalog/capability/team-capacity-planning
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/team-capacity-planning]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-054)
---

# Team capacity planning

Balancing the team's available capacity against expected demand for its services. It is the Business Support Team's own planning of whether it can carry the work asked of it; where it cannot, the shortfall is shown so the team can decide what to do.

## Where it sits

Subdomain **Project management**, in the Business Support Team's **Team Management** domain: "Planning and coordinating the team's own work, matching it to members' commitments and tracking progress" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Service usage & demand reporting, in the Service Management domain: "source of demand for capacity planning". That subdomain reports what each team uses "to plan Business Support's capacity (not to charge teams)" (domain map).

## Roles

- **Accountable:** Business Support work coordinator (`bss:role/bss-work-coordinator`).
- **Contributing:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`): "Staffing needs arising from capacity shortfalls".
- **In the hiring journey, stage 1:** also the Service demand analyst (`bss:role/service-demand-analyst`), through Demand and capacity planning.

The work coordinator is accountable for the balance being drawn up: the role drafts it and confirms that the record matches what the team agreed. The balance itself binds the team, so it is agreed by the team's consensus, not approved by the role (steward survey, Team Management 4, 7 December 2026). What the team does about a shortfall is the team's decision, by consensus.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI can forecast demand against capacity; the team approves the balance because it changes members' workload." "The team approves" means the team's consensus (steward survey, Team Management 4).

## Starts when

A view of expected demand for the team's services is to be set against the team's available capacity. In `bss:journey/member-hiring` this is stage 1, "Identification of the staffing need". It also starts in the team's planning cycle and its capacity review (see Used by).

## Ends when

A capacity balance agreed by the team's consensus exists, showing either that capacity covers expected demand or where it falls short. A shortfall is made known to the Business Support membership coordinator as a possible staffing need and passes to Staffing needs identification (`bss:capability/staffing-needs-identification`).

Deciding what to do about a shortfall (hire, reallocate, use outside help, change the service) is outside this capability: it is the team's consensus decision (`bss:journey/capacity-and-staffing-review`, stage 3; `bss:journey/member-hiring`, stage 3). When the team is short of capacity, the team decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits, and in both cases only after its own budget check in Operating budget management (steward survey, Team Management 9, 7 December 2026).

## Exceptions

Settled by the sources:

- **A balance is not agreed by consensus.** It does not stand and changes nobody's workload (graph, mode reason; steward survey, Team Management 4).
- **A shortfall does not itself open a vacancy.** Opening one is the team's decision by consensus (`bss:journey/member-hiring`, stage 3).
- **A shortfall does not itself engage outside help.** Neither a staffing need nor outside help follows without the team's consensus, after its own budget check (steward survey, Team Management 9).

Not settled; each is an open question:

- No view of expected demand exists, or the team's available capacity is not set out.
- How capacity and demand are measured, and when a difference counts as a shortfall.

## Rules it depends on

No new rule is written for this capability.

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), for what follows a shortfall. That entry is worded for a Product Team; for the Business Support Team the same rule rests on the domain map ("Making the team's own collective decisions by consensus") and the operating model ("Teams must reach consensus on collective decisions").
- Domain map, Service usage & demand reporting: usage is reported "to plan Business Support's capacity (not to charge teams)". No catalog entry states this yet; it belongs to Service Management.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 1, Identification of the staffing need.
- `bss:journey/capacity-and-staffing-review`, stage 1, Comparison of demand with capacity.
- `bss:journey/team-work-planning-cycle`, stage 1, Gathering of demand and work items.
- `bss:journey/demand-and-capacity-planning`, stage 3, Matching of demand to team capacity.
- `bss:journey/capacity-shortfall-response`, stage 3, Choice of remedy.
- `bss:journey/new-service-introduction`, stage 7, Capacity for the new service.

Only the first has been taken through these phases.

## Specification

[`../specifications/team-capacity-planning.feature`](../specifications/team-capacity-planning.feature)

## Contract

[`../contracts/team-capacity-planning.md`](../contracts/team-capacity-planning.md) (draft)

## Personal data

The team's available capacity rests on what its members have committed to. A member's commitments are personal data and are held in Responsibilities & TMLUs, in the team's own records. No TMLU content is held in this capability or in this repository.

## Open questions

1. **What "available capacity" is measured from.** The domain map speaks of "members' commitments"; the graph description says only "available capacity". Whether the balance uses the commitments in members' TMLUs, and at what level of detail, is not recorded.
2. **When a difference is a shortfall**, and when a shortfall is lasting enough to become a staffing need. No source gives a measure or a period.
3. Settled; no longer open: the balance is agreed by the team's consensus; the work coordinator drafts it and confirms the record's wording (steward survey, Team Management 4, 7 December 2026).
4. **No context-map row carries the view of demand** from Service usage & demand reporting (Service Management) to Project management (Team Management). The only row for it runs to Service catalog & service levels ("demand for capacity planning").
5. **How this capability and Demand and capacity planning (`bss:capability/demand-and-capacity-planning`) divide the work.** Both speak of planning capacity; the graph places one in Service Management (turning usage into a view of demand) and this one in Team Management.
6. **Using outside services for the team's own capacity** is allowed within limits, and the choice between it and a staffing need is the team's consensus after its own budget check (steward survey, Team Management 9). Still open: no Team Management capability covers buying the help for the team itself (`bss:journey/capacity-and-staffing-review`, stage 3, gap); Service Management 1 places the purchase stage in the shortfall journey.
7. **Role question, parked:** who holds the Business Support work coordinator role is a role question for the Management domain map's open questions.
