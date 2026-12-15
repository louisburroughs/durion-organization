---
id: mgmt:catalog/capability/management-member-complaint-intake
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/management-member-complaint-intake]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 14, Human Resources 5)
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Governance row; Employment & separation row; Decisions from review on complaints about Management Team members; open question 7)
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Employment & separation, "Complaints about Management Team members, for investigation"; section 3, Board of directors & advisors)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md (Signposting a conduct or wage concern)
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/capability/executive-decision-list
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-013)
---

# Management member complaint intake

Receives complaints about Management Team members and takes each one to whoever decides its outcome: the C-level executives (to start, the CEO and the CTO) for a member below C-level, and the board, which manages an external investigator, for a C-level executive. A C-suite title held as a team member follows the member route (decision of 6 December 2026; mgmt4-049, fourth open register, 11 December 2026). Where every holder of the Employment and separation officer and Employee relations investigator roles is named in a complaint, the Corporate secretary still receives it here; an outside employee-relations investigator engaged through Procurement investigates and reports only to the deciding role, and the CEO and the CTO decide jointly, or the board where either is named (The Board, R-02, 11 December 2026).

Intake receives and routes. It does not investigate, protect the complainant, decide an outcome or record that outcome; each of those is another capability (see Used by).

A referral from the Management Team's own conduct journey (`mgmt:journey/mgmt-code-of-conduct-in-team`) follows the routes decided in open register 2, mgmt2-013: a complaint, or a conduct concern the members have not settled, comes to this intake; one about someone working in Governance, a disputed personal stake of someone working in Governance, or one about the whole Management Team goes to complaint intake in Employment & separation; a C-level subject, or a mixed complaint, goes to the board; investigation is in Employment & separation.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The Governance row of the Management domain map: "receiving complaints about Management Team members". Decisions from review: "**Governance** takes complaints about Management Team members. **Human Resources** takes reports about Governance."

The graph relates the capability to two subdomains in the Human Resources domain:

- **Employment & separation**: "investigation of complaints about Management Team members other than C-level executives, by default; intake of reports about Governance itself". A context-map row carries the first (section 1, "Complaints about Management Team members, for investigation"); its cross-domain contract is [Complaints about Management Team members, to Employment & separation](../contracts/governance-to-employment-separation-complaints-about-management-team-members.md).
- **Organizational well-being**: "protection and support of the person who raised the complaint". No context-map row carries anything from Governance to Organizational well-being (Open questions, 4).

A complaint about a C-level executive goes to the board, an external party connected to Governance through an anti-corruption layer (context map, section 3, "complaints about a C-level executive, for which the board manages an external investigator").

## Roles

- **Accountable:** Corporate secretary (`mgmt:role/corporate-secretary`).
- **Contributing:** Chief executive officer (`mgmt:role/chief-executive-officer`), "Decision on outcomes for members below C-level, with the CTO"; Chief technology officer (`mgmt:role/chief-technology-officer`), "Decision on outcomes for members below C-level, with the CEO"; Board member (`mgmt:role/board-member`), "Decision by the board as a group on complaints about C-level executives, and management of the external investigator"; Outside employee-relations investigator (`mgmt:role/outside-employee-relations-investigator`), "Investigates when every holder of the Employee relations investigator role is the subject or is named (R-02)".
- **In the journeys:** the Governance rules steward (`mgmt:role/governance-rules-steward`) at stage 1 of *Investigating a complaint about a Management Team member* and stage 2 of *Applying the code of conduct within the Management Team*; the Corporate secretary in Business Support's *Signposting a conduct or wage concern*, stage 4.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, with a deterministic secondary mode; provider **in-house**. Reason given there: "Complainants need a trusted person and strict confidentiality; only the routing to the deciding body follows fixed rules."

## Starts when

One of these (each from a candidate journey):

- Someone raises a complaint about a Management Team member (`mgmt:journey/management-member-complaint`, trigger and stage 1).
- The Management Team refers a conduct concern about one of its members as a complaint (`mgmt:journey/mgmt-code-of-conduct-in-team`, stage 2).
- A colleague whom Business Support has signposted chooses to report (`bss:journey/complaint-signposting`, stage 4).

## Ends when

- For a member below C-level: the complaint has been passed to Employment & separation for investigation, with the C-level executives as the deciders of its outcome (`mgmt:journey/management-member-complaint`, stage 3; `mgmt:journey/management-member-complaint-investigation`, trigger).
- For a C-level executive: the complaint has been taken to the board, which manages an external investigator and decides the outcome (domain map, Decisions from review).
- For a matter that is not received here (a report about Governance, or a complaint about someone who is not a Management Team member): the matter is not received, and the place that receives it is known.

