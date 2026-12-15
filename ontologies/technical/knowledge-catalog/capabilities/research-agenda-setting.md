---
id: tech:catalog/capability/research-agenda-setting
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/research-agenda-setting]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its relations and roles)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; Technology research & experiments; Consensus decisions & escalation; purpose "Practices and tooling, not execution" and "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (section 2, coupling inside Experimentation & Innovation; section 4, Management Team row "Technology research & experiments | technical priorities | Into the Technical Team" and Product Teams row "innovations discovered locally")
  - ontologies/management/domain-models/context-map.md (Technical Team row "Product portfolio management | Technical priorities, including the billing component embedded in each product")
  - ontologies/technical/domain-models/journey-map.md (Scouting a new technology into an experiment, stage 2; Setting the research agenda, stages 1 to 5; Investigating an innovation a Product Team discovered, stage 3)
  - mgmt:rag/organizational-operating-model (Technical Team; "Innovation across teams")
  - pt:catalog/invariant/consensus-not-voting
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/scouted-work-share-of-planned-research
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-040, tech5-048)
  - tech:catalog/capability/technology-scouting
  - tech:catalog/capability/product-team-innovation-intake
  - tech:catalog/capability/consensus-decision-making
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 13)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-75, tech3-058)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-25; tech4-041, tech4-042)
---

# Research agenda setting

Choosing which technologies, tools and methods the Technical Team investigates next, from scouting results, Product Team innovations and stated needs (graph description).

## Where it sits

Subdomain **Technology research & experiments**, in the Technical Team's **Experimentation & Innovation** domain ("Investigating new technologies, tools and methods through practical experiments, including innovations Product Teams discover", Technical domain map). The subdomain says where the responsibility sits; it does not act.

Inside Experimentation & Innovation the subdomains share a model (shared kernel: "Experiment, innovation, reusable asset, adoption"; Technical context map, section 2), so candidate topics from Technology scouting and Product Team innovation intake (same subdomain) and stated tooling needs from Tooling needs gathering (Packaging & dissemination, same domain) reach the agenda without a cross-domain message.

The graph relates the capability to three subdomains outside its domain:

- Strategy (Management Team): "source of the strategic themes the agenda takes into account";
- Project management (Technical Team, Team Management): "planning of the team's work from the agreed agenda";
- Local innovation (Product Team): "source of locally discovered innovations as candidates".

Of these, only the Product Team link has a context-map row ("innovations discovered locally"), and it arrives through Product Team innovation intake. The Management Team's row into this subdomain is "technical priorities", which the Management context map sends from **Product portfolio management**, not from Strategy (open question 4). No row carries the agreed agenda to Project management (open question 5).

## Roles

- **Accountable:** Technology researcher (`tech:role/technology-researcher`).
- **Contributing:** Innovation generalizer (`tech:role/innovation-generalizer`): "Product Team innovations worth generalizing as agenda candidates"; Innovation disseminator (`tech:role/innovation-disseminator`): "Tooling needs from adopting teams as agenda input". Both are named with the Technology researcher in stage 2 of `tech:journey/technology-scouting-to-experiment`.
- **Deciding the agreed agenda:** the Technical Team's members, by consensus (graph mode reason; `tech:journey/research-agenda-cycle`, stage 4, with the Consensus facilitator).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Choosing priorities is a judgement the team makes by consensus; AI gathers and ranks the scouting results and stated needs." How candidates are ranked is not decided (open question 2), so an AI agent gathers candidate topics but no ranking is relied on yet.

## Starts when

