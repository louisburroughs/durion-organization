---
id: mgmt:catalog/contract/risk-insight-sharing
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/risk-insight-sharing
graph_nodes: [mgmt:capability/risk-insight-sharing]
sources:
  - mgmt:catalog/capability/risk-insight-sharing
  - mgmt:catalog/specification/risk-insight-sharing
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/risk-appetite-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-047, Q-078, Q-083)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-047)
  - mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-041, bss4-061)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (mgmt5-081)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-035)
  - mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report
---

# Risk insight sharing: capability contract

Promises a domain or team that reported risk that it receives the insight from the enterprise risk picture that concerns it, holding nothing about one person and directing nothing; and promises Enterprise risk that what was shared is reviewed afterwards by the Enterprise risk officer. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The enterprise risk picture | The risks in the enterprise risk register, as assessed and ranked | Enterprise risk (`mgmt:capability/enterprise-risk-register`, `mgmt:capability/risk-assessment-and-treatment`) | no; people risk in aggregate only | always |
| Which domains and teams reported | The domain or team each risk entry came from (never a person) | Enterprise risk (the register's risk entries) | no | always |
| *Proposed.* The limits of sharing | What may be shared with whom. Open: not set (entry, open questions 2 and 3) | Open | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Risk insight | The part of the enterprise risk picture that concerns the recipient | Every domain and team that reported, Product Teams included, over its own context-map row ("risk insight back": Organizational well-being, Product portfolio management, Capital planning, the Management Team's Project management, Product Teams, Business Support Team, Technical Team; steward survey Risk & Compliance 6; second confirmation cycle, Q-047, Q-078 and Q-083). *Proposed:* Open: the receiving role (entry, open question 4), and whether the row from Procurement names "risk insight back"; the rows from Standards and Accounting & financial reporting stay one way (third open register, mgmt3-051). To a team, sent as the event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `issue-risk-insight`, on the existing two-way team-report rows; no new row (fourth open register, mgmt4-041). Each team takes it in with its own `record-risk-insight`; for the Management Team that is `mgmt:operation/team-risk-reporting/record-risk-insight` (fifth open register, mgmt5-035, mgmt5-081) | no |
| Insight awaiting review | What was shared and not yet reviewed | Enterprise risk officer | no |

## Preconditions

1. The enterprise risk register holds the risks the domains and teams have reported (scenario "A domain or team that reported receives the insight that concerns it"; `mgmt:capability/enterprise-risk-register`).
2. *Proposed.* The limits the sharing runs within are set (graph mode reason, "within set limits"; entry, open question 2). Not set today, so sharing stops on `mgmt.undecided.risk-insight-limits-not-set`.
3. An agreed link carries insight to the recipient (context-map design rule: between domains only agreed messages cross; entry, open question 1). Insight goes back to every reporter over its own row (steward survey Risk & Compliance 6); the context maps carry "risk insight back" on the rows from Organizational well-being, Product portfolio management, Capital planning, the Management Team's Project management, the Product Teams (the team report and the AI-agent risk rows), the Business Support Team and the Technical Team. `mgmt.undecided.risk-insight-link-not-agreed` is no longer raised here (second confirmation cycle, Q-047: retired once Q-078 removed the separate delivery-risk rows).

## Guarantees

1. A domain or team that reported has the insight that concerns it ("A domain or team that reported receives the insight that concerns it").
2. What was shared is reviewed afterwards by the Enterprise risk officer, and the record shows which insight has been reviewed ("What was shared is reviewed afterwards by the Enterprise risk officer").
3. Nothing about one person is shared ("Nothing about one person is shared").
4. Insight is not an instruction or an approval: what the recipient does is its own decision ("Sharing insight directs nobody").
5. Sharing changes nothing in the enterprise risk register and is not the risk appetite reporting ("Sharing insight changes nothing in the register"; risk appetite reporting contract).
6. Insight goes back to every domain and team that reported, Product Teams included, directly over its own row and not through Product portfolio management ("Insight goes back to a Product Team over its own row"; steward survey Risk & Compliance 6).

## Error behaviour

Codes are new in this run and reported for `errors.md`, except where marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The limits the sharing runs within are needed and not set | `mgmt.undecided.risk-insight-limits-not-set` | Nothing is shared within assumed limits | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A risk one domain or team reported would be shown to another, and it must be known whether it may be | `mgmt.undecided.risk-insight-across-teams-not-decided` | The risk is not shown | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The register holds no risks for the period to share from | `mgmt.not-ready.enterprise-risk-picture-missing` | Nothing is shared. *Proposed shape:* no scenario covers it | Waits for the register to hold the reported risks |
| A fact about one person would enter the insight | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Nothing about the person is shared (guarantee 3) | Uses the aggregate |
| Insight is asked for and none has been shared with the asker | `mgmt.not-found.risk-insight-not-found` | The absence is not a finding that no risk reaches the asker | Asks Enterprise risk whether sharing has run |
| *Proposed.* It must be known what the review afterwards tests, or what happens to shared insight found wrong | `mgmt.undecided.risk-insight-review-not-defined` | The insight stands as shared and shows as not reviewed | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- Domain map, Organizational well-being ("never individual data"), and context map, section 2 ("HR sends aggregates only"; no catalog entry): guarantee 3 and the not-permitted error.
- Context-map design rules (Product Teams are customers; between domains only agreed messages cross; no catalog entry): precondition 3 and guarantee 4.
- Graph mode (AI-autonomous, within set limits; candidate): precondition 2. Guarantee 2 rests on the accepted entry, Ends when. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/enterprise-risk-reporting-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Risk insight sharing | requires | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Precondition 1 holds only because the register recorded the reported risks and who reported them |
| Risk appetite reporting (`mgmt:capability/risk-appetite-reporting`) | precedes | Risk insight sharing | Stage 5 before stage 6. Not `requires`: no source says insight waits for the approved report |
| Risk assessment and treatment (`mgmt:capability/risk-assessment-and-treatment`) | precedes | Risk insight sharing | Stage 4 before stage 6; the picture shared is the one assessed and ranked. Not `requires`: no source says an unassessed risk may not be shared |

## Links

- Capability entry: [`../capabilities/risk-insight-sharing.md`](../capabilities/risk-insight-sharing.md)
- Specification: [`../specifications/risk-insight-sharing.feature`](../specifications/risk-insight-sharing.feature)
- Rules: none in the catalog; see Rules enforced.
- Decisions: Management domain map, Decisions from review, "Must a risk be in the register before it is assessed, and does risk insight go back to every reporter?" (7 December 2026; steward survey Risk & Compliance 6).
- Cross-domain contracts it relies on, each with the event `risk-insight-issued` on its back direction (fourth open register mgmt4-041): [`enterprise-risk-to-bss-project-management-team-risk-report`](enterprise-risk-to-bss-project-management-team-risk-report.md), [`enterprise-risk-to-tech-project-management-team-risk-report`](enterprise-risk-to-tech-project-management-team-risk-report.md), [`enterprise-risk-to-pt-project-management-team-risk-report`](enterprise-risk-to-pt-project-management-team-risk-report.md) and, for the Management Team's own row, [`enterprise-risk-to-project-management-team-risk-report`](enterprise-risk-to-project-management-team-risk-report.md) (all draft; fifth open register, tech5-034, mgmt5-081). The other rows that carry "risk insight back" have no cross-domain contract yet; each gets the same event when its contract is written.

## Open questions

1. The links that carry insight to each domain or team (entry, open question 1). *Decided 7 December 2026 (steward survey Risk & Compliance 6):* to every reporter over agreed rows. *Carried through 10 December 2026 (second confirmation cycle, Q-047, Q-078, Q-083):* every team's report row carries it, the Management Team's own included, and `mgmt.undecided.risk-insight-link-not-agreed` is no longer raised here. *Decided (third open register, mgmt3-051):* the rows from Standards and Accounting & financial reporting stay one way. Still open: whether the row from Procurement (Enterprise risk and Procurement, both ways) names "risk insight back".
2. The limits of sharing (entry, open question 2); until then precondition 2 cannot hold.
3. Sharing one team's reported risk with another, and naming a customer or supplier (entry, open question 3).
4. The receiving role, and recipients that did not report (entry, open questions 4 and 5).
5. The terms insight is given in (entry, open question 6).
6. The review afterwards and insight found wrong (entry, open question 7).
