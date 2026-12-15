---
id: pt:catalog/capability/mandatory-change-planning
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/mandatory-change-planning]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Management domain, Project management; Decisions from review, "What is reserved to the Management Team in an emergency?")
  - ontologies/product-team/domain-models/context-map.md (design principle 3; section 4, Management Team, Project management row on mandatory cross-team changes)
  - ontologies/product-team/domain-models/journey-map.md (Fitting a mandatory change into the team's work; Carrying out a mandatory change in the product)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who runs a change that every Product Team must make by a fixed date?")
  - ontologies/management/domain-models/journey-map.md (Adopting a new or changed legal obligation)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/work-planning
  - pt:catalog/contract/trade-off-reporting
---

# Mandatory change planning

Planning a change the Management Team has declared mandatory into the team's own work, fitting it against other commitments and reporting progress toward the fixed date (graph description, candidate).

The team plans and does the change itself; the Management Team declares it and tracks it to the date and does not approve the team's plan (`mgmt:catalog/contract/mandatory-cross-team-change-coordination`, guarantee 4). Planning ordinary roadmap work is Work planning; deciding a trade-off is the team's consensus; doing the change in the product sits in Product engineering.

## Where it sits

Subdomain **Project management**, in the Product Team's **Management** domain: "Planning and coordinating the team's own work ... The team manages its own projects; there is no project manager role above it" (domain map). The Product Team's context map carries the link with the Management Team from this subdomain: "Project management | Mandatory cross-team changes and their dates from the Management Team; progress back | Two-way". The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Shared services management in the Management Team ("declaration of the change as mandatory; tracking of it to the date"), to Product engineering ("carrying out of the change in the product"), to Consensus decisions & escalation ("decision on the trade-offs against other planned work"), and to the Technical Team's Technology portability & migration methods ("source of the method") and CI/CD practices & pipeline tooling ("supplies the tooling").

## Roles

- **Accountable:** Work coordinator (`pt:role/work-coordinator`), "without any project manager authority".
- **Contributing:** Team governance liaison (`pt:role/team-governance-liaison`): "Receipt and routing of the mandatory change notice and progress reports back". Consensus facilitator (`pt:role/consensus-facilitator`): "Facilitation of the decision on trade-offs against other planned work".
- **The members** approve the plan (graph mode reason). No role in the graph stands for a team member as such.
- **In `mgmt:journey/obligation-adoption`, stage 6:** Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`), on the Management Team's side.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can fit the change against other commitments and report progress; members approve the plan since the date is binding."

*Proposed:* as in Work planning, the Work coordinator records the approval for the team; how the members approve is not recorded (Open questions, 3).

## Starts when

The Management Team has declared a change mandatory and Shared services management has published it with its fixed date to the team's Project management (trigger of `pt:journey/mandatory-change-delivery`; `mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates`, Exposed). In `mgmt:journey/obligation-adoption` the change follows a new or changed legal obligation (stage 6, "Planning of a mandatory change by every team where one is needed").

## Ends when

The change is part of the team's approved planned work, other work is re-planned where the team has decided the trade-offs, and the team's progress toward the fixed date has been reported back to Shared services management until the change is shown done (outcome of `pt:journey/mandatory-change-delivery`: "The change is made in the team's product by the fixed date, with other work re-planned"). What shows the change done is open.

## Exceptions

Settled by the sources:

- **Only a declared change binds.** A change prepared but not declared is never exposed as mandatory, and the team does not plan it as one (`mgmt:catalog/contract/mandatory-cross-team-change-coordination`, guarantee 1; code `mgmt.not-ready.mandatory-change-not-declared`).
- **The team's plan is not approved outside the team.** It is not put to Shared services management for approval (same contract, guarantee 4; code `mgmt.not-permitted.team-plan-approval-for-mandatory-change`; context-map design rule, no routine approval gate).
- **The change itself is not set aside by the team.** It is a change "every Product Team must make by a fixed date" (Management domain map, Decisions from review); in `mgmt:journey/obligation-adoption` it rests on a legal obligation, which the team accepts as given (Product Team context map, design principle 3). What the team decides by consensus is the trade-offs against other planned work (graph relation to Consensus decisions & escalation; `pt:journey/mandatory-change-delivery`, stage 3).
- **A draft is not the plan.** Nothing a draft holds is the team's planned work until the members have approved it (graph mode and mode reason, candidates).
- **Planning does no work in the product and makes no method or tooling.** The work is done in Product engineering; the method and the tooling come from the Technical Team ([policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 2 and 3).

Not settled; each is an open question:

- What the team's progress consists of, how often it is reported and what shows the change done.
- Whether the team may ask for a later date or an exception, and where.
- What follows when the team will miss the fixed date.
- How the method and the tooling reach the team.
- How the members approve the plan, and what follows when it is not approved.

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the trade-offs are the team's consensus decision; planning decides none.
- Product Team context map, design principle 3 (legal obligations are accepted as given). Recorded there; no catalog rule entry.
- No external constraint is stated: the legal obligation behind a change in this journey is published by Compliance in the obligations register, not here.

## Used by

- `mgmt:journey/obligation-adoption`, "Adopting a new or changed legal obligation", stage 6, Planning of a mandatory change by every team where one is needed.
- Not taken through phase 5 for this capability: `pt:journey/mandatory-change-delivery` (stages 1, 2 and 4), `pt:journey/mandatory-change-implementation` (1 and 2), `pt:journey/external-change-into-roadmap` (5), `pt:journey/guideline-change-adoption` (3), `mgmt:journey/mandatory-cross-team-change` (4), `tech:journey/mandatory-change-tooling-supply` (4), `tech:journey/mandatory-change-method-supply` (6), `bss:journey/legal-obligation-tracking` (5).

## Specification

[`../specifications/mandatory-change-planning.feature`](../specifications/mandatory-change-planning.feature)

## Contract

[`../contracts/mandatory-change-planning.md`](../contracts/mandatory-change-planning.md) (draft). Cross-domain contract for the change coming in and the progress going back, owned by Shared services management: [`shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates`](../../../management/knowledge-catalog/contracts/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md) (draft).

## Personal data

*Proposed:* the plan and the progress name the work and the team, not a member; which member does the work is a commitment match held in Project management. Nothing is stored in this repository.

## Open questions

1. **Progress.** What it consists of, how often it is reported and what shows the change done (cross-domain contract, open question 2, which asks for agreement from this side).
2. **A later date or an exception.** Whether the team may ask, and where (cross-domain contract, open question 3).
3. **Approval.** How the members approve the plan (by consensus, each for their own work, or through the accountable role), and what follows when it is not approved; shared with Work planning.
4. **A missed date.** What follows when the team will miss the fixed date (`mgmt.undecided.missed-fixed-date-handling`).
5. **Method and tooling.** No row carries them from the Technical Team to the Product Teams (cross-domain contract, open question 4).
6. **Where the change is planned.** The journeys place it here, in Work planning (`pt:journey/guideline-change-adoption`) or through Roadmap item handoff (`pt:journey/external-change-into-roadmap`); whether a mandatory change enters the roadmap first is not recorded.
7. **Law.** No legal point is stated; which obligation forces a change, and its jurisdiction (US federal, Delaware, the states involved, which are not listed; Canada), is set out in the obligations register, not here.
8. **Role question, parked:** who holds the Work coordinator and Team governance liaison roles.
