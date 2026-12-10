---
id: mgmt:catalog/capability/ip-ownership-and-assignment-approval
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/ip-ownership-and-assignment-approval]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management and Governance; Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?" and "Who owns licensing Durion's intellectual property to others ...?")
  - ontologies/management/domain-models/context-map.md (section 3, Business Support Team and Product portfolio management, "IP assignments for approval")
  - ontologies/management/domain-models/journey-map.md (Authorizing and establishing a new venture; Approving an IP assignment)
  - ontologies/business-support/domain-models/domain-map.md (Legal, Intellectual property support)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Intellectual property support)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - ontologies/business-support/knowledge-graph/graph.yaml (candidate capabilities and journeys of Intellectual property support)
  - ontologies/product-team/knowledge-graph/graph.yaml (candidate journey pt:journey/authorized-venture-handover)
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11)
---

# IP ownership and assignment approval

Owns Durion's intellectual property and approves the IP assignments and registrations Business Support prepares (Strategy & Governance 13). The one IP record is kept in Business Support's Intellectual property support for it; there is no second register (conflict 11).

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided in review: Product portfolio management approves IP assignments and owns Durion's intellectual property; Business Support's Legal domain prepares assignments and registrations (Management domain map, Decisions from review).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`), "Record of executed IP assignments"; Chief technology officer (`mgmt:role/chief-technology-officer`), "Identification of the technical assets an assignment covers".
- On the other side: IP recorder (`bss:role/ip-recorder`, Business Support), which prepares the assignment.

## How it is done

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Assignments arrive prepared and AI can check them; an authorized person approves each, and the IP register is kept by rule."

## Starts when

Business Support's Intellectual property support hands over a prepared IP assignment or registration for approval (context maps: "IP assignments for approval", into the Management Team; registrations added by Strategy & Governance 13). In the candidate journey `mgmt:journey/new-venture-to-running-team` that is at stage 6, "Handover of the venture to its team"; the Product Team's own journey for the same hand-over has a stage "Recording and assignment of IP". What IP an authorized venture needs assigned is not recorded (open question 2).

## Ends when

The prepared assignment or registration is approved, or declined with the decline recorded, by the holder of the approving role. Approval ends at "approved": a signatory listed in Governance then signs the assignment, outside this capability (Strategy & Governance 13). Durion's intellectual property is owned in Product portfolio management, and the one IP record is kept in Intellectual property support for it (conflict 11).

## Exceptions

Settled by the maps or by recorded decisions:

- An assignment that is not approved does not stand as approved, whoever prepared or checked it (graph, mode reason; decision "Who approves IP assignments ...?").
- A Product Team, the Business Support Team or the Technical Team does not assign IP: assignment is reserved to the Management Team ([policy](../policies/ip-assignment-reserved-to-the-management-team.md)).
- Preparing an assignment is not done here: it sits in Business Support's Intellectual property support.
- Licensing Durion's intellectual property to others is out of scope for now and is not approved here (Management domain map, Decisions from review).
- Product portfolio management owns the IP, and approves registrations as well as assignments, deciding what to register on Legal's advice; a decline is recorded in the one IP record, which Intellectual property support keeps for it (Strategy & Governance 13; conflict 11). There is no second register.
- Approval ends at "approved"; a signatory on Governance's list then signs. Signing is not part of this capability (Strategy & Governance 13).
- A filing waits for an executed assignment; a sale's assignments wait for the decision to sell and the draft IP clauses; a venture's hand-over waits for the assignment of IP from outside Durion (Strategy & Governance 13).
- A new idea need not be recorded as Durion IP before it is shared inside Durion: recording runs alongside sharing, but must come before any outside disclosure (open source, partner, customer, publication). Draft policy content (The Board, P-65, 10 December 2026), marked as needing evidence from `pt-product-evolution`.

Not settled; each is an open question:

- Which listed signatory signs an assignment for the corporation.
- The approver has a personal stake in the assignment.
- An assignment whose validity depends on law that the RAG does not hold.

## Rules it depends on

- [Assigning intellectual property is reserved to the Management Team](../policies/ip-assignment-reserved-to-the-management-team.md) (draft).
- Governance's list of who may sign for or bind the company (Management domain map, Governance row): not in a catalog.
- Governance's conflict-of-interest rule: not recorded in any catalog.

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 6, "Handover of the venture to its team", with Authorized venture handover (Product Team).
- Also, in the graphs, not taken through phase 5: `mgmt:journey/ip-assignment-approval` (stage 2), `mgmt:journey/product-sale-or-spin-off` (stage 2), `pt:journey/authorized-venture-handover` (stage 4), `bss:journey/ip-recording` (stage 4), `bss:journey/ip-assignment` (stage 3) and `bss:journey/ip-registration` (stage 3).

## Personal data

A prepared assignment may identify the party the IP moves from or to, who may be a person (for example an employee or a contractor; `bss:journey/ip-assignment`, trigger). That identity is personal data, held in the one IP record kept in Intellectual property support for Product portfolio management (Strategy & Governance 13; conflict 11). Nothing about a person is stored in this repository.

## Specification

[`../specifications/ip-ownership-and-assignment-approval.feature`](../specifications/ip-ownership-and-assignment-approval.feature)

## Contract

[`../contracts/ip-ownership-and-assignment-approval.md`](../contracts/ip-ownership-and-assignment-approval.md) (draft)

## Open questions

1. **Signature.** Settled on 7 December 2026 (Strategy & Governance 13): approval ends at "approved", and a listed signatory then signs. Which signatory is not recorded (Governance's list has no content yet).
2. **What IP an authorized venture needs assigned at hand-over** (stage 6 of the journey): settled in part (Strategy & Governance 13): the hand-over waits for the assignment of IP from outside Durion. Whether the proposing team's own work needs an assignment is a legal and employment question no source here answers.
3. **Where the record of Durion's IP is kept.** Settled on 9 December 2026 (conflict 11): Product portfolio management owns the IP and approves; the one record is kept in Intellectual property support for it; there is no second register, and `mgmt.undecided.ip-record-holder` is retired. The Corporate secretary's "Record of executed IP assignments" (graph candidate) is not a second register; whether it is an input to the one record is not stated.
4. **Registrations.** Settled on 7 December 2026 (Strategy & Governance 13): approved here, on Legal's advice. The Management context-map row still names assignments only.
5. **The decision back.** *Settled* (Q-107, confirmed by The Board in the second confirmation cycle): the approval or the decline of an assignment or a registration goes back to Intellectual property support on the two-way row "IP assignments and registrations for approval; the decision back", under Business Support's cross-domain contract widened to registrations (id kept). Registrations are decided by `approve-ip-registration` and `decline-ip-registration`.
6. **Direction of an assignment.** The candidate journeys cover IP moving into Durion and out of it (a sale or spin-off). Whether an assignment out of Durion needs more than this approval (the board, the investors) is not recorded.
7. **What the approver checks.** No criteria are recorded. The CTO contributes the identification of the technical assets covered (graph).
8. **The law.** What makes an assignment valid and what must be recorded, in the US (federal law and the states involved, which are not listed) and in Canada, is not in the RAG. Nothing is stated here.
9. **A personal stake** of the approver in the assignment: Governance's conflict-of-interest rule is not recorded.
10. Role question, parked: who holds the Portfolio steward role and who stands in (Management domain map, open question 7).
