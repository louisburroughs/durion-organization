---
id: bss:catalog/capability/purchase-requirements-definition
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/purchase-requirements-definition]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/contract-drafting
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
---

# Purchase requirements definition

Helps a team turn a need into clear requirements and a request it can send to vendors. The requirements and the request are drafts handed to the team; the team reviews them, decides what it requires and sends the request itself.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: proposal` in the graph: it rests on a domain agent's proposal, not on a line of the domain map). Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Sourcing & purchasing advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/sourcing-purchasing`). The domain map gives the subdomain "Helping a team work out what to buy and how: sourcing options, comparing quotes and buying within its budget and limits". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to two other places:

- **Purchasing & outside services** (Product Team, Finance), "the need and the resulting request". Both teams' context maps carry the row "sourcing and vendor advice", out to the team; its cross-domain contract exists and so far covers budget and limit guidance only.
- **Contract support** (Business Support, Legal), "drafting of the vendor contract that follows". The Business Support context map carries the row "vendor contracts" between Sourcing & purchasing advice and Contract support, both ways ("Vendor contracts are drafted with Legal"); at domain level the pattern is a partnership ("Vendor contracts are drafted together").

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Sourcing advisor (`bss:role/sourcing-advisor`).
- **Contributing:** Vendor security liaison (`bss:role/vendor-security-liaison`), "Vendor security requirements for inclusion in the request"; Procurement guidance curator (`bss:role/procurement-guidance-curator`), "Request and requirements templates for self-service use".
- **On the team's side:** the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), named at stage 2 of `bss:journey/purchase-advice`.
- **In this journey** (`bss:journey/contract-request-to-signature`, stage 4) the stage names the Contract counsel, the Vendor relationship advisor and the IP recorder. It names neither the Sourcing advisor nor the Vendor security liaison (Open questions, 2).

## How it is done

Candidate, from the graph: mode **AI-autonomous**; provider **in-house**. Reason given there: "AI drafts requirements and the vendor request from the team's need; the team itself reviews and sends it, so no advisory approval is needed." Under this mode the drafts reach the team without a prior review by a Business Support role and a role reviews them afterwards; that is a proposal in the graph, not a decision (Open questions, 6).

## Starts when

A team that has a need asks for help turning it into requirements and a request to vendors. In `bss:journey/purchase-advice` that is stage 2, "Definition of the purchase requirements", after the request for buying advice has been taken in at stage 1. In `bss:journey/contract-request-to-signature` the capability is used at stage 4, "Drafting of the contract"; what starts it there is not recorded (Open questions, 1).

## Ends when

The team holds draft requirements and a draft request it can send to vendors, and takes its own decisions with them. The capability ends with drafts handed to the team: never with a request sent to a vendor, a vendor chosen, an order, a payment or an approval. For a vendor contract, what the requirements establish about the purchase is available to Contract support for the drafting (contract `bss:catalog/contract/contract-drafting`, input "The vendor contract facts"); when and in what form is Open (Open questions, 3).

## Exceptions

- **The need is not stated.** Nothing is drafted; the team states the need and asks again.
- **The team changes or sets aside the drafts.** The requirements and the request are the team's; what it requires and whether it sends a request stand as the team decides (rule below).
- **The request must carry the security requirements vendors must meet.** The graph has the Vendor security liaison contribute them. They are defined in Security policy & risk (`bss:capability/vendor-security-requirements`, entry being written in the same run) and are a published constraint the team accepts as it is (context map, design principle 2). What happens when a request is drafted and none is published is not recorded (Open questions, 4).
- **The need is a technical component.** The team reaches the Technical Team's build-or-buy evaluation and vendor and licence assessment by a service request (decisions-steward-survey.md, Procurement Advisory 4); the drafts point the team to that request. Build or buy is the Technical Team's to decide.
- **The requirements are used to compare quotes.** The team's purchase requirements are the basis of Quote comparison (Procurement Advisory 1), whether the team drafted them with this help or on its own.
- **The request comes from a team that is not a Product Team.** The journey's trigger names the Management Team's Procurement, and `tech:journey/build-or-buy-decision` uses this capability at stage 1; the domain map scopes Procurement Advisory to Product Teams (Open questions, 7).
- **The review afterwards finds a draft wrong.** What follows is not recorded (Open questions, 6).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): advice and guidance only; the team places its own orders and manages its own vendors within its limits; the limits are the Management Team's.

