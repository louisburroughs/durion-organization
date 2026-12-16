---
id: tech:catalog/contract/advancement-criteria-definition
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/advancement-criteria-definition
graph_nodes: [tech:capability/advancement-criteria-definition]
sources:
  - tech:catalog/capability/advancement-criteria-definition
  - tech:catalog/specification/advancement-criteria-definition
  - tech:catalog/contract/technical-skills-framework
  - tech:catalog/contract/readiness-review
  - tech:catalog/capability/consensus-decision-making
  - tech:catalog/contract/team-decision-record-keeping
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-059)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-055)
---

# Advancement criteria definition: capability contract

Promises members, the Readiness review and the teams that select Technical Team members that the advancement and transfer criteria given out are the ones the Technical Team has agreed and published, that a draft is never given in their place, and that the criteria decide no transfer, name no person and set no role or base pay.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The technical skills framework | The technical skills and levels, as approved | Onboarding & capability assessment (Technical skills framework; Capability assessor role) | no | always, to draft (precondition 1) |
| Alignment with the skills framework | How the criteria bear on the skill levels | Capability assessor (role) | no | when a draft is made or checked |
| Why criteria are needed or must change | The first need for criteria, or a change in the skills framework, the role frameworks or reporting | Talent pathway steward (role); Onboarding & capability assessment; Talent retention and Talent acquisition (Management Team). The published role and pay framework comes in on the row "The published role and pay framework". Open: no context-map row carries a change in reporting back into this subdomain (entry, open question 2) | no | when a draft is started |
| What selecting teams look for | Views of Product Teams and Business Support on what they look for in a member, invited inside this capability (Talent Development 1) | Membership & hiring (Product Team; Business Support). On the two-way rows "Advancement & transfer pathways" to the Product Teams and the Business Support Team ("views on advancement and transfer criteria back"). How the invitation travels has no event (open) | no | the invitation always, before the team's agreement (precondition 5); the views when given |
| The published role and pay framework | The roles and base pay the Management Team has published, read before publication; a check, not an approval (Talent Development 2) | Talent acquisition (Management Team; `mgmt:capability/role-and-pay-frameworks`). On the context-map row "The published role and pay framework", into Advancement & transfer pathways | no | always, to publish (precondition 6) |
| The team's agreement on the draft | The Technical Team's consensus decision on the drafted criteria, as recorded | Consensus decisions & escalation (Consensus decision-making; Team decision record keeping) | no | always, to publish (precondition 3) |
| *Proposed.* What is asked about | Which criteria or paths are to be read | Whoever reads the criteria. Open: who may read them (entry, open question 2) | no | when the criteria are read |

No input is about a person.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Drafted criteria and paths | Criteria and paths awaiting the team's agreement | Talent pathway steward (role); Consensus decisions & escalation, for agreement | no |
| A consistency check | Where a draft departs from the approved skills framework | Talent pathway steward; Capability assessor (roles) | no |
| The published criteria and paths | The criteria and paths, as agreed and published | Advancement & transfer pathways (Readiness review; Transfer candidate availability); members. *Proposed:* Open: Product Teams and Business Support (no context-map row; entry, open question 2) | no |

No output is about a person.

## Preconditions

1. To draft or check: a technical skills framework has been approved (Technical skills framework, guarantee 1; journey stage 1; specification, "Criteria agreed by the team are published").
2. To publish: criteria and paths have been drafted (specification, "Criteria agreed by the team are published").
3. To publish: the Technical Team has agreed the drafted criteria by consensus (journey stage 4; Consensus decision-making; `pt:catalog/invariant/consensus-not-voting`, point 1; specification, "A draft the team has not agreed is not published"). The Management Team does not approve them (Technical steward survey, Talent Development 1).
4. To read: criteria have been published (guarantee 1 makes it true).
5. To publish: the views of Product Teams and the Business Support Team were invited before the team's agreement (Talent Development 1; specification, "Views of selecting teams are invited before the team agrees").
6. To publish: the Management Team's role and pay framework has been published and read (Talent Development 2; specification, "Criteria are not published before the role and pay framework is published"). Drafting does not wait for it.
7. To publish: the criteria match the published role and pay framework (tech-059; specification, "Criteria that do not match the published role and pay framework are not published").

