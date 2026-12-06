---
id: mgmt:catalog/capability/code-of-conduct-application
status: draft
steward: TBD
version: 0.1.0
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
---

# Code of conduct application

Applying the code of conduct set in Governance to the Management Team's own members and its own decisions.

It measures a conduct concern in the team's own work or decisions against the code Governance sets and takes a complaint about a member to where such complaints are received. It sets no code, investigates nothing and decides no outcome.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Management Team's **Team Management** domain. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two subdomains in other domains of the Management Team:

- **Governance** (Strategy & Governance): "the code of conduct; intake of complaints about Management Team members; the external investigator for a complaint about a C-level executive, managed by the board, not here". Governance sets the code and every team applies it (Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"); Governance takes complaints about Management Team members (Decisions from review, "Who handles a complaint about a Management Team member?").
- **Employment & separation** (Human Resources): "investigation of a complaint about a Management Team member, by default, using the code" (Decisions from review, "Where does investigating a complaint about a Management Team member sit?").

No context-map row carries anything between Consensus decisions & escalation and either subdomain: the rows that carry the code go to the Product Teams, the Business Support Team and the Technical Team only (Management context map, Other Durion teams, Governance), and no row carries a referral of a complaint from the team to Governance (Open questions, 2 and 3).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`).
- **Contributing:** Management Team membership steward (`mgmt:role/management-membership-steward`), "Application of the code to the team's own membership matters".
- **In the journey:** both roles at stage 1, "Recognition of the concern against the code"; the Governance rules steward (`mgmt:role/governance-rules-steward`) at stage 2, in Governance's intake.

The accountable role answers for the code being applied as Governance sets it, not for judging a colleague's conduct, which is an investigation's work in Human Resources.

## How it is done

Candidate, from the graph: mode **human-only**, provider **in-house**. Reason given there: "Applying conduct rules to peers needs judgement, confidentiality and accountability that members must carry themselves."

## Starts when

A member raises, or the team notices, a conduct concern in its own work or decisions (`mgmt:journey/mgmt-code-of-conduct-in-team`, trigger).

## Ends when

The concern is handled within the team where the code allows, or referred to Governance as a complaint about a member (same journey, outcome). What the team may handle itself, short of a complaint, is not defined (gap at stage 2), so only the referral is settled.

## Exceptions

Settled by a source:

- **The team applies the code; it does not set it.** A change the team wants goes to Governance as a change need ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 1 and 2).
- **A complaint about a Management Team member is received in Governance**, whatever the member's level; Governance then takes it to Employment & separation, or for a C-level executive to the board ([policy](../policies/complaints-about-management-team-members-received-in-governance.md); Decisions from review).
- **The team does not investigate a complaint about one of its members or decide its outcome.** Investigation sits in Employment & separation by default, or with an external investigator the board manages for a C-level executive; the C-level executives decide the outcome for a member below C-level and the board for a C-level executive (Decisions from review).
- **A complaint about someone who is not a Management Team member** is received in Employment & separation (graph description of `mgmt:capability/complaint-intake`), not in Governance.

Not settled; each is an open question:

- What the team may handle itself short of a complaint (Open questions, 1).
- The concern is about the holder of the consensus facilitator role, or about the whole team's decision.
- No code of conduct is in force yet.
- A personal stake in a decision, as distinct from a conduct concern (boundary with Decision conflict handling, Open questions, 5).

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

1. **What the team may handle itself**, short of a complaint (gap at stage 2 of the journey). Until it is recorded, the only settled ending is a referral to Governance.
2. **How the code reaches the team's own Consensus decisions & escalation.** The context-map row "Code of conduct and conflict-of-interest rule" exists for the other three teams only; no row, and no cross-domain contract, carries it to the Management Team's own subdomain (also the policy's open question).
3. **How a referral reaches Governance.** No context-map row carries a complaint from Consensus decisions & escalation to Governance (intake entry, open question 9). Who in the team decides that a concern has become a complaint is not recorded either.
4. **A concern about the consensus facilitator role holder**, or about a decision the whole team took. "Nobody investigates a complaint about themselves" covers investigation only.
5. **Boundary with Decision conflict handling** (`mgmt:capability/decision-conflict-handling`): whether a member's personal stake in a decision is handled there or here is not recorded (that entry, open question 7).
6. **What the team does while no code is in force** (stewardship entry, open question 3).
7. **The team's work while a complaint is open** sits at stage 3 (Responsibility allocation, Team work planning); whether this capability tells the team anything of the complaint is not recorded, and personal data stays in Human Resources.
8. **Law.** Any protection for a person who raises a concern, or rule on keeping a record of it (United States federal and state, states not listed; Canada federal and provincial), is not in the RAG.
9. **Role question, parked:** who holds the consensus facilitator role and whether it rotates (Management domain map, open question 7).