Not rule entries, but recorded: teams are not charged for the help (domain map, scope decision "Funding"); the only constraints a team must accept as they are include Business Support's security and privacy policies (context map, design principle 2; `CLAUDE.md`, context-map design rules).

No new rule is written with this entry. No recorded source states what a set of purchase requirements or a request to vendors must contain.

## Used by

- `bss:journey/contract-request-to-signature`, "Contract from request to signature", **stage 4**, "Drafting of the contract", with Contract drafting.
- `bss:journey/purchase-advice`, stage 2, "Definition of the purchase requirements".
- `tech:journey/build-or-buy-decision`, stage 1, "Statement of the component need".

The first was examined for this draft; the second was read for where the capability starts.

## Specification

[`../specifications/purchase-requirements-definition.feature`](../specifications/purchase-requirements-definition.feature)

## Contract

[`../contracts/purchase-requirements-definition.md`](../contracts/purchase-requirements-definition.md) (draft). The drafts cross to the team under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; it does not yet list them). What crosses to Contract support is in [`../contracts/sourcing-purchasing-to-contract-support-vendor-contracts.md`](../contracts/sourcing-purchasing-to-contract-support-vendor-contracts.md) (draft, written with this entry; mostly open).

## Open questions

1. **Whether this capability belongs at stage 4 of this journey.** The journey starts when a team "asks for a contract for a deal, partnership or purchase", by which point a vendor and a purchase exist; `bss:journey/purchase-advice` defines the requirements at its stage 2, before sourcing options, quotes and the team's choice of vendor. Whether requirements are defined afresh while the contract is drafted, or the stage only draws on requirements already defined, is not recorded. No scenario is written for a use at stage 4 beyond what holds for any use.
2. **Who takes part at stage 4.** The stage names the Vendor relationship advisor (Vendor management advice), not the Sourcing advisor who is accountable for this capability, and names the Vendor security liaison at stage 3 only.
3. **What passes to Contract support for a vendor contract, and when.** The row "vendor contracts" runs both ways and states no content; the Contract drafting contract names an input "The vendor contract facts" from Sourcing & purchasing advice. Whether the requirements pass directly, or only through the team with its contract request, and whether the team must agree, is not recorded. Needs agreement from `bss-legal` and `pt-finance`.
4. **A request drafted when no vendor security requirements are published,** and which purchases must carry them. Needs agreement from `bss-data-management-security`. No context-map row runs from Vendor management advice or Security policy & risk to Sourcing & purchasing advice for them; inside Procurement Advisory the two subdomains share a model (shared kernel), so whether a row is needed is not recorded.
5. **Settled: a need that is a technical component.** The team makes a service request to the Technical Team (Procurement Advisory 4). Which Technical Team subdomain takes it is for `tech-architecture-standards`.
6. **The review afterwards.** What a role reviews after the drafts have reached the team, and what follows when it finds a draft wrong, is not recorded.
7. **Which teams may use it.** The Management Team's Procurement (this journey's trigger) and the Technical Team (`tech:journey/build-or-buy-decision`) appear as users; the domain map scopes the advice to Product Teams, and "Activities for the corporation belong to the Management Team". Needs agreement from `mgmt-shared-operations` and `tech-architecture-standards`.
8. **Whether the team's request and need reach this subdomain over a recorded link.** The row "sourcing and vendor advice" is one-way, out to the team (that cross-domain contract, open question 1).
9. **Partly settled: whether a need or a request can be or name an individual.** Yes: a vendor may be one person, a sole trader, recorded by trading name only, and privacy requirements apply to that vendor record (The Board, C-02, bss5-061). Still open, for Privacy & data protection: whether a trading-name-only record makes an input and an output here personal data.
10. **Whether a request sent to vendors has legal effect** (for example, whether it can commit the team). No source in the RAG; United States (the states involved are not listed) and Canada. Listed as evidence needed, not stated here.
11. **Is the help recorded, and where, and for how long** (Records management & retention); the service level (service catalog); what the self-service templates are and where they are published; and the candidate role names.
