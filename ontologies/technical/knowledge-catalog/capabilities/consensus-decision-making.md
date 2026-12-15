---
id: tech:catalog/capability/consensus-decision-making
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/consensus-decision-making]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/specification/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Board answer 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-012)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
---

# Consensus decision-making

Making the Technical Team's own collective decisions by consensus among its members.

This is a **binding entry**: the capability fills a slot of the common shape *Hiring a team member*, and the slot's files govern. Only what is particular to the Technical Team is written here.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Technical Team's **Team Management** domain ("Making the team's own collective decisions by consensus. Unresolved issues go to the Management Team", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Business Support's Consensus facilitation & escalation support ("facilitation of consensus on request").

## Roles

- **Accountable:** Consensus facilitator (`tech:role/consensus-facilitator`), "without authority over members" (graph).
- **Contributing:** none in the graph.
- **Deciding:** the Technical Team's members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Members must reach consensus themselves; AI can prepare options, evidence and summaries but cannot consent on a member's behalf."

## Fills the slot

`tech:capability/consensus-decision-making` `is_a` `mgmt:capability/common-consensus-decision-making` (graph). The slot's entry, specification and contract are written once, in the Management catalog, and **they govern**; this entry adds no rule and has no specification, contract or tool design of its own:

- Entry: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md)
- Specification: [`common-consensus-decision-making.feature`](../../../management/knowledge-catalog/specifications/common-consensus-decision-making.feature)
- Contract: [`common-consensus-decision-making`](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md)

## This team's bindings

- **"The team"** is the Technical Team; "the team's members" are its own members.
- **The team's consensus role** (accountable) is the Consensus facilitator (`tech:role/consensus-facilitator`).
- **The team's membership role** (contributing at stages 3 and 6 of the hiring shape) is the Membership coordinator (`tech:role/membership-coordinator`), named with the Consensus facilitator in stages 3 and 6 of `tech:journey/member-hiring`. The graph has no contributing-role edge from it to this capability.
- **Capabilities it meets in `tech:journey/member-hiring`** (graph, `uses` edges):
  - stage 3 (`open`): after [Operating budget planning](operating-budget-planning.md) at stage 2 (the slot's budget check), and with Vacancy definition (`tech:capability/vacancy-definition`), which fills Vacancy definition (common);
  - stage 6 (`selection`): with [Member selection](member-selection.md), which fills Member selection (common), and with the team's own addition [Conduct and conflict-of-interest application](conduct-and-conflict-of-interest-application.md).
- **Where a failed hiring consensus goes for this team:** the route of the slot, on two context-map rows of the Technical Team's map for Consensus decisions & escalation: "Consensus facilitation when the team's own hiring consensus fails" (Business Support Team, two-way) and "Hiring decisions escalated when consensus is still not reached after facilitation" (Management Team, out to the team); Technical domain map, Decisions from review, 5 December 2026. The team's own capability for escalating is [Escalation to Management](escalation-to-management.md). The same route holds for every matter (Technical decisions from the steward survey, Team Management 3), and for a failed consensus on a new research agenda the previous agenda stands meanwhile (Experimentation & Innovation 12). *Escalation path (The Board, 10 December 2026; `open-register-3/REVISIT.md`, E-0 to E-3):* after Business Support's consensus facilitation the matter goes to the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03); on a hiring decision it is input and the matter goes back to the team, which must still reach consensus. The Consensus facilitator sends the matter and records the Management Team's decision.
- **Recording the decision** (a separate capability in each team, per the slot): Team decision record keeping (`tech:capability/team-decision-record-keeping`, no catalog entry yet). It is not a stage of `tech:journey/member-hiring`.

## Recorded differences

None. The three differences in the `props.deviations` of `tech:journey/member-hiring` are capabilities the team adds to a stage; none changes this capability. One of them, Conduct and conflict-of-interest application, is added to the `selection` stage where this capability is used ("Deliberate difference: Management domain map, Decisions from review, 5 December 2026").

## Used by

- `tech:journey/member-hiring`, "Hiring a Technical Team member": stage 3, Consensus agreement to open the position, and opening of the vacancy within corporate hiring procedures; stage 6, Selection of the new member.
- Many other Technical Team journeys (journey map), among them `tech:journey/team-consensus-decision`, `tech:journey/unresolved-issue-escalation`, `tech:journey/conflict-of-interest-declaration`, `tech:journey/operating-budget-cycle` and `tech:journey/profit-share-allocation-cycle`; none taken through phase 5 yet.

## Open questions

1. The slot's open questions hold for this team as written there (what counts as consensus, who must take part, time limits). *Closed for this team (The Board, 10 December 2026; `open-register-3/REVISIT.md`, E-0 to E-3; it supersedes open register tech-066):* a matter the team cannot settle goes to Business Support's consensus facilitation, then to the Management Team for a decision. The decision binds the team only on a decision that belongs to it, after the team and facilitation have both failed (K-03); on a hiring decision it is input and the matter goes back to the team, which must still reach consensus. The team never sends a matter to the board of directors: The board of directors weighs in only when the Management Team cannot reach consensus, and that referral is recorded on the Management side. Settled (The Board, K-04, 10 December 2026): with no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
2. **The consensus method is not decided for the Technical Team** (`tech:journey/team-consensus-decision`, stage 3, gap: "The consensus method itself (for example consent-based) is not decided for the Technical Team").
3. **What is reserved from the Technical Team's own decisions** is not set out in its domain map (the slot's difference 4).
4. **A member with a personal stake.** The slot stops on it (`mgmt.undecided.personal-stake-in-decision`); this team's Conduct and conflict-of-interest application says a member declares the interest and stands aside, and a disputed stake goes to Governance's intake: the one shape every team uses until Governance's rule exists (Board answer 9: Technical Team Management 8 is superseded by Management Team Management 10). The rule's content (what counts as an interest) is not recorded. The two are to be read together once Governance's rule is in a catalog.
5. **The mode binds nothing in the slot.** The slot has no mode; whether "AI can prepare options, evidence and summaries" needs a team-level tool design is not decided, and none is written.
6. **Role question, parked:** who holds the Consensus facilitator role, and whether it rotates, is for the Management domain map's open questions.
