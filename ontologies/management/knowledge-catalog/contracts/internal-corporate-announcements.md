---
id: mgmt:catalog/contract/internal-corporate-announcements
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/internal-corporate-announcements
graph_nodes: [mgmt:capability/internal-corporate-announcements]
sources:
  - mgmt:catalog/capability/internal-corporate-announcements
  - mgmt:catalog/specification/internal-corporate-announcements
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/role-and-pay-frameworks
  - mgmt:catalog/contract/team-decision-recording
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Internal corporate announcements: capability contract

Promises all teams that a corporate decision or news communicated to them as an announcement is one the accountable role approved, and that an announcement of a decision says what the recorded decision says. It sits in **Brand & corporate communications** (Management Team, Strategy & Governance). The capability is a candidate (a proposal in the graph); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The corporate decision or news to announce | What was decided, as recorded, or the news. Open: which record a decision must be in, and what "news" rests on (entry, open question 4) | The subdomain whose matter it is; content from the Chief executive officer (graph, contributing role). Open: no context-map row carries it | depends on the matter; held in the subdomain it comes from. Open: whether an announcement may carry any (entry, open question 5) | always |
| That the role and pay frameworks are published | That the published roles and their base pay rates are on the company intranet; never the pay of a named person | Talent acquisition (Role and pay frameworks). Open: no context-map row carries it | no | in `mgmt:journey/role-and-pay-framework-publication`, stage 6 |
| *Proposed.* The approval of the announcement, or the decline | That the accountable role has approved the drafted announcement, or has declined it | Brand and communications steward (candidate) | no | always, before the announcement is communicated |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The announcement | The approved communication of a corporate decision or news | All teams: the Management, Business Support, Technical and Product Teams. Open: the channel, and which subdomain or role receives it in each team (entry, open question 6); no context-map row carries it | depends on the matter; none in this journey |
| The drafted announcement, awaiting approval | The draft and what it was drafted from | Brand and communications steward | depends on the matter; none in this journey |

## Preconditions

1. *Proposed.* There is a corporate decision or news to announce, and a decision to announce has been recorded (specification, "All teams are told of a corporate decision"; graph, mode reason; candidate). In this journey the Management Team's agreement of the frameworks is recorded by `mgmt:capability/team-decision-recording` (stage 5).
2. In this journey: the published roles and their base pay rates are on the company intranet (`mgmt:capability/role-and-pay-frameworks`; `mgmt:catalog/policy/published-roles-and-base-pay`, point 2; specification, "All teams are told that the role and pay frameworks are published"). Open: whether the publication in turn waits for the announcement (entry, open question 2).
3. To communicate: the Brand and communications steward has approved the drafted announcement (specification, "A drafted announcement is not communicated until it is approved"). Drafting comes before it.

## Guarantees

1. An approved announcement is communicated to all teams ("All teams are told of a corporate decision").
2. A drafted announcement that has not been approved reaches no team ("A drafted announcement is not communicated until it is approved").
3. *Proposed.* An announcement of a decision says what the recorded decision says and leaves the recorded decision unchanged ("An announcement of a decision says what the recorded decision says").
4. In this journey, all teams are told that the role and pay frameworks are published on the company intranet, and the announcement states no pay of a named person ("All teams are told that the role and pay frameworks are published").
5. Announcing decides nothing: it does not make, change or approve what it announces, and it is not the publication of the frameworks, which stays in Talent acquisition (entry, Where it sits; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An announcement of a decision is asked for and the decision is not recorded | `mgmt.not-ready.decision-to-announce-not-recorded` | Nothing is drafted as an announcement of that decision | Have the decision recorded where it was made, then ask again |
| An announcement of the publication is asked for and the roles and rates are not on the company intranet | `mgmt.not-ready.frameworks-not-published` | Nothing is communicated as published (guarantee 4). Open: whether the two are one act (open question 1) | Have the frameworks published in Talent acquisition |
| A draft is asked to be communicated and has not been approved | `mgmt.not-ready.announcement-not-approved` | No team receives it (guarantee 2) | Take the draft to the Brand and communications steward |
| *Proposed.* The approver declines a draft | `mgmt.declined.announcement-not-approved` | The draft is not communicated (guarantee 2). Open: what else follows | Change the draft and propose it again |
| *Proposed.* The decision to announce was not reached by the team's consensus (a decision of the CEO or the CTO, or of the board), or the matter is news with no record | `mgmt.undecided.announcement-source-of-record` | Open: no source says what such an announcement rests on | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The announcement would name a person, or carry matter not meant for every team | `mgmt.undecided.announcement-personal-or-restricted-content` | Open: no source says what an announcement may hold | Stops and raises the open question (entry, open question 5) |
| *Proposed.* How all teams are to be reached, or what counts as told, is needed | `mgmt.undecided.announcement-audience-and-channel` | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A communicated announcement is to be corrected or withdrawn | `mgmt.undecided.announcement-correction-or-withdrawal` | Open: the announcement stays as communicated | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay` (point 2): precondition 2 and guarantee 4. The announcement tells of the publication; it does not replace it (guarantee 5).
- "Personal data stays inside this domain" and "no personal data flows back" (Management context map, section 2): guarantee 4, as far as this journey goes. No catalog entry states them.

## Related capabilities

Edges to capabilities of `mgmt:journey/role-and-pay-framework-publication` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Internal corporate announcements | requires | Team decision recording (`mgmt:capability/team-decision-recording`) | Precondition 1: an announcement of a decision is drafted from the recorded decision (graph, mode reason; candidate); the agreement of the frameworks is recorded at stage 5 |
| Internal corporate announcements | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 2: teams are told that the frameworks are published, which holds only once Talent acquisition has published them (stage 6; journey outcome). Open: whether the two are one act or the order runs the other way (open question 1) |
| Internal corporate announcements | precedes | HR/payroll system configuration (`mgmt:capability/hr-payroll-system-configuration`) | Stage 6 before stage 7 (journey map). Mere order: no source says the loading of rates waits for the announcement |
| Internal corporate announcements | precedes | Role and pay framework alignment (`bss:capability/role-and-pay-framework-alignment`) | Stage 6 before stage 7 (journey map). Mere order: Business Support's alignment rests on the frameworks as published, not on the announcement |

No edge is reported to Consensus decision-making: it comes before Team decision recording, not before this capability directly.

## Links

- Capability entry: [`../capabilities/internal-corporate-announcements.md`](../capabilities/internal-corporate-announcements.md)
- Specification: [`../specifications/internal-corporate-announcements.feature`](../specifications/internal-corporate-announcements.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?" and "How are roles and base pay set?"
- Related contracts: [Role and pay frameworks](role-and-pay-frameworks.md); [Team decision recording](team-decision-recording.md)
- Cross-domain contracts it relies on: none exists. No context-map row links Brand & corporate communications to the subdomain whose matter is announced or, for an announcement, to the other teams.

## Open questions

1. Whether the announcement is part of the publication of the frameworks, follows it, or is made alongside it (entry, open question 2). Precondition 2 and the `requires` edge to Role and pay frameworks assume only that teams are not told the frameworks are published before they are.
2. Who approves: precondition 3 names the capability's candidate owner. Whether the role whose matter is announced also confirms the announcement is not recorded (entry, open question 3).
3. Precondition 1 rests on the graph's mode reason alone. Which record a decision must be in, and what news rests on, are open (entry, open question 4).
4. No context-map row carries the matter to announce into Brand & corporate communications, or the announcement out to the other teams (entry, open question 8), so no cross-domain contract was written and the tool design has no event.
5. Whether the disclosure policy reaches a communication that stays inside the company (entry, open question 5).
