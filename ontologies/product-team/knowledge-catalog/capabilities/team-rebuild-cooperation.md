---
id: pt:catalog/capability/team-rebuild-cooperation
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/team-rebuild-cooperation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, who forms the first members of a new Product Team or rebuilds one)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 5)
---

# Team rebuild cooperation

Cooperating with the Management Team when the team's first members are formed, or a team that has lost most of its people is rebuilt, from its Product portfolio management, and taking membership back into the team's own hands afterwards.

It is the Product Team's side of a formation or a rebuild. The members formed are chosen in Product portfolio management (Product Team domain map, Decisions from review); this capability chooses nobody.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: Product portfolio management in the Management Team (formation of the first members and rebuilding of the team), the team's own Responsibilities & TMLUs (negotiation of the formed or rebuilt members' TMLUs) and the team's own Product succession & continuity (reliance on the rebuilt team to keep the product supported).

No context-map row links Membership & hiring with Product portfolio management. See Open questions, 1.

## Roles

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** Team governance liaison (`pt:role/team-governance-liaison`; contact point with the Management Team's Product portfolio management); TMLU steward (`pt:role/tmlu-steward`; scheduling of the formed or rebuilt members' TMLU negotiations); Continuity steward (`pt:role/continuity-steward`; continuity needs of the product during the rebuild).
- **From the Management Team, in the journeys:** Portfolio steward (`mgmt:role/portfolio-steward`), who forms or rebuilds the membership.

Who holds these Product Team roles while a new team has no members yet, or after most members have left, is not recorded (Open questions, 3).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, provider **in-house**. Reason given there: "A rare, high-trust negotiation with the Management Team about who forms the team; too few cases and too sensitive for AI." The word "negotiation" is the graph's reason for the mode, not a rule: the team's say is consultation with objections answered on record, and Product portfolio management decides (steward survey, Management 5).

## Starts when

Product portfolio management forms a new Product Team or rebuilds one that has lost most of its people (trigger of `pt:journey/team-rebuild`). In `bss:journey/new-team-hiring-readiness`, stage 1, the trigger is the Management Team's authorization of a new venture or of the rebuilding of a Product Team.

## Ends when

The team holds its own membership again (outcome of `pt:journey/team-rebuild`: "with agreed TMLUs and responsibilities"; outcome of `mgmt:journey/product-team-rebuild`: the team "has resumed its own selection and hiring"). The point at which that happens is not defined (Open questions, 4).

## Exceptions

Settled by a recorded decision:

- **The capability is asked to choose a member.** It does not: during a formation or a rebuild the members are chosen in Product portfolio management (Product Team and Management domain maps, Decisions from review). After membership has returned to the team, choosing a member is [Member selection and hiring](member-selection-and-hiring.md) or [Technical Team member selection](technical-team-member-selection.md).
- **A formed member's commitments.** Not set or held here: they are negotiated in Responsibilities & TMLUs and kept in the team's own TMLU records ([the team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md)).
- **The remaining members and Product portfolio management disagree about who should join.** In a rebuild the remaining members are consulted and may object with reasons; Product portfolio management answers each objection on record and decides (steward survey, Management 5, 7 December 2026). An objection does not stop the choice, and the members do not agree each new member by consensus.

Not settled; each is an open question:

- No point is defined at which membership decisions pass back to the team.
- A new team has no members, or too few to reach consensus.
- A person chosen does not join (declines, is declined at intake, or is not selected for transfer).

## Rules it depends on

- Product portfolio management forms the first members of a new Product Team and rebuilds a team that has lost most of its people: Product Team domain map and Management domain map, Decisions from review. No catalog entry states this rule yet; it is the Management Team's to write.
- [The team selects its own members](../policies/team-selects-its-own-members.md) (Product Team, draft): what returns to the team when the capability ends.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): how the team decides once membership is its own again.
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): neither a rebuild nor this capability ends anyone's employment.

## Used by

- `bss:journey/new-team-hiring-readiness`, "Equipping a new or rebuilding team to hire", stage 1, Notice of the new or rebuilding team.
- `pt:journey/team-rebuild`, "Forming or rebuilding a team's membership", stage 1 (Formation or rebuilding of the membership) and stage 4 (Return of membership decisions to the team).
- `pt:journey/product-cover-handover`, stage 5, Rebuilding of the team.
- `mgmt:journey/product-team-rebuild`, stage 2, Choice of new members.

## Specification

[`../specifications/team-rebuild-cooperation.feature`](../specifications/team-rebuild-cooperation.feature)

## Contract

[`../contracts/team-rebuild-cooperation.md`](../contracts/team-rebuild-cooperation.md) (draft)

## Open questions

1. **No agreed message crosses to or from Product portfolio management for a formation or a rebuild.** The Product Team context map has no row between Membership & hiring and Product portfolio management; the nearest rows are "proposals ⇄ venture, succession & failure decisions" (New product & ontology proposals) and "Cover for a product whose team cannot run it" (Product succession & continuity). Nor does any message tell Business Support that a team is being established or rebuilt (gap on stage 1 of `bss:journey/new-team-hiring-readiness`).
2. Settled; no longer open: **whether the team has a say in who is chosen.** In a rebuild the remaining members are consulted and may object with reasons; Product portfolio management answers each objection on record and decides (steward survey, Management 5, 7 December 2026). Still open: how the objection and the answer cross, since no context-map row links Membership & hiring and Product portfolio management (open question 1).
3. **Who holds the team's side** when a new team has no members yet, or after most have left (compare the gap on stage 3 of `pt:journey/product-cover-handover`).
4. **When membership returns to the team.** Not defined (gap on stage 4 of `pt:journey/team-rebuild`; gap on stage 6 of `mgmt:journey/product-team-rebuild`: "What shows the team can hire for itself again is not defined"). No scenario states the moment.
5. **Whether the team hires for itself during a formation or a rebuild.** `mgmt:capability/product-team-rebuilding` chooses members "until the team can select and hire for itself again"; `bss:journey/new-team-hiring-readiness` has the new or rebuilding team make "its own hiring decisions" at stage 5, and records as a gap that who makes hiring decisions before a new team has enough members to reach consensus is not decided. The two readings differ; reported as a cross-team conflict, not resolved here.
6. **What "lost most of its people" means** is not defined, so nothing says when a rebuild, and not the team's own hiring, applies.
7. **The people chosen:** whether they pass through New-hire intake, the published conditions of employment and the checks is the Management Team's open question (Management domain map, open questions).
8. **Role question, parked:** who holds the Membership coordinator and Team governance liaison roles is a role question for the Management domain map's open questions.