## Guarantees

1. Only criteria the Technical Team has agreed are published; a draft, *Proposed:* including one prepared with AI, is never given as the criteria; until a new version is published the criteria stand as last published ("Criteria agreed by the team are published"; "A draft the team has not agreed is not published"; "A draft prepared with AI is not the criteria"; graph mode reason).
2. The published criteria are the criteria a readiness review is judged against ("Criteria agreed by the team are published"; Readiness review contract, precondition 1).
3. The criteria name no person, judge nobody's readiness, decide no advancement and no transfer, and require no Product Team or Business Support Team to select a member ("Criteria decide no transfer"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`, points 1 and 2).
4. The criteria determine no role and no base pay rate: the Management Team determines both ("Criteria set no role and no base pay"; `mgmt:catalog/policy/published-roles-and-base-pay`, point 1).
5. The published criteria are the Technical Team's own, agreed by consensus after the selecting teams' views were invited; no Management Team approval is sought, and the views given decide nothing ("Criteria agreed by the team are published"; "Views of selecting teams are invited before the team agrees"; Talent Development 1).
6. Criteria that do not match the published role and pay framework are not published and no advancement is decided on them; the Technical Team revises them, or sends a request to the Management Team in the next Advancement and transfer reporting report; the framework stays as published until the Management Team changes it. A request for a missing role goes to Talent acquisition and the Management Team decides (tech-059; specification, "Criteria that do not match the published role and pay framework are not published"; "A request for a role that is missing goes to the Management Team").
7. The agreed criteria are told to the Management Team through Advancement and transfer reporting, with no member names, and the same report is sent to Talent acquisition's role and pay frameworks (tech-063; specification, "Agreed criteria are reported without member names").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Criteria are to be drafted or checked and no skills framework has been approved | `tech.not-found.technical-skills-framework-not-approved-yet` | Nothing is drafted as criteria | Asks for the framework to be drafted and approved (Technical skills framework) |
| Publication is asked for and nothing has been drafted | `tech.not-ready.advancement-criteria-not-drafted` | Nothing is published; the criteria stand as last published | Drafts the criteria first |
| Publication is asked for and the team has not agreed the draft by consensus | `tech.not-ready.advancement-criteria-not-agreed` | The draft is not published; the criteria stand as last published (guarantee 1) | Takes the draft to the team's consensus (Consensus decision-making) |
| A draft states a role a person is hired into or a base pay rate | `tech.declined.advancement-criteria-set-role-or-pay` | The draft is not published as it stands (guarantee 4) | Removes the role or pay from the draft; roles and base pay are the Management Team's |
| Publication is asked for and the views of Product Teams and Business Support were not invited before the team's agreement | `tech.not-ready.selecting-team-views-not-invited` | Nothing is published; the criteria stand as last published | Invites the views, then takes the draft back to the team's consensus |
| Publication is asked for and the Management Team has not published its role and pay framework | `tech.not-ready.role-and-pay-framework-not-published` | Nothing is published; drafting may go on | Waits for the published framework (Talent acquisition, Management Team) |
| *Proposed.* Publication is asked for and where the criteria are published, or who may read them, is not decided | `tech.undecided.advancement-criteria-publication-not-defined` | Open | Stops and raises the open question (entry, open question 2) |
| The draft does not match the published role and pay framework when it is read | `tech.declined.advancement-criteria-do-not-match-role-and-pay-framework` | The criteria are not published; the criteria stand as last published; the framework stays as published (guarantee 6) | Revises the criteria, or sends a request to the Management Team in the next Advancement and transfer reporting report; a request for a missing role goes to Talent acquisition |
| Criteria are asked for and none have been published | `tech.not-found.advancement-criteria-not-published` | Nothing is given as the criteria and no draft is given in their place | Asks for criteria to be drafted, agreed and published |

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: guarantee 3.
- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1, guarantee 4 and `tech.declined.advancement-criteria-set-role-or-pay`.
- `pt:catalog/invariant/consensus-not-voting`: point 1, precondition 3 and `tech.not-ready.advancement-criteria-not-agreed`.