- In `tech:journey/technology-scouting-to-experiment` (stage 2, "Selection for the research agenda"): a technology, tool or method found at stage 1 is available as a candidate topic (Technology scouting, guarantee 1).
- In `tech:journey/research-agenda-cycle` (trigger and stage 3, "Drafting of the agenda"): the Technical Team's planning cycle comes round, or a new strategic theme or urgent need appears, and candidate topics have been collected (stage 1).
- In `tech:journey/innovation-intake-and-experiment` (stage 3): a received innovation is available as a candidate topic (Product Team innovation intake, guarantee 1).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the chosen candidate topics are on the **agenda draft** (proposed name for what stage 3 of `tech:journey/research-agenda-cycle` drafts), each with where it came from; and, once the Technical Team has reached consensus on it (stage 4), the draft stands as the **agreed research agenda** (the journey's outcome wording) and is available for planning the team's work.

What follows is not agenda setting: reaching the team's consensus sits in Consensus decision-making (Consensus decisions & escalation); planning the work in Team work planning (Project management); the licence and vendor check in Vendor and licence assessment (Architecture & Standards); the trial in Practical experimentation.

## Exceptions

Settled by a domain map, a context map, the graph or a catalog rule:

- **A ranking is not a choice.** AI "gathers and ranks"; "choosing priorities is a judgement the team makes by consensus" (graph mode reason; candidate). Nothing is on the agenda only because an AI agent ranked it.
- **A draft is not the agreed agenda.** A collective decision of a team exists only when the team has reached consensus; no vote or tie-breaker settles it (`pt:catalog/invariant/consensus-not-voting`, points 1 and 2, resting for every team on the operating model; Technical domain map, Consensus decisions & escalation). The research agenda is agreed by consensus in `tech:journey/research-agenda-cycle`, stage 4.
- **A topic on the agenda is not a recommendation and asks nothing of any team.** "Adoption is driven by demonstrated value" (Technical domain map, purpose); recommendations are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)). Placing a Product Team's innovation on the agenda is not an approval of that team's work: interfaces to Product Teams are "never routine approval gates" (context-map design rules).
- **Choosing commits and runs nothing.** Choosing a topic buys, licenses and agrees nothing (that sits in Vendor and licence assessment and Component sourcing), and anything investigated runs only in a tools-development sandbox ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1).
- **A reserved share for scouted work.** The agreed research agenda reserves a share of capacity for scouted work that the Technology researcher may use alone; beyond that share, a topic needs the team's consensus (steward survey decision, Experimentation & Innovation 12; needs agreement from `tech-team-management`). The share is 20% of the research capacity the agenda plans, reviewed at each agenda cycle (The Board, P-75, tech3-058, 10 December 2026), counted as up to 20% of the person-days the agreed agenda plans for research in the cycle, from the team's work plan in Project management (The Board, P-25, tech4-077, 11 December 2026). Team work planning keeps the counts; this capability reads them and raises the "scouted work share used up" state ([policy](../policies/scouted-work-share-of-planned-research.md); fifth open register, tech5-040 and tech5-048).
- **When consensus on a new agenda fails.** The previous agreed agenda stands; Business Support facilitates (a Coaching & Advice member, outside the debate), then the Consensus facilitator sends the matter to the Management Team, whose decision, taken in Escalated deadlock resolution, binds the team on a decision that belongs to it once facilitation has also failed (The Board, K-03) (an agenda is not a hiring decision) and is recorded by the Consensus facilitator. The team never sends it to the board of directors (The Board's escalation answers E-0 to E-3, third open register, 10 December 2026). E-0 and K-03 supersede Experimentation & Innovation 12 for the escalation route only; its reserved share for scouted work and the rule that the previous agenda stands are unchanged (fourth open register, tech4-041 and tech4-042).
- **A change to the MCP specification is not a scouting signal.** It does not start the scouting journey and is not taken in as a candidate topic; MCP specification change uptake keeps its own journey (Experimentation & Innovation 13; needs agreement from `tech-ai-agent-engineering`).

Not settled; each is an open question:

- How candidate topics are ranked against each other (open question 2).
- Whether a candidate not chosen is set aside with a reason or stays a candidate (open question 3).
- How strategic themes and technical priorities enter, and whether they bind (open question 4).
- How the agreed agenda reaches Team work planning (open question 5).

## Rules it depends on

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): points 1 and 2, as they apply to every team through the operating model; the slot [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md) governs the Technical Team's consensus ([binding entry](consensus-decision-making.md)).
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): why the agenda is not a list of recommendations.
- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the agenda and its drafts are records the team keeps; no period is set.
- No law is stated here; none is known to bear on choosing what to research.

## Used by

