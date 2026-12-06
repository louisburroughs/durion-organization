---
id: mgmt:catalog/capability/industry-and-analyst-relations
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/industry-and-analyst-relations]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance: Strategy and Brand & corporate communications rows; Decisions from review, "Who owns the corporate brand and corporate communications?")
  - ontologies/management/domain-models/context-map.md (section 1, Strategy & Governance shared kernel; section 3, External parties, "Industry analysts & associations | Strategy | Market intelligence | Into the team", and the design rules on the anti-corruption layer and the disclosure gate)
  - ontologies/management/domain-models/journey-map.md (Releasing a corporate communication, stage 1)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journey; none agreed)
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/capability/market-intelligence-gathering
  - mgmt:catalog/capability/corporate-communications
  - mgmt:catalog/capability/media-relations
---

# Industry and analyst relations

Maintains the corporation's relationships with industry analysts and its participation in trade and industry groups.

It holds the relationships and gives the corporation's briefings to analysts and industry groups. It does not decide the matter it speaks about, interpret the market intelligence it receives (Market intelligence gathering does), or speak for a product brand, which stays with the Product Team.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map has corporate strategy "informed by investors, strategic partners, key accounts and market intelligence", and the context map brings market intelligence from "Industry analysts & associations" into Strategy (section 3, External parties). Strategy & Governance is one shared kernel (context map, section 2), so this capability shares a model with Brand & corporate communications, where corporate communications sit, and with Governance, where the disclosure policy sits.

Graph relations (candidates): Brand & corporate communications ("preparation of what is said in the corporation's name"); Governance ("the disclosure policy that briefings must pass").

The context-map row for industry analysts and associations runs "Into the team" only; no row carries a briefing from Durion out to them (open question 3).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Brand and communications steward (`mgmt:role/brand-communications-steward`; "Preparation of briefings and statements in the corporation's name"); Chief technology officer (`mgmt:role/chief-technology-officer`; "Technical briefings to analysts and industry groups").

## How it is done

Candidate. Mode: human-only, with a secondary mode of AI-assisted. Provider: in-house. Reason given in the graph: "Relationships with analysts and industry groups are held between people; AI only helps prepare briefings and follow-ups."

## Starts when

Something needs to be said in Durion's name to industry analysts or an industry group: an industry briefing (trigger of `mgmt:journey/corporate-communication-release`, stage 1, "Drafting of the message"). Also, outside that journey: an analyst or an association gives Durion market intelligence (context-map row), or a relationship or participation in a trade or industry group is to be started or kept up (graph description; what starts it is not recorded).

## Ends when

The briefing has been given through the right channel, or withheld with reasons, and recorded (outcome of `mgmt:journey/corporate-communication-release`, candidate; stage 4, "Release and record"). For what analysts and associations tell Durion: it is in Strategy as market intelligence ([Market intelligence gathering](market-intelligence-gathering.md)).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Not through the disclosure gate.** A briefing that has not passed the disclosure gate does not reach analysts or an industry group ([disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md), points 2 and 3; graph relation to Governance).
- **Internal plans and the portfolio model.** They are never exposed directly to analysts or an industry group (disclosure gate policy, point 4).
- **A product brand.** A briefing under a product brand is not given here; it stays with the Product Team ([policy](../policies/outside-communications-in-the-corporations-name.md), point 2).
- **Outside models stay outside.** What analysts and associations say comes in through an anti-corruption layer and never becomes a Management Team term (context-map design rule).

Not settled; each is an open question:

- Whether a briefing to analysts is a corporate communication that a role holder approves at stage 3 before it is given (open question 1).
- Who decides to join or leave a trade or industry group, and what membership may commit the corporation to (open question 4).
- A briefing already given turns out to be wrong, or the facts change.
- Whether a briefing names both the corporation and a product, and which brand's rules then govern it (policy, open question 3).

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft), points 2, 3 and 4.
- [Communications in the corporation's name sit in Brand & corporate communications](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), points 1, 2 and 5.
- "External parties always connect through an anti-corruption layer" (context-map design rule; no catalog entry).
- No external constraint is linked. The RAG holds no source on what may be said to analysts, or exchanged in a trade or industry group, in any jurisdiction (US federal or state; Canada).

## Used by

- `mgmt:journey/corporate-communication-release`, stage 1, "Drafting of the message".

## Specification

[`../specifications/industry-and-analyst-relations.feature`](../specifications/industry-and-analyst-relations.feature)

## Contract

[`../contracts/industry-and-analyst-relations.md`](../contracts/industry-and-analyst-relations.md) (draft)

## Personal data

An analyst's or an association representative's identity and contact details are personal data, kept in Strategy as part of the relationship. A briefing given in a named role holder's voice names that person. Nothing personal is stored in this repository; how long relationship and briefing records are kept is not recorded.

## Open questions

1. **Approval of a briefing.** The journey takes "an industry briefing" through stage 3, "Approval of the message" (Corporate communications), but the graph's mode for this capability is human-only with the briefing held by a person. Whether a briefing needs a role holder's approval beyond the disclosure gate, and whose (`mgmt.undecided.communication-approver-by-kind`). For the steward: it changes the specification's outcome.
2. **Which analysts.** The graph says "industry analysts". Whether financial or securities analysts who follow companies for investors are in scope here or in Existing investor relations (Finance & Investor Relations) is not recorded. For the steward: it could change where part of the capability sits.
3. **No outward row.** The context-map row for industry analysts and associations carries market intelligence into Strategy only. No row carries a briefing out; external parties connect through an anti-corruption layer, so the outward link would need a row (`mgmt.undecided.analyst-briefing-link-not-agreed`).
4. **Participation in groups.** Who decides to join or leave a trade or industry group, whether its cost falls under the limit for outside buying (Governance; the limits are not yet defined), and who represents the corporation in it, are not recorded (`mgmt.undecided.industry-group-participation-decision`).
5. **Who briefs on what.** The graph gives the Chief technology officer technical briefings and the Chief executive officer accountability (candidates); who briefs on other topics is a role question; parked.
6. **Boundary with Market intelligence gathering.** That capability's open question 6 asks where it ends and this one begins. Proposed: this capability holds the relationship and records what analysts and associations give; Market intelligence gathering collects and interprets it. Not decided.
7. **Licence terms** of analyst and association material (Market intelligence gathering, open question 8; `mgmt.undecided.market-material-licence-terms`).
8. Correcting or withdrawing a briefing already given; what a relationship or briefing record holds and how long it is kept.
9. Outside evidence: no source in the RAG on statements to analysts or on what may be exchanged among competitors in a trade or industry group, US or Canada. See the notes of this run (`evidence_needed`).