## Related capabilities

Edges to other capabilities of `tech:journey/advancement-criteria-setting` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Advancement criteria definition | requires | Technical skills framework (`tech:capability/technical-skills-framework`) | Precondition 1: criteria are drafted from the approved framework (stage 1; that contract's precondition 1 and guarantee 2) |
| Advancement criteria definition | requires | Consensus decision-making (`tech:capability/consensus-decision-making`) | Precondition 3: publication holds only on the team's consensus (stage 4) |
| Team decision record keeping (`tech:capability/team-decision-record-keeping`) | precedes | Advancement criteria definition | Stage 4 before stage 5: the agreement is recorded before publication. Not `requires`: precondition 3 rests on the consensus, not on the record |
| Advancement criteria definition | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 6: publication reads the published role and pay framework (Talent Development 2). Now in the graph |

No edge is reported to the stage 2 capabilities (Member selection, Business Support; Technical Team member selection, Product Team): they select members; the views on the criteria are invited inside this capability (Talent Development 1), so stage 2 needs no capability of its own. No edge is reported to Advancement outcome intake (stage 3): it receives outcomes, not criteria (its open question 6).

Outside this journey, and so not reported as edges: Readiness review (`tech:capability/readiness-review`) requires the published criteria (its precondition 1).

Decided outside this journey (open register 2, tech2-055): Advancement criteria definition `precedes` Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`): agreed criteria, and a request about the role and pay framework when they do not match it, go into the next report (guarantees 6 and 7; basis open register tech-063 and tech-059). Order only: a report also runs for transfers with no new criteria, so not `requires`; agreeing criteria does not start a report, so not `triggers`.

## Links

- Capability entry: [`../capabilities/advancement-criteria-definition.md`](../capabilities/advancement-criteria-definition.md)
- Specification: [`../specifications/advancement-criteria-definition.feature`](../specifications/advancement-criteria-definition.feature)
- Rules: [`transfer-needs-selection-by-the-receiving-team`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?"; Management domain map, Decisions from review, "How are roles and base pay set?". No decision names the criteria themselves.
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria`](advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria.md) (agreed criteria to Talent acquisition). Views on the criteria come back on the Product Team and Business Support rows; no row carries the published criteria out to those teams (open question 2).

## Open questions

1. *Closed (Talent Development 1):* only the team's consensus is needed; the Management Team is informed by report. *Closed (tech-063):* the report is Advancement and transfer reporting (guarantee 7).
2. Where the criteria are published and who may read them (entry, open question 2). The journey's outcome names members, Product Teams and Business Support; the only rows from this subdomain to those teams carry "members available for selection". No cross-domain contract was written and no event is defined.
3. *Closed in part:* the invitation of views (Talent Development 1) and the read of the published role and pay framework (Talent Development 2) are decided and now have context-map rows (the Product Team and Business Support rows, "views on advancement and transfer criteria back"; the Management row "The published role and pay framework"). Still open: no event carries the invitation or the views. *Closed (tech-059):* what follows when a draft does not fit the framework is stated in guarantee 6.
4. Whether transfer has criteria of its own (entry, open question 5). The contract treats "the criteria" as one set.
5. What happens to readiness findings resting on earlier criteria when a new version is published (entry, open question 6). The contract promises nothing about earlier versions.
6. Whether any law bears on written criteria used for promotion and internal moves (US federal and the states involved, not listed; then Canada). No source is in the RAG, so no check is in this contract.