- `tech:journey/technology-scouting-to-experiment`, "Scouting a new technology into an experiment", stage 2, Selection for the research agenda. The specification and contract are written for this journey.
- Also, in the graph: `tech:journey/research-agenda-cycle` (stage 3), `tech:journey/innovation-intake-and-experiment` (3), `tech:journey/research-partnership` (1), `tech:journey/technical-service-offering-cycle` (5), `tech:journey/ontology-practice-assessment` (4), `tech:journey/mentoring-and-skill-growth` (1) and `tech:journey/team-work-planning-cycle` (1).

## Specification

[`../specifications/research-agenda-setting.feature`](../specifications/research-agenda-setting.feature)

## Contract

[`../contracts/research-agenda-setting.md`](../contracts/research-agenda-setting.md) (draft). No cross-domain contract: the only row this capability's subdomain exposes on its own side for this work does not exist (open question 5); the "technical priorities" row is owned by the Management Team's side.

## Personal data

None intended. The agenda names technologies, tools, methods and their origin (scouting, a Product Team, a stated need), not people. A received innovation may name the member who discovered it (Product Team innovation intake, Personal data); that is not carried onto the agenda. Which member takes up a topic is planning and commitment matching, held in Project management, not here.

## Open questions

1. **Selection between planning cycles. Decided in principle** (Experimentation & Innovation 12): a scouted topic may go to the experiment on the Technology researcher's choice alone within the share of capacity the agreed agenda reserves for scouted work. *Decided* (The Board, P-75, tech3-058, 10 December 2026): the share is 20% of the research capacity the agenda plans, reviewed at each agenda cycle. `tech.undecided.topic-selection-outside-agreed-agenda` is no longer raised here; a used-up share raises `tech.not-ready.scouted-work-share-used-up`. *Decided* (The Board, P-25, tech4-077, 11 December 2026): capacity is counted in the person-days the agreed agenda plans for research in each cycle, from the team's work plan in Project management.2. **Ranking.** "How the agenda ranks a Product Team innovation against scouting results and stated needs is not decided" (gap, `tech:journey/innovation-intake-and-experiment`, stage 3). The mode reason lets AI rank; no criteria exist.
3. **A candidate not chosen.** The scouting journey's outcome allows the technology to be "set aside with the reason"; whether that happens here or only after an experiment (Practical experimentation, guarantee 3), and whether an unchosen candidate stays a candidate, is not recorded.
4. **Strategic themes and technical priorities.** The graph names Strategy as the source of strategic themes, and `tech:journey/research-agenda-cycle` stage 2 reads them from Strategic theme setting; the only context-map row into this subdomain from the Management Team is "technical priorities", sent from Product portfolio management. No row carries strategic themes to the Technical Team, no cross-domain contract carries either, and whether either binds the agenda is not recorded (the Management glossary: "Whether a theme binds a team's roadmap is not recorded"). Needs agreement from `mgmt-strategy-governance`.
5. **Hand-on to planning.** The graph has the agreed agenda planned in Project management; the only Technical context-map row between Technology research & experiments and Project management runs into this subdomain (planned and scouted person-days, tech5-048); none carries the agreed agenda to Team work planning. The same gap is recorded from the other side in Team work planning (contract open question 4). Needs agreement from `tech-team-management`.
6. **Signals from AI & Agent Engineering.** A change to the MCP specification is not a scouting signal, and MCP specification tracking leaves stage 1 of the scouting journey (Experimentation & Innovation 13; applied in the graph). Stage 1 still uses Model provider watch; no context-map row carries its signals to Technology research & experiments (the same gap as Technology scouting, open question 4). Needs agreement from `tech-ai-agent-engineering`.
7. **What the agenda holds** and how long a draft or an agreed agenda is kept (the retention schedule reaches it; no period is set).
8. **Role question, parked:** who holds the Technology researcher role belongs in the Management domain map's open questions.
9. **Facilitation and escalation for the agenda.** *Route settled* (E-0 to E-3, K-01, K-03; fourth open register, tech4-041 and tech4-042): Business Support's consensus facilitation, then the Management Team's decision, taken in Escalated deadlock resolution, which binds the team; Experimentation & Innovation 12's earlier route through Governance no longer applies. Still open: the Technical context map's facilitation and escalation rows carry this for hiring decisions only; the cross-domain contract for any escalated matter is `tech-team-management`'s (W row tech4-021). Stage 4 of `tech:journey/research-agenda-cycle` uses both.
