---
id: pt:catalog/capability/tmlu-negotiation
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/tmlu-negotiation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the TMLU procedures?")
  - ontologies/management/domain-models/journey-map.md (Rebuilding a Product Team, stage 5)
  - ontologies/business-support/domain-models/context-map.md
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/contract/team-rebuild-cooperation
  - pt:catalog/contract/new-member-onboarding
  - pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 8)
---

# TMLU negotiation

Negotiating each member's TMLU with the team, including new members' first commitments.

A TMLU (Team Member Letter of Understanding) is a member's commitment to the team, not a job description (Product Team glossary; operating model, a working draft). This capability is the negotiating: it does not review a TMLU already agreed (TMLU review) and does not keep the record (TMLU record keeping).

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: TMLU facilitation in the Business Support Team (facilitation of negotiation), the team's own Membership & hiring (source of new members) and the team's own Profit participation allocation (source of the bonus structure).

## Roles

- **Accountable:** TMLU steward (`pt:role/tmlu-steward`).
- **Contributing:** Profit participation steward (`pt:role/profit-participation-steward`; bonus structure the negotiation draws on); Consensus facilitator (`pt:role/consensus-facilitator`; facilitation of the team's agreement to each TMLU).
- **From the Business Support Team, in the journeys:** TMLU facilitator (`bss:role/tmlu-facilitator`), who supports the negotiation "without holding any TMLU record" (role description in the Business Support graph).

The people who negotiate are the member and the team. No graph role stands for "the member whose TMLU it is"; see Open questions, 9.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, with secondary mode **AI-assisted**; provider **in-house**. Reason given there: "A TMLU is a personal commitment negotiated between members; AI may draft wording but the agreement and its content stay human and confidential."

The operating model (evidence, not policy) describes the step as "Negotiate commitments: Members propose what they will contribute and agree expectations with affected colleagues", and proposes "restricted AI access for gap/dependency analysis. AI must not make consequential personnel decisions." Its TMLU template is a "working template; review cadence and acceptance procedures to be ratified".

## Starts when

- A new member has joined the team and has been passed on to negotiate first commitments (context map, "new members": "New members negotiate their commitments"; `pt:catalog/contract/new-member-onboarding`, guarantee 2; for a formed member in a rebuild, `pt:catalog/contract/team-rebuild-cooperation`, guarantee 3).
- A member's responsibilities change enough to need a new TMLU (trigger of `pt:journey/tmlu-agreement`, a candidate journey). Where the line falls between this and TMLU review, which revises a TMLU "when responsibilities change", is not recorded (Open questions, 5).

## Ends when

The member and the team have negotiated the member's commitments. In `pt:journey/tmlu-agreement` (candidate) the negotiated TMLU then goes to the team's agreement by consensus (stage 3, Consensus decision-making) and to recording (stage 4, TMLU record keeping). In `mgmt:journey/product-team-rebuild` and `pt:journey/team-rebuild` no stage carries the agreement or the recording, though the second journey's outcome is "agreed TMLUs" (Open questions, 1).

## Exceptions

Settled by the sources:

- **Commitments are not set for the member from outside the negotiation.** Not in onboarding (`pt:catalog/contract/new-member-onboarding`, guarantee 3), not in Team rebuild cooperation (`pt:catalog/contract/team-rebuild-cooperation`, guarantee 3), and not by the TMLU facilitator, who facilitates while "the team keeps the record" (graph description of `bss:capability/tmlu-commitment-negotiation-support`).
- **The content of a TMLU stays in the team.** It is kept in the team's own TMLU records and is not copied to another team, another capability's records or this repository ([the team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md)).
- **The bonus structure is drawn on, not changed.** Responsibilities & TMLUs may use the team's agreed bonus structure and may not change it; that takes the team's consensus (`pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure`, Permitted interactions).
- **Agreement and recording.** The negotiated TMLU, first or revised, is agreed by the team's consensus with the member as a decider and is recorded only after; if the member disagrees, the consensus-failure route applies (steward survey, Management 8, 7 December 2026).

Not settled; each is an open question:

- A rebuilt team in which most or all members are new, so that nearly every TMLU is a first TMLU negotiated at the same time and few or no standing members are there to negotiate with.
- A member with a personal stake in another member's TMLU (the graph's Conflict of interest handling names "a TMLU review" as an example, not a negotiation).
- The member leaves the team, or the employment does not hold, while a negotiation is open.

