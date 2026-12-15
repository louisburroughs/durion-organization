---
id: pt:catalog/capability/long-absence-cover
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/long-absence-cover]
sources:
  - mgmt:rag/organizational-operating-model
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/leave-administration
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-079)
---

# Long-absence cover

Reallocating an absent member's responsibilities and planning cover when a member is away for a long period, handing them back on return, and covering a non-return. The leave itself is not administered here: that sits in Payroll & benefits (Management Team).

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Product Team's **Management** domain (domain map, Decisions from review, "Where does a team member's long absence sit?": "**Split.** Administering the leave sits in **Payroll & benefits**. Reallocating the absent member's responsibilities and planning cover sit in **the member's own team**, in Responsibilities & TMLUs."). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three other subdomains: Payroll & benefits, Management Team ("administration of the leave"); Project management ("destination of the changed commitments, for its planned work"); Product succession & continuity ("destination of the effect on the product's continuity").

## Roles

- **Accountable:** TMLU steward (`pt:role/tmlu-steward`), whose description includes "planning cover when a member is absent for a long time".
- **Contributing:** Work coordinator ("Replanning of work affected by the changed commitments"); Continuity steward ("Continuity effect of the long absence").
- **The member who would cover** agrees to take a responsibility on, or does not. No role in the graph stands for a team member as such.
- In `mgmt:journey/long-absence`, stage 3, the TMLU steward is the Product Team's role for the stage. In `pt:journey/long-absence-cover`, stage 2, the Consensus facilitator also takes part, through Consensus decision-making.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can propose a cover plan from the absent member's responsibilities, but colleagues must agree to take them on and the absence is sensitive."

## Starts when

The team knows that a member starts, or is expected to start, a long absence (trigger of `pt:journey/long-absence-cover`). In `mgmt:journey/long-absence` it is used at stage 3, "Reallocation of responsibilities and cover in the team", after the notice of the absence and the determination of the leave rights in Payroll & benefits and Compliance.

How the team learns of the absence without seeing personal leave details is not defined (journey gap, `pt:journey/long-absence-cover`, stage 1), and no source says what length makes an absence long.

## Ends when

Each of the absent member's responsibilities is either covered by a member who has agreed to take it on, or brought to the team as a responsibility nobody present covers; the changed commitments are known to Project management and the effect on the product's continuity to Product succession & continuity. On the member's return the responsibilities are handed back and the cover ends (outcome of `pt:journey/long-absence-cover`: "The absent member's responsibilities are covered and handed back on their return"; stage 5).

*Proposed:* the names "cover plan", "cover arrangement" and "cover gap" are shape; the last two are the Technical glossary's terms.

## Exceptions

- **A colleague does not agree to take a responsibility on.** No cover arrangement is recorded for it (graph mode reason: "colleagues must agree to take them on").
- **A responsibility no present member covers.** It is brought to the team's collective decision ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); context map, "commitments & gaps"; `pt:journey/long-absence-cover`, stage 2, uses Consensus decision-making). What the team may then decide is its own; this capability decides nothing about hiring, an exchange or dropping work.
- **The team cannot run its product.** Arranging cover for a product is reserved to the Management Team (domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"; the journey "Leads to" it). This capability arranges no such cover.
- **The leave, its pay and benefits, and the reason for the absence.** None is handled here: they stay in Payroll & benefits and inside Human Resources ([leave administration contract](../../../management/knowledge-catalog/contracts/leave-administration.md), guarantees 4 and 5).
- **The member does not return.** The cover stands until the team reallocates the responsibilities by consensus (steward survey, Management 16, 7 December 2026). The employment side is not handled here. A resignation starts in the member's own team, in Membership & hiring, and only the Management Team ends employment ([`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).

## Rules it depends on

- The decision "Where does a team member's long absence sit?" (Product Team and Management domain maps, Decisions from review). No catalog rule entry states it; see Open questions, 9.
- [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), where cover needs a collective decision.
- [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md): the cover is planned from the team's own records, and the capability handles a TMLU only as a fact about it.
- [`../policies/team-manages-its-own-key-person-dependency.md`](../policies/team-manages-its-own-key-person-dependency.md): the effect of the absence on the product's continuity is the team's own to manage.
- [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team): cover ends nobody's employment and removes nobody from the team.

## Used by

- `mgmt:journey/long-absence`, "Supporting an employee through a long absence", stage 3, Reallocation of responsibilities and cover in the team. The other teams use their own capability at the same stage (Responsibility cover planning in the Business Support and Technical Teams, Responsibility deputy cover in the Management Team).
- `mgmt:journey/long-absence`, stage 6, return to work (hand-back).
- `pt:journey/long-absence-cover`, "Covering a member's long absence", stage 2 (Reallocation of responsibilities and planning of cover) and stage 5 (Hand-back of responsibilities on return). Not taken through phase 5 as a journey; its stages are used here as evidence.

## Specification

[`../specifications/long-absence-cover.feature`](../specifications/long-absence-cover.feature)

## Contract

[`../contracts/long-absence-cover.md`](../contracts/long-absence-cover.md) (draft)

## Personal data

That a named member is on long absence, who covers what, and the content of any TMLU are the team's own records, or Payroll & benefits' for the leave. None is stored in this repository. The reason for an absence is never taken into this capability.

## Open questions

1. **How the team learns of a long absence, and what it is told.** Settled (Management Human Resources 16; open register, mgmt-079 and pt-097): Payroll & benefits (leave administration) tells the team the fact only, at the start of a long absence and at the return, and sends the non-return notice; Employment & separation only records the non-return. The row from Payroll & benefits to Responsibilities & TMLUs is drawn by the cartographer. Whether the member tells the team directly is not recorded.
2. **What counts as a long absence.** No length is defined in any team's files.
3. Settled (conflict 9, 9 December 2026): a cover arrangement stands on the covering member's agreement; a disagreement goes to the team.
4. **Whether cover changes the covering member's TMLU**, or the absent member's. `pt:journey/long-absence-cover` puts TMLU review at stage 5 only.
5. **How the hand-back on return works.** Where it sits is settled: here, as the team's step at the return to work of `mgmt:journey/long-absence`, stage 6 (steward survey, Management 16). Still open: whether responsibilities return as they were, whether the returning member and the covering members must agree, and what a phased return or adjusted duties (the Management journey's stage 6) changes. Only the outcome "handed back on their return" is recorded.
6. **What AI may read to propose a cover plan**; TMLUs are confidential to the team and the absence is sensitive (graph mode reason).
7. **What passes to Product succession & continuity**, and over which link: no context-map row joins Responsibilities & TMLUs to it.
8. **Leave and privacy law.** None is stated here. What an employer may tell a team about a member's absence, and the member's rights on return, depend on US federal law and on the state where the person works, which is not listed; Canada differs by province. The RAG holds no source for either.
9. **Whether the long-absence decision gets a rule entry** in a catalog, and in which team's (the same split is recorded in all four domain maps).
10. **Role question, parked:** who holds the TMLU steward role is a role question for the Management domain map's open questions.
