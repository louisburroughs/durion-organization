---
id: mgmt:catalog/capability/retention-risk-review
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/retention-risk-review]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent retention; "Personal data stays inside this domain")
  - ontologies/management/domain-models/context-map.md (Organizational well-being and Talent retention, engagement signals; Organizational well-being to Enterprise risk, aggregate people risk; Technical Team to Talent retention, advancement and transfer outcomes)
  - ontologies/management/domain-models/journey-map.md (Reviewing engagement and retention; Reporting aggregate people risk)
  - ontologies/technical/domain-models/journey-map.md (Responding to a ready member who stays unselected)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/policy/published-roles-and-base-pay
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - pt:catalog/policy/team-selects-its-own-members
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - mgmt:catalog/contract/engagement-measurement
  - mgmt:catalog/contract/exit-feedback-collection
  - mgmt:catalog/contract/aggregate-people-risk-reporting
  - mgmt:catalog/contract/pay-and-reward-decisions
  - tech:catalog/contract/advancement-and-transfer-reporting
  - tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes
  - mgmt:rag/organizational-operating-model
---

# Retention risk review

**Proposal.** The capability is in the graph as a candidate (`basis: proposal`) and is not agreed.

Reviews engagement signals to spot where people may leave and what would keep them. It suggests; the retention actions themselves are decided in other capabilities.

No law is stated here: the RAG holds no source on reviewing workforce signals for the risk of people leaving, or on what an employer may keep or pass on about it. See Open questions.

## Where it sits

Talent retention subdomain, Human Resources domain, Management Team (graph, `part_of`). The domain map's Talent retention row says pay and reward decisions are "informed by engagement signals and by the Technical Team's advancement and transfer outcomes"; this capability is where those signals are reviewed before anything is decided. A subdomain says where the responsibility lives; it does not act.

It relates to Organizational well-being (graph, `relates_to`): engagement signals pass both ways between the two subdomains (Management context map, "Organizational well-being | Talent retention (both ways) | Engagement signals"), and retention-risk trends go to aggregate people-risk reporting there (Management glossary, *Retention-risk trends*). Both subdomains are in the Human Resources shared kernel, where "Personal data stays inside this domain" (Management context map, section 2).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`).
- Contributing: Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`; "Engagement and well-being signals for the review").
- In `tech:journey/unselected-ready-member`, stage 5, the Technical Team's Talent pathway steward (`tech:role/talent-pathway-steward`) reports; the report is an input, not a request this capability approves or answers.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can analyse engagement signals and suggest actions; a role holder judges what to act on, given confidentiality and fairness." So a compiled review is a draft until a person holding the accountable role approves it.

## Starts when

- An engagement survey or review point, or a rise in departures (`mgmt:journey/engagement-and-retention-review`, trigger; stage 4, after engagement signals, exit feedback and anonymised coaching patterns in stages 1 to 3).
- Enterprise risk's reporting cycle, or a people-risk signal that cannot wait, calls for retention-risk trends (`mgmt:journey/people-risk-reporting`, trigger and stage 1).
- The Technical Team reports that a ready member has remained unselected for a long time (`tech:journey/unselected-ready-member`, stage 5, "Report to the Management Team"; the journey's "Leads to: Management Team: retention risk review"). The report reaches Talent retention on the row "Advancement and transfer outcomes" only once the Talent pathway steward has approved it (`tech:catalog/contract/advancement-and-transfer-reporting`, guarantee 1 and third output).

## Ends when

A person holding the Reward and retention specialist role has approved or declined the compiled review. Once approved: retention risks are known in aggregate and the suggested actions have been passed to where retention actions are decided (`mgmt:journey/engagement-and-retention-review`, outcome and stage 5: Pay and reward decisions, Well-being programmes, Benefits programme design), and retention-risk trends are available, in aggregate, to aggregate people-risk reporting.

For `tech:journey/unselected-ready-member`, the journey's outcome ("a renewed plan or a decision by the group that holds it") is the Technical Team's; what the Management Team does after its review is not decided (stage 5 gap; Open questions 1).

## Exceptions

Settled by recorded statements:

- **Not approved.** Nothing from a compiled review is passed on until a person has approved it; an AI agent compiles and never approves (graph mode and mode reason).
- **Asked to decide.** The review decides no pay, reward, programme or benefit. Pay and reward decisions sit in their own capability and base pay stays the published rate for the role ([Published roles and base pay](../policies/published-roles-and-base-pay.md)).
- **Asked about one person from outside Human Resources.** Nothing about one person leaves Human Resources (domain map, "Personal data stays inside this domain"); retention-risk trends leave Talent retention only in aggregate ([People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md); glossary, *Retention-risk trends*: "Never about one person").
- **Asked to have a ready member selected or moved.** A member moves only when a receiving team selects the member, and a team selects its own members ([Transfer needs selection by the receiving team](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md); [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)). The Technical journey map records that "no team can be required to select a member".
- **Coaching.** Nothing the member said in coaching (`tech:journey/unselected-ready-member`, stage 4) reaches the review ([Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md), Business Support).

Not settled; each is an open question:

- What the Management Team may do about a ready member who stays unselected (Open questions 1).
- Whether the Technical Team's report names the member or only counts (Open questions 2).
- A group so small that an aggregate trend could point to one person (Open questions 4).

## Rules it depends on

- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft): retention-risk trends leave Talent retention only in aggregate.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): any pay a suggested action leads to stays at a published rate, decided elsewhere.
- [Transfer needs selection by the receiving team](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft) and [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team, draft): the review cannot place or move a ready member.
- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support, draft).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.

