---
id: mgmt:catalog/capability/vision-and-mission-stewardship
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/vision-and-mission-stewardship]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
  - "ontologies/management/domain-models/domain-map.md (Strategy & Governance: Strategy, Governance, Brand & corporate communications; open question 6)"
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Strategy; section 2, Strategy & Governance shared kernel)
  - ontologies/management/domain-models/journey-map.md
  - "ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; basis: proposal; none agreed)"
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
---

# Vision and mission stewardship

Formulates the corporation's vision and mission, keeps them current and aligns the themes and goals with them.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph places it there as a proposal: the domain map's Strategy row names the themes and goals and does not name a vision or a mission (open question 1).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Chief technology officer (technology side of the vision); Brand and communications steward (wording and communication of the vision and mission); Corporate secretary (submission to the board for oversight and approval).

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: vision and mission express what the people accountable for the company intend; AI helps draft and check alignment.

## Starts when

The strategy is renewed: in `mgmt:journey/corporate-strategy-cycle` the vision and mission are reviewed at stage 4, before the themes and goals are drafted at stage 5. No other trigger is recorded.

## Ends when

A current vision and mission stand, the themes and goals have been checked against them, and they have passed to Brand & corporate communications for communication inside and outside the company and to Governance for submission to the board (graph edges; the journey's outcome has them "published to every team and to Capital planning").

## Exceptions

Settled by the maps:

- Strategy is set within the authority Governance grants (context map, Governance to Strategy).
- What is said in the corporation's name outside the company sits in Brand & corporate communications and passes the disclosure gate; this capability communicates nothing outside itself.
- The choice of themes and goals remains the Management Team's ([Strategic theme setting](strategic-theme-setting.md)); an alignment finding is evidence for that choice.

Not settled; each is an open question:

- Who decides the vision and mission: the Management Team by consensus, the CEO, or the board.
- Whether the board approves the vision and mission or only oversees them.
- The themes and goals are found not to align with the vision and mission.
- The vision or mission is changed while themes, goals or communications rest on it.

## Rules it depends on

No catalog policy or invariant covers this capability. It rests on statements that have no entry of their own or that belong to neighbouring capabilities:

- "Strategy is set within the authority governance grants" (Management context map, section 1).
- "Consensus stays the rule, and Governance keeps the list of decisions that belong to the CEO or the CTO" (Management domain map, Governance).
- [Outside communications in the corporation's name](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft): for communication of the vision and mission outside the company.

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 4, "Review of vision and mission".

## Specification

[`../specifications/vision-and-mission-stewardship.feature`](../specifications/vision-and-mission-stewardship.feature)

## Contract

[`../contracts/vision-and-mission-stewardship.md`](../contracts/vision-and-mission-stewardship.md) (draft)

## Open questions

1. *Settled* (steward survey decisions, Strategy & Governance 2): the vision and mission fold into theme setting; Durion does not keep them apart from its themes and goals. The capability is to be folded into [Strategic theme setting](strategic-theme-setting.md) in the graph (stage 4 of `mgmt:journey/corporate-strategy-cycle` joins that capability's stage); this entry stands until then.
2. *Settled* (Strategy & Governance 1 and 2): the Management Team decides them by consensus with the themes and goals; the board oversees and does not approve.
3. What follows when the themes and goals do not align: whether the themes are revised, the vision is, or the difference may stand.
4. Whether the vision and mission bind a Product Team. They are not among the constraints a team must accept as they are, and no context-map row carries them to any team.
5. No context-map row carries the vision and mission to Capital planning or to the Business Support, Technical or Product Teams, although the journey's outcome publishes them there. Reported as hand-overs with no row.
6. How the corporate mission relates to a team's mission in its TMLUs ("team mission and objectives", operating model TMLU template); nothing is recorded.
7. How often the vision and mission are reviewed outside a strategy renewal.
