---
id: pt:catalog/capability/product-continuity-planning
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-continuity-planning]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Evolution, Product succession & continuity; "What the team decides, and what is reserved"; Decisions from review, key-person dependency, cover, long absence)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/key-dependency-tracking
  - pt:catalog/contract/product-handover
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-111)
---

# Product continuity planning

Planning how a successful product stays supported as the team and its members change.

In the journey *Transferring a product to successors or another team* (stage 1, Planning of the handover) it is where the team's continuity plan is brought up to date for a transfer or split the Management Team has decided. The transfer plan (what passes, in what order, by when) is part of the continuity plan; Product handover carries it out (decisions from the steward survey, Product Evolution 14).

## Where it sits

Subdomain **Product succession & continuity**, in the Product Team's **Product Evolution** domain. The subdomain says where the responsibility sits; it does not act.

The graph gives the capability no edge to another subdomain. Two context-map rows end in its subdomain: "product health", from Product roadmap & improvement (inside the same domain), and "Cover for a product whose team cannot run it", from the Management Team into the Product Team.

## Roles

- **Accountable:** Continuity steward (`pt:role/continuity-steward`).
- **Contributing:** Site reliability engineer (`pt:role/site-reliability-engineer`; operational continuity input to the plan); Team purchasing coordinator (`pt:role/team-purchasing-coordinator`; continuity of the team's vendor arrangements).
- **In the journeys, from other roles:** Work coordinator (`pt:role/work-coordinator`; planning of the handover and of a decided action); Consensus facilitator (team agreement and record, `pt:journey/product-health-and-continuity-review`, stage 5); Team governance liaison (`pt:role/team-governance-liaison`; the report to the Management Team that the team cannot run the product).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Plans rest on members' own intentions and circumstances, which they must discuss and agree; AI helps draft and check coverage."

## Starts when

Any of these, each from a journey (all candidates):

- The Management Team decides to transfer the product or split the team, and the handover is planned (`pt:journey/product-transfer`, stage 1).
- A roadmap round or results period ends, or a change in the team or product prompts a review (`pt:journey/product-health-and-continuity-review`, stage 4, after the assessment of health and the review of key dependencies).
- A key-person dependency has been reduced (`pt:journey/key-person-dependency-reduction`, stage 6), or a member's long absence is covered (`pt:journey/long-absence-cover`, stage 4).
- The Management Team has decided a succession (`pt:journey/succession-decision`, stage 6), or a product under cover is handed back (`pt:journey/product-cover-handover`, stage 6).

## Ends when

The team has "an up-to-date continuity plan, with any concern raised early" (outcome of `pt:journey/product-health-and-continuity-review`), agreed by the members (the graph's reason for the mode; team agreement and record at stage 5 of the same journey). In a transfer, the plan covers the handover that the later stages carry out. What a plan must hold is not defined (Open questions, 2).

## Exceptions

Settled by a recorded decision or by the sources:

- **The members have not agreed the plan at its periodic review.** It does not stand: plans rest on members' own intentions and circumstances, which they must discuss and agree (graph; candidate). The team decides by consensus, never by voting ([invariant](../invariants/consensus-not-voting.md)). Between reviews the Continuity steward brings the plan up to date alone; consensus is needed at the periodic review (Product Evolution 1).
- **The plan would split the team, recruit successors or transfer the product.** It decides none of them: the Management Team does ([policy](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md); Product Team domain map, Product succession & continuity). The team sets out its situation and options in Succession case preparation.
- **The team cannot run its product.** Cover is arranged by the Management Team, not planned into being here (Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?").
- **The plan calls for a responsibility to be reallocated, a TMLU changed, a member hired or moved.** None is done here: each sits in Responsibilities & TMLUs or Membership & hiring, and no TMLU content is held in the plan ([policy](../policies/team-keeps-its-own-tmlu-records.md)). Nobody's employment is ended by a plan ([invariant](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).
- **A transfer is planned and no transfer has been decided.** The plan plans no handover; Product handover hands nothing over without the Management Team's decision (`pt:catalog/contract/product-handover`, guarantee 1).
- **A company-wide continuity view is asked for.** There is none: each team manages its own key-person dependency ([policy](../policies/team-manages-its-own-key-person-dependency.md)).

Not settled; each is an open question:

- What a continuity plan must hold, how often it is brought up to date, and what "successful" means.
- What may be recorded of a member's own intentions and circumstances, and who may see it.
- The members cannot agree a plan.
- Who plans when most members have left (gap on stage 1 of `mgmt:journey/product-cover-arrangement`).
- `pt.undecided.team-side-without-members` stays: who plans when most members have left.

Settled (open register, pt-111, Board choice, option B): Reliability monitoring in SRE publishes the vendor services the product depends on and sends vendor failure notice to Product succession & continuity (Product Development 11). The plan records the notice against the matching vendor dependency and marks itself as needing review. SRE's published vendor services are still used to find the sections that depend on the vendor. The Continuity steward updates the plan between reviews without waiting for consensus, and the next periodic review takes the change to the team's consensus. Where the team leaves the vendor, the plan hands over to `pt:capability/team-vendor-exit-planning`; the team's consensus still decides whether to start exit planning. Neither the budget nor the purchasing limits change.

## Rules it depends on

- [The succession, transfer and retirement of a product are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft): points 1 and 4 ("A successful product remains supported").
- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- [The team manages its own key-person dependency](../policies/team-manages-its-own-key-person-dependency.md) (Product Team, draft).
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- Arranging cover for a product whose team cannot run it sits in Product portfolio management: Management domain map and Product Team domain map, Decisions from review. No catalog entry states it yet.

## Used by

- `pt:journey/product-transfer`, "Transferring a product to successors or another team", stage 1, Planning of the handover.
- Other journeys in the graphs, not taken through phase 5 for this capability: `pt:journey/product-health-and-continuity-review` (stage 4), `pt:journey/key-person-dependency-reduction` (6), `pt:journey/succession-decision` (6), `pt:journey/product-cover-handover` (6), `pt:journey/long-absence-cover` (4), `mgmt:journey/product-cover-arrangement` (1).

## Specification

[`../specifications/product-continuity-planning.feature`](../specifications/product-continuity-planning.feature)

## Contract

[`../contracts/product-continuity-planning.md`](../contracts/product-continuity-planning.md) (draft)

## Open questions

1. *Settled (Product Evolution 14):* the plan of a transfer is part of this capability.
2. **What a continuity plan holds.** No source lists its parts, says how often it is brought up to date or defines "successful". The inputs named by the roles and journeys are product health, the agreed key dependency findings, operational continuity, vendor arrangements and, in a long absence, the cover plan.
3. **Members' intentions and circumstances.** The graph says plans rest on them. What may be written down, who in the team may see it and how long it is kept are not recorded, and they are personal data. No legal point is stated here: no source in the RAG covers what US federal or state law (states not listed) or Canadian law requires for employee personal information of this kind.
4. **How the plan is agreed.** *Settled (Product Evolution 1; the consensus-failure route):* the Continuity steward updates the plan alone; the periodic review needs the team's consensus. When the members cannot agree at a review, the earlier plan stays and the matter follows the route every team decision follows when consensus fails: Business Support's consensus facilitation, then the Management Team's decision, which binds the team once the team and facilitation have both failed (K-03); the team never sends the matter to the board of directors itself (third open register, escalation path E-0 to E-3, `open-register-3/REVISIT.md`, 10 December 2026, superseding the earlier route in Strategy & Governance 6 and 7 and open register 2, confirmation 16).
5. **No agreed message carries the plan's inputs or outputs** except "product health": the agreed key dependency findings stay inside the subdomain, but vendor arrangements (Purchasing & outside services), the cover plan (Responsibilities & TMLUs), the planned work (Project management) and the report to the Management Team that the team cannot run its product have no context-map row.
6. **Who plans when most members have left** (journey gap; the same question as Product handover's open question 3).
7. **Role question, parked:** who holds the Continuity steward role is a role question for the Management domain map's open questions.
