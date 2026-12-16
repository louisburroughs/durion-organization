---
id: tech:catalog/contract/research-agenda-setting
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/research-agenda-setting
graph_nodes: [tech:capability/research-agenda-setting]
sources:
  - tech:catalog/capability/research-agenda-setting
  - tech:catalog/specification/research-agenda-setting
  - tech:catalog/policy/scouted-work-share-of-planned-research
  - pt:catalog/invariant/consensus-not-voting
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/technology-scouting
  - tech:catalog/contract/product-team-innovation-intake
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 13)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-75, tech3-058)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-25; tech4-041, tech4-042; W row tech4-029)
---

# Research agenda setting: capability contract

Promises the Technical Team that a candidate topic is on the agenda draft only when a person holding the Technology researcher role has chosen it, and that the draft stands as the agreed research agenda only once the team has reached consensus on it; and promises every team that a topic on the agenda is not a recommendation, asks nothing of any team and commits Durion to nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A candidate topic from scouting | That a watch-list entry is available to be chosen for investigation | Technology scouting, same subdomain (`tech:catalog/contract/technology-scouting`, output "A candidate topic for the research agenda") | no | one candidate topic of any kind is needed |
| A candidate topic from a received innovation | That a received innovation is available to be chosen for investigation | Product Team innovation intake, same subdomain (`tech:catalog/contract/product-team-innovation-intake`, output "A candidate topic for the research agenda") | no | one candidate topic of any kind is needed |
| A stated tooling need | What teams that use the Technical Team's research, tools and methods need from them | Tooling needs gathering, Packaging & dissemination (same domain, shared kernel); Innovation disseminator (`tech:role/innovation-disseminator`), contributing role in the graph | no | one candidate topic of any kind is needed |
| An early view of an innovation worth generalizing | Which received innovations are worth generalizing, as agenda candidates | Innovation generalizer (`tech:role/innovation-generalizer`), contributing role in the graph | no | when the Innovation generalizer gives one |
| *Proposed.* A signal from AI & Agent Engineering | A change in an AI model, as a possible topic. Not a change to the MCP specification, which is not a scouting signal and keeps its own journey (steward survey decision, Experimentation & Innovation 13) | Open: Model provider watch (stage 1 of the journey); no context-map row (entry, open question 6) | no | Open |
| *Proposed.* Strategic themes and technical priorities | The themes and priorities the agenda takes into account | Open: graph names Strategy (Management Team); the context-map row "technical priorities" comes from Product portfolio management (Management Team); no cross-domain contract; whether they bind is not recorded (entry, open question 4) | no | Open |
| The Technology researcher's choice | A person's choice of a candidate topic for the agenda | Technology researcher (`tech:role/technology-researcher`) | no | for a topic to be on the agenda draft |
| The team's consensus on the agenda | That the Technical Team has reached consensus on the agenda draft | Consensus decision-making, Consensus decisions & escalation (`tech:capability/consensus-decision-making`; the slot's files govern). No context-map row inside the team (Technical context map, section 1) | no | for the agreed research agenda |
| The reserved share for scouted work | The share of capacity the agreed agenda reserves for scouted work the Technology researcher may take up alone, and how much of it is left | The agreed research agenda; the planned research person-days and the scouted person-days used come from the work plan in Team work planning, and this capability raises the used-up state ([policy](../policies/scouted-work-share-of-planned-research.md); fifth open register, tech5-040, tech5-048) (steward survey decision, Experimentation & Innovation 12): 20% of the research capacity the agenda plans, reviewed at each agenda cycle (The Board, P-75, tech3-058, 10 December 2026), counted in person-days: up to 20% of the person-days the agreed agenda plans for research in the cycle, taken from the team's work plan in Project management (The Board, P-25, tech4-077, 11 December 2026). The work plan is in another domain (Team Management); the planned and scouted person-days come on the row from Project management (P-25; tech5-048) | no | for a scouted topic to go on without the team's consensus |
| Facilitation and escalation when consensus fails | Business Support's consensus facilitation; then the Management Team's decision, taken in Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`), which binds the team on a decision that belongs to it, once facilitation has also failed (The Board, K-03); the research agenda belongs to the team and is not a hiring decision. The team's Consensus facilitator sends the matter and records the decision | Consensus facilitation, Coaching & Advice (Business Support); the Management Team, through Consensus decisions & escalation (The Board's escalation answers E-0 to E-3, third open register). This supersedes the escalation route of Experimentation & Innovation 12 only; the reserved share for scouted work and the rule that the previous agenda stands are unchanged (fourth open register, tech4-041 and tech4-042, settled by consent). The context-map rows "Consensus facilitation when the team cannot reach consensus, on any matter" (Business Support) and "Any matter the team still cannot agree after Business Support's facilitation ..." (Management Team) carry it (E-0 to E-3) | no | when consensus on a new agenda fails |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The agenda draft | The candidate topics the Technology researcher has chosen, each with where it came from | Technology researcher; held in Technology research & experiments | no |
| The agreed research agenda | The agenda draft on which the Technical Team has reached consensus | Held in Technology research & experiments. *Proposed:* Open: to Team work planning, Project management (graph); no context-map row (entry, open question 5) | no |
| A chosen topic to investigate | That a topic on the agenda is to be investigated | Practical experimentation, same subdomain (`tech:catalog/contract/practical-experimentation`, input "The item to investigate") | no |

## Preconditions

1. At least one candidate topic exists: from scouting, a received innovation or a stated tooling need (glossary *Candidate topic*; `tech:journey/research-agenda-cycle`, stage 1).
2. *Proposed.* For a topic to be on the agenda draft: it is a candidate topic and a person holding the Technology researcher role has chosen it (graph mode reason; specification, scenarios 1 and 2).
3. For the agenda to stand as the agreed research agenda, or to be passed on as agreed: the Technical Team has reached consensus on the agenda draft (`pt:catalog/invariant/consensus-not-voting`, point 1; `tech:journey/research-agenda-cycle`, stage 4; specification, scenario 3).
4. For a topic to be passed on to Practical experimentation: it is on the agreed research agenda, or it is a scouted topic the Technology researcher has taken up alone within the share of capacity the agreed agenda reserves for scouted work (steward survey decision, Experimentation & Innovation 12). The share is 20% of the research capacity the agenda plans, reviewed at each agenda cycle (The Board, P-75), counted as up to 20% of the person-days the agreed agenda plans for research in the cycle, from the team's work plan in Project management (The Board, P-25); a topic beyond it stops on `tech.not-ready.scouted-work-share-used-up`.

## Guarantees

1. *Proposed.* A candidate topic the Technology researcher chooses is on the agenda draft with where it came from ("A candidate topic the Technology researcher chooses is put on the agenda draft").
2. *Proposed.* No candidate topic is on the agenda draft because an AI agent ranked it; a ranking is not a choice ("A ranking an AI agent prepares is not a choice"). Rests on the graph's candidate mode and mode reason.
3. The agenda draft is given as the agreed research agenda only once the Technical Team has reached consensus on it; no vote or tie-breaker makes it so ("The agenda draft is not the agreed research agenda until the team has reached consensus"; `pt:catalog/invariant/consensus-not-voting`, points 1 and 2).
4. A topic on the agenda is not a recommendation, asks no team to approve, change or adopt anything, and nothing is bought, licensed or run in production because it was chosen ("A topic on the research agenda is not a recommendation and asks nothing of any team"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; context-map design rules).

5. A scouted topic the Technology researcher takes up alone goes on only within the share of capacity the agreed agenda reserves for scouted work; it is recorded against that share, and nothing beyond the share goes on without the team's consensus ("A scouted topic goes on alone only within the reserved share"; steward survey decision, Experimentation & Innovation 12).
6. If the team cannot reach consensus on a new agenda, the previous agreed agenda stands. Business Support's consensus facilitation helps the team; facilitation never decides. If facilitation also fails, the team's Consensus facilitator sends the matter to the Management Team, and the Management Team's decision, taken in Escalated deadlock resolution and recorded by the Consensus facilitator, binds the team, because the agenda is the team's own decision and not a hiring decision. Until the team reaches consensus or that decision is recorded, the previous agenda stands ("When consensus on a new agenda fails, the previous agenda stands"; steward survey decision, Experimentation & Innovation 12, whose escalation route is superseded by E-0 to E-3 and K-03, fourth open register, tech4-042; `pt:catalog/invariant/consensus-not-voting`).
7. A change to the MCP specification is not taken in as a candidate topic; it is handled in its own journey ("A change to the MCP specification is not a scouting signal"; steward survey decision, Experimentation & Innovation 13).

Not promised, because nothing recorded supports it: an order of the candidate topics (ranking is undecided; entry, open question 2); that a candidate not chosen is set aside with a reason (entry, open question 3); that the agreed agenda reaches Team work planning (entry, open question 5); that strategic themes or technical priorities are reflected (entry, open question 4).

## Error behaviour

`tech.undecided.scouting-candidate-handover-not-agreed` is existing (Technical `errors.md`); every other code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An agenda draft is to be made and there is no candidate topic of any kind | `tech.not-ready.no-candidate-topics` | Nothing is put on the agenda draft | Collects candidate topics (Technology scouting, Product Team innovation intake, Tooling needs gathering), then tries again |
| *Proposed.* A candidate topic is asked for, chosen or read and no such candidate topic exists | `tech.not-found.candidate-topic-not-found` | Nothing changes | Checks which topic is meant |
| *Proposed.* A topic is to be put on the agenda draft and no person holding the Technology researcher role has chosen it | `tech.not-ready.agenda-topic-not-chosen` | Nothing is on the agenda draft (guarantee 2) | The Technology researcher chooses or leaves it |
| The agenda draft is to stand, be given or be passed on as the agreed research agenda and the team has not reached consensus on it | `tech.not-ready.research-agenda-not-agreed` | The draft stays a draft (guarantee 3) | Takes the draft to the team's consensus decision (Consensus decision-making) |
| *Proposed.* No agreed research agenda exists and one is asked for | `tech.not-found.no-agreed-research-agenda` | Nothing is given as the agreed agenda; no draft is given in its place | Drafts the agenda and takes it to the team's consensus |
| Agenda setting is asked to recommend an item or ask a team to adopt it, to approve or stop a Product Team's use of its innovation, to buy or license something, to run something, or to plan the team's work or match it to members | `tech.declined.outside-research-agenda-setting` | Nothing is recommended, approved, stopped, bought, run or planned (guarantee 4) | Recommendation and adoption register for a recommendation; Vendor and licence assessment or Component sourcing for buying; Practical experimentation for a trial; Team work planning and Commitment matching for planning |
| A scouted topic is to go on alone and the reserved share is used up, or the topic is not scouted work | `tech.not-ready.scouted-work-share-used-up` | Nothing goes to an experiment beyond the share (guarantee 5) | Takes the topic to the team's consensus on the agenda |
| The team has not reached consensus on a new agenda | `tech.not-ready.research-agenda-not-agreed` (existing) | The previous agreed agenda stands; the new draft stays a draft (guarantee 6) | Asks for Business Support's consensus facilitation; then the Consensus facilitator sends the matter to the Management Team, whose decision, taken in Escalated deadlock resolution, binds the team on this decision once facilitation has also failed (The Board, K-03; E-0 to E-3) |
| *Proposed.* Candidate topics are to be ranked, or a ranking relied on to order them | `tech.undecided.candidate-topic-ranking-not-defined` | No ranking is given as an order of priority; topics are listed unranked | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A candidate not chosen is to be set aside with a reason, or removed as a candidate | `tech.undecided.unchosen-candidate-handling-not-defined` | The candidate stays as it is | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Strategic themes or technical priorities are to be taken in, or the agreed agenda passed to Team work planning, by a link no context-map row or cross-domain contract carries | `tech.undecided.research-agenda-link-not-agreed` | Nothing crosses on an assumed link; the agenda stands where it is held | Stops and raises the open question (entry, open questions 4 and 5) |
| *Proposed.* A signal from Model provider watch is to be taken in as a candidate topic | `tech.undecided.scouting-candidate-handover-not-agreed` (existing) | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 6); the signal may come in as a watch-list entry through Technology scouting |
| A change to the MCP specification is offered as a candidate topic | `tech.declined.outside-research-agenda-setting` (existing) | Nothing is put on the agenda draft (guarantee 7) | MCP specification change uptake handles it in its own journey |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (points 1 and 2, as they apply to every team through the operating model): precondition 3, guarantee 3 and `tech.not-ready.research-agenda-not-agreed`.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 4 and the declined error.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): guarantee 4.
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `tech:journey/technology-scouting-to-experiment` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/technology-scouting` | precedes | `tech:capability/research-agenda-setting` | Order of the journey (stage 1, then stage 2). Not `requires`: a candidate topic can also be a received innovation or a stated need (precondition 1), so no precondition holds only because scouting produced it |
| `tech:capability/research-agenda-setting` | precedes | `tech:capability/vendor-and-licence-assessment` | Order of the journey (stage 2, then stage 3). Not `requires`: whether a candidate needs the agenda's choice before it is assessed is open (Technology scouting, open question 3) |
| `tech:capability/research-agenda-setting` | precedes | `tech:capability/practical-experimentation` | Order of the journey (stage 2, then stages 5 and 6); output "A chosen topic to investigate" is one source of Practical experimentation's "item to investigate". Not `requires`: that input also comes from a watch-list entry or a received innovation |

