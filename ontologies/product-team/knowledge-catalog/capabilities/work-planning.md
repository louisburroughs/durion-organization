---
id: pt:catalog/capability/work-planning
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/work-planning]
sources:
  - mgmt:rag/organizational-operating-model
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/contract/commitment-and-capacity-matching
  - pt:catalog/contract/product-retirement-execution
  - pt:catalog/contract/roadmap-prioritization
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 17)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-064)
---

# Work planning

Turning roadmap items, and work that lands on the team from other journeys (or, for a declared mandatory change, through Mandatory change planning), into planned work for the team, before it is matched to commitments (steward survey, Management 6 and 17; open register, pt-064). The team does this for itself: "The team manages its own projects; there is no project manager role above it" (domain map, Project management).

In the journey *Retiring a product* (`pt:journey/product-retirement`, stage 2, "Planning of the retirement") it is where the steps of a retirement the Management Team has decided are planned into the team's work. The graph's description covers work that lands on the team from other journeys (Management 17; pt-064).

## Where it sits

Subdomain **Project management**, in the Product Team's **Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains, and the context map carries both links:

- Product roadmap & improvement, "source of roadmap items": "Product roadmap & improvement | Project management | roadmap items | Roadmap items are planned into work".
- Product engineering, "destination of planned work": "Project management | Product engineering | planned work | The team plans and coordinates its own engineering work".

Both cross a domain boundary inside the team (Product Evolution to Management; Management to Product Development). No context-map row links Project management with Product succession & continuity, where a retirement is carried out (Open questions, 2).

## Roles