## Rules it depends on

- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): how the team agrees a TMLU, with the member as a decider (steward survey, Management 8).
- [Bonus structure within corporate rules](../policies/bonus-structure-within-corporate-rules.md) (Product Team, draft): the structure the negotiation draws on.
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): no outcome of a negotiation ends anyone's employment.
- The TMLU procedures sit in Governance (Management Team; Management domain map, Decisions from review, "Who owns the TMLU procedures?"). No catalog entry states them yet; it is the Management Team's to write (Open questions, 3).

## Used by

- `mgmt:journey/product-team-rebuild`, "Rebuilding a Product Team", stage 5, TMLUs for the rebuilt team.
- `pt:journey/team-rebuild`, "Forming or rebuilding a team's membership", stage 3, Allocation of responsibilities and negotiation of TMLUs.
- `pt:journey/tmlu-agreement`, "Agreeing a member's TMLU", stage 2, Negotiation of the TMLU with the team.
- `pt:journey/new-member-integration`, stage 3, Negotiation of first commitments.
- Other journeys in the graphs, not taken through phase 5 yet: `pt:journey/member-exchange` (stage 3), `pt:journey/on-call-arrangement` (1), `pt:journey/key-person-dependency-reduction` (2), `pt:journey/product-transfer` (5), `tech:journey/transfer-to-product-team` (6), and Business Support journeys that use it beside TMLU commitment negotiation support.

## Specification

[`../specifications/tmlu-negotiation.feature`](../specifications/tmlu-negotiation.feature)

## Contract

[`../contracts/tmlu-negotiation.md`](../contracts/tmlu-negotiation.md) (draft)

## Personal data

A member's commitments, and the fact that a named member's negotiation is open, are personal data held in the team's own TMLU records, in Responsibilities & TMLUs. None of it is stored in this repository.

## Open questions

1. Settled; no longer open: **how a negotiated TMLU becomes the member's TMLU.** The team agrees it by consensus, with the member as a decider, and it is recorded only after; revisions follow the same route (steward survey, Management 8, 7 December 2026). Still open: the two rebuild journeys carry no agreement or recording stage (listed for the graph).
2. **Who "the team" is in a rebuilt team.** When most or all members are new, nobody says who negotiates with whom, in what order, or whether the Portfolio steward (who chose the members) takes any part. Compare `pt:catalog/contract/team-rebuild-cooperation`, open question 4.
3. **The TMLU procedures.** Governance owns them; their content is not recorded, so nothing says what a negotiation must cover, whether the operating model's template applies, or what "review cadence" a first TMLU carries.
4. Settled; no longer open: **when the member and the team cannot agree**, the consensus-failure route applies: Business Support's consensus facilitation, then escalation (steward survey, Management 8).
5. **The line between TMLU negotiation and TMLU review** when responsibilities change.
6. **Whether Responsibility allocation comes first.** `pt:journey/tmlu-agreement` puts it a stage earlier; `pt:journey/new-member-integration` and `pt:journey/team-rebuild` put the two in one stage.
7. **What the negotiation does with the bonus structure** (written into the TMLU, considered, or only kept alongside) is not recorded (`pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure`, question 1).
8. **What AI may do.** The graph's secondary mode lets AI "draft wording"; the operating model proposes restricted AI access. Nothing agreed says whether a draft may be made from a member's confidential commitments, or by which agent. For Data Management & Security (Business Support Team) and the Technical Team.
9. **Role question, parked:** who holds the TMLU steward role, and whether "member" needs a role of its own in the graph, are role questions for the Management domain map's open questions.
10. **Law on a TMLU as an employment record** (US federal and the states involved, which are not listed; Canada by province) is not in the RAG; see the policy's open question 2. No legal point is stated here.
