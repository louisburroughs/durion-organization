---
id: mgmt:catalog/capability/media-relations
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/media-relations]
sources:
  - ontologies/management/domain-models/domain-map.md (Brand & corporate communications; Decisions from review, "Who owns the corporate brand and corporate communications?" and "Who coordinates and approves what Durion says outside during a declared emergency?")
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Brand & corporate communications; section 3, External parties and Other Durion teams)
  - ontologies/management/domain-models/journey-map.md (Communicating during a declared emergency, stage 5; Answering a media enquiry; Releasing a corporate communication, stage 4)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/capability/emergency-communications-coordination
  - mgmt:catalog/capability/corporate-communications
---

# Media relations

Manages the corporation's relationship with journalists, answers media enquiries and prepares its spokespeople.

It answers the press in the corporation's name. It does not approve emergency messages (Emergency communications coordination does), decide the matter it speaks about, or speak for a product brand, which stays with the Product Team.

## Where it sits

Brand & corporate communications subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The subdomain holds "the corporate brand ... and corporate communications"; product brands, such as Positivity, stay with their Product Teams (Management domain map, Brand & corporate communications row; Decisions from review, "Who owns the corporate brand and corporate communications?"). In a declared emergency, what Durion says to every outside audience is coordinated and approved in the same subdomain (Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?").

Graph relations (candidates): Governance ("the disclosure policy statements must pass"); the Product Team's Marketing ("publicity for its own product brand").

Neither context map names journalists or the press as an external party, and no row carries a media enquiry between Brand & corporate communications and a Product Team (open questions 4 and 5).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Brand and communications steward (`mgmt:role/brand-communications-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; "Spokesperson duty for the corporation"); Chief technology officer (`mgmt:role/chief-technology-officer`; "Spokesperson duty on technology topics").
- In `mgmt:journey/media-enquiry`, stage 2, from the Product Team: the Product marketer (`pt:role/product-marketer`), for an enquiry about a product brand.

## How it is done

Candidate. Mode: AI-assisted, with a secondary mode of human-only. Provider: in-house. Reason given in the graph: "Journalists deal with named spokespeople; AI drafts answers and briefings, but the relationship and interviews are held by people."

## Starts when

A journalist asks Durion, or any team member, for comment (trigger of `mgmt:journey/media-enquiry`). In `mgmt:journey/emergency-communications`, stage 5: the messages for outside audiences have been approved in a declared emergency and are to be delivered, the press among them. In `mgmt:journey/corporate-communication-release`, stage 4: an approved corporate communication is to be released.

## Ends when

The enquiry is answered, declined, or referred to a Product Team for its own product brand, and recorded (outcome of `mgmt:journey/media-enquiry`, candidate). In a declared emergency, the approved message has reached the press and what was said is recorded for the review (outcome of `mgmt:journey/emergency-communications`, candidate).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **A product brand.** An enquiry about a product brand is not answered here; it is referred to the Product Team ([policy](../policies/outside-communications-in-the-corporations-name.md), point 2; journey outcome).
- **Not through the disclosure gate.** An answer that has not passed the disclosure gate does not reach a journalist ([disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md), points 2 and 3; policy, point 5).
- **A declared emergency.** What the press is told is the message approved in [Emergency communications coordination](emergency-communications-coordination.md) for every outside audience; nothing else is said to the press about the emergency (policy, point 3).

Not settled; each is an open question:

- How a team member who is approached directly passes the enquiry on (journey gap, `mgmt:journey/media-enquiry` stage 1).
- Whether an answer to a journalist needs a role holder's approval beyond the disclosure gate, as a corporate communication does, and whose (open question 1).
- Who speaks for which enquiry beyond the graph's candidate split (open question 2).
- A given answer turns out to be wrong, or the facts change.

## Rules it depends on

- [Communications in the corporation's name sit in Brand & corporate communications](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), points 1, 2, 3 and 5.
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- No external constraint is linked. The RAG holds no source on what a company may or must say to the press in any jurisdiction (US federal or state; Canada).

## Used by

- `mgmt:journey/emergency-communications`, stage 5, "Delivery to customers and other audiences".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/media-enquiry` (stages 1, 3 and 4), `mgmt:journey/corporate-communication-release` (stage 4). The scenarios draw on the media-enquiry journey's trigger and outcome, because they state what the capability does on any enquiry.

## Specification

[`../specifications/media-relations.feature`](../specifications/media-relations.feature)

## Contract

[`../contracts/media-relations.md`](../contracts/media-relations.md) (draft)

## Personal data

A journalist's identity and contact details are personal data, kept in Brand & corporate communications as part of the relationship. A spokesperson is a role holder, but an answer given in a named person's voice names that person. Nothing personal is stored in this repository; how long enquiry records and journalists' contact details are kept is not recorded.

## Open questions

1. **Approval of an answer.** Whether an answer to a journalist is a corporate communication that needs a role holder's approval before it is given ([Corporate communications](corporate-communications.md), guarantee 1), or whether passing the disclosure gate and being given by a person is enough; and if approval is needed, who gives it (`mgmt.undecided.communication-approver-by-kind`). For the steward: it changes the specification's outcome.
2. **Spokesperson.** Who speaks for which enquiry. The graph gives the Chief executive officer the corporation and the Chief technology officer technology topics (candidates); who assigns a spokesperson, and for a topic that is neither, is not recorded. A role question; parked.
3. **Routing from a member.** How a team member approached directly passes the enquiry on (journey gap). It touches every team.
4. **The press as an external party.** No row in the Management context map names journalists; external parties connect through an anti-corruption layer.
5. **Referral to a Product Team.** No context-map row carries a product-brand enquiry from Brand & corporate communications to a Product Team's Marketing; the graph relates the capability to it and the journey refers it at stage 2.
6. **Overlap at release.** `mgmt:journey/corporate-communication-release` stage 4 names Media relations beside Corporate communications; whether media relations carries a released communication to the press, or only answers enquiries, is not recorded.
7. Correcting an answer already given; what an enquiry record holds and how long it is kept.
8. Outside evidence: no source in the RAG on statements to the press (for example, whether any rule on disclosure to investors limits what may be said to the press), US or Canada. See the notes of this run (`evidence_needed`).
