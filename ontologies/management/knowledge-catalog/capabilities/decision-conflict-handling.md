---
id: mgmt:catalog/capability/decision-conflict-handling
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/decision-conflict-handling]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/role-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/capability/common-member-selection
  - mgmt:catalog/contract/common-member-selection
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9, 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
---

# Decision conflict handling

Recognizing when a Management Team member has a personal stake in one of the team's own decisions and handling that member's part in the decision under the conflict-of-interest rule set in Governance. In hiring a Management Team member, the decision is the team's selection of the new member.

The rule is Governance's; this capability applies it and adds none. The shape of the handling is decided (steward survey decision, Team Management 10): **anyone may raise a stake; the member declares it and stands aside; the handling is judged and recorded only if the stake is disputed.** It is one shape with the Technical Team's conduct and conflict-of-interest application. The rule's content is not in a catalog or in the RAG, so what standing aside covers (the discussion, the consensus or both) is open (see Open questions, 1).

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Management Team's **Team Management** domain. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains:

- **Governance** (Strategy & Governance, Management Team): "the conflict-of-interest rule the team applies". Governance sets the code of conduct and the conflict-of-interest rule, and every team applies them (Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?").
- **Consensus facilitation & escalation support** (Business Support Team): "facilitation of the decision, on request".

Neither relation has a context-map row for the Management Team's own Consensus decisions & escalation (see Open questions, 6).

## Roles

- **Accountable:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`). The role map gives it "application of Governance's conflict-of-interest rule ... when framing a team decision", "without authority over members".
- **Contributing:** the graph names none for this capability.
- **In the hiring journey, stage 6:** Management Team membership steward (`mgmt:role/management-membership-steward`) and the consensus facilitator are the stage's roles.
- **Setting the rule:** Governance rules steward (`mgmt:role/governance-rules-steward`), in another capability (`mgmt:capability/conflict-of-interest-rule-setting`).

The accountable role is accountable for the stake being recognized and handled under the rule, not for the content of the team's decision, which stays the members'.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, with an AI-assisted secondary mode; provider **in-house**. Reason given there: "Judging a colleague's personal stake is confidential and accountable; AI can flag declared interests against agenda items."

## Starts when

A matter is before the Management Team for its own collective decision and a member has, or may have, a personal stake in it. In `mgmt:journey/mgmt-member-hiring` that is stage 6, "Selection of the new member by consensus": a member has a personal stake in a candidate. In `mgmt:journey/mgmt-consensus-decision` it is stage 2, "Declaration and handling of conflicts of interest", before the facilitated discussion and consensus (stage 3).

Anyone may raise a stake, and the member with it declares it (steward survey decision, Team Management 10).

## Ends when

The member has declared the stake and stood aside, and the matter goes to, or continues in, the team's consensus decision; or no personal stake is raised and the decision proceeds unchanged; or the stake is disputed and goes to intake (Governance's intake, under Governance's conflict-of-interest rule; for someone working in Governance, complaint intake in Employment & separation; for a C-level subject, the board, as recorded) (steward survey decisions, Team Management 9 and 10).

The decision itself is [Consensus decision-making](consensus-decision-making.md) and, for a new member, [Member selection](member-selection.md). Recording the decision is Team decision recording, a separate candidate capability.

## Exceptions

Settled by a source:

- **The outcome is never the decision.** Handling a member's stake does not decide the matter for the team. The Management Team makes its own collective decisions by consensus (Management domain map, Consensus decisions & escalation), and for a hiring decision nothing but the team's own consensus selects a person (decisions of 5 December 2026, Management domain map, Decisions from review).
- **The team does not make its own rule.** Governance sets the conflict-of-interest rule and every team applies it (Decisions from review). A change to the rule is Governance's (`mgmt:journey/operating-rule-revision`), not this capability's.
- **Declare and stand aside; judge only a dispute.** Anyone may raise a stake; the member declares it and stands aside; the handling is judged and recorded only if the stake is disputed (steward survey decision, Team Management 10).
- **A disputed stake leaves the team.** It goes to Governance's intake, under Governance's conflict-of-interest rule; a disputed stake of someone working in Governance goes to complaint intake in Employment & separation; a C-level subject goes to the board, as recorded (Team Management 9, as amended in review; needs agreement from `mgmt-strategy-governance`).
- **The facilitator's own stake.** When the holder of the consensus facilitator role has the stake, another member holds that role for the case (Team Management 9).
- **An executive who is party to an escalated matter.** When the Management Team cannot agree on another team's escalated deadlock, its own-deadlock route applies, and a CEO or CTO who is party to the matter steps aside for the other (steward survey decision, Strategy & Governance 6). The step-aside is carried in [Own-deadlock handling](own-deadlock-handling.md); this capability's check at stage 5 of `mgmt:journey/escalated-deadlock-resolution` is where being party comes to light.

Not settled; each is an open question:

- What counts as a personal stake, as the rule's content is not available (common consensus contract, error row `mgmt.undecided.personal-stake-in-decision`). What standing aside covers is now set (below).

- **Standing aside** (The Board, third open register P-40, mgmt3-080, 10 December 2026; draft, an input to Governance's rule): the member may give facts when asked, then leaves the discussion and takes no part in the consensus; the record notes, in one line, that and why the member stood aside. On a member's own TMLU the member gives facts and views, does not count in the team's consent on its side, and still agrees or declines as a party (P-27, mgmt3-071; [Member TMLU agreement](member-tmlu-agreement.md)).
- A stake comes to light after the team has decided, or after the selected person has been handed over for employment.
- Every member has a stake in the matter (for example the team's own profit-share allocation; gap in `mgmt:journey/mgmt-profit-share-allocation`, stage 2).
- A candidate for membership, not a member, has the stake.

## Rules it depends on

No new rule is written: the rule this capability applies is not in a catalog.

- The conflict-of-interest rule and the code of conduct, set in Governance (Management domain map, Governance; Decisions from review). No catalog entry states either yet; when one exists it is linked here.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft; worded for a Product Team, extended to the Management Team by its domain map). It governs the decision this capability prepares, not the handling of a stake.
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft): the selection at stage 6 is the team's own.

## Used by

- `mgmt:journey/mgmt-member-hiring`, "Hiring a Management Team member", stage 6, Selection of the new member by consensus. A recorded, deliberate difference from the common shape *Hiring a team member*: "The team's own capability, used in this stage alongside the shape's" (Management domain map, Decisions from review, 5 December 2026).
- `mgmt:journey/mgmt-consensus-decision`, stage 2, Declaration and handling of conflicts of interest.
- `mgmt:journey/mgmt-profit-share-allocation`, stage 2, Decision on the allocation.
- `mgmt:journey/mgmt-own-deadlock`, stage 4, Decision by the CEO or the CTO.
- `mgmt:journey/escalated-deadlock-resolution`, stage 5, Check for conflicts of interest.

Only the first has been taken through phase 5.

## Specification

[`../specifications/decision-conflict-handling.feature`](../specifications/decision-conflict-handling.feature)

## Contract

[`../contracts/decision-conflict-handling.md`](../contracts/decision-conflict-handling.md) (draft)

## Personal data

That a named member has a personal stake in a matter, what the stake is, and how the member's part in the decision was handled are personal data, and confidential by the graph's own reason for the mode. They are held in the team's own records in Consensus decisions & escalation. Where the stake is in a candidate, the candidate's identity is personal data held in Membership & hiring. Nothing about a person is stored in this repository.

## Open questions

1. **What the rule says.** Governance's conflict-of-interest rule is not in a catalog or in the RAG: what counts as a personal stake. What standing aside covers is set (P-40, 10 December 2026; Exceptions). The shape is decided (Team Management 10); its content is Governance's (common consensus entry, open question 5; common member selection entry, open question 4).
2. *Settled (steward survey decision, Team Management 10):* anyone may raise a stake and the member declares it. Whether members declare interests ahead of every decision is not recorded.
3. *Settled (Team Management 9):* another member holds the facilitator role for the case.
4. *Settled (Team Management 9, as amended in review):* a disputed stake goes to Governance's intake, under Governance's conflict-of-interest rule, or for someone working in Governance to complaint intake in Employment & separation; a C-level subject goes to the board. It is not a deadlock of the team. No context-map row carries the referral from Consensus decisions & escalation yet.
5. **A stake found after the decision**, or after the hand-over for employment: whether the decision stands is not recorded.
6. **No context-map row** carries the conflict-of-interest rule from Governance to the Management Team's own Consensus decisions & escalation (rows exist for the Product Teams, the Business Support Team and the Technical Team only), and none carries Business Support's facilitation of a decision to it (the one row is "Coaching through the Management Team's own deadlocks"). Both cross a domain boundary. No cross-domain contract was written.
7. **Boundary with Code of conduct application** (`mgmt:capability/code-of-conduct-application`) and with the conflict of interest in approving the team's own hire at intake ([Team hiring within procedures](team-hiring-within-procedures.md), open question 2): whether those cases are handled here is not recorded.
8. **What AI may do.** The graph's secondary mode has AI flag declared interests against agenda items; the primary mode is human-only. Which holds for each step is a mode question for the graph. The mode reason ("Judging a colleague's personal stake") now applies to a disputed stake only, and the judging is done at intake, outside this capability (Team Management 9 and 10); the graph's mode reason may need rewording.
9. **Law.** Whether corporate or employment law bears on a member's stake in a decision (United States: Delaware for the entity, federal law and the states involved, which are not listed; Canada differs) is not in the RAG. No law is stated here.
10. **Role question, parked:** who holds the Management Team consensus facilitator role, and whether it rotates (Management domain map, open question 7).
11. **One shape with the Technical Team.** The Technical Team's conduct and conflict-of-interest application follows the same shape (Team Management 10; needs agreement from `tech-team-management`). Whether it becomes a slot of a common journey is for the method.