## Exceptions

Settled by a source:

- **A report about Governance itself** is not received in Governance; it is taken in Human Resources (`mgmt:capability/governance-report-handling`; Decisions from review; gap in `mgmt:journey/management-member-complaint`, stage 1).
- **A complaint about a C-level executive** is not passed to Employment & separation and its outcome is not given to the CEO or the CTO; it goes to the board, which manages an external investigator (Decisions from review, "Where does investigating a complaint about a Management Team member sit?", "Can a Management Team member's complaint be investigated from inside?"). A report about Governance that concerns a C-level executive also goes to the board (graph description of `mgmt:capability/governance-report-handling`).
- **A complaint about someone who is not a Management Team member** is received in Employment & separation, not here (graph description of `mgmt:capability/complaint-intake`).
- **Nobody investigates a complaint about themselves** (Decisions from review). Intake never routes a complaint to its subject.

Not settled; each is an open question:

- What a complaint holds, and in what form it is received (open question 1).
- A complaint withdrawn by the person who raised it (open question 5).

## Rules it depends on

- [Complaints about Management Team members are received in Governance](../policies/complaints-about-management-team-members-received-in-governance.md) (draft; written with this entry from the domain map's Decisions from review).
- [The Management Team decides by consensus unless a decision is on the executive decision list](../policies/consensus-unless-on-the-executive-decision-list.md) (draft): the outcome of a complaint about a member below C-level belongs to the C-level executives; a complaint about a C-level executive is the board's.
- [Code of conduct and conflict-of-interest rule set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (draft): conduct is measured against the code; Governance's conflict-of-interest rule (points 4 to 8: the member with the stake declares it and stands aside; P-40 on what standing aside covers) applies to a person who receives a complaint; its text is not yet published.
- No external constraint is linked. Whether US federal or state law (or, in Canada, federal or provincial law) gives a person who raises a complaint protection that intake must observe, or sets how a complaint is received or kept, is not in the RAG.

## Used by

- `mgmt:journey/management-member-complaint`, stage 1, "Intake of the complaint", and stage 3, "Routing to the investigator".
- `mgmt:journey/management-member-complaint-investigation`, stage 1, "Receipt of the complaint from Governance".
- `mgmt:journey/mgmt-code-of-conduct-in-team`, stage 2, "Referral of a complaint about a member".
- `bss:journey/complaint-signposting`, stage 4, "Complaint intake if the colleague reports".

## Personal data

A complaint is personal data about at least two people: the person who raised it and the Management Team member it is about. Intake names them by kind only. Where the complaint is kept while it is in Governance, and for how long, is not recorded (open question 7); the Human Resources shared kernel says "Personal data stays inside this domain", and only that a decision was made is recorded in the corporate records (Strategy & Governance 8).

## Specification

[`../specifications/management-member-complaint-intake.feature`](../specifications/management-member-complaint-intake.feature)

## Contract

[`../contracts/management-member-complaint-intake.md`](../contracts/management-member-complaint-intake.md) (draft)

## Open questions

1. **What a complaint holds and in what form** it is received is not recorded.
2. Settled (Strategy & Governance 14): every complaint about a Management Team member is received in Governance through the Corporate secretary role, except a complaint about someone working in Governance, which is taken in Human Resources (also Human Resources 5); a mixed complaint goes wholly to the board.
3. Settled (Strategy & Governance 14): a complaint about several members, some at C-level and some below, goes wholly to the board.
4. Settled in part (Strategy & Governance 14): protection starts at intake on a new Governance to Organizational well-being row (the board does the same for C-level cases); the row is not yet in the context maps. Findings reach the executives on a new row and the decision returns for applying; a named coordinator or investigator who is party is replaced.
5. **A withdrawn complaint**: what happens when the person who raised it withdraws it is not recorded.
6. **A decider who is party to the matter**: how a C-level executive steps out of a decision about a peer is not modelled (gap in stage 5; executive decision list, open question 4).
7. **Where a complaint is kept, and for how long**, while it sits in Governance (gap in stage 6; corporate records keeping, open question 4).
8. **How the complaint reaches the board** and what the board needs to manage an external investigator: only the external-party row is recorded (context map, section 3).
9. **Referral from the Management Team's own consensus** (`mgmt:journey/mgmt-code-of-conduct-in-team`, stage 2): no context-map row carries it from Consensus decisions & escalation to Governance; what the team may handle itself short of a complaint is not defined.
10. **Law** (US federal and the states involved, which are not listed; then Canada): any protection for a person who raises a complaint, and any rule on receiving or keeping one, is not in the RAG.
