---
id: mgmt:catalog/contract/business-model-development
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/business-model-development
graph_nodes: [mgmt:capability/business-model-development]
sources:
  - mgmt:catalog/capability/business-model-development
  - mgmt:catalog/specification/business-model-development
  - mgmt:catalog/contract/reserved-authority-definition
  - mgmt:catalog/contract/profit-participation-rule-setting
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Business model development: capability contract

Promises every team that the corporate business model in force is changed only by a revision that those with the right to change it have approved, and never by a draft; and promises Accounting & financial reporting that a revision changes no profit participation rule. The grouping of inputs and outputs is *Proposed*, and the contract states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Evidence on how the model works | Feedback from teams, product results and investor feedback; in aggregate, never about a person | Product portfolio management (same domain; Portfolio steward, `mgmt:role/portfolio-steward`); Existing investor relations (context-map row "Investor feedback"); Product Teams and Business Support's product P&L. *Proposed:* Open: no row carries the last two to Strategy (entry, open question 6) | no | always, for a revision |
| Who may change the business model | The decision right, as Governance defines it: the Management Team, by consensus (Strategy & Governance 1 and 2) | Governance, Reserved authority definition (context-map row "Decision rights, approvals") | no | before a revision is approved |
| The profit participation rules in force | The rules that are part of the model, as set | *Proposed:* Accounting & financial reporting (graph). Open: no context-map row to Strategy | no | when a revision touches how profits are shared |
| *Proposed.* A product's own business model outline | A product's model within the corporate one | New product & ontology proposals, Product Team (graph). Open: no row to Strategy (entry, open question 5) | no | Open |
| A drafted revision | A draft; never the business model | Chief executive officer (`mgmt:role/chief-executive-officer`) | no | always |
| The approval of the revision | That the Management Team has agreed it by consensus; the board does not approve the business model (Strategy & Governance 1) | Consensus decisions & escalation (Management Team) | no | before a revision is in force |
| The changed profit participation rule | That a rule change the revision needs has been made where the rules are set (for the profit rules the Management Team is paid under, with the board's approval) | Accounting & financial reporting | no | when the revision needs a rule changed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted revision, awaiting approval | A draft, with the evidence it rests on | Chief executive officer; the decision on the revision (journey stage 4) | no |
| The corporate business model in force | The model as approved | Every team, through publication (journey stage 5; Internal corporate announcements and Operating procedure documentation, same domain) | no |
| *Proposed.* A need to change a profit participation rule | That a revision would need a rule changed; never the changed rule | Accounting & financial reporting (journey `hands_to`). Open: no context-map row | no |

## Preconditions

1. For a revision to be drafted: evidence on how the model works exists ("A revision is drafted from evidence of how the model works in practice").
2. For a revision to be in force: the Management Team has agreed it by consensus ("A drafted revision is not the business model until it is approved"; Strategy & Governance 1 and 2).
3. For a revision that needs a profit participation rule changed to be in force: the rule change is ready to come into force at the same time (Strategy & Governance 2).

## Guarantees

1. A drafted revision rests on the evidence of how the model works in practice ("A revision is drafted from evidence of how the model works in practice").
2. A draft is never given as the corporate business model; until a revision is approved the model in force stands ("A drafted revision is not the business model until it is approved").
3. A revision changes no profit participation rule; a change to a rule is left to Accounting & financial reporting ("A revision does not change the profit participation rules").
4. Developing the model does not define who may change it: that is taken from Governance as it stands (graph edge to Governance; Reserved authority definition contract). No scenario.
5. A product's own business model stays the Product Team's to propose within the corporate one (graph edge to New product & ontology proposals; candidate). No scenario.
6. A revision that needs a profit participation rule changed comes into force together with that change, never before it (Strategy & Governance 2).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.business-model-revision-awaits-profit-rule-change` is new with the decisions of 7 December 2026; `mgmt.undecided.business-model-change-authority` is no longer used (Strategy & Governance 1 and 2).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A drafted revision is to be put in force and it has not been approved | `mgmt.not-ready.business-model-revision-not-approved` | The model in force stands (guarantee 2) | Takes the draft to the decision |
| A revision that needs a profit participation rule changed is to be put in force before the rule change is ready | `mgmt.not-ready.business-model-revision-awaits-profit-rule-change` | The model in force stands (guarantee 6) | Waits for the rule change in Accounting & financial reporting |
| *Proposed.* The corporate business model is asked for and none is recorded as such | `mgmt.not-found.business-model-not-recorded` | No draft is given in its place | Stops and raises the open question (entry, open question 1) |
| A revision would change a profit participation rule | `mgmt.not-permitted.profit-participation-rule-change-in-business-model` | The rule is unchanged (guarantee 3) | Takes the change to Accounting & financial reporting, where the rules are set |
| A revision is to be drafted and there is no evidence on how the model works | `mgmt.not-ready.business-model-evidence-missing` | Nothing is drafted as a revision | Gathers the evidence first |
| *Proposed.* A product's business model no longer fits the revised corporate one | `mgmt.undecided.product-business-model-fit` | Open | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: guarantee 3 and the error for a rule change.
- Management context map, section 1, Governance to Strategy (not a catalog entry): precondition 2, guarantee 4.
- Guarantees 1 and 2 and precondition 1 rest on decided scenarios of the specification.
- No external constraint is enforced: what law reserves to the board or the shareholders is not in the RAG.

## Related capabilities

Edges inside `mgmt:journey/business-model-revision`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Business model development | requires | Reserved authority definition (`mgmt:capability/reserved-authority-definition`) | Precondition 2: who may change the model is what that capability defines (stage 2; graph edge to Governance) |
| Business model development | parallel_with | Profit participation rule-setting (`mgmt:capability/profit-participation-rule-setting`) | Both are used in stage 3, "Drafting of the revised model"; no source gives an order |
| Business model development | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The revision is drafted (stage 3) before the decision on it (stage 4) |
| Business model development | parallel_with | Product P&L reporting (`bss:capability/product-p-l-reporting`) | Both are used in stage 1, "Collection of evidence on how the model works"; no source gives an order |
| Business model development | parallel_with | Product results reporting (`pt:capability/product-results-reporting`) | The same |

## Links

- Capability entry: [`../capabilities/business-model-development.md`](../capabilities/business-model-development.md)
- Specification: [`../specifications/business-model-development.feature`](../specifications/business-model-development.feature)
- Rules: [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Decisions: Management domain map, Decisions from review, "Who owns the profit participation rules?" and "The Management Team sets the profit rules it is paid under. Is there a check?".
- Cross-domain contracts it relies on: none. The row "Decision rights, approvals" (Governance to Strategy) is inside one domain; "Investor feedback" (Existing investor relations to Strategy) has no contract yet and is owned on the other side.

## Open questions

1. *Settled* (Strategy & Governance 1 and 2): the Management Team's consensus; no board approval of the model itself.
2. What the business model holds (entry, open question 1). Until it is recorded there is no model in force to give.
3. Three inputs and one output have no context-map row (entry, open questions 4 to 6).
4. *Settled* (Strategy & Governance 2): the business model sits in Strategy.
5. Guarantees 4 and 5 have no scenario.
