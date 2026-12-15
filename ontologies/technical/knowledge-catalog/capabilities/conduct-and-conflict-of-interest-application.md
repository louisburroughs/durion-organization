---
id: tech:catalog/capability/conduct-and-conflict-of-interest-application
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/conduct-and-conflict-of-interest-application]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/capability/common-member-selection
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Board answer 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-012)
---

# Conduct and conflict-of-interest application

Applying the code of conduct and the conflict-of-interest rule in the Technical Team's own consensus decisions, including a member declaring an interest and standing aside.

The Technical Team does not set the code or the rule: Governance, in the Management Team, sets both, and every team applies them (Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"). Neither is in a catalog or in the RAG yet, so this entry says where the application sits and what the sources say happens, and leaves the content of the rule open.

It is the Technical Team's own addition to the selection stage of the common shape *Hiring a team member*; it fills no slot (see Used by).

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Technical Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two Management Team subdomains:

- **Governance** ("the code of conduct and the conflict-of-interest rule"). Both context maps carry this: Technical Team context map, Management Team table, "Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into the Technical Team"; Management context map, "Technical Team | Governance | Code of conduct and conflict-of-interest rule | Out to the team".
- **Employment & separation** ("intake of conduct complaints; use of the code in investigations"). No context-map row carries a conduct complaint from the Technical Team to Employment & separation (Open questions 6).

## Roles

- **Accountable:** Consensus facilitator (`tech:role/consensus-facilitator`). The role convenes and facilitates the team's consensus decisions "without authority over members" (graph); it is accountable for the code and the rule being applied in a decision, not for a member's declaration, which is the member's own.
- **Contributing:** none in the graph.
- **Acting for themselves:** the team's members. A member declares an interest and stands aside personally. The graph has no role for "a member of the team" (Open questions 9).
- **In `tech:journey/conflict-of-interest-declaration`, stage 3, from the Management Team:** Employee relations investigator (`mgmt:role/employee-relations-investigator`), for a conduct complaint.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "Declaring an interest and standing aside is a personal act of integrity and trust between members that AI cannot perform."

## Starts when

A matter is before the Technical Team for a consensus decision and a member has an interest in it, or a conduct concern arises in it (`tech:journey/conflict-of-interest-declaration`, trigger; `tech:journey/team-consensus-decision`, stage 2, "Declaration of interests").

In `tech:journey/member-hiring` this is stage 6, "Selection of the new member": the team is choosing among candidates, and a member may have an interest in one of them.

## Ends when

The interest has been declared to the team, the member has stood aside where the conflict-of-interest rule requires it, and the decision can be completed without that member (`tech:journey/conflict-of-interest-declaration`, outcome and stage 4); or no member has an interest to declare.

The decision itself is not part of this capability: it is reached in [Consensus decision-making](consensus-decision-making.md), and in hiring the selection is [Member selection](member-selection.md).

## Exceptions

Settled by a source:

- **The team sets no code and no rule of its own.** Governance sets both and every team applies them (Management domain map, Decisions from review).
- **Investigating a conduct complaint.** Not this capability. Receiving conduct complaints, investigating them and deciding outcomes short of termination sit in Human Resources, mainly Employment & separation, and Human Resources uses the code in investigations (Management domain map, Decisions from review, "Who owns employee relations ...?" and "Who sets the code of conduct ...?").
- **A member who has stood aside does not turn the decision into a vote.** The decision is still reached by consensus ([consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), worded for a Product Team; the Technical domain map states consensus for this team).
- **An AI agent declaring or standing aside for a member.** Never: the mode is human-only (graph; candidate).
- **An interest declared in a selection, until Governance's rule is recorded.** The member who declares it stands aside and the other members select. If too few remain to reach consensus, the route for a failed hiring decision applies: Business Support's consensus facilitation, then the Management Team, whose input on a hiring decision goes back to the team, which must then agree itself (Technical decisions from the steward survey, Team Management 7; Management domain map, Decisions from review, 5 December 2026; The Board's escalation answers E-0 and E-2, 10 December 2026).
- **One shape for every team, and an interest raised by someone other than the member.** Anyone may raise a member's stake; the member declares it and stands aside, and the handling is judged and recorded only if the stake is disputed; a disputed stake goes to Governance's intake. No refusal arises, so no error code applies. The shape is the same as the Management Team's decision conflict handling and every team uses it until Governance's rule exists: Technical Team Management 8 (each team keeps its own shape) is superseded by Management Team Management 10 (Board answer 9; Management steward survey, Team Management 10 and Team Management 9 as amended; open register 2, tech2-012).

Not settled; each is an open question:

- What counts as an interest, and whether a member who has stood aside may still inform the discussion: the rule's content is not recorded (Open questions 1).
- A candidate for membership who has a tie to a member, seen from the candidate's side (the common contract's error row speaks of "a member, or a candidate for membership") (Open questions 4).
- Outside a selection, whether the decision can still be completed when so many members stand aside that few or none remain (Open questions 5).
- A decision already taken when an interest comes to light (Open questions 5).

## Rules it depends on

Linked, not copied. No Technical Team rule was written for this capability.

- The code of conduct and the conflict-of-interest rule themselves: set in Governance (`mgmt:capability/code-of-conduct-stewardship`, `mgmt:capability/conflict-of-interest-rule-setting`, candidates). **No catalog entry states either, and no policy records the decision that every team applies them.** A policy for it would belong to the Management catalog (Governance owns the rule), so none is written here (Open questions 2).
- Product Team: [consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (worded for a Product Team; extended to this team by its domain map and the operating model).
- In hiring: Management Team, [hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (every team selects its own members).

## Used by

- `tech:journey/member-hiring`, "Hiring a Technical Team member", stage 6, Selection of the new member. Recorded in the journey's `props.deviations` as a capability the team adds to the `selection` stage of the common shape (`mgmt:journey/common-member-hiring`): "The team's own capability, used in this stage alongside the shape's." Decision: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026."
- `tech:journey/conflict-of-interest-declaration`, "Handling a declared conflict of interest or conduct concern in a team decision", stages 1 and 2 (not taken through phase 5 yet).
- `tech:journey/team-consensus-decision`, "Making a team decision by consensus", stage 2, Declaration of interests (not taken through phase 5 yet).
- `tech:journey/profit-share-allocation-cycle`, "Allocating the team's profit share", stage 3, Team agreement of the allocation (not taken through phase 5 yet).

## Specification

[`../specifications/conduct-and-conflict-of-interest-application.feature`](../specifications/conduct-and-conflict-of-interest-application.feature)

## Contract

[`../contracts/conduct-and-conflict-of-interest-application.md`](../contracts/conduct-and-conflict-of-interest-application.md) (draft)

## Personal data

That a named member has an interest in a matter, what kind of interest it is, and that the member stood aside are personal data. In hiring they may also say something about a candidate. *Proposed:* they are held in the team's own records, in Consensus decisions & escalation; no source says where. Nothing about a person is stored in this repository.

## Open questions

1. **The content of the code of conduct and of the conflict-of-interest rule is not recorded**: what counts as an interest, and whether a member who has stood aside may still inform the discussion. Until it is, every team uses the one shape (declare and stand aside; a disputed stake to Governance's intake; Board answer 9). Needs agreement from `mgmt-strategy-governance`. The common versions leave the same point open (Consensus decision-making (common), open question 5; Member selection (common), open question 4) and their contracts stop on it (`mgmt.undecided.personal-stake-in-decision`).
2. **No catalog entry states that every team applies the code and the rule Governance sets.** The decision is in the Management domain map only. Whether a Management policy should state it is for the Management catalog.
3. *Closed (open register 2, tech2-012; Board answer 9):* anyone may raise an interest the member has not declared; the member declares it and stands aside, and a disputed stake goes to Governance's intake (see Exceptions).
4. **Candidates.** Whether a candidate's tie to a member is the member's interest to declare, the candidate's, or both; and whether it is asked of candidates at all. In hiring this touches applicant records, which sit in Business Support.
5. **The decision after standing aside.** For a selection this is settled until Governance's rule is recorded (Team Management 7): the member stands aside, the others select, and if too few remain the failed-hiring route applies. Still not recorded: whether consensus of the remaining members is the team's consensus in other matters, what happens there when too few remain, and what happens to a decision taken before an interest came to light.
6. **No context-map row carries a conduct complaint** from the Technical Team's Consensus decisions & escalation to Employment & separation (complaint intake). The graph relation and `tech:journey/conflict-of-interest-declaration`, stage 3, show the hand-over; the link is not on either team's map. Who decides that a conduct concern has become a complaint is not recorded either.
7. **Where declarations are recorded and for how long.** `tech:journey/conflict-of-interest-declaration`, stage 2, uses Team decision record keeping (`tech:capability/team-decision-record-keeping`), which has no catalog entry; retention follows Business Support's rules, which no context-map row carries to this subdomain.
8. **Law.** Whether any law bears on declaring interests in a hiring decision (for example on relatives of members as candidates) is not stated here: the RAG holds no source. US federal law first, then the states involved, which are not listed; Canada differs by province.
9. **Role question, parked:** who holds the Consensus facilitator role, whether a role for "a member of the team" is needed, and who facilitates when the facilitator is the member with the interest, are role questions for the Management domain map's open questions.
10. **How the mode shows in practice.** Human-only means no AI agent declares, stands aside or records for a member; whether an AI agent may so much as remind members of the rule before a decision is not recorded.