- **Accountable:** Work coordinator (`pt:role/work-coordinator`), a role "without any project manager authority" (graph description of the role).
- **Contributing:** Roadmap steward (`pt:role/roadmap-steward`): "Handoff of agreed roadmap items into planned work".
- **The members** approve each plan (graph mode reason). No role in the graph stands for a team member as such.
- **In `pt:journey/product-retirement`, stage 2:** Retirement coordinator (`pt:role/retirement-coordinator`) and Work coordinator. In `pt:journey/work-planning-cycle`, stage 2: Work coordinator and Product engineer (`pt:role/product-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can break roadmap items into planned work; members approve each plan because they commit to delivering it."

The reason says "members approve"; the mode's rule needs an approving role. *Proposed:* the Work coordinator, as the accountable role, records the approval for the team. The approval is not a consensus decision (steward survey, Management 6); whether the members approve each for the work they would deliver, or through the accountable role, is not recorded (Open questions, 3).

## Starts when

One of, from the journeys that use it:

- The team's roadmap changes or a planning period begins, and prioritized roadmap items are received (`pt:journey/work-planning-cycle`, trigger and stages 1 and 2; `pt:journey/roadmap-cycle`, stage 8; `pt:journey/feature-delivery`, stage 1).
- The Management Team has decided to retire the product and the retirement is to be planned (`pt:journey/product-retirement`, stage 2). The retirement plan comes from Product retirement execution (`pt:catalog/contract/product-retirement-execution`, output "The retirement plan", to the Work coordinator).
- Work that other journeys bring is to be planned: fixes found after an incident, reliability work, shortfalls in backup and recovery, a decided succession action, conforming work for a guideline change, the build of an existing product's ontology (see Used by). None of these has been taken through phase 5 for this capability.

## Ends when

A drafted plan has been approved and what it holds is the team's planned work, available for matching to members' commitments (`pt:catalog/contract/commitment-and-capacity-matching`, precondition 1) and to Product engineering (context map, "planned work"). In the retirement journey: the steps of the retirement are part of the team's planned work.

*Proposed:* the names "work plan" (the plan as drafted or approved) and "drafted work plan" are shape; the sources speak of "planned work" and of "each plan".

## Exceptions

Settled by a recorded decision or by the sources:

- **A draft is not the plan.** Nothing a draft holds is the team's planned work until the plan is approved (graph mode and mode reason, candidates).
- **No retirement decided by the Management Team.** No retirement work is planned. Product portfolio management decides a retirement; the team carries it out and does not decide it ([policy](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md); Product Team domain map, Decisions from review, "Who carries out a product retirement ...?").
- **Planning carries out no step of a retirement.** Notice to customers, return or deletion of data, ending of contracts and switch-off are carried out where each sits (`pt:journey/product-retirement`, stages 3 to 7); work planning plans the team's work and does none of them.
- **Planning changes no roadmap.** The roadmap is a collective decision of the team (context map, "Consensus decisions & escalation | Product roadmap & improvement | team decisions"); a trade-off in scope, time or capacity goes to Trade-off reporting and the team's consensus ([consensus, never voting](../invariants/consensus-not-voting.md)).
- **Planning matches no work to a member and changes no TMLU or allocation.** Who does the work is settled in Commitment and capacity matching, and commitments and responsibilities in Responsibilities & TMLUs ([policy](../policies/team-keeps-its-own-tmlu-records.md), point 4; domain map, Project management and Responsibilities & TMLUs).

Not settled; each is an open question:

- How "members approve" a plan, and what follows when a plan is not approved.
- What happens to work already planned from the roadmap when a retirement is planned.
- A retirement decision changed or withdrawn after the retirement has been planned (also open in Product retirement execution).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): planning decides no collective matter.
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): planning holds no content of a TMLU.
- [Product succession and retirement are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft): retirement work is planned only for a retirement that is decided.
- "The team manages its own projects; there is no project manager role above it" (domain map, Project management). Recorded there; no catalog rule entry was written.

The approval before effect is the graph's candidate mode, not a rule.

## Used by

- `pt:journey/product-retirement`, "Retiring a product", stage 2, Planning of the retirement.
- Not taken through phase 5 for this capability: `pt:journey/work-planning-cycle` (stages 1 and 2), `pt:journey/feature-delivery` (1), `pt:journey/roadmap-cycle` (8), `pt:journey/product-incident` (8), `pt:journey/reliability-review` (5), `pt:journey/succession-decision` (6), `pt:journey/guideline-change-adoption` (3), `pt:journey/existing-product-ontology-build` (2), `pt:journey/backup-and-recovery-assurance` (9).

## Specification

[`../specifications/work-planning.feature`](../specifications/work-planning.feature)

## Contract

[`../contracts/work-planning.md`](../contracts/work-planning.md) (draft). Cross-domain contract for the row "planned work": [`../contracts/project-management-to-product-engineering-planned-work.md`](../contracts/project-management-to-product-engineering-planned-work.md) (draft).

## Personal data

*Proposed:* planned work names the work, not a member; which member does it is a commitment match, held in Project management (`pt:catalog/contract/commitment-and-capacity-matching`). The plan holds nothing of the content of a TMLU. Nothing is stored in this repository.

## Open questions

1. Settled; no longer open: **whether work that is not a roadmap item is planned here.** Work that lands on the team from another journey enters through Work planning, or through Mandatory change planning for a declared change, before Commitment and capacity matching (steward survey, Management 17, 7 December 2026). The graph's description is widened to say so (open register, pt-064).
2. **No context-map row links Project management with Product succession & continuity**, so nothing carries the retirement plan in or the planned retirement work back; and the only row that carries planned work out ends in Product engineering, though a retirement's steps are done in Customer success & accounts, Sales & customer contracts, DevOps, Purchasing & outside services and elsewhere.
3. **How the members approve a plan**: each for the work they would deliver, or through the accountable role; and what follows when a plan is not approved. Settled in part: not by a consensus decision, since a work plan and a member's own planned work need none (steward survey, Management 6).
4. **What happens to work already planned from the roadmap when a retirement is planned**, and whether the roadmap itself is closed or changed by a retirement (a collective decision, or a consequence of the Management Team's decision).
5. **What a piece of planned work is** (its size or kind), what a plan must hold, and the length of a planning period. None is recorded.
6. **Who checks that a planned retirement step fits a date** a contract or a law sets for notice to customers. No date is stated here; the notice terms are open in Product retirement execution.
7. **A retirement decision changed or withdrawn** after the retirement has been planned.
8. **Role question, parked:** who holds the Work coordinator role is a role question for the Management domain map's open questions.
