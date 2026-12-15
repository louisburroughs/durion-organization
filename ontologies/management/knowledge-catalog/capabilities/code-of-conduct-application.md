---
id: mgmt:catalog/capability/code-of-conduct-application
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/code-of-conduct-application]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management; Governance; Employment & separation; Decisions from review on the code of conduct and on complaints about Management Team members)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/role-map.md
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/capability/code-of-conduct-stewardship
  - mgmt:catalog/capability/management-member-complaint-intake
  - mgmt:catalog/capability/decision-conflict-handling
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 8, 9, 11)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-013)
---

# Code of conduct application

Applying the code of conduct set in Governance to the Management Team's own members and its own decisions.

It measures a conduct concern in the team's own work or decisions against the code Governance sets, lets the members concerned settle a concern that is not a complaint in conversation, and takes a complaint, or a concern not settled, to where such complaints are received. It sets no code, investigates nothing and decides no outcome.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Management Team's **Team Management** domain. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two subdomains in other domains of the Management Team:

- **Governance** (Strategy & Governance): "the code of conduct; intake of complaints about Management Team members; the external investigator for a complaint about a C-level executive, managed by the board, not here". Governance sets the code and every team applies it (Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"); Governance takes complaints about Management Team members (Decisions from review, "Who handles a complaint about a Management Team member?").
- **Employment & separation** (Human Resources): "investigation of a complaint about a Management Team member, by default, using the code" (Decisions from review, "Where does investigating a complaint about a Management Team member sit?").

No context-map row carries anything between Consensus decisions & escalation and either subdomain: the rows that carry the code go to the Product Teams, the Business Support Team and the Technical Team only (Management context map, Other Durion teams, Governance), and no row carries a referral of a complaint from the team to Governance (Open questions, 2 and 3).

## Roles

- **Accountable:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`).
- **Contributing:** Management Team membership steward (`mgmt:role/management-membership-steward`), "Application of the code to the team's own membership matters".
- **In the journey:** both roles at stage 1, "Recognition of the concern against the code"; the Governance rules steward (`mgmt:role/governance-rules-steward`) at stage 2, in Governance's intake.

The accountable role answers for the code being applied as Governance sets it, not for judging a colleague's conduct, which is an investigation's work in Human Resources.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, provider **in-house**. Reason given there: "Applying conduct rules to peers needs judgement, confidentiality and accountability that members must carry themselves."

## Starts when

A member raises, or the team notices, a conduct concern in its own work or decisions (`mgmt:journey/mgmt-code-of-conduct-in-team`, trigger).

## Ends when

One of (same journey, outcome; steward survey decision, Team Management 8, as amended in review):

- a concern that is not a complaint is settled by the members concerned in conversation, with Business Support coaching if they ask for it, and only the fact that it is closed is recorded;
- a complaint, or a concern not settled, goes to Governance's intake;
- a complaint or concern about someone working in Governance, a disputed personal stake of someone working in Governance, or a complaint or concern about the whole Management Team, goes to complaint intake in Employment & separation instead;
- a C-level subject, or a mixed complaint, goes to the board; investigation sits in Employment & separation.

The journey's hand-over text states these routes (`mgmt:journey/mgmt-code-of-conduct-in-team`, `hands_to`; open register mgmt2-013, 10 December 2026).

## Exceptions

Settled by a source:

- **The team applies the code; it does not set it.** A change the team wants goes to Governance as a change need ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 1 and 2).
- **A complaint about a Management Team member is received in Governance**, whatever the member's level; Governance then takes it to Employment & separation, or for a C-level executive to the board ([policy](../policies/complaints-about-management-team-members-received-in-governance.md); Decisions from review).
- **The team does not investigate a complaint about one of its members or decide its outcome.** Investigation sits in Employment & separation by default, or with an external investigator the board manages for a C-level executive; the C-level executives decide the outcome for a member below C-level and the board for a C-level executive (Decisions from review).
- **A complaint about someone who is not a Management Team member** is received in Employment & separation (graph description of `mgmt:capability/complaint-intake`), not in Governance.
- **A concern that is not a complaint may be settled in the team.** The members concerned may settle it in conversation, with Business Support coaching if they ask for it; only the fact that it is closed is recorded, never what was said (steward survey decision, Team Management 8).
- **Nobody receives a complaint about their own domain.** A complaint, or a concern not settled, about someone working in Governance goes to complaint intake in Employment & separation, not to Governance's intake (Team Management 8, as amended in review; built on "Who handles a complaint about a Management Team member?" and "Nobody investigates a complaint about themselves").
- **The facilitator as subject.** When the concern is about the holder of the consensus facilitator role, another member holds that role for the case (steward survey decision, Team Management 9).
- **The whole team as subject.** A concern about the whole Management Team goes to complaint intake in Employment & separation; a C-level subject goes to the board, as already recorded (Team Management 9, as amended in review).
- **A mixed complaint goes to the board** (open register mgmt2-013, 10 December 2026), as a C-level subject does. What makes a complaint mixed, and whether it reaches the board directly or through Governance's intake, are not recorded (open question 10).
- **While a complaint is investigated** the team is told only that the member's responsibilities need cover for a time, with no complaint content, by Employment & separation; this capability passes nothing of the complaint to the team (steward survey decision, Team Management 11).

Not settled; each is an open question:

- No code of conduct is in force yet.
- Who decides that a concern has not been settled, or has become a complaint.

## Rules it depends on

- [The code of conduct and the conflict-of-interest rule are set in Governance and applied by every team](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft).
- [Complaints about Management Team members are received in Governance](../policies/complaints-about-management-team-members-received-in-governance.md) (Management Team, draft).
- [The Management Team decides by consensus unless a decision is on the executive decision list](../policies/consensus-unless-on-the-executive-decision-list.md) (Management Team, draft): the outcome of a complaint about a member below C-level is on that list, so it is never the team's consensus decision.
- No external constraint is linked: no law on handling a conduct concern among colleagues (United States: Delaware for the entity, federal law and the states involved, which are not listed; Canada differs) is in the RAG.

## Used by

- `mgmt:journey/mgmt-code-of-conduct-in-team`, stage 1, "Recognition of the concern against the code", beside Code of conduct stewardship.

## Specification

[`../specifications/code-of-conduct-application.feature`](../specifications/code-of-conduct-application.feature)

## Contract

[`../contracts/code-of-conduct-application.md`](../contracts/code-of-conduct-application.md) (draft)

## Personal data

A conduct concern about a member names that member and usually the person who raised it; both are personal data and confidential (graph mode reason). *Proposed:* while the concern is in the team, it is held in the team's own records in Consensus decisions & escalation; once referred, the complaint is held in Governance and then in Human Resources ("Personal data stays inside this domain"). Nothing about a person is stored in this repository.

## Open questions

1. *Settled (steward survey decision, Team Management 8):* the members concerned may settle a concern that is not a complaint in conversation, with Business Support coaching if asked; only the fact that it is closed is recorded. This gives stage 2 of the journey an in-team ending, which is for the graph.
2. **How the code reaches the team's own Consensus decisions & escalation.** The context-map row "Code of conduct and conflict-of-interest rule" exists for the other three teams only; no row, and no cross-domain contract, carries it to the Management Team's own subdomain (also the policy's open question).
3. **How a referral reaches Governance, or Employment & separation.** The decisions (Team Management 8 and 9) now route a complaint or an unsettled concern to Governance's intake, and one about someone working in Governance, or about the whole team, to complaint intake in Employment & separation; no context-map row carries either referral from Consensus decisions & escalation yet. Who in the team decides that a concern has not been settled, or has become a complaint, is not recorded.
4. *Settled (steward survey decision, Team Management 9, as amended in review):* another member holds the facilitator role for the case; a concern about the whole team goes to complaint intake in Employment & separation.
5. **Boundary with Decision conflict handling** (`mgmt:capability/decision-conflict-handling`): a personal stake is declared there (Team Management 10); a disputed stake goes to Governance's intake, or for someone working in Governance to complaint intake in Employment & separation (Team Management 9). Whether a disputed stake passes through this capability is not recorded.
6. **What the team does while no code is in force** (stewardship entry, open question 3).
7. *Settled (steward survey decision, Team Management 11):* this capability tells the team nothing of the complaint; Employment & separation tells the team only that the member's responsibilities need cover for a time.
8. **Law.** Any protection for a person who raises a concern, or rule on keeping a record of it (United States federal and state, states not listed; Canada federal and provincial), is not in the RAG.
9. **Role question, parked:** who holds the consensus facilitator role and whether it rotates (Management domain map, open question 7).
10. **Mixed complaint.** The hand-over text (open register mgmt2-013) sends a mixed complaint to the board; no source defines a mixed complaint, or says whether it reaches the board directly or through Governance's intake (the policy on complaints received in Governance has Governance take a C-level complaint to the board).
