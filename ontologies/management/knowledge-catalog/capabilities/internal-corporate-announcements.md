---
id: mgmt:catalog/capability/internal-corporate-announcements
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/internal-corporate-announcements]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Brand & corporate communications; Decisions from review, "Who owns the corporate brand and corporate communications?" and "How are roles and base pay set?")
  - ontologies/management/domain-models/context-map.md (section 1; section 2, Strategy & Governance to Human Resources; section 3, Other Durion teams)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/contract/role-and-pay-frameworks
  - mgmt:catalog/contract/team-decision-recording
---

# Internal corporate announcements

Communicates corporate decisions and news to all teams.

The capability is a proposal in the graph (`basis: proposal`): no domain map names it. The domain map gives Brand & corporate communications "corporate communications" without saying whether that covers communication inside the company; see open question 1.

## Where it sits

Brand & corporate communications subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Communications made in the corporation's name to outside audiences are a separate candidate capability in the same subdomain (`mgmt:capability/corporate-communications`). What is announced stays where it was decided: in this journey the role and pay frameworks are kept, and published on the company intranet, in Talent acquisition ([Role and pay frameworks](role-and-pay-frameworks.md)).

## Roles

- Accountable: Brand and communications steward (`mgmt:role/brand-communications-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; content of corporate decisions and news).
- In `mgmt:journey/role-and-pay-framework-publication`, stage 6, the People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) works beside the Brand and communications steward; the graph gives that role no relation to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft announcements from recorded decisions; a role holder approves each so teams receive an accountable message.

## Starts when

There is a corporate decision or news to communicate to all teams. In `mgmt:journey/role-and-pay-framework-publication`: the Management Team has agreed the role and pay frameworks (stage 5) and they are published on the company intranet (stage 6).

## Ends when

The approved announcement has been communicated to all teams. In this journey: all teams have been told that the roles and their base pay rates are published on the company intranet (journey outcome: "Every role has a known, published base pay rate and competency definition on the company intranet").

## Exceptions

Settled by the sources:

- A drafted announcement that the accountable role has not approved is not communicated (graph, mode reason; candidate).
- An announcement of the role and pay frameworks states no pay of a named person: the rate belongs to the role ([Role and pay frameworks contract](../contracts/role-and-pay-frameworks.md), Outputs).

Not settled; each is an open question:

- The approver declines a draft. The draft is then not communicated; what else follows is not recorded.
- The decision to announce is not recorded, or was not reached by the team's consensus (a decision of the CEO or the CTO, or of the board).
- The announcement would name a person or carry information that is not for every team (personal data, or matter that the disclosure policy keeps from leaving the company).
- A communicated announcement turns out to be wrong, or the decision behind it changes.
- How all teams are reached, and what counts as having been told.

## Rules it depends on

No catalog policy or invariant covers this capability itself. In this journey it rests on:

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft), point 2: the roles and their base pay rates are published on the company intranet. The announcement tells teams of that publication; it is not the publication.
- "Personal data stays inside this domain" (Management context map, section 2, Human Resources) and "no personal data flows back" (same section, Strategy & Governance to Human Resources). Recorded in the map; no catalog entry states them.
- The disclosure policy (Governance; candidate capability `mgmt:capability/disclosure-policy`, "what information may leave the company and to whom"). Its content is not recorded, and whether it reaches a communication that stays inside the company is open (open question 5).

## Used by

- `mgmt:journey/role-and-pay-framework-publication`, stage 6, "Publication on the company intranet".
- Also, in the graph, not taken through phase 5: `mgmt:journey/yearly-pay-rate-adjustment` (stage 4), `mgmt:journey/benefits-programme-renewal` (stage 6), `mgmt:journey/well-being-programme-cycle` (stage 4), `mgmt:journey/collective-separation` (stage 4), `mgmt:journey/corporate-strategy-cycle` (stage 8), `mgmt:journey/business-model-revision` (stage 5), `mgmt:journey/company-restructuring-or-transaction` (stage 8), `mgmt:journey/board-reporting-cycle` (stage 6), `mgmt:journey/operating-rule-revision` (stage 5), `mgmt:journey/executive-decision-list-change` (stage 3), `mgmt:journey/c-level-role-change` (stage 5) and `mgmt:journey/corporate-brand-change` (stage 5).

## Specification

[`../specifications/internal-corporate-announcements.feature`](../specifications/internal-corporate-announcements.feature)

## Contract

[`../contracts/internal-corporate-announcements.md`](../contracts/internal-corporate-announcements.md) (draft)

## Open questions

1. Whether "corporate communications" in the domain map (Brand & corporate communications) covers communication inside the company. The graph proposes it; no domain map or decision says so.
2. What stage 6 of the journey asks of this capability. The frameworks contract has Talent acquisition publish the roles and rates on the company intranet; the journey puts this capability and the Brand and communications steward in the same stage. Whether the announcement is part of the publication (so the frameworks are not published until it is made), follows it, or is made alongside it is not recorded. For the steward: it changes the journey's stage and the specification's outcome.
3. Who approves an announcement: the graph names the Brand and communications steward as accountable and gives the Chief executive officer the content. Whether the role whose matter is announced (in this journey the People and pay framework steward) also confirms it is not recorded. A role question; none is agreed.
4. Whether every announcement of a decision must rest on a recorded decision, and on which record: the Management Team's decision record, the corporation's records (board minutes and resolutions, Governance) or another. The only basis is the graph's mode reason. "News" has no recorded source at all.
5. Whether an announcement may name a person or carry matter not meant for every team, and which rule decides it (personal data; the disclosure policy). Several journeys that use this capability concern people (a C-level role change, a collective separation).
6. How all teams are reached and what counts as told: the channel (the company intranet or another), whether every member or each team as a whole, and whether receipt is recorded. Where the company intranet itself sits is not recorded in any map.
7. How a communicated announcement is corrected or withdrawn.
8. No context-map row carries anything into Brand & corporate communications from the subdomain whose matter is announced, nor an announcement out to the Business Support, Technical or Product Teams. Reported as hand-overs with no row; no cross-domain contract was written.
9. Outside evidence is missing on whether employment or pay law requires that employees be told of pay rates or changes to them in a set way or time (US federal and the states involved, which are not listed; then Canada). No law is stated here.
