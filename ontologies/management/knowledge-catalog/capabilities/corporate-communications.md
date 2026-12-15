---
id: mgmt:catalog/capability/corporate-communications
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/corporate-communications]
sources:
  - ontologies/management/domain-models/domain-map.md (Brand & corporate communications; Decisions from review, "Who owns the corporate brand and corporate communications?" and "Who coordinates and approves what Durion says outside during a declared emergency?")
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Brand & corporate communications; section 3, External parties and Other Durion teams)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/product-sale-or-spin-off, stage 7; mgmt:journey/corporate-communication-release)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9, Strategy & Governance 10)
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
---

# Corporate communications

Produces communications made in the corporation's name to outside audiences.

## Where it sits

Brand & corporate communications subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Communication to all teams inside the company is a separate candidate capability in the same subdomain ([Internal corporate announcements](internal-corporate-announcements.md)). A Product Team's communication under its product brand stays with the team. The matter communicated stays where it was decided: in the sale journey, the sale or spin-off of a product is decided in Product portfolio management.

## Roles

- Accountable: Brand and communications steward (`mgmt:role/brand-communications-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; approval and delivery of statements in the corporation's name); Governance rules steward (`mgmt:role/governance-rules-steward`; check against the disclosure policy).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft outside communications; each speaks in the company's name, so a role holder approves it against the disclosure policy.

## Starts when

Something needs to be said in Durion's name to an outside audience (trigger of `mgmt:journey/corporate-communication-release`). In `mgmt:journey/product-sale-or-spin-off`, stage 7: the sale or spin-off of a product is to be announced. In a declared emergency: Enterprise risk has declared it (context-map row "Declared emergencies").

## Ends when

The communication is released through the right channel, or withheld with reasons (outcome of `mgmt:journey/corporate-communication-release`). In a declared emergency, the approved outside message has also reached the Product Team that delivers it to its own customers.

## Exceptions

Settled by the sources:

- A communication that has not passed the disclosure gate does not leave the company ([disclosure gate policy](../policies/disclosure-gate-for-what-leaves-the-company.md)).
- A drafted communication that no role holder has approved is not released (graph, mode reason; candidate).
- A communication under a product brand is not made here; it stays with the Product Team ([policy](../policies/outside-communications-in-the-corporations-name.md), point 2).
- In a declared emergency the outside message is approved here for every outside audience, and the Product Team delivers it to its own customers (same policy, points 3 and 4).

Not settled; each is an open question:

- Who approves which kind of message (journey gap).
- The approver withholds a draft: it is not released; what else follows is not recorded.
- A released communication turns out to be wrong, or the matter behind it changes.
- Which channel is "the right channel", and how a release is recorded.
- In the sale journey: what the buyer must agree to (the timing is settled: after signature, Strategy & Governance 9).

## Rules it depends on

- [Communications in the corporation's name sit in Brand & corporate communications](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft).
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- The corporate brand's rules (logos, design system and style guide; same subdomain, candidate capability `mgmt:capability/brand-usage-rules`). Their content is not recorded.
- No external constraint is stated: the RAG holds no source on what a company may or must say publicly. See Open questions.

## Used by

- `mgmt:journey/product-sale-or-spin-off`, stage 7, "Announcement".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/corporate-communication-release` (stages 1, 3 and 4), `mgmt:journey/outbound-disclosure-check` (1), `mgmt:journey/emergency-communications` (5), `mgmt:journey/company-restructuring-or-transaction` (8), `mgmt:journey/c-level-role-change` (5), `mgmt:journey/board-membership-change` (5); `bss:journey/marketing-method-lifecycle` (6), `bss:journey/management-team-method-support` (4).

## Specification

[`../specifications/corporate-communications.feature`](../specifications/corporate-communications.feature)

## Contract

[`../contracts/corporate-communications.md`](../contracts/corporate-communications.md) (draft)

## Open questions

1. Who approves which kind of message. The graph makes the Brand and communications steward accountable and gives the Chief executive officer "approval and delivery of statements"; the journey records the gap. A role question; none is agreed.
2. Settled (Strategy & Governance 9): a notice about a sale or spin-off is prepared during negotiation and sent only after signature; nothing is announced before signature.
3. Whether the role whose matter is communicated (in the sale journey the Portfolio steward) confirms the draft says what was decided.
4. Which channel is the right one for which audience, and where a release is recorded. Media relations and industry and analyst relations are separate candidate capabilities in the same subdomain.
5. How a released communication is corrected or withdrawn.
6. Whether an outside communication may name a person (for example in a C-level role change) and which rule decides it.
7. No context-map row brings the matter to communicate into Brand & corporate communications from another domain (Finance, Human Resources, Risk & Compliance), apart from "Declared emergencies"; inside Strategy & Governance the model is shared.
8. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
