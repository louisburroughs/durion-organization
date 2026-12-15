---
id: tech:catalog/capability/commitment-matching
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/commitment-matching]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - tech:catalog/capability/responsibility-allocation
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-067)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-069)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-039)
---

# Commitment matching

Matching planned work to the commitments members have made in their TMLUs. In *Taking in a placed graduate or developing employee* it is used where the placed person's initial responsibilities are allocated, so that the person has a place in the team's work.

## Where it sits

Subdomain **Project management**, in the Technical Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Responsibilities & TMLUs, in the same domain: "source of members' commitments". The Technical Team context map says the five Team Management subdomains have no recorded links inside the team yet; inside one domain the subdomains may share a model (context map, "Team Management: Partnership", shared model "Member, responsibility, commitment, work item, decision").

## Roles

- **Accountable:** Work coordinator (`tech:role/work-coordinator`).
- **Contributing:** TMLU steward (`tech:role/tmlu-steward`): "Source of members' current TMLU commitments".
- **In `tech:journey/graduate-and-developing-employee-placement`, stage 4:** the stage's roles are the TMLU steward and the Work coordinator.

The member whose commitment is matched confirms the match (graph mode reason), and that agreement is the approval: no role holder approves it as well (Technical decisions from the steward survey, Team Management 4). The match is recorded in the team's own record (the decision reads "recorded in Responsibilities & TMLUs (match) or Project management"; which of the two holds a match is left open, open question 7); which role records it stays parked (Management open question 7). No role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "Comparing planned work with recorded commitments is analysis AI can do; members confirm each match since commitments are theirs."

## Starts when

Planned work is to be set against members' commitments: a work plan has been drafted (`tech:journey/team-work-planning-cycle`, stage 3, after stage 2), a member's TMLU has been recorded or revised (`tech:journey/first-tmlu-agreement`, stage 5; `tech:journey/tmlu-review-cycle`, stage 5), or the team's work is replanned (`tech:journey/long-absence-cover`, stage 5; `tech:journey/mandatory-change-work-planning`, stage 3). It runs against the current plan after every replanning, including after a member leaves (Team Management 5). In `tech:journey/graduate-and-developing-employee-placement` (stage 4, "Allocation of initial responsibilities") it is used alongside Responsibility allocation, once the placed person has been admitted to membership (stage 3); there only the placed person's first responsibilities are matched, and the full match follows the first TMLU (Team Management 5).

## Ends when

Each piece of planned work considered is matched to a commitment of a member who agreed to the match, or is shown as work that no member's commitment covers and returned to Team work planning (Team Management 5). In the placement journey the outcome is that the placed person has "a mentor-ready place in the team's work" (journey outcome).

## Exceptions

Settled by a source:

- **A member has not confirmed a match.** "Members confirm each match since commitments are theirs" (graph mode reason). A match the member has not confirmed does not stand. The member's agreement is the approval; a disagreement over a match goes to the team (Team Management 4).
- **Planned work no commitment covers.** It returns to Team work planning; if replanning does not cover it, it goes to the team, then to Staffing needs planning (Team Management 5).
- **A placed person with no TMLU yet.** Only the person's first responsibilities are matched; the full match follows the first TMLU (Team Management 5).
- **What an AI agent compares is a proposal.** The comparison "is analysis AI can do" (graph mode reason); the mode is AI-led and human-approved, so nothing stands until a person approves it. The operating model, as evidence only, proposes "restricted AI access for gap/dependency analysis" and says "AI must not make consequential personnel decisions".
- **A member's commitments need to change.** A TMLU is negotiated in TMLU negotiation and reviewed in TMLU review (separate capabilities); this capability changes no TMLU and no allocation. `tech:journey/team-work-planning-cycle` hands to "Reviewing and revising TMLUs (this domain), when commitments change".
- **The commitments stay in the team's own records.** "The team keeps its own TMLU records" (Technical domain map, Responsibilities & TMLUs).
- **A placed person the team has not admitted.** A person the Management Team places is a member only once the Technical Team has admitted the person by consensus (admission to the team, with no comparison of candidates); nothing is matched before then (Talent Development 7; conflict 7).
- **Where a match changes spending.** A match or cover arrangement stands on the member's agreement (and the covering member's); a disagreement goes to the team. The accountable role's approval is optional recording, not a gate. Only where a match changes spending does the Product Team's Finance 7 apply (pointer only; it is `pt-finance`'s rule, not restated here). Which role records the match stays parked (conflict 9).

Not settled: see Open questions.

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- The team matches its own work to its members' commitments: Technical domain map, Team Management, Project management. It has no catalog rule entry (open question 6).
- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team catalog; the Technical domain map states the same for this team): the commitments are read from the team's own TMLU records, and the match is not a TMLU record.

## Used by

- `tech:journey/graduate-and-developing-employee-placement`, "Taking in a placed graduate or developing employee", stage 4, Allocation of initial responsibilities.
- Other journeys in the graph, not taken through phase 5 for this capability: `tech:journey/first-tmlu-agreement` (stage 5), `tech:journey/tmlu-review-cycle` (5), `tech:journey/long-absence-cover` (5), `tech:journey/team-work-planning-cycle` (3), `tech:journey/mandatory-change-work-planning` (3), `tech:journey/research-agenda-cycle` (5); and, in the Management graph, `mgmt:journey/leave-request` (3). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/commitment-matching.feature`](../specifications/commitment-matching.feature)

## Contract

[`../contracts/commitment-matching.md`](../contracts/commitment-matching.md) (draft)

## Personal data

A member's TMLU commitments, which planned work is matched to which member, and a member's confirmation of a match are facts about members. The commitments are held in the team's own TMLU records, in Responsibilities & TMLUs; the matches are the team's own record, in Project management. None is stored in this repository.

## Open questions

1. *Closed (Team Management 5, 7 December 2026):* at placement only the placed person's first responsibilities are matched; the full match follows the first TMLU.
2. *Closed (Talent Development 7):* a placed person is a member only once the Technical Team admits the person by consensus; nothing is matched for the person before then.
3. *Closed (Team Management 5):* unmatched work returns to Team work planning, then to the team, then to Staffing needs planning.
4. *Closed (Team Management 4):* the member's agreement is the approval; the match is recorded in the team's own record and a disagreement goes to the team. Which role records it stays parked (Management open question 7).
5. **What an AI agent may read of a TMLU to compare.** TMLUs are confidential to the team; the operating model's "restricted AI access" is a proposal, not policy.
6. **Whether "the team matches its work to members' commitments" becomes a catalog rule**, and in which team's catalog.
7. **For how long a match is kept.** *Where is closed (open register tech-067): the match is the team's own record; no subdomain holds a separate record, and `commitment-matching` stays in Project management. The approval is the agreement of the member concerned, with no role id (pt-039). `tech:capability/team-work-planning` triggers this capability (tech-069).* The retention schedule reaches the records each team keeps itself (Technical domain map, Decisions from review).
8. **How a responsibility, an allocated commitment and a TMLU commitment relate** is not defined (Product Team glossary, "Responsibility"; Business Support glossary, "TMLU commitment").
9. **Role question, parked:** who holds the Work coordinator role is a role question for the Management domain map's open questions.