No edge is reported to Model provider watch (stage 1): no context-map row carries its signals here (entry, open question 6). MCP specification tracking leaves stage 1 (steward survey decision, Experimentation & Innovation 13; applied in the graph).

In `tech:journey/research-agenda-cycle`, stage 4, Consensus facilitation (`bss:capability/consensus-facilitation`) and Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`, part of Governance, which stands for the Management Team's decision; fourth open register, tech4-041) follow a failed consensus on a new agenda (E-0 to E-3); stage 4 uses both.

## Links

- Capability entry: [`../capabilities/research-agenda-setting.md`](../capabilities/research-agenda-setting.md)
- Specification: [`../specifications/research-agenda-setting.feature`](../specifications/research-agenda-setting.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (the agenda and its drafts)
- Decisions: Technical domain map, purpose and Consensus decisions & escalation
- Cross-domain contracts it relies on: none exists. The row "technical priorities" (Product portfolio management to Technology research & experiments) has no cross-domain contract; the Management Team's side owns what is exposed. No row carries the agreed agenda to Project management.

## Open questions

1. A topic chosen between planning cycles (entry, open question 1): settled by Experimentation & Innovation 12 (a reserved share the researcher may use alone) and The Board's P-75 (20% of planned research capacity, reviewed each agenda cycle; 10 December 2026). `tech.undecided.topic-selection-outside-agreed-agenda` is no longer raised here. *Settled* (The Board, P-25, tech4-077, 11 December 2026): capacity is counted in the person-days the agreed agenda plans for research, from the team's work plan in Project management; when the share is used up, `tech.not-ready.scouted-work-share-used-up` applies. The planned and scouted person-days come on the row from Project management (tech5-048).
2. Ranking (entry, open question 2): guarantee 2 holds, but no order of priority is given.
3. An unchosen candidate (entry, open question 3).
4. Strategic themes and technical priorities, and the hand-on to planning (entry, open questions 4 and 5): the sixth input and the destination of the second output are open.
5. Signals from AI & Agent Engineering (entry, open question 6): the fifth input is open for model changes; MCP specification changes are excluded (Experimentation & Innovation 13).
6. Guarantees 1 and 2 rest on the graph's candidate mode and @proposed scenarios; guarantee 3 on the accepted invariant `pt:catalog/invariant/consensus-not-voting`.
7. Facilitation and escalation for a failed agenda consensus (entry, open question 9): the route is settled (E-0 to E-3, K-01, K-03; tech4-041 and tech4-042: the Management Team's decision, taken in Escalated deadlock resolution, binds the team; the escalation of Experimentation & Innovation 12 through Governance "giving a new perspective and returning the matter" no longer applies). The context-map rows carry facilitation and escalation for any matter (E-0 to E-3); the cross-domain contract for any escalated matter and the decision back is `tech-team-management`'s (W row tech4-021).