## Used by

- `mgmt:journey/engagement-and-retention-review`, stage 4, "Review of retention risk".
- `mgmt:journey/people-risk-reporting`, stage 1, "Compilation of aggregate signals".
- `tech:journey/unselected-ready-member`, stage 5, "Report to the Management Team".

This entry was written for `tech:journey/unselected-ready-member`; the other two are listed from the graphs and the journey maps and covered only where their sources are clear.

## Specification

[`../specifications/retention-risk-review.feature`](../specifications/retention-risk-review.feature)

## Contract

[`../contracts/retention-risk-review.md`](../contracts/retention-risk-review.md) (draft)

## Open questions

1. **What the Management Team may do about a ready member who stays unselected.** Stage 5 of `tech:journey/unselected-ready-member` records the gap: "What the Management Team may then do is not decided; no team can be required to select a member." The operating model names the risk ("Technical Team loses talent") and its proposed response ("Mentors, rotation pathways, valued specialist careers"), and the proposed safeguard that the Technical Team should not become "a permanent holding area" (`mgmt:rag/organizational-operating-model`); neither says what Talent retention does. Until decided, a review of such a report suggests no action specific to the member.
2. **Named or counted.** Whether the Technical Team's report of ready members long unselected names them or counts them is open on both sides (`tech:catalog/contract/advancement-and-transfer-reporting`, open question 1; `mgmt.undecided.individual-or-aggregate-outcome`). A review of one member's retention needs a named report; the reporting journey is aggregate.
3. **Whether anything goes back to the Technical Team.** No context-map row carries anything from Talent retention to the Technical Team (the row "Advancement and transfer outcomes" is one-way, into the Management Team; cross-domain contract, open question 4). Whether the review's result is told to the Technical Team, and in what form, is not recorded.
4. The level of aggregation that keeps a person unidentifiable in a small company is not decided (gap in `mgmt:journey/people-risk-reporting`, stage 1). The same gap holds for retention-risk trends.
5. Which signals a review must draw on. The graph names engagement signals; the journey map adds exit feedback (stage 2) and Business Support's anonymised coaching patterns (stage 3). Exit feedback's contract says no catalog entry names it as an input to retention work (open question 5 there). No context-map row carries anonymised patterns from Business Support to Talent retention.
6. Whether Talent retention may receive engagement signals that are not aggregate (engagement measurement contract, open question 5; `mgmt.undecided.engagement-signals-shared-within-human-resources`).
7. What a review contains, how often it is made, how long it is kept and who inside Human Resources may read it: nothing records it. The shape of a "compiled retention-risk review" is *Proposed* only in the contract.
8. What the "fairness" in the graph's mode reason requires of the approving person is not recorded.
9. Outside evidence is missing: US federal and state rules, and where Canada differs, on gathering and using workforce signals to judge who may leave (privacy, non-discrimination in any action that follows), and on holding them inside an employer. The US states where people work are not listed. Nothing here states them.
10. No state model is written: the states of a review (compiled, approved, declined) are *Proposed* only in the contract's wording.
